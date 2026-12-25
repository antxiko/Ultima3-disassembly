#!/usr/bin/env python3
"""Las trece musicas y los veinte sonidos, ejecutando el motor del cartucho: b12:609F es lo que hace en cada interrupcion, 0xC000 la musica
que se pide y 0xC001 el sonido. Lo que escribe al PSG (el unico chip que usa) va a tools/psg_sintesis.py.

Uso: sonidos.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import psg_sintesis as P  # noqa: E402
from maquina import Maquina  # noqa: E402

SITIO = 0xD000
MUSICAS = {1: "portada y calabozos", 2: "creditos", 3: "Sosaria", 4: "Ambrosia, los templos y a caballo", 5: "pelea", 6: "en barco", 7: "pueblos",
           8: "castillo de Lord British, y Noriko Hidaka", 9: "elegir partida y personajes, y subir de nivel", 10: "castillo de Exodus", 11: "el cuerno de plata", 12: "los altares de Exodus",
           13: "silencio: se pide para callar"}
EFECTOS = {1: "choca", 2: "pisa el monte bajo", 3: "se quema", 4: "abre una puerta, o para el tiempo", 5: "un paso en el calabozo, el veneno y el hambre", 6: "hechizo",
           7: "hechizo fuerte", 8: "rayo de un enemigo", 9: "tiro o golpe al aire", 10: "golpe que da", 11: "falla", 12: "no lo pide nadie", 13: "abre un cofre", 14: "puerta de la luna",
           15: "reza", 16: "no lo pide nadie", 17: "pone una tablilla", 18: "caen los altares", 19: "terremoto", 20: "sube de nivel, o un atributo"}


def corre(musica=0, sonido=0, tope=60 * 600):
    """Un cuadro por elemento: [(registro, valor)]. Una musica, hasta que da la vuelta o se acaba; devuelve tambien si se repite."""
    g = Maquina()
    g.tecla()
    g.hasta(0xA335)
    cod = [0xF3, 0x3E, 0x12, 0x32, 0x00, 0x68, 0xCD, 0x9D, 0x61]                # di / banco 12 en 6000 / call 619D
    cod += [0x3E, musica or sonido, 0x32, 0x00 if musica else 0x01, 0xC0]      # ld a,n / ld (C000 o C001),a
    bucle = SITIO + len(cod)
    cod += [0x00, 0xCD, 0x9F, 0x60, 0x18, 0xFA]                                 # nop / call 609F / jr
    for i, b in enumerate(cod):
        g.mem[SITIO + i] = b
    g.z.pc, g.z.sp, g.z.iff = SITIO, 0xDF00, 0
    g.vr[1] &= 0xDF                         # sin interrupcion de cuadro: los cuadros los da este bucle
    g.hasta(bucle)
    g.sonidos()
    out = []
    for k in range(tope):
        g.hasta(bucle)
        out.append([(r, v) for _, _, r, v in g.sonidos()])
        if k and not (g.mem[0xC00A] if musica else g.mem[0xC004]):
            return out, bool(g.mem[0xC000])
    raise RuntimeError("no acaba")


def saca(ruta, **k):
    c, repite = corre(**k)
    if ruta:
        P.a_mp3(P.sintetiza(c + [[(8, 0), (9, 0), (10, 0)]] * 20), ruta)
    return len(c) / 60, repite


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for n, t in MUSICAS.items():
        s, r = saca(os.path.join(sys.argv[1], "musica_%02d.mp3" % n) if n != 13 else None, musica=n)
        print("musica_%02d.mp3\t%.2f\t%s\t%s" % (n, s, "se repite" if r else "una vez", t), flush=True)
    for n, t in EFECTOS.items():
        s, r = saca(os.path.join(sys.argv[1], "sonido_%02d.mp3" % n), sonido=n)
        print("sonido_%02d.mp3\t%.2f\t\t%s" % (n, s, t), flush=True)
