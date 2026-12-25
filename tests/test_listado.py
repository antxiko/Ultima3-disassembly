"""Lo que se afirma de Ultima - Kyoufu no Exodus, comprobado contra los bytes del cartucho y su listado. Sin numpy ni PIL."""
import hashlib
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import texto as T  # noqa: E402

SHA = "98a6a96ea769ecf7b6fd118959f3a2fa2d04c3e4c150030531d2c174534f77cb"
CON_CODIGO = (0, 1, 2, 3, 0x12, 0x18, 0x19, 0x1A, 0x1B)
_D = {}


def ins(b):
    """{direccion: instruccion} del listado del banco b."""
    if b not in _D:
        out = {}
        with open(os.path.join(RAIZ, "src", "ultima3_b%02X.asm" % b), encoding="utf-8") as f:
            for ln in f:
                g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", ln)
                if g and not g.group(1).startswith("def"):
                    out[int(g.group(2), 16)] = re.sub(r"\s+", " ", g.group(1)).strip()
        _D[b] = out
    return _D[b]


def bs(a, b, n):
    return list(F.ROM[F.des(a, b):F.des(a, b) + n])


def ps(a, b, n):
    return [F.pal(a + 2 * i, b) for i in range(n)]


class Cartucho(unittest.TestCase):
    def test_la_rom_y_la_reensamblada(self):
        self.assertEqual(hashlib.sha256(F.ROM).hexdigest(), SHA)
        with open(os.path.join(RAIZ, "work", "reensamblada.rom"), "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), SHA)

    def test_cabecera(self):
        self.assertEqual(F.ROM[:4], b"AB\x10\x40")

    def test_ni_un_byte_sin_explicar(self):
        r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "presupuesto.py")], capture_output=True, text=True)
        self.assertIn("TOTAL sin explicar: 0 bytes", r.stdout)

    def test_comentarios_y_nombres(self):
        n = c = 0
        for b in CON_CODIGO:
            r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", "ultima3_b%02X.asm" % b)], capture_output=True, text=True).stdout
            g = re.search(r"en total: (\d+) instrucciones, (\d+) comentarios", r)
            n, c = n + int(g[1]), c + int(g[2])
            for a, t in ins(b).items():
                self.assertNotRegex(t, r"^call (?:L_|sub_)", "b%02X:%04X" % (b, a))
        self.assertEqual(n, 26392)
        self.assertGreater(c / n, 0.47)

    def test_el_relleno(self):
        self.assertEqual(set(F.ROM[0x38000:]), {0xFF})
        self.assertEqual(set(F.ROM[0x2C000:0x2E000]), {0})

    def test_solo_el_psg(self):
        """Ningun puerto que no sea del VDP: el sonido va por la BIOS, y no hay rastro de MSX-MUSIC ni de SCC."""
        for b in CON_CODIGO:
            for a, t in ins(b).items():
                g = re.match(r"(?:out|in) .*\(0([0-9a-f]{2})h\)", t)
                if g:
                    self.assertIn(g[1], ("98", "99", "9a"), "b%02X:%04X" % (b, a))
        self.assertNotIn(b"OPLL", F.ROM)

    def test_firma_y_compilador(self):
        self.assertEqual(F.ROM[F.des(0x63B8, 1):][:50], b"Ultima Msx2 version by Miki & Fujiwara Production\0")
        self.assertEqual(F.ROM[F.des(0x66ED, 1):][:18], b"MSX-C ver 1.1 CRUN")

    def test_ningun_nombre_de_otro_juego(self):
        otros = re.compile("|".join(["dragon ?buster", "zanac", "ishtar", "stadium", "butamaru", "gulkave", "namcot", "project ?a"]), re.I)
        for car in ("tools", "src", "tests"):
            for f in sorted(os.listdir(os.path.join(RAIZ, car))):
                if f.endswith((".py", ".c", ".sh", ".mano", ".notes", ".asm", ".entries", ".tsv", ".txt")) and f not in ("test_listado.py", "test_web.py"):
                    with open(os.path.join(RAIZ, car, f), encoding="utf-8") as h:
                        self.assertIsNone(otros.search(h.read()), f)


class Restos(unittest.TestCase):
    def test_famicom(self):
        """Codigo de 6502 con el mapper MMC1 (bit a bit en 9FFFh) y los tres vectores, detras de los textos y de los calabozos."""
        self.assertEqual(bytes(bs(0xBFA0, 0x0F, 12)), bytes.fromhex("a9008d0020a202ad022010fb"))
        r = F.ROM[F.des(0xBFA0, 0x0F):F.des(0xBFD0, 0x0F)]
        self.assertEqual(r.count(b"\x8D\xFF\x9F"), 6)
        self.assertIn(b"\x4C\x00\xC0", r)
        self.assertEqual(bs(0xBFFA, 0x0F, 6), [0xF0, 0xFF, 0xA0, 0xFF, 0xF0, 0xFF])
        self.assertEqual(F.ROM.count(b"\x8D\xFF\x9F\x4A\x8D\xFF\x9F\x4A\x8D\xFF\x9F"), 2)

    def test_lo_que_no_llama_nadie(self):
        """Ni una llamada, ni la direccion en ninguna parte de la ROM."""
        for b, a in ((0x1A, 0xBD18), (0x19, 0xB6ED), (0x19, 0xB70E)):
            self.assertNotIn(bytes([a & 255, a >> 8]), F.ROM, "%04X" % a)

    def test_atravesar_paredes(self):
        """E26B: solo se escribe un cero (b03:A474) y solo se lee en b03:A5C3."""
        q = [(b, a, t) for b in CON_CODIGO for a, t in ins(b).items() if "0e26bh" in t]
        self.assertEqual(q, [(3, 0xA474, "ld (0e26bh),a"), (3, 0xA5C3, "ld a,(0e26bh)")])

    def test_dos_mapas_sin_entrada(self):
        """Los lugares 2 y 6 no estan en ninguna tabla de entradas, y no tienen gente."""
        lleva = bs(0xA41B, 0x1B, 24)[1::2] + bs(0xA454, 0x1B, 8)[1::2]
        self.assertEqual(sorted(lleva), [0, 1, 3, 4, 5, 7, 8, 9, 0xB, 0xD, 0xE, 0xF, 0x10, 0x11, 0x12, 0x13])
        self.assertEqual([F.pal(0xA014 + 2 * n, 0x0A) for n in (2, 6)], [0, 0])
        self.assertEqual(sum(a != b for a, b in zip(F.mapa(2), F.mapa(0x0C))), 119)


class Textos(unittest.TestCase):
    def test_las_traducciones(self):
        """El original de cada traduccion es el de la ROM, y no falta ninguno de los mensajes."""
        with open(os.path.join(RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
            filas = [ln.rstrip("\n").split("\t") for ln in f][1:]
        self.assertEqual(len(filas), 669)
        dirs = set()
        for d, o, es, en in filas:
            b, a = (int(x, 16) for x in d.split(":"))
            self.assertEqual(T.lee(a, b)[0], o)
            self.assertTrue(es and en)
            dirs.add(a)
        for t in (0, 1):
            for n in range(256):
                self.assertIn(T.mensaje(n, t)[0], dirs)

    def test_ningun_ano(self):
        """Ni 1987 ni 1988 ni 1989, en la letra propia ni en ASCII."""
        for y in ("1987", "1988", "1989", "1986", "1985"):
            self.assertNotIn(y.encode(), F.ROM)
            self.assertNotIn(bytes(0x38 + int(c) for c in y), F.ROM)

    def test_creditos(self):
        t = F.ROM[F.des(0xA77D, 0x1B):F.des(0xAC38, 0x1B)]
        g = lambda s: bytes(0 if c == " " else 0x86 if c == "." else 0x8A + ord(c) - 65 for c in s)      # noqa: E731
        for s in ("HIROYUKI FUJIWARA", "SATORU MIKI", "TSUGUTOSHI GOTO", "YASUSHI AKIMOTO", "RICHARD A.GARRIOTT", "NEWTOPIA PLANNING", "SEE YOU NEXT GAME"):
            self.assertIn(g(s), t)


class Reglas(unittest.TestCase):
    def test_personaje_nuevo(self):
        i = ins(0x19)
        self.assertEqual([i[a] for a in (0xB359, 0xB362, 0xB36B, 0xB374, 0xB37D)],
                         ["ld (hl),064h", "ld (hl),096h", "ld (hl),096h", "ld (hl),064h", "ld (hl),001h"])

    def test_oficios(self):
        """Arma y armadura mayores, de que sale la magia, y habilidad de ladron."""
        t = [bs(0x7028 + 6 * k, 1, 6)[2:] for k in range(11)]
        self.assertEqual(t, [[15, 7, 0, 0], [2, 3, 1, 0], [1, 1, 2, 0], [6, 2, 0, 128], [15, 4, 3, 0], [15, 2, 0, 64], [15, 1, 4, 0], [2, 2, 3, 64], [2, 1, 5, 0], [1, 1, 4, 0], [10, 7, 6, 64]])
        self.assertEqual(bs(0xB4D4, 0x18, 11), [0, 1, 2, 0, 1, 0, 2, 1, 3, 2, 3])

    def test_razas(self):
        self.assertEqual([bs(0x712E + 5 * k, 1, 4) for k in range(5)], [[75, 75, 75, 75], [75, 99, 75, 50], [99, 75, 50, 75], [75, 50, 75, 99], [25, 99, 99, 75]])

    def test_monstruos(self):
        """Vida, grande, rayos, que hace y experiencia: orco, dragon y el suelo de los altares."""
        t = lambda n: bs(0xB00D + 5 * n, 0x18, 5)                                  # noqa: E731
        self.assertEqual(t(0), [48, 0, 0, 0, 3])
        self.assertEqual(t(0x11), [224, 1, 1, 3, 15])
        self.assertEqual(t(0x23), [48, 0, 0, 0, 3])
        self.assertEqual(T.lee(F.pal(0xBD00 + 2 * 0x23, 0x0F), 0x0F)[0], "フロア")

    def test_dano_por_sitio(self):
        self.assertEqual(bs(0xA665, 0x18, 5), [0, 30, 30, 10, 20])

    def test_cuanto_dura_todo(self):
        self.assertEqual(bs(0x85A8, 2, 8), [0, 3, 0, 1, 3, 15, 10, 40])

    def test_precios(self):
        self.assertEqual(ps(0xA3D3, 0x1A, 7), [5, 30, 60, 125, 350, 200, 250])
        self.assertEqual(ps(0xA3E1, 0x1A, 6), [75, 195, 575, 2500, 6130, 8250])
        self.assertEqual(ps(0xA3F3, 0x1A, 7), [400, 1050, 800, 1200, 2700, 6550, 4550])
        self.assertEqual(ps(0xA401, 0x1A, 5), [30, 50, 75, 90, 100])
        self.assertEqual(ps(0xA965, 0x1A, 5), [100, 300, 500, 700, 900])

    def test_el_orden_de_los_altares(self):
        self.assertEqual(bs(0xBAE7, 0x1A, 4), [2, 1, 3, 0])

    def test_las_puertas_de_la_luna(self):
        self.assertEqual([tuple(bs(0xB359 + 2 * i, 3, 2)) for i in range(8)], [(8, 8), (57, 46), (15, 27), (36, 58), (15, 29), (12, 55), (31, 31), (58, 31)])

    def test_donde_esta_todo(self):
        self.assertEqual({x: n for x, n in zip(bs(0xA41B, 0x1B, 24)[::2], bs(0xA41B, 0x1B, 24)[1::2])},
                         {0x2D: 5, 0x0A: 0, 0x1E: 15, 6: 13, 0x22: 7, 0x2E: 9, 0x12: 11, 0x38: 8, 7: 4, 0x2F: 14, 0x31: 1, 0x25: 3})
        self.assertEqual(bs(0xA47D, 0x1B, 7), [34, 28, 6, 7, 57, 44, 30])

    def test_las_marcas(self):
        """La de la serpiente solo esta en un calabozo; las otras, en varios."""
        nom, donde = ("rey", "fuego", "fuerza", "serpiente"), {}
        for d in range(7):
            k, m, a = 0, F.mapa(0x14 + d), F.pal(0xA295 + 2 * d, 3)
            for i, c in enumerate(m):
                if c == 6:
                    donde.setdefault(nom[F.by(a + k, 3)], []).append((d + 1, (i >> 8) + 1, i & 15, i >> 4 & 15))
                    k += 1
        self.assertEqual(donde["serpiente"], [(6, 8, 6, 15)])
        self.assertEqual(donde["fuerza"], [(1, 8, 4, 10), (5, 8, 8, 9)])
        self.assertIn((3, 1, 15, 11), donde["rey"])
        self.assertIn((7, 2, 7, 7), donde["fuego"])
        self.assertEqual(sum(len(v) for v in donde.values()), 17)

    def test_huida(self):
        """El camino firme: de los altares a la puerta."""
        n = 0
        while F.by(0xBD48 + 2 * n, 0x1A) != 0xFF:
            n += 1
        self.assertEqual((n, tuple(bs(0xBD48, 0x1A, 2)), tuple(bs(0xBD48 + 2 * n - 2, 0x1A, 2))), (116, (30, 12), (31, 63)))
        self.assertEqual((ins(3)[0xB5B3], ins(3)[0xB5C3]), ("cp 03ch", "cp 03ch"))


class Partida(unittest.TestCase):
    def test_solo_teclas(self):
        """La partida grabada no lleva mas que cuadros y teclas."""
        with open(os.path.join(RAIZ, "tools", "partida_completa.txt"), encoding="utf-8") as f:
            q = [x for ln in f if not ln.startswith("#") for x in ln.split()]
        self.assertGreater(len(q), 5000)
        for x in q:
            self.assertRegex(x, r"^\d+([UDLRSG]+|-)$")


if __name__ == "__main__":
    unittest.main()
