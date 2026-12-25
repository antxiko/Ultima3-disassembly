#!/usr/bin/env python3
"""Coteja lo que se dibuja desde la ROM (tools/formatos.py y tools/dibuja.py) con lo que el cartucho deja en la memoria y en la VRAM.

Para no recorrer el mundo entero, aqui SI se escribe en la memoria del emulador (el lugar en que se esta) y se salta a la rutina del juego que lo
prepara: es solo para cotejar; las partidas de tools/partida*.txt no tocan nada."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import dibuja as D  # noqa: E402
import jugador as J  # noqa: E402
import vista3d as V  # noqa: E402

CLASE = {0: 2, 5: 2, 0x0A: 0, 0x0C: 1}


def clase(n):
    return CLASE.get(n, 5 if 0x10 <= n <= 0x13 else 3 if n >= 0x14 else 4)


def en_partida():
    """La partida grabada, hasta que se anda por el mundo."""
    j = J.Juego()
    J.repite(j, tope=J.PRIMER_PASO)
    return j


def lleva(j, n, x=None, y=None):
    """Pone al grupo en el lugar n (escribe en la memoria) y deja que el juego lo prepare."""
    m = j.g.mem
    e = F.lugar(n)["entrada"]
    m[0xE113], m[0xE114] = n, clase(n)
    m[0xE10D], m[0xE10E] = (x, y) if x is not None else ((45, 19) if n == 0x0A else (32, 50) if n == 0x0C else e)
    m[0xE26D] = 1
    j.g.z.pc = 0xA368
    j.g.z.sp = 0xF37C
    return j.espera()


def mapas(j):
    """{lugar: casillas distintas} entre el mapa de la ROM y el que el juego deja en D100 (o en C100, los calabozos)."""
    out = {}
    for n in range(F.LUGARES):
        lleva(j, n)
        if n >= 0x14:
            a, b = F.mapa(n), bytes(j.g.mem[0xC100:0xC900])
        else:
            a, b = F.mapa(n), bytes(j.g.mem[0xD100:0xE100])
        out[n] = sum(p != q for p, q in zip(a, b))
    return out


def llama(j, donde, **r):
    """Llama a una rutina del cartucho con esos registros, y vuelve cuando acaba (vuelve al `ret` suelto de 4183)."""
    g = j.g
    g.z.sp = 0xF360
    g.mem[0xF360], g.mem[0xF361] = 0x83, 0x41
    for k, v in r.items():
        setattr(g.z, k, v)
    g.z.pc = donde
    if not g.hasta_o([0x4183], 600):
        raise RuntimeError("no vuelve de %04X" % donde)


def distinto(a, b):
    return sum(p != q for p, q in zip(a, b))


def letras(j):
    """{clase de sitio: puntos distintos} de las 64 casillas (las 256 letras) de cada clase de mapa, en la VRAM."""
    out = {}
    for n in (0x0A, 0x0C, 5, 9, 0x10):
        lleva(j, n)
        t = clase(n)
        j.g.corre(3)
        d, c = F.letras(t, j.g.mem[0xE2BF])
        v = j.g.vram
        mal = 0
        for tercio in range(3):
            o = 0x800 * tercio
            mal += sum(distinto(D.letra((d, c), k), D.letra((v[o:o + 2048], v[0x2000 + o:0x2000 + o + 2048]), k)) for k in range(0x100) if k // 4 in usadas(n))
        out[n] = mal
    return out


def usadas(n):
    return {c & 63 for c in F.mapa(n)}


def paletas(j):
    """Las nueve paletas, contra E276."""
    mal = 0
    for t in (0, 1, 2, 4, 5, 6, 7, 8):
        llama(j, 0x7A3C, a=t)
        m = j.g.mem
        q = [(m[0xE276 + 2 * i] >> 4 & 7, m[0xE277 + 2 * i] & 7, m[0xE276 + 2 * i] & 7) for i in range(16)]
        mal += distinto(q, F.paleta(t))
    return mal


def de_vram(v, dib, col):
    """Una figura de 16 x 16 tal como queda en la VRAM: dos sprites en dib, sus colores en col."""
    out = D.lienzo(16, 16)
    for s in (0, 1):
        for f in range(16):
            c = v[col + 16 * s + f]
            b = v[dib + 32 * s + f] << 8 | v[dib + 32 * s + 16 + f]
            for k in range(16):
                if b >> (15 - k) & 1:
                    p = out[f][k]
                    out[f][k] = (0 if p == D.NADA else p) | c & 15 if c & 0x40 else (c & 15 if p == D.NADA else p)
    return out


def figuras(j):
    """Puntos distintos: los once oficios y los caballos, la gente y los monstruos del mapa, y los de la pelea."""
    v, r = j.g.vram, dict(oficios=0, gente=0, enemigos=0, altares=0, vistos=0)
    junta = lambda f: [q for ln in f for q in ln]                             # noqa: E731
    lleva(j, 9)
    for n in range(12):
        for c in range(8):
            llama(j, 0x4EF9, a=0, e=n, c=c)
            llama(j, 0x4872, a=0, e=n, c=0)
            r["oficios"] += distinto(junta(D.oficio(n, c)), junta(de_vram(v, 0x7800, 0x9C00)))
            r["vistos"] += 1
            if n < 11 or c < 7:
                r["oficios"] += distinto(junta(D.oficio(n, c + 1)), junta(de_vram(v, 0x7000, 0x9C00)))
    for t in range(1, 0x1E):
        for rumbo in D.posturas_gente(t):
            c = F.by(0x8DD6 + 8 * F.by(0x8A3E + t, 2) + rumbo, 2)
            llama(j, 0x4938, a=0, e=t)
            llama(j, 0x4946, a=0, e=t, c=c)
            for paso, base in ((0, 0x7900), (1, 0x7100)):
                r["gente"] += distinto(junta(D.gente(t, rumbo, paso)), junta(de_vram(v, base, 0x9C80)))
                r["vistos"] += 1
    for n in range(0x18):
        if n == 9:
            continue
        grande = F.by(0xB00D + 5 * n + 1, 0x18) if n < 0x17 else 0
        for c in (0, 1):
            llama(j, 0x4BD8 if grande else 0x4B28, a=0, e=n, c=c)
            if not grande and n != 0x17 or not c:
                pass
            q = D.enemigo(n, c)
            if grande:
                w = D.lienzo(32, 32)
                for p in range(4):
                    dx, dy, d = (F.by(0x4D1A + 3 * p + i, 0) for i in range(3))
                    s = de_vram(v, 0x7900 + 8 * d, 0x9C80 + 32 * p)
                    for y in range(16):
                        w[dy + y][dx:dx + 16] = s[y]
            else:
                w = de_vram(v, 0x7900, 0x9C80)
            r["enemigos"] += distinto(junta(q), junta(w))
            r["vistos"] += 1
    return r


def vistas(j, cada=1):
    """Letras distintas de la vista de los calabozos, desde cada casilla libre y hacia los cuatro lados."""
    mal = vistas_ = 0
    for n in range(0x14, 0x1B):
        lleva(j, n)
        m = F.mapa(n)
        k = 0
        for z in range(8):
            piso = m[256 * z:256 * z + 256]
            for i in range(256):
                if piso[i] in (0, 1, 2, 6, 7) or (n == 0x1A and z == 7 and i == 0x11):
                    continue
                for r in (1, 3, 5, 7):
                    k += 1
                    if k % cada:
                        continue
                    q = j.g.mem
                    q[0xE7E3], q[0xE7E5], q[0xE7E6], q[0xE7E7] = z, i & 15, i >> 4, r
                    llama(j, 0x92B0, a=r)
                    llama(j, 0x938C, a=i & 15, e=i >> 4, c=0)
                    mal += distinto(V.letras(piso, i & 15, i >> 4, r), bytes(q[0xE6C5:0xE7C5]))
                    vistas_ += 1
    return mal, vistas_


def campos(j):
    """Los diez campos de batalla (E6C5) y las vistas fijas."""
    lleva(j, 0x0A)
    mal = 0
    for n in range(10):
        llama(j, 0x5E74, a=n)
        mal += distinto(F.ROM[F.des(0xB92E + 108 * n, 0x0C):][:108], bytes(j.g.mem[0xE6C5:0xE6C5 + 108]))
    return mal


def pantalla5(tope=700):
    """La portada (pagina 2), los once retratos (pagina 3) y los dos planos (pagina 1, desde la linea 128), octeto a octeto contra la VRAM, con la portada puesta. Enciende otra vez la maquina (solo hay una): va lo ultimo."""
    j = J.Juego()
    j.g.corre(tope)
    v = bytes(j.g.vram)

    def trozo(pag, x, y, w, h):
        return b"".join(v[0x8000 * pag + 128 * (y + k) + x // 2:][:w // 2] for k in range(h))

    out = {"portada": distinto(F.rachas_por_origen(F.des(0x8000, 0x10), 0x3D50)[:128 * 212], trozo(2, 0, 0, 256, 212))}
    out["retratos"] = 0
    for n in range(11):
        b, i = F.by(0x8007 + 2 * n, 2), F.by(0x8008 + 2 * n, 2)
        out["retratos"] += distinto(F.rachas_por_destino(F.des(F.pal(0xA000 + 2 * i, b), b), 1152)[0], trozo(3, 48 * (n % 5), 48 * (n // 5), 48, 48))
    for k, (b, i) in enumerate(((0x0C, 4), (0x0D, 0))):
        out["plano %d" % k] = distinto(F.rachas_por_destino(F.des(F.pal(0xA000 + 2 * i, b), b), 8192)[0], trozo(1, 128 * k, 128, 128, 128))
    return out


if __name__ == "__main__":
    j = en_partida()
    print("mapas:", mapas(j))
    print("letras:", letras(j))
    print("paletas:", paletas(j))
    print("campos:", campos(j))
    print("figuras:", figuras(j))
    print("vistas:", vistas(j, 7))
    print("pantallas:", pantalla5())
