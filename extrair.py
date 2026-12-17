import re
data = open("application.ccn", "rb").read()
pngs = [m.start() for m in re.finditer(b'\x89PNG\r\n\x1a\n', data)]
print(f"Encontradas {len(pngs)} imagens!")
for i, start in enumerate(pngs):
    end = data.find(b'IEND\xaeB`\x82', start) + 8
    if end > start:
        open(f"img_{i:03d}.png", "wb").write(data[start:end])
