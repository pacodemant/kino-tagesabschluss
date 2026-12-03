# Run 518a: Schneidet aus Noto Color Emoji eine Schrift nur mit den
# gewünschten Länderflaggen zu (assets/fonts/flaggen/Flaggen.ttf).
# Braucht fontTools + brotli (pip install fonttools brotli).
# Quelle: das Teilstück, das Flutter Web sonst für Flaggen von Google lädt:
#   https://fonts.gstatic.com/s/notocoloremoji/v39/Yq6P-KqIXTD0t4D9z1ESnKM3-HpFabsE4tq3luCC7p-aXxcn.0.woff2
# Aufruf (neue Sprache = Ländercode ergänzen):
#   python3 scripts/flaggen_zuschnitt.py emoji0.woff2 assets/fonts/flaggen/Flaggen.ttf \
#     DE GB FR TR IT UA RU ES PT PL
import sys
from fontTools.ttLib import TTFont
from fontTools import subset

ein, aus, laender = sys.argv[1], sys.argv[2], sys.argv[3:]
font = TTFont(ein)
cmap = font.getBestCmap()
ri = lambda b: cmap[0x1F1E6 + ord(b) - ord('A')]
gewuenscht = {(ri(l[0]), ri(l[1])) for l in laender}

# Ligaturen in ccmp auf genau die gewünschten Flaggen-Paare beschränken.
for lookup in font['GSUB'].table.LookupList.Lookup:
    for st in lookup.SubTable:
        if st.LookupType == 7:
            st = st.ExtSubTable
        if getattr(st, 'LookupType', None) != 4:
            continue
        for erstes, ligs in list(st.ligatures.items()):
            behalten = [lg for lg in ligs
                        if len(lg.Component) == 1 and (erstes, lg.Component[0]) in gewuenscht]
            if behalten:
                st.ligatures[erstes] = behalten
            else:
                del st.ligatures[erstes]

text = ''.join(chr(0x1F1E6 + ord(l[0]) - 65) + chr(0x1F1E6 + ord(l[1]) - 65) for l in laender)
opt = subset.Options()
opt.layout_features = ['ccmp']
opt.name_IDs = ['*']
opt.notdef_outline = True
s = subset.Subsetter(opt)
s.populate(text=text)
s.subset(font)
font.flavor = None
font.save(aus)
print(aus, 'Glyphen', len(font.getGlyphOrder()))
