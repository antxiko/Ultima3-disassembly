"""Las pruebas que ejecutan el juego en nuestro emulador: los cotejos de los dibujos y los mapas, la partida completa repetida desde que se enciende el
MSX, los paseos con lo que pasa en cada uno, y cuanto dura cada musica. Hace falta la BIOS del MSX2 (tools/maquina.py dice donde se busca): sin ella, fallan.
La maquina es una sola por proceso: cada prueba enciende la suya en otro."""
import json
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SANO, VENENO, CATARRO, MUERTO = 0, 1, 2, 3


def corre(*orden):
    p = subprocess.run([sys.executable] + list(orden), cwd=RAIZ, capture_output=True, text=True, encoding="utf-8", env=dict(os.environ, PYTHONIOENCODING="utf-8"))
    if p.returncode:
        raise AssertionError(p.stderr[-2000:])
    return p.stdout


def ve(partida, *cuadros):
    ruta = "tools/%s.txt" % (partida if partida == "partida_completa" else "paseos/" + partida)
    return json.loads(corre("tools/jugador.py", ruta, *[str(c) for c in cuadros]))


class Cotejos(unittest.TestCase):
    def test_todo_lo_dibujado(self):
        s = corre("tools/coteja.py")
        q = {ln.split(": ", 1)[0]: eval(ln.split(": ", 1)[1]) for ln in s.strip().split("\n")}
        self.assertEqual(q["mapas"], {n: 0 for n in range(27)})
        self.assertEqual(set(q["letras"].values()), {0})
        self.assertEqual((q["paletas"], q["campos"]), (0, 0))
        self.assertEqual(q["figuras"], {"oficios": 0, "gente": 0, "enemigos": 0, "altares": 0, "vistos": 348})
        self.assertEqual(q["vistas"], (0, 4491))
        self.assertEqual(q["pantallas"], {"portada": 0, "retratos": 0, "plano 0": 0, "plano 1": 0})


class PartidaCompleta(unittest.TestCase):
    """186.386 cuadros, solo teclas."""
    @classmethod
    def setUpClass(cls):
        cls.e = {q["cuadro"]: q for q in ve("partida_completa", 4500, 43300, 43560, 55760, 62240, 64460, 80800, 86090, 96180, 103100, 108200, 113100, 116960, 123200,
                                              131700, 143300, 146640, 165280, 166200, 186386)}

    def test_empieza(self):
        q = self.e[4500]
        self.assertEqual((q["lugar"], q["sitio"]), (0x0A, [45, 21]))
        self.assertEqual({(g["nivel"], g["vida"], g["comida"], g["dinero"]) for g in q["grupo"]}, {(1, 150, 100, 100)})

    def test_sube_de_nivel(self):
        """404 de experiencia: nivel 5 (el tope sin la marca del rey) y 550 de vida."""
        g = self.e[43560]["grupo"][0]
        self.assertEqual((g["nivel"], g["tope"], g["exp"]), (5, 550, 404))

    def test_lo_que_se_consigue(self):
        e = self.e
        self.assertEqual(e[55760]["grupo"][1]["objetos"][5], 1)                                    # pico de plata
        self.assertTrue(any(g["marcas"] & 1 for g in e[62240]["grupo"]))                           # fuerza
        self.assertTrue(any(g["marcas"] & 2 for g in e[64460]["grupo"]))                           # fuego
        self.assertEqual(e[80800]["grupo"][1]["objetos"][6], 1)                                    # pico de oro
        self.assertEqual(e[86090]["grupo"][0]["marcas"], 7)                                        # y la de la serpiente
        self.assertTrue(any(g["armas"][15] for g in e[96180]["grupo"]))                            # espada del cielo
        self.assertTrue(any(g["armaduras"][7] for g in e[103100]["grupo"]))                        # armadura de la tierra
        self.assertEqual(e[108200]["grupo"][1]["objetos"][7], 1)                                   # cuerno de plata
        self.assertEqual(e[113100]["lugar"], 0x0C)                                                 # Ambrosia
        self.assertEqual([e[c]["grupo"][1]["tablillas"] for c in (116960, 123200, 131700, 143300)], [8, 10, 14, 15])

    def test_el_final(self):
        self.assertEqual((self.e[146640]["lugar"], self.e[146640]["sitio"][0]), (0, 32))
        self.assertEqual((self.e[165280]["sitio"][1]), 11)
        self.assertEqual(self.e[186386]["banco"], 0x1B)                                            # los creditos, y quieto
        self.assertTrue(any(g["estado"] == SANO for g in self.e[186386]["grupo"]))


class Paseos(unittest.TestCase):
    def test_morir_todos(self):
        """No se acaba la partida: el primero despierta en el castillo de Lord British con 100 de oro y de comida, y los demas siguen muertos."""
        a, b = ve("morir_peleando", 164900, 174670)
        self.assertEqual((a["lugar"], [g["estado"] for g in a["grupo"]]), (0, [SANO] * 4))
        self.assertEqual(b["lugar"], 5)
        self.assertEqual([g["estado"] for g in b["grupo"]], [SANO, MUERTO, MUERTO, MUERTO])
        self.assertEqual((b["grupo"][0]["dinero"], b["grupo"][0]["comida"], b["grupo"][0]["vida"]), (100, 100, 550))

    def test_tablillas_mal_puestas(self):
        a, b = ve("tablillas_mal", 165300, 166600)
        self.assertEqual((a["lugar"], b["lugar"]), (0, 5))
        self.assertEqual([g["estado"] for g in b["grupo"]], [SANO, MUERTO, MUERTO, MUERTO])

    def test_dawn(self):
        q = {c["cuadro"]: c for c in ve("dawn_y_calabozo", 81440, 81900, 82967, 83460, 83830, 85000, 85800, 86500, 86760, 86950)}
        d = lambda c: q[c]["grupo"][1]["dinero"]
        self.assertEqual(d(81440) - d(81900), 300)                                                 # el adivino
        self.assertEqual(q[82967]["grupo"][1]["objetos"][:5], [5, 0, 2, 0, 1])                      # cinco velas por 30, dos gemas, una tienda
        self.assertEqual(d(81900) - d(82967), 30 + 75 + 75 + 100)
        self.assertEqual(d(83460) - d(83830), 800)                                                 # los caballos
        self.assertLess(q[85000]["grupo"][0]["vida"], 550)
        self.assertEqual(q[85800]["grupo"][0]["vida"], 550)                                        # la tienda los cura
        self.assertEqual(q[86760]["sitio"] if q[86760]["lugar"] == 0x0A else q[86760]["lugar"], 0x19)
        self.assertEqual(q[86950]["luz"], 230)

    def test_en_el_calabozo(self):
        q = {c["cuadro"]: c for c in ve("calabozo_con_vela", 88660, 89110, 89200, 89510, 89600, 89830)}
        self.assertEqual([g["estado"] for g in q[88660]["grupo"]], [SANO] * 4)
        self.assertEqual([g["estado"] for g in q[89110]["grupo"]], [VENENO] * 4)                   # la trampa
        self.assertEqual(sum(1 for g in q[89510]["grupo"] if not g["comida"]), 1)                  # los gremlins
        self.assertGreater(q[89600]["luz"], 0)
        self.assertEqual(q[89830]["luz"], 0)                                                       # el viento

    def test_taberna_y_tienda(self):
        q = {c["cuadro"]: c for c in ve("royal_city", 45760, 47280, 49850, 50330)}
        d = lambda c: q[c]["grupo"][1]["dinero"]
        self.assertEqual(d(45760) - d(47280), 50)                                                  # cinco vasos
        self.assertEqual(d(49850) - d(50330), 125)
        self.assertEqual(q[50330]["grupo"][1]["armas"][4], q[49850]["grupo"][1]["armas"][4] + 1)

    def test_casino(self):
        a, b = ve("casino", 99430, 100050)
        self.assertEqual(a["grupo"][1]["dinero"] - b["grupo"][1]["dinero"], 10)

    def test_donativo(self):
        a, b = ve("templo_donativo", 116780, 117190)
        self.assertEqual(a["grupo"][0]["dinero"] - b["grupo"][0]["dinero"], 100)
        self.assertEqual([q - p for p, q in zip(a["atributos"][0], b["atributos"][0])], [1, 0, 0, 0])

    def test_flor_e_iman(self):
        q = {c["cuadro"]: c for c in ve("flor_e_iman", 113800, 114070, 126600, 126870, 128080, 128480)}
        self.assertEqual((q[113800]["flor"], q[114070]["flor"]), ([0] * 4, [0, 1, 0, 0]))
        self.assertEqual((q[126870]["flor"][1], q[126870]["grupo"][1]["objetos"][8]), (0, 1))
        self.assertEqual((q[128480]["sitio"], q[128480]["grupo"][1]["objetos"][8]), ([45, 19], 0))  # junto al castillo de Lord British

    def test_rey_del_tiempo(self):
        q, = ve("rey_del_tiempo", 96500)
        self.assertEqual((q["lugar"], q["calabozo"]), (0x1A, [7, 1, 1]))

    def test_goto(self):
        a, b = ve("yew", 106690, 106815)
        self.assertEqual((a["mensaje"], b["mensaje"]), (0x3A, 0x3B))

    def test_soborno(self):
        """Cien monedas, y el guardia se va: la segunda ficha de gente de Montor West que estaba delante."""
        a, b = ve("soborno", 104970, 105240)
        self.assertEqual((a["lugar"], a["sitio"]), (0x0E, [14, 29]))
        self.assertEqual(a["grupo"][1]["dinero"] - b["grupo"][1]["dinero"], 100)
        self.assertEqual((sum(g[2] == 0x0E for g in a["gente"]) - sum(g[2] == 0x0E for g in b["gente"])), 1)

    def test_modo_facil(self):
        q, = ve("modo_facil", 4510)
        self.assertEqual((q["lugar"], [g["vida"] for g in q["grupo"]]), (0x0A, [150] * 4))


class Musica(unittest.TestCase):
    DURA = {1: 43.2, 2: 61.2, 3: 43.2, 4: 72.8, 5: 19.2, 6: 43.2, 7: 46.2, 8: 62.4, 9: 187.2, 10: 40.0, 11: 4.0, 12: 1.4}

    def test_cuanto_dura_cada_una(self):
        s = corre("-c", "import sys; sys.path.insert(0, 'tools')\nimport sonidos as S\nfor n in range(1, 13):\n    c, r = S.corre(musica=n); print(n, len(c) / 60, int(r))")
        q = {int(a): (float(b), int(c)) for a, b, c in re.findall(r"(\d+) ([\d.]+) (\d)", s)}
        for n, t in self.DURA.items():
            self.assertAlmostEqual(q[n][0], t, delta=0.05)
        self.assertEqual([n for n in q if not q[n][1]], [11])


if __name__ == "__main__":
    unittest.main()
