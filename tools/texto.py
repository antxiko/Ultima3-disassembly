#!/usr/bin/env python3
"""Los textos del cartucho: la letra propia (b01:689A) pasada a Unicode, y las dos tablas de mensajes (bancos 0E y 0F).

Uso:  texto.py            todos los mensajes, con su numero y su direccion
      texto.py BB AAAA    la cadena del banco BB en la direccion AAAA
"""
import os
import sys
import unicodedata

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROM = open(os.path.join(RAIZ, "ultima3.rom"), "rb").read()
LETRAS = (" あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっゃゅょぁぃぅぇぉ0123456789゛゜"
          "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンッャュョァィゥェォー!?")
CODIGO = {i: c for i, c in enumerate(LETRAS)}
CODIGO.update({0x7E: "┌", 0x7F: "─", 0x80: "┐", 0x81: "│", 0x82: "│", 0x83: "└", 0x84: "─", 0x85: "┘", 0x86: ".", 0x87: " ", 0x88: "©", 0x89: "…"})
CODIGO.update({0x8A + i: chr(65 + i) for i in range(26)})
INSERTA = {0xF3: "{nombre}", 0xF4: "{cifra}", 0xF5: "{cosa}"}
ORG = {0: 0x4000, 1: 0x6000, 2: 0x8000, 0x0E: 0x8000, 0x0F: 0xA000}


def byte(a, b):
    """El byte de la direccion a, con el banco b (los mensajes corren del 0E, en 0x8000, al 0F, en 0xA000)."""
    if b in (0x0E, 0x0F):
        return ROM[0x0E * 0x2000 + a - 0x8000]
    return ROM[b * 0x2000 + a - ORG.get(b, 0xA000)]


def lee(a, b, fines=(0xFF,)):
    """(texto, bytes que ocupa) desde a hasta el primer codigo de fin."""
    t, n = "", 0
    while True:
        c = byte(a + n, b)
        n += 1
        if c in fines:
            return unicodedata.normalize("NFC", t), n
        if c == 0xFD:
            t += "/"
        elif c == 0xFB:
            t += "\u3099"
        elif c == 0xFC:
            t += "\u309A"
        elif c in INSERTA:
            t += INSERTA[c]
        elif c in CODIGO:
            t += CODIGO[c]
        else:
            t += "{%02X}" % c


def pal(a, b):
    return byte(a, b) | byte(a + 1, b) << 8


def mensaje(n, tabla=0):
    """Mensaje n: tabla 0, lo que dice la gente (0x8000); tabla 1, los del juego (0xA000)."""
    a = pal((0xA000 if tabla else 0x8000) + 2 * n, 0x0E)
    return (a,) + lee(a, 0x0E)


if __name__ == "__main__":
    if len(sys.argv) > 2:
        print(lee(int(sys.argv[2], 16), int(sys.argv[1], 16)))
    else:
        for t in (0, 1):
            for n in range(256):
                a, s, k = mensaje(n, t)
                print("%d %02X %04X %4d %s" % (t, n, a, k, s))
