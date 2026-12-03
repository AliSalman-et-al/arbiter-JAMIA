"""Verify the reporting checklist against its manuscript and official item list."""
from collections import Counter
import csv
import argparse
import json
from pathlib import Path
import re
from zipfile import ZipFile

from lxml import etree

ROOT = Path(__file__).resolve().parents[1]
RECORD = ROOT / 'analysis/provenance/tripod-submission-20261103.json'
OUT = ROOT / 'analysis/output/manuscript'
NS = {'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}


def accepted_paragraphs(path):
    with ZipFile(path) as archive:
        doc = etree.fromstring(archive.read('word/document.xml'))
    for node in doc.xpath('//w:del|//w:delText|//w:moveFrom|//w:tr[w:trPr/w:del]', namespaces=NS):
        node.getparent().remove(node)
    return [''.join(p.xpath('.//w:t/text()', namespaces=NS))
            for p in doc.xpath('/w:document/w:body/w:p', namespaces=NS)]


def verify(manuscript):
    record = json.loads(RECORD.read_text())
    headings = accepted_paragraphs(manuscript)
    title = 'ARBITER: agentic language-model risk-of-bias assessment of randomized trials compared with direct prompting'
    assert title == headings[0], ('Manuscript title', headings[0])
    for text in (
        'All documents were in English.',
        'Trial reports were published from 1996 to 2025.',
        'We recommend that ARBITER users be trained in RoB 2.',
    ):
        assert any(text in paragraph for paragraph in headings), text
    background = next(paragraph for paragraph in headings if paragraph.startswith('Background.'))
    assert '(claude-sonnet-5-5)' in background
    for declaration in (
        'This study used published reports and reviews and involved no human participants; ethics approval was not required.',
        'This study received no funding.',
        'A.S. and Z.A. developed ARBITER, which is open source; they receive no income from it. The other authors declare no competing interests.',
    ):
        assert declaration in headings
    assert any('https://github.com/AliSalman-et-al/arbiter-rob2-evaluation' in p for p in headings)
    with ZipFile(OUT / 'Supplement.docx') as archive:
        supplement = etree.fromstring(archive.read('word/document.xml'))
    numbers = {int(match[1]) for p in supplement.xpath('/w:document/w:body/w:p', namespaces=NS)
               if (match := re.match(r'^eTable (\d+)\.', ''.join(p.xpath('./w:r/w:t/text()', namespaces=NS))))}
    with (ROOT / 'analysis/data-curated/reporting-checklist.csv').open(encoding='utf-8', newline='') as stream:
        rows = list(csv.DictReader(stream))
    tripod = [row for row in rows if row['guideline'] == 'TRIPOD-LLM']
    grras = [row for row in rows if row['guideline'] == 'GRRAS']
    assert [row['item'] for row in tripod] == record['official_source']['extracted_labels']
    assert [row['item'] for row in grras] == list(map(str, range(1, 16)))
    for row in rows:
        assert row['status'] in {'Reported', 'Partial', 'Not reported', 'Not applicable'}, row
        assert all(value.strip() for value in row.values()), row
        assert not re.search(r'pending|requires author information|eMethods|Repository methods record', ' '.join(row.values()), re.I), row
        for _, section in re.findall(r'\b(Methods|Results), ([^;]+)', row['section']):
            if section != 'opening paragraph':
                assert section in headings, (row['item'], section)
        for span in re.findall(r'\beTables? ((?:\d+[A-F]?(?:[–-]\d+[A-F]?)?)(?:(?:, and |, | and )\d+[A-F]?(?:[–-]\d+[A-F]?)?)*)',
                               row['section'] + '; ' + row['applicability_and_notes']):
            assert all(int(number) in numbers for number in re.findall(r'\d+', span)), row
        for span in re.findall(r'\bTables? ([0-9]+(?:-[0-9]+)?)', row['section']):
            assert all(1 <= int(number) <= 3 for number in re.findall(r'\d+', span)), row
        for span in re.findall(r'\bFigures? ([0-9]+(?:-[0-9]+)?)', row['section']):
            assert all(1 <= int(number) <= 5 for number in re.findall(r'\d+', span)), row
    indexed = {row['item']: row for row in tripod}
    assert 'ethics approval was not required' in indexed['13']['applicability_and_notes'].lower()
    assert 'no funding' in indexed['14a']['applicability_and_notes']
    assert 'receive no income' in indexed['14b']['applicability_and_notes']
    for item, section in {'13': 'Ethics', '14a': 'Funding', '14b': 'Competing Interests',
                          '14e': 'Data Availability'}.items():
        assert section.upper() in headings
        assert indexed[item]['section'].split(';')[0] == section
    assert 'CC BY 4.0' in indexed['14e']['applicability_and_notes']
    assert 'eTable 2' in indexed['14e']['applicability_and_notes']
    assert indexed['14f']['status'] == 'Reported'
    assert 'Analysis code is not distributed' in indexed['14f']['applicability_and_notes']
    assert indexed['7a']['status'] == 'Reported'
    assert Counter(row['status'] for row in rows) == {
        'Reported': 52, 'Partial': 1, 'Not applicable': 11,
    }
    assert indexed['8c']['status'] == 'Partial'
    for item in ['14c', '14d', '15', '16a', '16b', '16c', '16d']:
        assert indexed[item]['status'] == 'Not applicable', item
    with ZipFile(OUT / 'TRIPOD-LLM.docx') as archive:
        doc = etree.fromstring(archive.read('word/document.xml'))
    visible = ' '.join(doc.xpath('//w:t/text()', namespaces=NS))
    assert title in visible
    assert 'TRIPOD-LLM reporting checklist' in visible and 'GRRAS reporting checklist' in visible
    assert not re.search(r'pending|previous IMRaD|METHODS_APPENDIX|RUN_PROVENANCE|signalling|/rob2-assess|post hoc|rob2-kit', visible, re.I)
    items = []
    for table in doc.xpath('//w:tbl', namespaces=NS):
        assert table.xpath('./w:tblPr/w:tblLayout[@w:type="fixed"]', namespaces=NS)
        assert table.xpath('./w:tr/w:trPr/w:tblHeader', namespaces=NS)
        for row in table.xpath('./w:tr', namespaces=NS):
            cells = [''.join(cell.xpath('.//w:t/text()', namespaces=NS)) for cell in row.xpath('./w:tc', namespaces=NS)]
            if len(cells) == 4 and re.fullmatch(r'\d+[a-g]?', cells[0]):
                items.append(cells)
    assert len(items) == len(rows)
    for row, cells in zip(rows, items):
        assert cells == [row['item'], row['topic'], row['section'], row['status'] + '. ' + row['applicability_and_notes']], row['item']
    issues = [row for row in tripod if row['status'] in {'Partial', 'Not reported'}]
    summary = {'status': 'PASS', 'official_item_order_complete': True,
               'revised_manuscript_locations_and_declarations_checked': True,
               'tripod_status_counts': dict(Counter(row['status'] for row in tripod)),
               'grras_status_counts': dict(Counter(row['status'] for row in grras)),
               'manuscript_reporting_gaps': issues}
    (ROOT / 'analysis/provenance/tripod-submission-verification.json').write_text(
        json.dumps(summary, indent=2) + '\n', encoding='utf-8', newline='\n')
    notes = ['# Manuscript reporting checks', '',
             'The checklist cites the revised manuscript’s Ethics, Funding and Competing Interests sections.', '',
             'Item 8c is the only partially reported item. The checklist describes the independent annotation process.', '',
             '| Item | Topic | What is reported |', '|---|---|---|']
    notes += [f"| {row['item']} | {row['topic']} | {row['applicability_and_notes']} |" for row in issues]
    notes += ['', 'The official downloadable 2025 form enumerates the item identifiers used here. Healthcare-setting and individual-patient items are marked not applicable with reasons; this does not assert protocol, registration or public-involvement facts that the authors have not supplied.']
    (OUT / 'TRIPOD-LLM-author-checks.md').write_text('\n'.join(notes) + '\n', encoding='utf-8', newline='\n')
    print('PASS: official item coverage, exact Word rows, revised manuscript locations and author declarations.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manuscript", type=Path, default=ROOT / "docs/revision/manuscript/ARBITER Manuscript revision.docx")
    verify(parser.parse_args().manuscript)
