#!/usr/bin/env python3
"""El cartucho ejecutado: tools/maquina.c compilado y manejado con ctypes. Sirve para cotejar lo que se dibuja desde la ROM y para
jugar con las teclas.

Uso (como modulo):  g = Maquina(); g.hasta(0xA498); g.foto().save("x.png")
Las paradas de 0x6000 en adelante llevan el banco delante: 0x3A498 es b03:A498 (hasta() pone el de casa si no se dice).
"""
import ctypes as ct
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FUENTE = os.path.join(AQUI, "maquina.c")
DLL = os.path.join(RAIZ, "work", "maquina_%x.dll" % int(os.path.getmtime(FUENTE)))      # una por version: Windows no deja pisar la que se usa
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
# (fila, bit) de la matriz del teclado
TECLAS = {"espacio": (8, 0), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "derecha": (8, 7), "GRAPH": (6, 2), "CAPS": (6, 3), "F1": (6, 5),
          "F2": (6, 6), "F3": (6, 7), "ESC": (7, 2), "M": (4, 2)}
TECLAS.update({k: (3 if k < "K" else 4 if k < "S" else 5, (ord(k) - ord("A") + 6) % 8) for k in "CDEFGHIJKLNOPQRSTUVWXYZ"})


def rom_bios():
    """Los 32 KB de la BIOS de un MSX2 (variable MSX2_BIOS, o la del HB-F900 de la carpeta de openMSX). Sin ella no se ejecuta nada."""
    sitio = os.path.join("openMSX", "share", "systemroms", "hb-f900_basic-bios2.rom")
    donde, d = [os.environ.get("MSX2_BIOS"), os.path.join(os.path.expanduser("~"), "Documents", sitio)], RAIZ
    while d != os.path.dirname(d):                      # y en las carpetas de encima: con el make de MSYS no hay carpeta personal
        d = os.path.dirname(d)
        donde.append(os.path.join(d, sitio))
    for r in donde:
        if r and os.path.exists(r):
            with open(r, "rb") as f:
                return f.read(32768)
    raise RuntimeError("hace falta la ROM de la BIOS de un MSX2 (variable MSX2_BIOS)")


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


class Maquina:
    def __init__(self):
        if not os.path.exists(DLL):
            subprocess.check_call([GCC, "-O2", "-shared", "-static", "-o", DLL, FUENTE], env=dict(os.environ, TMP=os.path.dirname(DLL), TEMP=os.path.dirname(DLL), TMPDIR=os.path.dirname(DLL), PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)              # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)        # noqa: E731
        self.mem = v("ram", ct.c_uint8 * 65536)
        self.vram = v("vram", ct.c_uint8 * 131072)
        self.vr = v("vr", ct.c_uint8 * 64)
        self.pal = v("pal", (ct.c_uint8 * 3) * 16)
        self.teclas = v("teclas", ct.c_uint8 * 16)
        self.banco = v("banco", ct.c_int * 4)
        self.lineas = v("lin_r", (ct.c_uint8 * 8) * 212)
        self.z = v("z", Z)
        self.stick, self.boton = v("stick", ct.c_int * 3), v("boton", ct.c_int * 5)
        self.sram = v("sram", ct.c_uint8 * 8192)
        self.cobertura, self.pisado, self.temblor = v("cobertura", ct.c_int), v("pisado", ct.c_uint8 * 32768), v("temblor", ct.c_int)
        self._demas = v("de_mas", ct.c_int)
        self._paradas, self._np = v("paradas", ct.c_int * 64), v("n_paradas", ct.c_int)
        self._parado, self._mal = v("parado", ct.c_int), v("desconocida", ct.c_int)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        ct.memmove(v("rom", ct.c_uint8 * 262144), F.ROM, 262144)
        ct.memmove(v("bios_rom", ct.c_uint8 * 32768), rom_bios(), 32768)
        d.prepara()
        self._tam = d.tam_copia()

    @property
    def cuadro(self):
        return self._cuadro.value

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def hasta_o(self, dirs, tope):
        """Como hasta(), pero devuelve 0 si no llega en `tope` cuadros."""
        for i, a in enumerate(dirs):
            self._paradas[i] = a
        self._np.value = len(dirs)
        self.d.corre(tope)
        self._np.value = 0
        self._mira()
        return max(self._parado.value, 0)

    def _mira(self):
        if self._mal.value >= 0:
            raise RuntimeError("no se lo que es: %X (pc %04X, banco %X, cuadro %d)" % (self._mal.value, self.z.pc, self.banco[3], self.cuadro))

    def corre(self, n=1):
        """n cuadros del MSX."""
        self._np.value = 0
        k = self.d.corre(n)
        self._mira()
        return k

    def hasta(self, *dirs, tope=6000):
        """Corre hasta que el programa pase por una de esas direcciones; devuelve cual."""
        for i, a in enumerate(dirs):
            self._paradas[i] = a if a > 0xFFFF else a | 0x30000 if 0xA000 <= a < 0xC000 else a | 0x20000 if 0x8000 <= a < 0xA000 else a | 0x10000 if 0x6000 <= a < 0x8000 else a
        self._np.value = len(dirs)
        self.d.corre(tope)
        self._np.value = 0
        self._mira()
        if self._parado.value <= 0:
            raise RuntimeError("no llega a %s en %d cuadros (pc %04X)" % ([hex(x) for x in dirs], tope, self.z.pc))
        return self._parado.value

    def tecla(self, *que):
        """Esas teclas apretadas, y ninguna mas."""
        for i in range(16):
            self.teclas[i] = 0xFF
        for q in que:
            f, b = TECLAS[q]
            self.teclas[f] &= ~(1 << b) & 0xFF

    def pulsa(self, *que, cuadros=4):
        """Aprieta y suelta."""
        self.tecla(*que)
        self.corre(cuadros)
        self.tecla()
        self.corre(cuadros)

    def guarda(self):
        b = ct.create_string_buffer(self._tam)
        self.d.guarda(b)
        return b

    def carga(self, b):
        self.d.carga(b)

    def colores(self):
        return [tuple(round(c * 255 / 7) for c in p) for p in self.pal]

    def indices(self, sprites=True):
        b = (ct.c_uint8 * (256 * 212))()
        self.d.pantalla(b, int(sprites))
        return bytes(b)

    def foto(self, sprites=True):
        from PIL import Image
        im = Image.frombytes("P", (256, 212), self.indices(sprites))
        im.putpalette([v for c in self.colores() for v in c])
        return im.convert("RGB")

    def sonidos(self):
        """[(ciclo, chip, registro, valor)] desde la ultima vez."""
        n = self._ns.value
        out = [(self._sont[i], self._son[i] >> 16, self._son[i] >> 8 & 255, self._son[i] & 255) for i in range(n)]
        self._ns.value = 0
        return out
