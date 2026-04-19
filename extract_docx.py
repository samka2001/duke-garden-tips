import zipfile
import xml.etree.ElementTree as ET
import re

def extract_text_from_docx(path):
    with zipfile.ZipFile(path) as z:
        xml_content = z.read('word/document.xml')
    
    root = ET.fromstring(xml_content)
    
    # Define namespace
    ns = {'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
    
    paragraphs = []
    for para in root.iter('{http://schemas.openxmlformats.org/wordprocessingml/2006/main}p'):
        texts = []
        for run in para.iter('{http://schemas.openxmlformats.org/wordprocessingml/2006/main}t'):
            if run.text:
                texts.append(run.text)
        if texts:
            paragraphs.append(''.join(texts))
        else:
            paragraphs.append('')
    
    return '\n'.join(paragraphs)

text = extract_text_from_docx(r'c:\Users\samir\Desktop\Global Site Duke Seo\ТЗ_dukegardentips.docx')

with open(r'c:\Users\samir\Desktop\Global Site Duke Seo\tz_extracted.txt', 'w', encoding='utf-8') as f:
    f.write(text)

print(text)
