#!/usr/bin/env python3
"""La vista de los calabozos, dibujada desde la ROM: la logica de b02:938C (que trozos se ven) transcrita, y cada trozo leido de su rutina, que es una
lista de letras y sitios (b02:99E3 a b03:A237)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dibuja as D  # noqa: E402
import formatos as F  # noqa: E402

PASO = {1: (0, -1), 3: (1, 0), 5: (0, 1), 7: (-1, 0)}


def trozo(v, a, reg_a=0):
    """Ejecuta una rutina de dibujar: solo cargas, sumas a HL, bucles y copias. v: las 256 letras de la vista (desde E6C5)."""
    r = dict(a=reg_a, b=0, c=0, d=0, e=0, h=0, l=0)
    z = False
    pila = []

    def rd(x):
        return F.by(x, 2 if x < 0xA000 else 3)
    dos = lambda x: rd(x) | rd(x + 1) << 8     # noqa: E731
    par = lambda p: r[p[0]] << 8 | r[p[1]]     # noqa: E731
    mem = {}

    def pon(p, x):
        r[p[0]], r[p[1]] = x >> 8 & 255, x & 255

    def esc(x, y):
        if 0xE6C5 <= x < 0xE7C5:
            v[x - 0xE6C5] = y
        else:
            mem[x] = y
    while True:
        o = rd(a)
        if o == 0xC9:
            return v
        if o in (0x01, 0x11, 0x21):
            pon({0x01: "bc", 0x11: "de", 0x21: "hl"}[o], dos(a + 1)); a += 3
        elif o in (0x3E, 0x1E, 0x0E, 0x06):
            r[{0x3E: "a", 0x1E: "e", 0x0E: "c", 0x06: "b"}[o]] = rd(a + 1); a += 2
        elif o == 0x32:
            esc(dos(a + 1), r["a"]); a += 3
        elif o == 0x22:
            mem[dos(a + 1)] = par("hl"); a += 3
        elif o == 0x2A:
            pon("hl", mem[dos(a + 1)]); a += 3
        elif o == 0x77:
            esc(par("hl"), r["a"]); a += 1
        elif o == 0x23:
            pon("hl", par("hl") + 1); a += 1
        elif o == 0x09:
            pon("hl", par("hl") + par("bc")); a += 1
        elif o == 0x1D:
            r["e"] = r["e"] - 1 & 255; z = not r["e"]; a += 1
        elif o == 0x3D:
            r["a"] = r["a"] - 1 & 255; z = not r["a"]; a += 1
        elif o == 0xB7:
            z = not r["a"]; a += 1
        elif o == 0x5D:
            r["e"] = r["l"]; a += 1
        elif o == 0x54:
            r["d"] = r["h"]; a += 1
        elif o == 0xEB:
            h, d = par("hl"), par("de"); pon("hl", d); pon("de", h); a += 1
        elif o in (0xE5, 0xF5):
            pila.append(par("hl") if o == 0xE5 else (r["a"], z)); a += 1
        elif o == 0xE1:
            pon("hl", pila.pop()); a += 1
        elif o == 0xF1:
            r["a"], z = pila.pop(); a += 1
        elif o in (0xC2, 0xCA, 0xC3):
            a = dos(a + 1) if o == 0xC3 or (o == 0xCA) == z else a + 3
        elif o == 0xCD:
            t = dos(a + 1)
            if t == 0x44AE:                      # copia
                for i in range(par("bc")):
                    esc(par("de") + i, rd(par("hl") + i))
            elif t == 0x44C8:                    # borra_ram
                for i in range(par("de")):
                    esc(par("hl") + i, r["c"])
            else:
                raise ValueError("llama a %04X" % t)
            a += 3
        else:
            raise ValueError("%02X en %04X" % (o, a))


def letras(mapa, x, y, rumbo):
    """Las 256 letras de la vista desde (x, y) mirando a rumbo, en un piso de 256 casillas."""
    v = [0xE2] * 256
    dx, dy = PASO[rumbo]
    sx, sy = -dy, dx                             # a la derecha

    def c(n, lado):
        return mapa[(y + n * dy + lado * sy & 15) * 16 + (x + n * dx + lado * sx & 15)]
    muro = lambda k: k < 3                       # noqa: E731  (0 muro, 1 puerta, 2 puerta disimulada)
    # los lados, del de aqui al fondo: b02:98D8 (izquierda) y 9945 (derecha)
    for lado, puerta, pared, canto, hueco in ((-1, 0x9C37, 0x9BBB, 0, 0x9C75), (1, 0x9BF9, 0x9B7D, 1, 0x9CA9)):
        if c(0, lado) == 1:
            trozo(v, puerta)
        elif muro(c(0, lado)):
            trozo(v, pared)
        elif muro(c(1, lado)):
            trozo(v, 0x9B29, canto)
        elif muro(c(1, 2 * lado)):
            trozo(v, hueco)
        elif muro(c(2, 2 * lado)):
            trozo(v, 0x9B53, canto)
    # enfrente: b02:972F
    if c(1, 0) == 1:
        trozo(v, 0x9A47)
    elif muro(c(1, 0)):
        trozo(v, 0x99FB)
    else:
        for lado, puerta, pared, hueco, fondo in ((-1, 0x9DC3, 0x9CDD, 0x9E95, 0x9EE5), (1, 0x9E2C, 0x9D50, 0x9EBD, 0x9F26)):
            if c(1, lado) == 1:
                trozo(v, puerta)
            elif muro(c(1, lado)):
                trozo(v, pared)
            elif muro(c(2, lado)):
                trozo(v, hueco)
            elif muro(c(2, 2 * lado)):
                trozo(v, fondo)
        if c(2, 0) == 1:
            trozo(v, 0x9AE4)
        elif muro(c(2, 0)):
            trozo(v, 0x9AA4)
        else:
            for lado, puerta, pared, fondo in ((-1, 0x9FCD, 0x9F67, 0xA033), (1, 0xA000, 0x9F9A, 0xA048)):
                if c(2, lado) == 1:
                    trozo(v, puerta)
                elif muro(c(2, lado)):
                    trozo(v, pared)
                elif muro(c(2, 2 * lado)):
                    trozo(v, fondo)
    # escaleras y cofres: b02:9619
    q = c(0, 0)
    if muro(q):
        trozo(v, 0xA05D)
    elif q == 0x0B:
        trozo(v, 0xA07D)
    if q in (3, 4, 5):
        if q & 1:
            trozo(v, 0xA0A2, int(muro(c(1, 0))))
        if q >= 4:
            trozo(v, 0xA122, int(muro(c(1, 0))))
        lejos = c(1, 0)
    else:
        q = c(1, 0)
        if muro(q):
            return v
        if q in (3, 4, 5):
            if q & 1:
                trozo(v, 0xA1A2, int(muro(c(2, 0))))
            if q >= 4:
                trozo(v, 0xA1DC, int(muro(c(2, 0))))
        lejos = c(2, 0)
    if lejos in (3, 4, 5):
        if lejos & 1:
            trozo(v, 0xA216)
        if lejos >= 4:
            trozo(v, 0xA227)
    return v


def dibuja(n, piso, x, y, rumbo):
    """La vista del calabozo n (14h a 1Ah), en el piso 1 a 8: 128 x 128, con toda la luz."""
    m = F.mapa(n)[256 * (piso - 1):256 * piso]
    return D.de_letras(F.letras(3), letras(m, x, y, rumbo), 16, D.PAL_VISTA)


if __name__ == "__main__":
    n, piso, x, y, r = (int(q, 0) for q in sys.argv[1:6])
    dibuja(n, piso, x, y, r).save(sys.argv[6])
