#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde la ROM con tools/dibuja.py y tools/vista3d.py. Uso: imagenes.py <carpeta>"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dibuja as D  # noqa: E402
import formatos as F  # noqa: E402
import vista3d as V  # noqa: E402
from PIL import Image  # noqa: E402

CLAVE = {0: "exodus", 1: "montor_east", 2: "sin_uso_ambrosia", 3: "dawn", 4: "grey", 5: "lord_british", 6: "sin_uso_castillo", 7: "yew", 8: "death_gulch",
         9: "royal_city", 0xA: "sosaria", 0xB: "devil_guard", 0xC: "ambrosia", 0xD: "moon", 0xE: "montor_west", 0xF: "fawn", 0x10: "templo_amor", 0x11: "templo_luna",
         0x12: "templo_sol", 0x13: "templo_muerte"}
OFICIOS = ["guerrero", "hermana", "mago", "ladron", "caballero", "bandolero", "poeta", "bruja", "monje", "cientifico", "explorador"]
MONSTRUOS = ["orco", "goblin", "esqueleto", "ghoul", "gigante", "golem", "titan", "carterista", "bandolero", "pincher", "bradle", "snatch", "gargola", "manes", "demonio",
             "grifo", "wyvern", "dragon", "diablo", "balron", "serpiente_marina", "man_o_war", "piratas"]
FIGURAS = {1: "adivino", 2: "guardia", 3: "armas", 4: "tendero", 5: "barco", 6: "comida", 7: "objetos", 8: "f8", 9: "f9", 10: "f10", 11: "f11", 12: "f12", 13: "f13", 14: "f14", 15: "f15",
           16: "f16", 17: "f17", 18: "f18", 19: "caballo", 20: "medico", 21: "orcos", 22: "gigantes", 23: "gargolas", 24: "blandos", 25: "serpiente", 26: "dragones", 27: "medusa", 28: "piratas", 29: "noriko"}
FONDO = (52, 52, 60)


def peq(im, ruta):
    im.resize((im.width // 2, im.height // 2), Image.BOX).save(ruta)


def sobre(filas, pal, escala=1, fondo=FONDO, margen=4):
    s = D.imagen(filas, pal)
    im = Image.new("RGB", (s.width + 2 * margen, s.height + 2 * margen), fondo)
    im.paste(s, (margen, margen), s)
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST)


def gif(cuadros, ruta, ms):
    cuadros[0].save(ruta, save_all=True, append_images=cuadros[1:], duration=ms, loop=0, disposal=1)


def plano_calabozo(n, piso):
    """El plano que ensena la gema en un calabozo (b01:7E8A): 17 x 17 letras; la primera fila y columna se repiten, porque el piso da la vuelta."""
    m = F.mapa(n)[256 * (piso - 1):256 * piso]
    let = F.letras(3)
    noms = [F.by(0x7E7C + m[(y & 15) * 16 + (x & 15)], 1) if x < 16 or y < 16 else 0xCE for y in range(17) for x in range(17)]
    return D.de_letras(let, noms, 17, D.PAL_VISTA)


COLOR = {0: (70, 60, 50), 1: (200, 140, 60), 2: (120, 90, 60), 3: (90, 200, 255), 4: (60, 110, 255), 5: (160, 120, 255), 6: (255, 60, 60), 7: (60, 220, 200), 8: (240, 240, 240), 9: (180, 180, 190),
         0x0A: (110, 220, 60), 0x0B: (255, 210, 40), 0x0C: (255, 110, 30), 0x0D: (20, 20, 24), 0x0E: (20, 20, 24)}
LETRA = {1: "P", 2: "S", 3: "U", 4: "D", 5: "X", 6: "M", 7: "F", 8: "L", 9: "V", 0x0A: "G", 0x0B: "C", 0x0C: "T"}


def esquema(n):
    """Los ocho pisos de un calabozo, con todo lo que hay en cada casilla: esquema nuestro (colores y letra de la ROM), no lo que se ve en el juego."""
    m = F.mapa(n)
    im = Image.new("RGB", (4 * 168 + 8, 2 * 184 + 8), (0, 0, 0))
    for z in range(8):
        ox, oy = 8 + z % 4 * 168, 8 + z // 4 * 184
        im.paste(D.dibujo8(F.des(0x689A, 1) + 8 * (0x39 + z)), (ox, oy + 2))
        for i in range(256):
            c = m[256 * z + i]
            q = Image.new("RGB", (10, 10), COLOR[c])
            if c in LETRA:
                t = D.dibujo8(F.des(0x689A, 1) + 8 * (0x8A + ord(LETRA[c]) - 65), (0, 0, 0), COLOR[c])
                q.paste(t, (1, 1))
            im.paste(q, (ox + i % 16 * 10, oy + 14 + i // 16 * 10))
    return im


def guia(sosaria=True):
    """El mundo, con lo que hay que saber: recuadros nuestros sobre el mapa de la ROM."""
    from PIL import ImageDraw
    im = D.mapa(0x0A if sosaria else 0x0C)
    d = ImageDraw.Draw(im)
    if sosaria:
        for i in range(8):
            x, y = F.by(0xB359 + 2 * i, 3), F.by(0xB35A + 2 * i, 3)
            im.paste(D.imagen(F.casilla(F.letras(0), 0x24), F.paleta(0), (0, 0, 0)), (16 * x, 16 * y))
            im.paste(D.lunas()[i], (16 * x + 4, 16 * y - 10))
            d.rectangle((16 * x - 2, 16 * y - 12, 16 * x + 17, 16 * y + 17), outline=(255, 255, 0))
        im.paste(D.imagen(F.casilla(F.letras(0), 0x18), F.paleta(0), (0, 0, 0)), (16 * 37, 16 * 53))
        for x, y, c in ((37, 53, (255, 0, 255)), (32, 3, (255, 60, 60)), (19, 44, (255, 60, 60))):
            d.rectangle((16 * x - 3, 16 * y - 3, 16 * x + 18, 16 * y + 18), outline=c, width=2)
    return im


def main(sal):
    os.makedirs(sal, exist_ok=True)
    r = lambda *p: os.path.join(sal, *p)          # noqa: E731
    D.portada().save(r("portada.png"))
    for i, (a, x) in enumerate(((0xA01C, 40), (0xA047, 56), (0xA06B, 64))):
        D.escribe(Image.new("RGB", (256, 212)), x, 72, a, 0x19).save(r("letrero_%d.png" % (i + 1)))
    for n, k in CLAVE.items():
        im = D.mapa(n)
        im.save(r("mapa_%s.png" % k))
        peq(im, r("mapa_%s_peq.png" % k))
    for s, k in ((True, "sosaria"), (False, "ambrosia")):
        D.plano(not s).resize((256, 256), Image.NEAREST).save(r("plano_%s.png" % k))
    im = guia()
    im.save(r("guia_sosaria.png"))
    peq(im, r("guia_sosaria_peq.png"))
    for n in range(0x14, 0x1B):
        esquema(n).save(r("calabozo_%d.png" % (n - 0x13)))
        im = Image.new("RGB", (4 * 140, 2 * 140))
        for z in range(8):
            im.paste(plano_calabozo(n, z + 1), (z % 4 * 140 + 2, z // 4 * 140 + 2))
        im.save(r("calabozo_%d_gema.png" % (n - 0x13)))
    for n in range(10):
        D.campo(n).save(r("campo_%d.png" % n))
    im = Image.new("RGB", (5 * 168, 2 * 200), (0, 0, 0))
    for n in range(10):
        im.paste(D.campo(n), (4 + n % 5 * 168, 4 + n // 5 * 200))
    im.save(r("campos.png"))
    for n, k in enumerate(OFICIOS):
        D.retrato(n).resize((144, 144), Image.NEAREST).save(r("retrato_%s.png" % k))
    P = F.paleta(0)
    # los oficios andan: dos pasos por rumbo; el juego cambia de paso cada 22 cuadros (b00:4704)
    paso = 367
    for n, k in enumerate(OFICIOS):
        q = []
        for rumbo in (5, 7, 1, 3):
            c = D.postura_oficio(rumbo)
            q += [sobre(D.oficio(n, c), P, 4), sobre(D.oficio(n, c + 1), P, 4)] * 2
        gif(q, r("anda_%s.gif" % k), paso)
    gif([sobre(D.oficio(11, F.by(0x4E55 + rm, 0) + p), P, 4) for rm in (5, 7, 1, 3) for _ in (0, 1) for p in (0, 1)], r("anda_a_caballo.gif"), paso)
    for t in range(1, 0x1E):
        q = [sobre(D.gente(t, rm, p), P, 4) for rm in D.posturas_gente(t) for _ in (0, 1) for p in (0, 1)]
        gif(q, r("figura_%02x.gif" % t), paso)
    for n, k in enumerate(MONSTRUOS):
        if n != 9:
            gif([sobre(D.enemigo(n, p), P, 4) for p in (0, 1)], r("pelea_%s.gif" % k), 500)
    im = Image.new("RGB", (3 * 72, 72), FONDO)
    for i in range(3):
        im.paste(sobre(D.enemigo(0x17, i), P, 3), (i * 72, 0))
    im.save(r("golpe_y_tiros.png"))
    gif([sobre(D.altar(0, p), D.PAL_EXODUS, 4) for p in (0, 1)], r("altar.gif"), paso)
    gif([sobre(D.altar(1, p), P, 4) for p in (0, 1)], r("ankh.gif"), paso)
    D.hoja_letras().resize((162 * 3, 112 * 3), Image.NEAREST).save(r("letra.png"))
    D.hoja_letras(True).resize((162 * 3, 32 * 3), Image.NEAREST).save(r("letra_creditos.png"))
    for t, k in ((0, "sosaria"), (1, "ambrosia")):
        gif([D.hoja_casillas(t, c).resize((273 * 3, 69 * 3), Image.NEAREST) for c in (0, 1)], r("casillas_%s.gif" % k), 500)
    for i, k in enumerate(("rey", "fuego", "fuerza", "serpiente")):
        D.vista("marca", i).resize((256, 256), Image.NEAREST).save(r("marca_%s.png" % k))
    D.vista("fuente").resize((256, 256), Image.NEAREST).save(r("fuente.png"))
    D.vista("tiempo").resize((256, 256), Image.NEAREST).save(r("rey_del_tiempo.png"))
    D.vista("salida").save(r("escena_salida.png"))
    im = Image.new("RGB", (8 * 36, 36))
    for i, q in enumerate(D.lunas()):
        im.paste(q.resize((32, 32), Image.NEAREST), (i * 36 + 2, 2))
    im.save(r("lunas.png"))
    # el paseo de entrada de cada calabozo, y una muestra de todo lo que puede verse
    muestra = [(0x17, 1, 1, 1, 3), (0x17, 1, 2, 1, 7), (0x14, 1, 1, 1, 5), (0x14, 1, 3, 1, 3), (0x18, 1, 1, 1, 5), (0x16, 1, 8, 8, 1), (0x15, 1, 1, 2, 5), (0x1A, 1, 1, 1, 3)]
    im = Image.new("RGB", (4 * 132, 2 * 132))
    for i, q in enumerate(muestra):
        im.paste(V.dibuja(*q), (i % 4 * 132 + 2, i // 4 * 132 + 2))
    im.save(r("vistas_3d.png"))


if __name__ == "__main__":
    main(sys.argv[1])
