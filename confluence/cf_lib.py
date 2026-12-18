# Gemeinsame Hilfen für die Modellskripte (Confluence-Übungsreihe). Kein Confluence.
import sqlite3, re, json, xml.etree.ElementTree as ET
from datetime import date
STICHTAG = date(2026, 12, 18)
db = sqlite3.connect('wiki.db')
def q(sql, *a): return db.execute(sql, a).fetchall()
def tage(s): y, m, d = map(int, s.split('-')); return (STICHTAG - date(y, m, d)).days
def baum(space, parent=None, tief=0):
    for pid, titel, st in q('select id,title,status from pages where space=? and parent is ? order by id', space, parent):
        print('%s%s%s' % ('  ' * tief, titel, '' if st == 'current' else ' [%s]' % st)); baum(space, pid, tief + 1)
NS = {'ac': 'http://example.invalid/ac', 'ri': 'http://example.invalid/ri'}
def parse(body):
    return ET.fromstring('<root xmlns:ac="%s" xmlns:ri="%s">%s</root>' % (NS['ac'], NS['ri'], body))
