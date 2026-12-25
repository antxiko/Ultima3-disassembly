#!/usr/bin/env python3
"""Juega con las teclas, sin escribir nunca en la memoria: mira la RAM, decide que tecla toca y la aprieta. Todo cambio de tecla cae
en el borde de un cuadro y se apunta; la lista (cuadro, teclas) repite la partida igual desde el encendido.

Los sitios en que el juego espera algo (sacados del listado) son paradas; `espera()` corre hasta el siguiente y dice cual es."""
import heapq
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import maquina as M  # noqa: E402

ESPERAS = {0x174E2: "menu", 0x16ED2: "sigue", 0x575F: "boton", 0x3A64E: "mapa", 0x18A8B2: "turno", 0x18AAE3: "rumbo", 0x29128: "calabozo", 0x19B12A: "partidas",
           0x19A6B9: "lista", 0x19A4E2: "ver", 0x19AB48: "reparte", 0x19B557: "nombre", 0x19A0F2: "portada", 0x19A23E: "escena", 0x1BA0BE: "fin"}
PASO = {1: (0, -1), 3: (1, 0), 5: (0, 1), 7: (-1, 0)}
FLECHA = {1: "arriba", 3: "derecha", 5: "abajo", 7: "izquierda"}
BITS = {"arriba": 1, "abajo": 2, "izquierda": 4, "derecha": 8, "espacio": 16, "GRAPH": 32}


class Atasco(Exception):
    pass


class Juego:
    def __init__(self):
        self.g = M.Maquina()
        self.g.tecla()
        self.hechas = [(0, 0)]
        self.ahora = 0
        self.dice = None

    # ---- teclas ------------------------------------------------------------------------------------------------------
    def pon(self, *t):
        """Cambia las teclas apretadas en el borde del cuadro siguiente."""
        v = sum(BITS[x] for x in t)
        if v == self.ahora:
            return
        self.g.corre(1)
        self.g.tecla(*t)
        self.ahora = v
        self.hechas.append((self.g.cuadro, v))

    def pulsa(self, t, n=2, m=2):
        self.pon(t)
        self.g.corre(n)
        self.pon()
        self.g.corre(m)

    def guarda(self):
        return self.g.guarda(), len(self.hechas), self.ahora

    # ---- esperas -----------------------------------------------------------------------------------------------------
    def espera(self, tope=4000):
        k = self.g.hasta_o(list(ESPERAS), tope)
        if not k:
            raise Atasco("pc %04X banco %X cuadro %d" % (self.g.z.pc, self.g.banco[3], self.g.cuadro))
        return ESPERAS[k]

    def m(self, a):
        return self.g.mem[a]

    def elige(self, n, boton="espacio"):
        """En un menu: lleva el cursor a la opcion n (cuentan por columnas) y la aprieta."""
        for _ in range(60):
            if self.espera() != "menu":
                raise Atasco("no es un menu")
            filas, col, fila = self.m(0xEA62), self.m(0xEA64), self.m(0xEA65)
            c, f = n // filas, n % filas
            if col != c:
                self.pulsa("derecha" if col < c else "izquierda")
            elif fila != f:
                self.pulsa("abajo" if fila < f else "arriba")
            else:
                break
        self.g.corre(2)
        self.pulsa(boton)

    def deja(self):
        self.pulsa("GRAPH")

    def pide(self, que):
        q = self.espera()
        if q != que:
            raise Atasco("esperaba %s y es %s" % (que, q))

    # ---- el principio ------------------------------------------------------------------------------------------------
    def escribe(self, texto):
        """El nombre, en el silabario: codigos de letra."""
        tabla = [F.by(0xB4D7 + i, 0x19) for i in range(60)]
        for c in list(texto) + [0xFF]:
            k = tabla.index(c)
            f, col = k // 10, k % 10
            while self.m(0xEB04) != f or self.m(0xEB03) != col:
                self.pide("nombre")
                ff, cc = self.m(0xEB04), self.m(0xEB03)
                if ff != f and cc:
                    self.pulsa("izquierda")
                elif ff != f:
                    self.pulsa("abajo" if ff < f else "arriba")
                else:
                    self.pulsa("derecha" if cc < col else "izquierda")
            self.pide("nombre")
            self.g.corre(3)
            self.pulsa("espacio", 2, 3)

    def partida(self, n):
        """En la pantalla de las tres partidas, la opcion n."""
        for _ in range(20):
            self.pide("partidas")
            o = self.m(0xEAF4)
            if o == n:
                break
            self.pulsa("abajo" if o < n else "arriba")
        self.g.corre(2)
        self.pulsa("espacio")

    def crea(self, raza, oficio, puntos, nombre):
        self.elige(raza)
        self.elige(oficio)
        for k, v in enumerate(puntos):
            while True:
                self.pide("reparte")
                a = self.m(0xEAE2)
                if a != k:
                    self.pulsa("derecha" if a < k else "izquierda")
                    continue
                if v <= 0:
                    break
                self.pulsa("arriba")
                v -= 5
        self.pide("reparte")
        self.g.corre(2)
        self.pulsa("espacio")
        self.elige(0)
        self.escribe(nombre)


    # ---- lo que se ve en la memoria ----------------------------------------------------------------------------------
    def w(self, a):
        return self.g.w(a)

    def sitio(self):
        return self.m(0xE10D), self.m(0xE10E)

    def ficha(self, k):
        a = 0xE12A + 65 * k
        return dict(estado=self.m(a + 12), comida=self.w(a + 0x2E), vida=self.w(a + 0x30), magia=self.m(a + 0x32), dinero=self.w(a + 0x33), nivel=self.m(a + 0x36),
                    tope=self.w(a + 0x39), exp=self.w(a + 0x3C), marcas=self.m(a + 0x3E), tablillas=self.m(a + 0x3F), armas=[self.m(a + 0x0D + i) for i in range(16)],
                    armaduras=[self.m(a + 0x1D + i) for i in range(8)], objetos=[self.m(a + 0x25 + i) for i in range(9)], arma=self.m(a + 0x37), armadura=self.m(a + 0x38))

    def grupo(self):
        return [self.ficha(k) for k in range(4)]

    def resumen(self):
        return "c%d L%02X %s " % (self.g.cuadro, self.m(0xE113), self.sitio() if self.m(0xE114) != 3 else (self.m(0xE7E3) + 1, self.m(0xE7E5), self.m(0xE7E6))) + " ".join(
            "%d:%dv%dm%d$%dc%dx%d%s" % (k, f["nivel"], f["vida"], f["magia"], f["dinero"], f["comida"], f["exp"], "" if not f["estado"] else "*%d" % f["estado"]) for k, f in enumerate(self.grupo()))

    def gente(self):
        """{(x, y): figura} de los que hay a la vista."""
        out, a = {}, 0xE87E
        while self.m(a) != 0xFF:
            if self.m(a):
                out[(self.m(a + 3), self.m(a + 4))] = self.m(a + 1)
            a += 12
        return out

    # ---- andar por el mapa -------------------------------------------------------------------------------------------
    def coste(self, c, barco):
        t = c & 0x3F
        if barco:
            return 1 if t >= 0x24 and c & 0x80 else None
        if c == 0xC8 and self.llaves:
            return 25
        if c & 0x80 or 0x13 <= t <= 0x19 or t in (0x23, 0x24):
            return None
        return self.cuesta.get(t, 1)

    cuesta = {0x0A: 400, 0x1A: 5000}
    llaves = False               # si abre las puertas que encuentre

    def abre_puerta(self, d):
        """Si hacia d hay una puerta cerrada, se vuelve y usa una llave."""
        x, y = self.sitio()
        if self.m(0xC100 + 64 * (x + PASO[d][0] & 63) + (y + PASO[d][1] & 63)) != 0xC8:
            return
        self.mira_hacia(d)
        k = next(k for k in range(4) if self.ficha(k)["objetos"][1])
        self.usa(k, 1)
        self.fin()

    def camino(self, metas, barco=False, miedo=3):
        """El rumbo del primer paso hacia la meta mas cercana, y cuanto falta; None si no se puede."""
        mapa = bytes(self.g.mem[0xC100:0xD100])
        gente = self.gente()
        vuelta = self.m(0xE25B)
        ini = self.sitio()
        cerca = {}
        for (x, y), f in gente.items():
            if f == 5:
                continue
            cerca[(x, y)] = 60
            if f >= 0x15 and f != 0x1D and miedo:
                for r in range(1, miedo + 1):
                    for dx in range(-r, r + 1):
                        for dy in range(-r, r + 1):
                            if abs(dx) + abs(dy) <= r:
                                q = (x + dx & 63, y + dy & 63)
                                cerca[q] = max(cerca.get(q, 0), (10 if barco else 4) * (miedo + 1 - r))
        metas = set(metas)
        dist, pre, cola = {ini: 0}, {}, [(0, ini)]
        while cola:
            d, p = heapq.heappop(cola)
            if p in metas:
                r = 0
                while p != ini:
                    p, r = pre[p]
                return r, d
            if d > dist[p]:
                continue
            for k, (dx, dy) in PASO.items():
                x, y = p[0] + dx, p[1] + dy
                if vuelta:
                    x, y = x & 63, y & 63
                elif not (0 <= x < 64 and 0 <= y < 64):
                    continue
                c = mapa[64 * x + y]
                c = 1 if (x, y) in metas and (not c & 0x80 or c == 0xA3) else self.coste(c, barco)
                if c is None:
                    continue
                e = d + c + cerca.get((x, y), 0)
                if e < dist.get((x, y), 1 << 30):
                    dist[(x, y)] = e
                    pre[(x, y)] = (p, k)
                    heapq.heappush(cola, (e, (x, y)))
        return None

    def paso(self, d):
        """Un paso en el mapa; devuelve en que se queda esperando el juego."""
        self.pon(FLECHA[d])
        self.g.corre(5)
        self.pon()
        return self.espera()

    def habla(self, q=None):
        """Pasa los mensajes que haya hasta otra espera."""
        q = q or self.espera()
        while q in ("sigue", "boton"):
            self.g.corre(1)
            self.pulsa("espacio")
            q = self.espera()
        return q

    def resuelve(self, q):
        """Peleas y mensajes que salen al andar."""
        while q in ("turno", "sigue", "boton"):
            if q == "turno":
                q = self.pelea() if self.m(0xE940) < 4 else self.pelea_firme(5)
                if self.coge_cofres and q == "mapa":
                    self.cofre()
                    q = self.espera()
            else:
                q = self.habla(q)
        return q

    coge_cofres = True

    def cofre(self):
        """El cofre que deja una pelea en el mapa: ponerse encima y abrirlo. (Si el monstruo estaba en una entrada, la tapa.)"""
        x, y = self.m(0xE93C), self.m(0xE93D)
        if self.m(0xC100 + 64 * x + y) != 0x10 or not self.camino([(x, y)], miedo=0):
            return
        self.ve((x, y), miedo=0, tope=12)
        if self.sitio() == (x, y) and self.m(0xC100 + 64 * x + y) == 0x10:
            vivo = next(k for k in range(4) if self.ficha(k)["estado"] < 3)

            def abre():
                self.orden(6)
                self.elige(self.bolsa if self.ficha(self.bolsa)["estado"] < 3 else vivo)
                self.fin()
            self.con_suerte(abre, 8, 0)

    bolsa = 1                    # quien lleva el dinero

    def ve(self, *metas, barco=False, miedo=3, tope=600):
        """Anda hasta una de las casillas."""
        q = self.resuelve(self.espera())
        lugar = self.m(0xE113)
        for paso in range(tope):
            if q != "mapa" or self.m(0xE113) != lugar:
                return q
            if self.sitio() in metas:
                return q
            r = self.camino(metas, barco, max(0, miedo - paso // 50))
            if r is None:
                raise Atasco("sin camino de %s a %s" % (self.sitio(), metas[:3]))
            if self.llaves:
                self.abre_puerta(r[0])
            q = self.resuelve(self.paso(r[0]))
        raise Atasco("no llega a %s: %s" % (metas[:3], self.resumen()))

    # ---- la pelea ----------------------------------------------------------------------------------------------------
    def enemigos(self):
        return [(self.m(a + 1), self.m(a + 2), self.m(a + 3)) for a in range(0xE943, 0xE983, 8) if self.m(a) == 1]

    def propio(self, k):
        a = 0xE98B + 8 * k
        return self.m(a + 1), self.m(a + 2)

    def hechizo(self, magia, n, en_pelea=True):
        """El hechizo n de fe (magia = 0) o de magia (1). En la pelea se empieza por la orden; en el mapa, ya elegido quien."""
        if en_pelea:
            self.elige(1)
        if self.espera() == "menu" and self.m(0xEA63) == 2 and self.m(0xEA62) == 2:
            self.elige(magia)
        if n > 7:
            for _ in range(20):
                self.pide("menu")
                if self.m(0xECBA):
                    break
                self.pulsa("derecha")
        self.elige(n & 7)

    def pelea(self):
        """Toda la pelea."""
        while True:
            q = self.espera()
            if q in ("sigue", "boton"):
                self.habla(q)
                continue
            if q != "turno":
                return q
            self.turno(self.m(0xEC7E))

    def turno(self, k):
        x, y = self.propio(k)
        mon = self.m(0xE940)
        f = self.ficha(k)
        en = self.enemigos()
        if mon in (0, 1, 2, 3) and k in self.gratis:
            self.pulsa("espacio")
            self.hechizo(1 if mon < 2 else 0, 0)
            return
        for d, (dx, dy) in PASO.items():
            if any(ex == (x + 16 * dx) & 255 and ey == (y + 16 * dy) & 255 for ex, ey, _ in en):
                self.pulsa("espacio")
                self.elige(0)
                self.pide("rumbo")
                self.pon(FLECHA[d])
                self.g.corre(3)
                self.pon()
                return
        self.deja()

    gratis = (0, 1, 2, 3)      # quienes hacen el hechizo que no cuesta

    # ---- ordenes del menu --------------------------------------------------------------------------------------------
    def orden(self, n):
        """La orden n: 0 hablar, 1 magia, 2 luchar, 3 estado, 4 objeto, 5 dar, 6 coger, 7 escalera, 8 comida, 9 dinero, 10 caballo, 11 orden, 12 regalo, 13 rezar."""
        for _ in range(6):
            self.pulsa("espacio", 3, 3)
            if self.espera() == "menu":
                break
        if n >= 8:
            for _ in range(20):
                self.pide("menu")
                if self.m(0xEA9D):
                    break
                self.pulsa("derecha")
            sabe = self.m(0xE10C)
            n = {12: 4, 13: 4 if sabe == 2 else 5}.get(n, n - 8)
        self.elige(n)

    def fin(self):
        """Pasa lo que quede de mensajes y menus (dejandolos) hasta volver a andar."""
        for _ in range(60):
            q = self.espera()
            if q in ("sigue", "boton"):
                self.habla(q)
            elif q in ("menu", "rumbo"):
                self.deja()
            else:
                return q
        raise Atasco("no vuelve")

    def mira_hacia(self, d):
        """Se vuelve hacia d (sin poder andar)."""
        if self.m(0xE234) != d:
            self.pon(FLECHA[d])
            self.g.corre(2)
            self.pon()
            self.resuelve(self.espera())

    def prueba(self, hace, vale, veces=8, salto=3, basta=None):
        """Busca: hace() desde el mismo punto con distintas esperas, y se queda con lo que mejor puntue vale()."""
        ini = self.guarda()
        antes = list(self.hechas)
        mejor = None
        for i in range(veces):
            self.g.carga(ini[0])
            self.hechas = list(antes)
            self.ahora = ini[2]
            self.g.corre(1 + i * salto)
            try:
                hace()
                v = vale()
            except (Atasco, RuntimeError) as e:
                self.fallo = e
                continue
            if mejor is None or v > mejor[0]:
                mejor = (v, self.g.guarda(), list(self.hechas), self.ahora)
                if basta is not None and v >= basta:
                    break
        if mejor is None:
            raise Atasco("ninguna prueba vale: %s" % self.fallo)
        self.g.carga(mejor[1])
        self.hechas, self.ahora = mejor[2], mejor[3]
        return mejor[0]

    def salva(self, ruta):
        import pickle
        with open(ruta, "wb") as f:
            pickle.dump((bytes(self.g.guarda().raw), self.hechas, self.ahora), f)

    def recupera(self, ruta):
        import ctypes
        import pickle
        with open(ruta, "rb") as f:
            b, self.hechas, self.ahora = pickle.load(f)
        self.g.carga(ctypes.create_string_buffer(b, len(b)))

    # ---- con la gente ------------------------------------------------------------------------------------------------
    def junto_a(self, x, y, miedo=0):
        """Se pone al lado de (x, y), o detras de un mostrador, y mira hacia alli."""
        for _ in range(80):
            sitios = {}
            for d, (dx, dy) in PASO.items():
                a, b = x - dx & 63, y - dy & 63
                c = self.m(0xC100 + 64 * a + b)
                if not c & 0x80:
                    sitios[(a, b)] = d
                elif c == 0x8C:
                    a, b = x - 2 * dx & 63, y - 2 * dy & 63
                    if not self.m(0xC100 + 64 * a + b) & 0x80:
                        sitios[(a, b)] = d
            p = self.sitio()
            if p in sitios:
                self.mira_hacia(sitios[p])
                if self.sitio() == p:
                    return True
                continue
            r = self.camino(list(sitios), miedo=miedo)
            if r is None:
                raise Atasco("no se llega a %d, %d" % (x, y))
            self.resuelve(self.paso(r[0]))
        return False

    def busca(self, figura):
        return [p for p, f in self.gente().items() if f == figura]

    # ---- los calabozos -----------------------------------------------------------------------------------------------
    pega = {0x0C: 60, 0x0A: 60, 0x09: 2, 0x07: 6, 0x06: 6, 0x08: 3}      # lo que cuesta pisar una trampa, los gremlins, el viento, una fuente, una marca, un letrero

    def cal(self):
        return self.m(0xE7E3), self.m(0xE7E5), self.m(0xE7E6), self.m(0xE7E7)

    def plan_calabozo(self, meta):
        """Las ordenes hasta estar en meta = (piso, x, y): "adelante", "atras", "derecha", "izquierda", "sube", "baja"."""
        mapa = bytes(self.g.mem[0xC100:0xC900])
        ini = self.cal()
        dist, pre, cola = {ini: 0}, {}, [(0, ini)]
        while cola:
            d, p = heapq.heappop(cola)
            if d > dist[p]:
                continue
            z, x, y, r = p
            if (z, x, y) == meta:
                out = []
                while p != ini:
                    p, o = pre[p]
                    out.append(o)
                return out[::-1]
            aqui = mapa[256 * z + 16 * y + x]
            sig = [((z, x, y, r + 2 if r < 7 else 1), "derecha", 1), ((z, x, y, r - 2 if r > 1 else 7), "izquierda", 1)]
            for o, s in (("adelante", 1), ("atras", -1)):
                a, b = x + s * PASO[r][0] & 15, y + s * PASO[r][1] & 15
                c = mapa[256 * z + 16 * b + a]
                if c:
                    sig.append(((z, a, b, r), o, 2 + (self.pega.get(c, 0) if (z, a, b) != meta else 0)))
            if aqui in (3, 5) and z:
                sig.append(((z - 1, x, y, r), "sube", 6))
            if aqui in (4, 5) and z < 7:
                sig.append(((z + 1, x, y, r), "baja", 6))
            for q, o, c in sig:
                if d + c < dist.get(q, 1 << 30):
                    dist[q] = d + c
                    pre[q] = (p, o)
                    heapq.heappush(cola, (d + c, q))
        return None

    MANDO = {"adelante": "arriba", "atras": "abajo", "derecha": "derecha", "izquierda": "izquierda"}

    def mueve_cal(self, o):
        """Una orden en el calabozo; devuelve en que se queda esperando."""
        if o in ("sube", "baja"):
            aqui = self.m(0xC100 + 256 * self.m(0xE7E3) + 16 * self.m(0xE7E6) + self.m(0xE7E5))
            self.orden(7)
            if aqui == 5:
                self.elige(0 if o == "sube" else 1)
            return self.habla()
        self.pon(self.MANDO[o])
        self.g.corre(3)
        self.pon()
        return self.espera()

    def bien(self):
        """Lo que vale como va el grupo: vida, comida y nadie enfermo."""
        g = self.grupo()
        return sum(f["vida"] for f in g) + 2 * sum(f["comida"] for f in g) - sum((0, 400, 300, 3000, 6000)[f["estado"]] for f in g)

    def con_suerte(self, hace, veces=14, pierde=6):
        """hace(); si el grupo sale peor, lo repite empezando unos cuadros mas tarde, y se queda con la mejor."""
        antes = self.bien()
        ini, h, a = self.g.guarda(), list(self.hechas), self.ahora
        mejor = None
        for i in range(veces):
            if i:
                self.g.carga(ini)
                self.hechas, self.ahora = list(h), a
                self.g.corre(2 + 5 * i)
            try:
                hace()
                v = self.bien() - 0.02 * i
            except Atasco as e:
                self.fallo = e
                continue
            if mejor is None or v > mejor[0]:
                mejor = (v, self.g.guarda(), list(self.hechas), self.ahora)
            if v >= antes - pierde:
                break
        if mejor is None:
            raise Atasco("con suerte, ninguna: %s" % self.fallo)
        self.g.carga(mejor[1])
        self.hechas, self.ahora = mejor[2], mejor[3]

    def da_cal(self, o, meta):
        """Una orden en el calabozo y lo que traiga, menos en la meta, donde se queda preguntando."""
        q = self.mueve_cal(o)
        if q == "turno":
            q = self.pelea() if self.m(0xE940) < 4 else self.pelea_firme(5)
        if self.cal()[:3] == meta and o in ("adelante", "atras"):
            return q
        for _ in range(20):
            if q == "menu":                     # una fuente o una marca de paso
                self.deja()
                q = self.espera()
            elif q in ("sigue", "boton"):
                q = self.habla(q)
            else:
                return q
        raise Atasco("mensajes sin fin")

    def ve_cal(self, piso, x, y, hasta=None):
        """Anda por el calabozo hasta (piso, x, y), evitando las peleas (espera otro momento si el paso trae una)."""
        meta = (piso, x, y)
        for _ in range(900):
            if min(f["vida"] for f in self.grupo() if f["estado"] < 3) < 65 and max(f["magia"] for f in self.grupo() if f["estado"] < 3) > 1 and self.cal()[:3] != meta:
                self.descansa_cal(40)
            if self.cal()[:3] == meta:
                return self.espera()
            r = self.plan_calabozo(meta)
            if not r:
                raise Atasco("sin camino en el calabozo: %s %s" % (self.cal(), meta))
            self.con_suerte(lambda: self.da_cal(r[0], meta))
        raise Atasco("no llega en el calabozo")

    def sale_cal(self):
        """Sube hasta la calle."""
        z = self.m(0xE7E3)
        mapa = self.g.mem
        salidas = [(i & 15, i >> 4) for i in range(256) if mapa[0xC100 + i] in (3, 5)]
        r = min((len(self.plan_calabozo((0,) + s) or range(9999)), s) for s in salidas)
        self.ve_cal(0, *r[1])
        q = self.mueve_cal("sube")
        return self.resuelve(q), z

    def cura_todos(self, minimo=20, tope=40):
        """Los que tienen magia curan a los que van flojos (el hechizo 2 de fe, 10 puntos)."""
        for _ in range(tope):
            g = self.grupo()
            vivos = [i for i in range(4) if g[i]["estado"] < 3]
            flojo = max(vivos, key=lambda i: g[i]["tope"] - g[i]["vida"])
            sabe = [i for i in vivos if g[i]["magia"] >= 10]
            if not sabe or g[flojo]["tope"] - g[flojo]["vida"] < minimo:
                return
            self.orden(1)
            self.elige(sabe[0])
            self.hechizo(0, 2, False)
            self.elige(flojo)
            self.fin()

    def marca(self, piso, x, y, quienes):
        """Pasa por una marca y se la pone cada uno de quienes."""
        for k in quienes:
            if self.cal()[:3] == (piso, x, y):
                q = self.mueve_cal("adelante")
                if self.cal()[:3] == (piso, x, y):
                    q = self.mueve_cal("atras")
                if self.cal()[:3] == (piso, x, y):
                    self.mueve_cal("derecha")
                    continue
                self.fin() if q != "calabozo" else None
            q = self.ve_cal(piso, x, y)
            if q in ("sigue", "boton"):
                q = self.habla(q)
            if q == "menu":
                self.elige(k)
            self.fin()

    def descansa_cal(self, falta=60):
        """En un calabozo: da vueltas en el sitio para recuperar magia, y cura."""
        for _ in range(400):
            g = self.grupo()
            if max(f["tope"] - f["vida"] for f in g if f["estado"] < 3) < falta:
                return
            self.con_suerte(lambda: self.da_cal("derecha", None))
            if any(f["magia"] >= 10 for f in self.grupo() if f["estado"] < 3):
                self.cura_todos()

    # ---- tiendas -----------------------------------------------------------------------------------------------------
    def compra(self, x, y, que, quien, veces=1, compra_y_vende=False):
        """En la tienda de quien atiende en (x, y): la opcion que, para quien, varias veces."""
        self.junto_a(x, y)
        self.orden(0)
        self.habla()
        for i in range(veces):
            if compra_y_vende:
                self.elige(0)
            self.elige(quien)
            self.elige(que)
            self.habla()
            self.elige(0 if i < veces - 1 else 1)       # algo mas?
            self.habla()
        return self.fin()

    def sale_mapa(self):
        """Sale de un pueblo o castillo por el borde mas cercano."""
        lugar = self.m(0xE113)
        x, y = F.lugar(lugar)["entrada"]
        d = 7 if x == 0 else 3 if x == 63 else 1 if y == 0 else 5
        self.ve((x, y))
        for _ in range(5):
            if self.m(0xE113) != lugar:
                return
            self.resuelve(self.paso(d))

    def espera_lunas(self, una, otra, ida=5, vuelta=1, tope=500):
        """Va y viene (quieto no pasan turnos) hasta que las lunas esten en esas fases, y acaba en el sitio de partida."""
        p = self.sitio()
        for i in range(tope):
            if self.m(0xE271) == una and self.m(0xE270) == otra and self.sitio() == p:
                return True
            self.resuelve(self.paso(ida if self.sitio() == p else vuelta))
        return False

    # ---- pelear de verdad: parar el tiempo con la arena, acercarse y pegar -------------------------------------------
    def campo(self):
        """Las casillas del campo que no se pisan."""
        return {(x, y) for y in range(12) for x in range(9) if self.m(0xE6C5 + 9 * y + x) & 0x80}

    def usa(self, k, objeto, en_pelea=False):
        """El personaje k usa el objeto (0 a 8). En la pelea, ya en su turno."""
        if en_pelea:
            self.pulsa("espacio", 3, 3)
            self.elige(2)
        else:
            self.orden(4)
            self.elige(k)
        self.elige(sum(1 for i in range(objeto) if self.ficha(k)["objetos"][i]))

    def turno_firme(self, k):
        """Un turno de la pelea seria."""
        if self.m(0xE272) == 0 and self.ficha(k)["objetos"][3] and self.arena:
            self.usa(k, 3, True)
            return
        x, y = (v >> 4 for v in self.propio(k))
        en = [(a >> 4, b >> 4, v) for a, b, v in self.enemigos()]
        if self.m(0xE941):                      # los grandes ocupan cuatro casillas
            en = [(a + i, b + k2, v) for a, b, v in en for i in (0, 1) for k2 in (0, 1)]
        ocupa = self.campo() | {(a, b) for a, b, _ in en}
        ocupa |= {tuple(v >> 4 for v in self.propio(i)) for i in range(4) if i != k and self.ficha(i)["estado"] < 3}
        lado = [(v, d) for d, (dx, dy) in PASO.items() for a, b, v in en if (a, b) == (x + dx, y + dy)]
        if lado:
            d = min(lado)[1]
            self.pulsa("espacio", 3, 3)
            self.elige(0)
            self.pide("rumbo")
            self.pon(FLECHA[d])
            self.g.corre(3)
            self.pon()
            return
        metas = {(a + dx, b + dy) for a, b, _ in en for dx, dy in PASO.values()}
        vistos, cola = {(x, y): None}, [(x, y)]
        while cola:
            p = cola.pop(0)
            if p in metas:
                r = None
                while vistos[p]:
                    p, r = vistos[p]
                self.pon(FLECHA[r])
                self.g.corre(4)
                self.pon()
                return
            for d, (dx, dy) in PASO.items():
                q = (p[0] + dx, p[1] + dy)
                if 0 <= q[0] < 9 and 0 <= q[1] < 12 and q not in ocupa and q not in vistos:
                    vistos[q] = (p, d)
                    cola.append(q)
        self.deja()

    arena = True

    def pelea_firme(self, veces=6, ver=False):
        """La pelea seria: en cada turno prueba varias esperas y se queda con el golpe que mas quite y menos cueste."""
        for n in range(900):
            q = self.espera()
            if q in ("sigue", "boton"):
                self.habla(q)
                continue
            if q != "turno":
                return q
            k = self.m(0xEC7E)
            ini, h, a = self.g.guarda(), list(self.hechas), self.ahora
            vida0 = sum(f["vida"] for f in self.grupo())
            mejor = None
            for i in range(veces):
                if i:
                    self.g.carga(ini)
                    self.hechas, self.ahora = list(h), a
                    self.g.corre(1 + 3 * i)
                try:
                    self.turno_firme(k)
                    q = self.espera()
                    while q in ("sigue", "boton"):
                        q = self.habla(q)
                except Atasco as e:
                    self.fallo = e
                    continue
                g = self.grupo()
                v = -sum(e[2] for e in self.enemigos()) if q == "turno" else 1000
                v += sum(f["vida"] for f in g) - vida0 - 150 * sum(1 for f in g if f["estado"] >= 3) - 60 * sum(1 for f in g if f["estado"] in (1, 2)) - i
                if self.m(0xE933) == 0:
                    v -= 100000
                if mejor is None or v > mejor[0]:
                    mejor = (v, self.g.guarda(), list(self.hechas), self.ahora)
            if mejor is None:
                raise Atasco("pelea: %s" % self.fallo)
            self.g.carga(mejor[1])
            self.hechas, self.ahora = mejor[2], mejor[3]
            if ver:
                print(n, k, mejor[0], self.m(0xE272), self.enemigos(), [f["vida"] for f in self.grupo()], flush=True)
        raise Atasco("pelea sin fin")

    # ---- en barco ----------------------------------------------------------------------------------------------------
    def _llena(self, ini, barco):
        """{casilla: pasos} desde ini, por agua o por tierra."""
        mapa = bytes(self.g.mem[0xC100:0xD100])
        v = self.m(0xE25B)
        d, cola = {ini: 0}, [ini]
        while cola:
            p = cola.pop(0)
            for dx, dy in PASO.values():
                x, y = p[0] + dx, p[1] + dy
                if v:
                    x, y = x & 63, y & 63
                elif not (0 <= x < 64 and 0 <= y < 64):
                    continue
                if (x, y) not in d and self.coste(mapa[64 * x + y], barco) == 1:
                    d[(x, y)] = d[p] + 1
                    cola.append((x, y))
        return d

    def embarca(self):
        """Va hasta el barco y se sube."""
        if self.m(0xE9B6):
            return
        x, y = self.m(0xE87C) & 63, self.m(0xE87D)
        lados = [(x - dx & 63, y - dy & 63) for dx, dy in PASO.values()]
        lados = [q for q in lados if q == self.sitio() or self.coste(self.m(0xC100 + 64 * q[0] + q[1]), False) == 1]
        for _ in range(12):
            self.ve(*lados, miedo=2)
            p = self.sitio()
            d = next(d for d, (dx, dy) in PASO.items() if ((p[0] + dx) & 63, (p[1] + dy) & 63) == (x, y))
            self.resuelve(self.paso(d))
            if self.m(0xE9B6):
                return
        raise Atasco("no se sube al barco: %s" % self.resumen())

    def navega(self, x, y, miedo=2):
        """En barco hasta la costa que mejor venga para ir a pie a (x, y), y alla."""
        lugar = self.m(0xE113)
        agua = self._llena(self.sitio(), True)
        tierra = self._llena((x, y), False)
        v = self.m(0xE25B)
        pares = []
        for w, n in agua.items():
            for d, (dx, dy) in PASO.items():
                q = (w[0] + dx, w[1] + dy)
                if v:
                    q = (q[0] & 63, q[1] & 63)
                if q in tierra:
                    pares.append((n + tierra[q], w, d))
        if not pares:
            raise Atasco("no hay costa para %d, %d" % (x, y))
        _, w, d = min(pares)
        for _ in range(8):
            self.ve(w, barco=True, miedo=miedo)
            self.resuelve(self.paso(d))
            if not self.m(0xE9B6) or self.m(0xE113) != lugar:
                if self.m(0xE113) == lugar and self.sitio() != (x, y):
                    self.ve((x, y), miedo=miedo)
                return w
        raise Atasco("no desembarca: %s" % self.resumen())

    def sin_pelea(self, *metas, veces=30, barco=False):
        """Llega sin que nadie le alcance: si le alcanzan, vuelve a empezar mas tarde o dando mas rodeo."""
        ini, h, a = self.g.guarda(), list(self.hechas), self.ahora
        real = self.resuelve
        lejos = 0

        def corta(q):
            if q == "turno":
                raise Atasco("pelea en %s" % (self.sitio(),))
            return real(q)
        try:
            self.resuelve = corta
            for i in range(veces):
                if i:
                    self.g.carga(ini)
                    self.hechas, self.ahora = list(h), a
                    self.g.corre(1 + 2 * i)
                try:
                    self.ve(*metas, miedo=(4, 2, 6, 3, 5)[i % 5], barco=barco)
                    return i
                except Atasco as e:
                    self.fallo = e
        finally:
            self.resuelve = real
        raise Atasco("siempre hay pelea: %s" % self.fallo)

    def ve_firme(self, *metas, miedo=3, tope=400, pruebas=12, basta=1, ver=False):
        """Anda, y si hay pelea la empieza en el momento en que salgan menos y la hace en serio."""
        q = self.espera()
        for _ in range(tope):
            if self.sitio() in metas:
                return q
            r = self.camino(metas, miedo=miedo)
            if r is None:
                raise Atasco("sin camino de %s a %s" % (self.sitio(), metas[:3]))
            if self.llaves:
                self.abre_puerta(r[0])
            ini, h, a = self.g.guarda(), list(self.hechas), self.ahora
            q = self.paso(r[0])
            if q == "turno":
                self.g.carga(ini)
                self.hechas, self.ahora = h, a
                n = self.empieza_con_pocos(lambda: self.paso(r[0]), 60, basta, True)
                if not n:
                    q = self.espera()
                    continue
                q = self.pelea_firme(pruebas)
                if ver:
                    print("pelea con", n, "de", self.m(0xE940), self.resumen(), flush=True)
                if self.m(0xE933) == 0 or self.m(0xE113) == 5:
                    raise Atasco("muertos: " + self.resumen())
            elif q in ("sigue", "boton"):
                q = self.habla(q)
        raise Atasco("no llega a %s" % (metas[:3],))

    def al_remolino(self, miedo=4, tope=300):
        """En barco, detras del remolino hasta que se los traga."""
        lugar = self.m(0xE113)
        for _ in range(tope):
            m = (self.m(0xE9BA), self.m(0xE9BB))
            r = self.camino([m], True, miedo)
            if r is None:
                raise Atasco("sin camino al remolino %s" % (m,))
            self.resuelve(self.paso(r[0]))
            if self.m(0xE113) != lugar:
                return True
        raise Atasco("no hay manera con el remolino")

    # ---- cosas -------------------------------------------------------------------------------------------------------
    def da(self, k, objeto, a):
        """k le da un objeto a otro."""
        self.orden(5)
        self.elige(k)
        self.elige(0)
        self.elige(sum(1 for i in range(objeto) if self.ficha(k)["objetos"][i]))
        self.elige(a)
        return self.fin()

    def viste(self, k, arma=None, armadura=None):
        """La pantalla de estado: k se pone esa arma y esa armadura."""
        self.orden(3)
        self.elige(k)
        f = self.ficha(k)
        self.elige(sum(1 for i in range(f["arma"] if arma is None else arma) if f["armas"][i]))
        self.elige(sum(1 for i in range(f["armadura"] if armadura is None else armadura) if f["armaduras"][i]))
        self.espera()
        self.g.corre(2)
        self.deja()
        return self.fin()

    def pasa_dinero(self, de, a, cual):
        """Le pasa 10, 100 o 1.000 (cual = 0, 1, 2)."""
        self.orden(9)
        self.elige(de)
        self.elige(cual)
        self.elige(a)
        return self.fin()

    def templo(self, quien=1):
        """Dentro de un templo de Ambrosia: reza delante del sacerdote que quede a mano, y sale."""
        x, y = F.lugar(self.m(0xE113))["entrada"]
        cura = {0x10: (31, 40), 0x11: (24, 31), 0x12: (31, 17), 0x13: (54, 24)}[self.m(0xE113)]
        self.junto_a(*cura)
        self.orden(13)
        self.elige(quien)
        self.fin()
        self.sale_mapa()

    def empieza_con_pocos(self, orden, veces=400, basta=3, mejor_nada=False):
        """Empieza la pelea (orden) en el cuadro en que salgan menos enemigos; con mejor_nada, se queda con no pelear, si puede."""
        ini, h, a = self.g.guarda(), list(self.hechas), self.ahora
        mejor = None
        for w in range(veces):
            self.g.carga(ini)
            self.hechas, self.ahora = list(h), a
            self.g.corre(1 + w)
            try:
                orden()
                q = self.espera()
                if q == "mapa" and mejor_nada:
                    return 0
                if q != "turno":
                    continue
            except Atasco:
                continue
            n = len(self.enemigos())
            if mejor is None or n < mejor[0]:
                mejor = (n, self.g.guarda(), list(self.hechas), self.ahora)
            if n <= basta:
                break
        if mejor is None:
            raise Atasco("no empieza la pelea")
        self.g.carga(mejor[1])
        self.hechas, self.ahora = mejor[2], mejor[3]
        return mejor[0]

    def pirata(self, sitios, tope=80):
        """Espera en la orilla a un barco pirata, lo vence y se queda con el barco."""
        for _ in range(tope):
            p = self.busca(0x1C)
            s = self.sitio()
            junto = [d for d, (dx, dy) in PASO.items() if (s[0] + dx, s[1] + dy) in p]
            if junto:
                self.mira_hacia(junto[0])
                if self.espera() == "mapa" and any((s[0] + dx, s[1] + dy) in self.busca(0x1C) for d, (dx, dy) in PASO.items() if d == self.m(0xE234)):
                    n = self.empieza_con_pocos(lambda: self.orden(2))
                    return n, self.pelea_firme(6)
                continue
            lados = [(x - dx, y - dy) for x, y in p for dx, dy in PASO.values()]
            lados = [q for q in lados if self.coste(self.m(0xC100 + 64 * q[0] + q[1]), False) == 1 and self.camino([q], miedo=0)]
            metas = lados or [q for q in sitios if q != s]
            q = self.paso(self.camino(metas, miedo=0)[0])
            if q == "turno":
                if self.m(0xE93B) == 0x1C:
                    return len(self.enemigos()), self.pelea_firme(6)
                self.pelea_firme(6)
            else:
                self.resuelve(q)
        raise Atasco("no viene ningun pirata")

    def se_cuela(self, metas, ancho=6, veces=24, pasos=7, tope=60, ver=False, vale=None):
        """Llega a la meta sin tocar a nadie, por tramos cortos: guarda varias maneras de haber llegado hasta aqui y prueba desde todas."""
        metas = [tuple(q) for q in metas]
        real = self.resuelve

        def corta(q):
            if q == "turno":
                raise Atasco("pelea en %s" % (self.sitio(),))
            return real(q)

        def estado():
            return self.g.guarda(), list(self.hechas), self.ahora

        def pon(e):
            self.g.carga(e[0])
            self.hechas, self.ahora = list(e[1]), e[2]
        haz = [estado()]
        try:
            self.resuelve = corta
            for tramo in range(tope):
                nuevos = []
                for e in haz:
                    for i in range(veces):
                        pon(e)
                        if i:
                            self.g.corre(1 + 3 * i)
                        try:
                            for _ in range(pasos):
                                if self.sitio() in metas:
                                    break
                                r = self.camino(metas, miedo=(3, 1, 5, 2, 4, 0)[i % 6])
                                if r is None:
                                    raise Atasco("sin camino")
                                if self.llaves:
                                    self.abre_puerta(r[0])
                                self.resuelve(self.paso(r[0]))
                            r = self.camino(metas, miedo=0)
                            nuevos.append((r[1] if self.sitio() not in metas else -1, self.g.cuadro, len(nuevos), estado()))
                        except Atasco as x:
                            self.fallo = x
                        if len(nuevos) >= ancho * 2 and i > 5:
                            break
                if not nuevos:
                    raise Atasco("no se cuela, tramo %d: %s" % (tramo, self.fallo))
                nuevos.sort(key=lambda q: q[:3])
                if ver:
                    print("tramo", tramo, len(nuevos), nuevos[0][:2], flush=True)
                haz = [q[3] for q in nuevos[:ancho // 2] + nuevos[ancho // 2::max(1, len(nuevos) // ancho)]][:ancho]
                if nuevos[0][0] < 0:
                    pon(nuevos[0][3])
                    return tramo
        finally:
            self.resuelve = real
        raise Atasco("no llega colandose")


# ---- repetir una partida grabada: lineas "cuadro teclas", con las teclas en letras (U D L R, S espacio, G GRAPH; - ninguna) ------------------
LETRA = {1: "U", 2: "D", 4: "L", 8: "R", 16: "S", 32: "G"}
PARTIDA = os.path.join(AQUI, "partida_completa.txt")
PRIMER_PASO = 4450


def escribe_partida(hechas, ruta):
    """Una linea por cada 16 cambios: cuadros que pasan desde el anterior y teclas."""
    out, antes, ln = [], 0, []
    for c, v in hechas[1:]:
        ln.append("%d%s" % (c - antes, "".join(LETRA[b] for b in LETRA if v & b) or "-"))
        antes = c
        if len(ln) == 24:
            out.append(" ".join(ln))
            ln = []
    out.append(" ".join(ln))
    with open(ruta, "w", encoding="utf-8", newline="\n") as f:
        f.write("# Solo teclas, desde que se enciende el MSX. Cada apunte: los cuadros que\n"
                "# pasan desde el anterior y las teclas que quedan apretadas (U D L R, S = barra, G = GRAPH, - ninguna). La repite tools/jugador.py.\n")
        f.write("\n".join(out) + "\n")


def lee_partida(ruta=PARTIDA):
    import re
    c, out = 0, [(0, 0)]
    for ln in open(ruta, encoding="utf-8"):
        if not ln.startswith("#"):
            for q in ln.split():
                m = re.match(r"(\d+)([UDLRSG]*|-)$", q)
                c += int(m.group(1))
                out.append((c, sum(b for b, l in LETRA.items() if l in m.group(2))))
    return out


def repite(j, ruta=PARTIDA, tope=None, cada=None):
    """Repite la partida hasta el cuadro `tope`; cada(j) se llama antes de cada cambio de teclas."""
    nombres = {v: k for k, v in BITS.items()}
    for c, v in lee_partida(ruta)[1:]:
        if tope is not None and c > tope:
            j.g.corre(tope - j.g.cuadro)
            break
        if c > j.g.cuadro:
            j.g.corre(c - j.g.cuadro)
        if cada:
            cada(j)
        j.g.tecla(*[nombres[b] for b in nombres if v & b])
        j.ahora = v
        j.hechas.append((c, v))
    return j


def huye(j):
    """El castillo se hunde: por las 116 casillas que quedan firmes (b1A:BD48), con la tecla siguiente ya puesta mientras se da cada paso."""
    cam, a = [], F.des(0xBD48, 0x1A)
    while F.ROM[a] != 0xFF:
        cam.append((F.ROM[a], F.ROM[a + 1]))
        a += 2
    j.g.hasta_o([0x3B527], 4000)
    p, firmes = j.sitio(), set(cam)
    vistos, cola = {p: None}, [p]
    while cola:
        q = cola.pop(0)
        for dx, dy in PASO.values():
            r = (q[0] + dx, q[1] + dy)
            if r in firmes and r not in vistos:
                vistos[r] = q
                cola.append(r)
    q, cam = cam[-1], []
    while q:
        cam.insert(0, q)
        q = vistos[q]
    rumbos = [next(d for d, v in PASO.items() if v == (b[0] - a2[0], b[1] - a2[1])) for a2, b in zip(cam, cam[1:])] + [5, 5]
    for i, d in enumerate(rumbos):
        j.pon(FLECHA[d])
        for _ in range(400):                     # hasta que arranque el paso
            j.g.corre(1)
            if (j.m(0xE22F) | j.m(0xE231)) & 15 or j.m(0xE113) != 0 or j.g.banco[3] == 0x1B:
                break
        else:
            return j.sitio(), i, len(rumbos)
        if j.g.banco[3] == 0x1B:
            break
        if i + 1 < len(rumbos):
            j.pon(FLECHA[rumbos[i + 1]])
        for _ in range(400):                     # hasta que llegue
            if not (j.m(0xE22F) | j.m(0xE231)) & 15 or j.g.banco[3] == 0x1B:
                break
            j.g.corre(1)
    j.pon()
    return j.sitio(), i, len(rumbos)


def estados(ruta, cuadros):
    """Repite una partida y mira la memoria en esos cuadros."""
    j, out, i, teclas = Juego(), [], 0, lee_partida(ruta)[1:]
    nombres = {v: k for k, v in BITS.items()}
    for c in sorted(cuadros):
        while i < len(teclas) and teclas[i][0] <= c:
            if teclas[i][0] > j.g.cuadro:
                j.g.corre(teclas[i][0] - j.g.cuadro)
            j.g.tecla(*[nombres[b] for b in nombres if teclas[i][1] & b])
            i += 1
        if c > j.g.cuadro:
            j.g.corre(c - j.g.cuadro)
        out.append(dict(cuadro=c, lugar=j.m(0xE113), sitio=j.sitio(), calabozo=[j.m(a) for a in (0xE7E3, 0xE7E5, 0xE7E6)], grupo=j.grupo(), atributos=[[j.m(0xE12A + 65 * k + 8 + i) for i in range(4)] for k in range(4)],
                        banco=j.g.banco[3], musica=j.m(0xC050), flor=[j.m(0xE16A + 65 * k) for k in range(4)], luz=j.m(0xE7EC), mensaje=j.m(0xEA1F), gente=[[x, y, f] for (x, y), f in j.gente().items()]))
    return out


if __name__ == "__main__":
    import json
    print(json.dumps(estados(sys.argv[1], [int(c) for c in sys.argv[2:]])))
