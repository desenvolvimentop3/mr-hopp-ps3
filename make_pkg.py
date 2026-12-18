import struct

def make_sfo(path, title, appid):
    entries = [
        ("APP_VER", 0x0204, b"01.00\x00\x00\x00"),
        ("ATTRIBUTE", 0x0404, struct.pack("<I", 0)),
        ("BOOTABLE", 0x0404, struct.pack("<I", 1)),
        ("CATEGORY", 0x0204, b"HG\x00\x00"),
        ("LICENSE", 0x0204, b"Free\x00\x00\x00\x00"),
        ("NP_COMMUNICATION_ID", 0x0204, b"\x00"*16),
        ("PARENTAL_LEVEL", 0x0404, struct.pack("<I", 1)),
        ("PS3_SYSTEM_VER", 0x0204, b"03.4000\x00"),
        ("RESOLUTION", 0x0404, struct.pack("<I", 63)),
        ("SOUND_FORMAT", 0x0404, struct.pack("<I", 1)),
        ("TITLE", 0x0204, title.encode("utf-8") + b"\x00"*(128 - len(title.encode("utf-8")))),
        ("TITLE_ID", 0x0204, appid.encode("utf-8") + b"\x00"*(16 - len(appid.encode("utf-8")))),
        ("VERSION", 0x0204, b"01.00\x00\x00\x00"),
    ]
    entries.sort(key=lambda x: x[0])
    key_table = data_table = index_table = b""
    for k, fmt, val in entries:
        k_off, d_off = len(key_table), len(data_table)
        key_table += k.encode("utf-8") + b"\x00"
        data_table += val
        index_table += struct.pack("<HHIII", k_off, fmt, len(val), len(val), d_off)
    key_table += b"\x00" * ((4 - (len(key_table) % 4)) % 4)
    key_off = 20 + len(index_table)
    data_off = key_off + len(key_table)
    header = struct.pack("<4sIIII", b"\x00PSF", 0x00000101, key_off, data_off, len(entries))
    open(path, "wb").write(header + index_table + key_table + data_table)

make_sfo("pkg/PARAM.SFO", "Mr. Hopps Playhouse PS3", "MRHOPP001")
