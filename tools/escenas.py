#!/usr/bin/env python3
"""Los GIF jugados: trozos de la partida grabada (tools/partida_completa.txt) y de los paseos (tools/paseos/*.txt), que tambien son solo teclas desde
que se enciende el MSX. Cada escena: fichero, partida, cuadro en que empieza, cuadro en que acaba y cada cuantos cuadros se toma uno.

Uso: escenas.py <carpeta> [nombre ...]
"""
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402
from PIL import Image  # noqa: E402

AQUI = os.path.dirname(os.path.abspath(__file__))


def lista():
    out = []
    for ln in open(os.path.join(AQUI, "escenas.txt"), encoding="utf-8"):
        if ln.strip() and not ln.startswith("#"):
            p = ln.split()
            out.append((p[0], p[1], int(p[2]), int(p[3]), int(p[4])))
    return out


def guarda(cuadros, ruta, cada):
    """Los cuadros iguales seguidos, en uno; el tiempo, en centesimas, redondeando el acumulado (60 cuadros por segundo)."""
    q, n = [], []
    for c in cuadros:
        if q and q[-1].tobytes() == c.tobytes() and q[-1].getpalette() == c.getpalette():
            n[-1] += 1
        else:
            q.append(c)
            n.append(1)
    t, ms, antes = 0, [], 0
    for k in n:
        t += k * cada
        a = round(t * 100 / 60) * 10
        ms.append(max(20, a - antes))
        antes = a
    q[0].save(ruta, save_all=True, append_images=q[1:], duration=ms, loop=0, disposal=1, optimize=False)
    return len(q), t / 60


def foto(g):
    im = Image.frombytes("P", (256, 212), g.indices())
    im.putpalette([v for c in g.colores() for v in c] + [0] * (768 - 48))
    return im


def saca(sal, partida, escenas):
    j = J.Juego()
    g = j.g
    nom = {v: k for k, v in J.BITS.items()}
    fin = max(e[3] for e in escenas) + 1
    teclas = dict(J.lee_partida(os.path.join(AQUI, partida + ".txt")))
    cambios = sorted(c for c in teclas if 0 < c < fin)
    escenas = sorted(escenas, key=lambda e: e[2])
    abiertas, i = {}, 0
    pend = list(escenas)
    while g.cuadro < fin:
        sig = cambios[i] if i < len(cambios) else fin
        if not abiertas and (not pend or pend[0][2] > g.cuadro):
            hasta = min(sig, pend[0][2] if pend else fin)
            g.corre(hasta - g.cuadro)
        while pend and pend[0][2] <= g.cuadro:
            e = pend.pop(0)
            abiertas[e[0]] = (e, [])
        while i < len(cambios) and cambios[i] <= g.cuadro:
            g.tecla(*[nom[b] for b in nom if teclas[cambios[i]] & b])
            i += 1
        if abiertas:
            for k, (e, q) in list(abiertas.items()):
                if (g.cuadro - e[2]) % e[4] == 0:
                    q.append(foto(g))
                if g.cuadro >= e[3]:
                    n, s = guarda(q, os.path.join(sal, k + ".gif"), e[4])
                    print("%s.gif\t%d cuadros\t%.1f s" % (k, n, s), flush=True)
                    del abiertas[k]
            g.corre(1)
        elif not pend:
            break


def main(sal, solo=()):
    os.makedirs(sal, exist_ok=True)
    por = {}
    for e in lista():
        if not solo or e[0] in solo:
            por.setdefault(e[1], []).append(e)
    for p, q in por.items():
        if len(por) == 1:
            saca(sal, p, q)
        else:                           # cada partida, en su proceso: la maquina es una sola y no se apaga del todo
            subprocess.run([sys.executable, os.path.abspath(__file__), sal] + [e[0] for e in q], check=True)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
