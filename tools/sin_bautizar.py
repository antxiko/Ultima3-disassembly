#!/usr/bin/env python3
"""Las rutinas a las que se llama (call, tablas, direcciones metidas en la pila) y todavia no tienen nombre.

Uso:  sin_bautizar.py [bb]"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402
import cartucho as C  # noqa: E402


def llamadas():
    """{(modulo, destino): veces}"""
    d, ts, extra, _ = B.todo()
    out = {}
    for m in C.ORDEN:
        t = ts[m]
        for a in t.entries:
            out.setdefault((m, a), 0)
        for a in sorted(t.starts):
            if t.byte(a) in (0xCD, 0xC4, 0xCC, 0xD4, 0xDC, 0xE4, 0xEC, 0xF4, 0xFC):
                w = t.word(a + 1)
                dm = m if w & 0xE000 == C.MODULOS[m][2] else B.dueno(w, B.banco_de(m, t, a, w)[0])
                if dm:
                    out[(dm, w)] = out.get((dm, w), 0) + 1
    return out


def con_nombre():
    s = set()
    for b in C.BANCOS:
        p = os.path.join(RAIZ, "src", "b%02X.mano" % b)
        if os.path.exists(p):
            for ln in open(p, encoding="utf-8"):
                q = ln.split()
                if q and q[0] == "L":
                    s.add(("b%02X" % b, int(q[1], 0)))
    return s


if __name__ == "__main__":
    ll, nom = llamadas(), con_nombre()
    faltan = sorted((m, a, n) for (m, a), n in ll.items() if (m, a) not in nom)
    for m, a, n in faltan:
        if len(sys.argv) < 2 or m[1:] == sys.argv[1]:
            print("%s:%04X  %d" % (m, a, n))
    print("sin nombre: %d de %d" % (len(faltan), len(ll)))
