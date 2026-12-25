#!/usr/bin/env python3
"""Los formatos del cartucho, leidos de la ROM con las mismas reglas que las rutinas que los leen."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROM = open(os.path.join(RAIZ, "ultima3.rom"), "rb").read()
ORG = {0: 0x4000, 1: 0x6000, 2: 0x8000, 0x0E: 0x8000, 0x10: 0x8000, 0x12: 0x6000}


def des(a, b):
    """El desplazamiento en la ROM de la direccion a, con el banco b en su ventana."""
    return b * 0x2000 + a - ORG.get(b, 0xA000)


def by(a, b):
    return ROM[des(a, b)]


def pal(a, b):
    o = des(a, b)
    return ROM[o] | ROM[o + 1] << 8


# ---- rachas: bit 7 = repite (cuenta & 7F) + 3 veces; si no, tantos sueltos ------------------------------------------
def rachas_por_origen(o, n):
    """b00:4461: n bytes COMPRIMIDOS desde el desplazamiento o."""
    out, fin = bytearray(), o + n
    while o < fin:
        c = ROM[o]
        o += 1
        if c & 0x80:
            out += bytes([ROM[o]]) * ((c & 0x7F) + 3)
            o += 1
        else:
            c = c or 256
            out += ROM[o:o + c]
            o += c
    return bytes(out)


def rachas_por_destino(o, n):
    """b01:636A y 6372: hasta sacar n bytes. Devuelve (bytes, bytes comprimidos)."""
    out, o0 = bytearray(), o
    while len(out) < n:
        c = ROM[o]
        o += 1
        if c & 0x80:
            out += bytes([ROM[o]]) * ((c - 0x7D) & 255)
            o += 1
        else:
            c = c or 256
            out += ROM[o:o + c]
            o += c
    return bytes(out[:n]), o - o0


# ---- los lugares (b01:6222, cinco bytes cada uno) --------------------------------------------------------------------
LUGARES = 27
MUNDO, AMBROSIA = 0x0A, 0x0C


def lugar(n):
    o = des(0x6222 + 5 * n, 1)
    banco, idx, vuelta, entrada, musica = ROM[o:o + 5]
    e = des(0xA49F + 2 * entrada, 0x1B)
    return dict(banco=banco, idx=idx, vuelta=vuelta, entrada=(ROM[e], ROM[e + 1]), musica=musica)


def mapa(n):
    """El mapa del lugar n: 4.096 casillas; la de la columna x y la fila y es m[64 * x + y] (b01:769F). El mapa viene por
    filas y 62D9 lo pasa a columnas. Los calabozos: ocho pisos de 16 x 16, m[256 * piso + 16 * y + x] (b01:7645)."""
    g = lugar(n)
    if n >= 0x14:
        o = des(0xA000 + 0x800 * g["idx"], g["banco"])
        return ROM[o:o + 0x800]
    m, _ = rachas_por_destino(des(pal(0xA000 + 2 * g["idx"], g["banco"]), g["banco"]), 4096)
    out = bytearray(4096)
    for i, c in enumerate(m):
        out[(i & 63) * 64 + (i >> 6)] = c
    return bytes(out)


def gente(n):
    """[(tipo, quieto, mensaje, x, y)]: la gente del lugar n (b0A:A014; 34 fichas de cuatro bytes, FF acaba)."""
    if n >= 0x14:
        return []
    a, out = pal(0xA014 + 2 * n, 0x0A), []
    if not a:
        return []
    for i in range(34):
        t, m, x, y = ROM[des(a + 4 * i, 0x0A):][:4]
        if t == 0xFF:
            break
        out.append((t & 0x7F, t >> 7, m, x, y))
    return out


# ---- colores y letras --------------------------------------------------------------------------------------------------
def paleta(n):
    """La paleta n de b01:7A2A: 16 colores (r, g, b) de 0 a 7. La 3 (los calabozos) apunta a la RAM: la de 7A9B, segun la luz."""
    if n == 3:
        return paleta_en(0x7A9B, 1)
    return paleta_en(pal(0x7A2A + 2 * n, 1), 1)


def paleta_en(a, b):
    out = []
    for i in range(16):
        rb, g = by(a + 2 * i, b), by(a + 2 * i + 1, b)
        out.append((rb >> 4 & 7, g & 7, rb & 7))
    return out


def rgb(p):
    return [tuple(round(c * 255 / 7) for c in t) for t in p]


CONJUNTO = {0: 0, 1: 0, 2: 0, 3: 3, 4: 0, 5: 0, 6: 0, 7: 5, 8: 6, 9: 7, 10: 8}      # b00:5F9B


def _pega(v, d, s):
    for i, c in enumerate(s):
        if d + i < len(v):
            v[d + i] = c


def letras(tipo, cuadro=0):
    """Las 256 letras del tipo de sitio: (dibujos, colores), 2.048 bytes cada uno. cuadro: 0 o 1, las que se mueven."""
    d, c = bytearray(2048), bytearray(2048)
    k = CONJUNTO[tipo]
    a = pal(0xA000, 0x0A)
    if k:
        a = pal(0xA000 + 2 * k, 0x0A)
        off = by(0x6145 + k - 3, 1) * 8 if k >= 3 else 0
    else:
        off = 0
    nd, nc = pal(a, 0x0A), pal(a + 2, 0x0A)
    o = des(a + 4, 0x0A)
    _pega(d, off, rachas_por_origen(o, nd))
    _pega(c, off, rachas_por_origen(o + nd, nc))
    if not k:                                # b00:602E: las que se mueven (y 40 letras mas que solo trae el primer cuadro)
        q = des(pal(0xA002, 0x0A), 0x0A)
        for w, qq in ((d, q), (c, q + 0x220)):
            for v, o2, n in ((0x460, 0, 0x40), (0x500, 0x40, 0xA0), (0x600, 0xE0, 0xA0), (0x700, 0x180, 0xA0)):
                _pega(w, v, ROM[qq + o2:qq + o2 + n])
        if cuadro:                           # b00:5E9D
            q = des(pal(0xA004, 0x0A), 0x0A)
            for w, qq in ((d, q), (c, q + 0x160)):
                for v, o2, n in ((0x460, 0, 0x40), (0x500, 0x40, 0xA0), (0x600, 0xE0, 0x80)):
                    _pega(w, v, ROM[qq + o2:qq + o2 + n])
    return bytes(d), bytes(c)


def casilla(let, t):
    """La casilla t (cuatro letras: 4t y 4t + 1 arriba, 4t + 2 y 4t + 3 abajo), 16 x 16 indices de color. b03:AD2B."""
    d, c = let
    out = []
    for fila in range(16):
        ln = []
        for col in (0, 1):
            k = 4 * t + col + 2 * (fila >> 3)
            p, q = d[8 * k + (fila & 7)], c[8 * k + (fila & 7)]
            ln += [(q >> 4) if p >> (7 - x) & 1 else (q & 15) for x in range(8)]
        out.append(ln)
    return out


if __name__ == "__main__":
    for i in range(LUGARES):
        print("%02X" % i, lugar(i), len(gente(i)))
