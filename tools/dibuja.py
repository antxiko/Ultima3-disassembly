#!/usr/bin/env python3
"""Los dibujos del cartucho, montados desde la ROM con las reglas de las rutinas que los pintan (la direccion, en cada una)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from PIL import Image  # noqa: E402

PAL_VISTA = F.paleta_en(0x7A9B, 1)      # la de los calabozos, con toda la luz
PAL_EXODUS = F.paleta_en(0xBD1B, 0x1A)
NADA = 255                              # punto sin pintar


def imagen(filas, pal, fondo=None):
    """De filas de indices de color a RGB; con fondo = None, lo no pintado queda transparente."""
    c = F.rgb(pal)
    w, h = len(filas[0]), len(filas)
    if fondo is None:
        im = Image.new("RGBA", (w, h))
        im.putdata([(0, 0, 0, 0) if v == NADA else c[v] + (255,) for f in filas for v in f])
    else:
        im = Image.new("RGB", (w, h))
        im.putdata([fondo if v == NADA else c[v] for f in filas for v in f])
    return im


def lienzo(w, h, v=NADA):
    return [[v] * w for _ in range(h)]


# ---- sprites -------------------------------------------------------------------------------------------------------------
def sprite(o, colores, x, y, out):
    """Un sprite de 16 x 16 (32 bytes en el desplazamiento o de la ROM); colores, uno por linea: con el bit 6 (CC) hace OR con el de antes, y sin el,
    queda debajo."""
    for f in range(16):
        c, sumar = colores[f] & 15, colores[f] & 0x40
        b = F.ROM[o + f] << 8 | F.ROM[o + 16 + f]
        for k in range(16):
            if b >> (15 - k) & 1 and 0 <= y + f < len(out) and 0 <= x + k < len(out[0]):
                v = out[y + f][x + k]
                out[y + f][x + k] = (0 if v == NADA else v) | c if sumar else (c if v == NADA else v)


def figura(o, c1, c2):
    """Dos sprites, uno encima del otro, sumados."""
    out = lienzo(16, 16)
    sprite(o, c1, 0, 0, out)
    sprite(o + 32, c2, 0, 0, out)
    return out


def colores_gente(e):
    """b00:4872: los colores de la figura e (0 a 10, los oficios; 11 en adelante, la gente del mapa)."""
    t = F.by(0x483F + e, 0)
    return [F.by(0x4868 + t, 0)] * 16, [F.by(0x486D + t, 0)] * 16


def oficio(n, postura):
    """b00:4EF9: 576 bytes por oficio (o los caballos, el 11), 64 por postura."""
    return figura(F.des(0xA000 + 576 * n + 64 * postura, 8), *colores_gente(n))


POSTURAS = {1: 3, 3: 7, 5: 1, 7: 5}          # primera de las dos posturas por rumbo, a pie: b00:4E23 da 3 (arriba), 5 (derecha), 1 (abajo) y 7


def postura_oficio(rumbo):
    return F.by(0x4E23 + rumbo, 0)


def gente(t, rumbo=5, paso=0):
    """b00:4946 y b02:8DF6: la figura t del mapa (1 a 1Dh)."""
    b, i = (0x17, t - 0x13) if t >= 0x13 else (9, t)
    a = F.pal(0xA000 + 2 * i, b)
    juego = F.by(0x8A3E + t, 2)
    c = F.by(0x8DD6 + 8 * juego + rumbo, 2)
    if (b, i) in ((9, 5), (0x17, 9)):        # los barcos llevan sus colores: 96 bytes por postura
        o = F.des(a + 96 * c, b)             # y los dos pasos, los del primero
        return figura(o + 96 * paso, F.ROM[o + 64:o + 80], F.ROM[o + 80:o + 96])
    return figura(F.des(a + 64 * (c + paso), b), *colores_gente(t + 11))


def posturas_gente(t):
    """Los rumbos que tienen dibujo propio."""
    j = F.by(0x8A3E + t, 2)
    vistos, out = set(), []
    for r in (5, 7, 1, 3):
        c = F.by(0x8DD6 + 8 * j + r, 2)
        if c not in vistos:
            vistos.add(c)
            out.append(r)
    return out


def enemigo(n, paso=0):
    """b00:4B28 y 4BD8: el monstruo n (0 a 16h) en la pelea; los grandes, 32 x 32."""
    a = F.pal(0xA000 + 2 * n, 0x15)
    if n < 0x17 and F.by(0xB00D + 5 * n + 1, 0x18):
        o = F.des(a + 384 * paso, 0x15)
        out = lienzo(32, 32)
        for p in range(4):
            dx, dy, d = (F.by(0x4D1A + 3 * p + i, 0) for i in range(3))
            q = lienzo(16, 16)
            sprite(o + 8 * d, F.ROM[o + 256 + 32 * p:][:16], 0, 0, q)
            sprite(o + 8 * d + 32, F.ROM[o + 272 + 32 * p:][:16], 0, 0, q)
            for y in range(16):
                out[dy + y][dx:dx + 16] = q[y]
        return out
    o = F.des(a + 96 * paso, 0x15)
    return figura(o, F.ROM[o + 64:o + 80], F.ROM[o + 80:o + 96])


def altar(n, paso=0):
    """b00:4A20: un altar de Exodus (0) y el ankh (1)."""
    o = F.des(F.pal(0xA000 + 2 * (11 + n), 0x17) + 96 * paso, 0x17)
    return figura(o, F.ROM[o + 64:o + 80], F.ROM[o + 80:o + 96])


# ---- casillas y mapas ----------------------------------------------------------------------------------------------------
def clase(n):
    return {0: 2, 5: 2, 2: 1, 6: 2, 0x0A: 0, 0x0C: 1}.get(n, 5 if 0x10 <= n <= 0x13 else 3 if n >= 0x14 else 4)


def mapa(n, con_gente=True, cuadro=0):
    """El lugar n entero, a tamano real: 1024 x 1024."""
    t = clase(n)
    let, pal, m = F.letras(t, cuadro), F.paleta(t), F.mapa(n)
    T = [imagen(F.casilla(let, k), pal, (0, 0, 0)) for k in range(64)]
    im = Image.new("RGB", (1024, 1024))
    for i, c in enumerate(m):
        im.paste(T[c & 63], (i // 64 * 16, i % 64 * 16))
    if con_gente and n != 0x0A:
        for f, _, _, x, y in F.gente(n):
            s = imagen(gente(f if f else 0, 5, cuadro), pal)
            im.paste(s, (16 * x, 16 * y - 1 if y else 0), s)
    return im


def hoja_casillas(t, cuadro=0):
    """Las 64 casillas de una clase de sitio, 16 por fila."""
    let, pal = F.letras(t, cuadro), F.paleta(t)
    im = Image.new("RGB", (16 * 17 + 1, 4 * 17 + 1), (60, 60, 60))
    for k in range(64):
        im.paste(imagen(F.casilla(let, k), pal, (0, 0, 0)), (1 + k % 16 * 17, 1 + k // 16 * 17))
    return im


def letra(let, k):
    d, c = let
    return [[(c[8 * k + f] >> 4) if d[8 * k + f] >> (7 - x) & 1 else c[8 * k + f] & 15 for x in range(8)] for f in range(8)]


def de_letras(let, nombres, ancho, pal):
    """Una pantalla de letras: la lista de nombres, `ancho` por fila. El color 0 es el del borde, negro."""
    im = Image.new("RGB", (8 * ancho, 8 * (len(nombres) // ancho)))
    for i, k in enumerate(nombres):
        im.paste(imagen(letra(let, k), pal, (0, 0, 0)), (i % ancho * 8, i // ancho * 8))
    return im


def campo(n):
    """El campo de batalla n: 9 x 12 casillas, con el borde que le pone b18:A1B0."""
    let, pal = F.letras(0), F.paleta(0)
    im = Image.new("RGB", (160, 192))
    for y in range(12):
        for x in range(10):
            c = F.by(0xB92E + 108 * n + 9 * y + x - 1, 0x0C) & 63 if 1 <= x <= 9 else 0x22
            im.paste(imagen(F.casilla(let, c), pal, (0, 0, 0)), (16 * x, 16 * y))
    return im


def vista(cual, marca=0):
    """Las vistas fijas: "marca" (0 a 3), "fuente" y "tiempo", 16 x 16 letras; "salida", 16 x 12 casillas."""
    if cual == "salida":
        let, pal = F.letras(7), F.paleta(7)
        im = Image.new("RGB", (256, 192))
        for i in range(192):
            im.paste(imagen(F.casilla(let, F.by(0xA080 + i, 0x0C) & 63), pal, (0, 0, 0)), (i % 16 * 16, i // 16 * 16))
        return im
    a, t = {"marca": (0xA140, 8), "fuente": (0xA240, 9), "tiempo": (0xA724, 10)}[cual]
    v = bytearray(F.ROM[F.des(a, 0x0C):][:256])
    if cual == "marca":
        k = F.by(0x9501 + 3 * marca, 2)
        v[0xE76C - 0xE6C5], v[0xE76D - 0xE6C5], v[0xE77C - 0xE6C5], v[0xE77D - 0xE6C5] = k, k + 1, k + 2, k + 3
    return de_letras(F.letras(t), v, 16, PAL_VISTA)


# ---- imagenes de SCREEN 5 --------------------------------------------------------------------------------------------------
def de_puntos(b, w, pal):
    n = len(b) * 2 // w
    return imagen([[b[y * w // 2 + x // 2] >> (0 if x & 1 else 4) & 15 for x in range(w)] for y in range(n)], pal, (0, 0, 0))


def portada():
    b = F.rachas_por_origen(F.des(0x8000, 0x10), 0x3D50)
    return de_puntos(b[:128 * 212], 256, F.paleta(6))


def retrato(n):
    """b02:801F: el del oficio n, 48 x 48."""
    b, i = F.by(0x8007 + 2 * n, 2), F.by(0x8008 + 2 * n, 2)
    return de_puntos(F.rachas_por_destino(F.des(F.pal(0xA000 + 2 * i, b), b), 1152)[0], 48, F.paleta(8))


def plano(ambrosia):
    """b01:7F60: el plano que ensena la gema, 128 x 128."""
    b, i = (0x0D, 0) if ambrosia else (0x0C, 4)
    return de_puntos(F.rachas_por_destino(F.des(F.pal(0xA000 + 2 * i, b), b), 8192)[0], 128, F.paleta(1 if ambrosia else 0))


# ---- letras ----------------------------------------------------------------------------------------------------------------
def dibujo8(o, tinta=(255, 255, 255), fondo=(0, 0, 0)):
    im = Image.new("RGB", (8, 8), fondo)
    for f in range(8):
        for x in range(8):
            if F.ROM[o + f] >> (7 - x) & 1:
                im.putpixel((x, f), tinta)
    return im


def hoja_letras(creditos=False):
    if creditos:
        os_ = [F.des(0xAC38, 0x1B) + 8 * i for i in range(38)]
    else:
        os_ = [F.des(0x689A, 1) + 8 * i for i in range(170)]
    n = 16
    im = Image.new("RGB", (n * 10 + 2, (len(os_) + n - 1) // n * 10 + 2))
    for i, o in enumerate(os_):
        im.paste(dibujo8(o), (2 + i % n * 10, 2 + i // n * 10))
    return im


def escribe(im, x, y, a, b, creditos=False, tinta=(255, 255, 255)):
    """Un texto de la ROM con su letra (b00:5C59; la de los creditos, b1B:A121). FD baja dos filas."""
    x0 = x
    o = F.des(a, b)
    while F.ROM[o] != 0xFF:
        c = F.ROM[o]
        if c == 0xFD:
            x, y = x0, y + 16
        elif c in (0xFB, 0xFC):
            im.paste(dibujo8(F.des(0x689A, 1) + 8 * (c - 0x53), tinta), (x - 8, y - 8))
        elif c < 0xF0:
            q = F.des(0x689A, 1) + 8 * c
            if creditos and 0x38 <= c < 0x42:
                q = F.des(0xAC38, 0x1B) + 8 * (c - 0x38)
            elif creditos and 0x8A <= c < 0xA4:
                q = F.des(0xAC98, 0x1B) + 8 * (c - 0x8A)
            im.paste(dibujo8(q, tinta), (x, y))
            x += 8
        o += 1
    return im


def lunas():
    """Las ocho fases, 8 x 8."""
    return [dibujo8(F.des(0xB26C, 3) + 8 * i) for i in range(8)]
