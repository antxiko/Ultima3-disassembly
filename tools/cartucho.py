"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho, medido en los bytes de la ROM.

MegaROM ASCII de 8 KB, 256 KB, 32 bancos, y 8 KB de SRAM con pila (el banco 0x20). Registros: 0x6800 -> ventana 0x6000,
0x7000 -> 0x8000, 0x7800 -> 0xA000. El 0x6000 (ventana 0x4000) no se escribe nunca: el banco 0 esta siempre.
Codigo fijo en los bancos 0, 1 y 2; en la ventana 0xA000 se turnan el 3, el 18, el 19, el 1A y el 1B, que se llaman por
una tabla de direcciones en su principio (b00:44D5); la musica es el banco 12, que se pone en 0x6000 en cada interrupcion.
"""
TAM = 0x2000
BANCOS = list(range(32))
ORG = {b: 0xA000 for b in BANCOS}
ORG.update({0: 0x4000, 1: 0x6000, 2: 0x8000, 0x0E: 0x8000, 0x10: 0x8000, 0x12: 0x6000})


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en la ROM, bytes, org)
MODULOS = {nombre(b): (b * TAM, TAM, ORG[b]) for b in BANCOS}
ORDEN = [nombre(b) for b in BANCOS]
REGISTRO = {0x6800: 0x6000, 0x7000: 0x8000, 0x7800: 0xA000}
PON_BANCO = None          # no hay rutina que reciba banco y ventana

# El banco que hay en una ventana si la rutina que salta no lo pone ella: modulo -> {ventana: banco}.
CASA = {"b00": {0x6000: 1, 0x8000: 2, 0xA000: 3}, "b01": {0x8000: 2, 0xA000: 3}, "b02": {0x6000: 1, 0xA000: 3},
        "b12": {}}
for _b in (3, 0x18, 0x19, 0x1A, 0x1B):
    CASA["b%02X" % _b] = {0x6000: 1, 0x8000: 2}
BANCO_A_MANO = {}
PONEN = {}
TABLAS = [                 # tablas de rutinas: (modulo, direccion, entradas)
    ("b12", 0x6000, 4),    # b00:4515, con el indice en A
    ("b18", 0xB494, 32),   # b18:B586 mete en la pila la rutina de cada hechizo y vuelve a ella con ret
    ("b1A", 0xA0CA, 14),   # b1A:A113, lo que hace cada codigo F0-FD de lo que dice un personaje
    ("b1A", 0xAEC8, 9),    # b1A:AF41
    ("b1A", 0xB158, 9),    # b1A:B21C, tres fichas de tres rutinas
    ("b18", 0xA87A, 3),    # b18:A90F
    ("b1A", 0xAB80, 4),    # b1A:AC95, los cuatro servicios del templo
    ("b1A", 0xB6C2, 6),    # b1A:B7B4 y B6F4: como se escribe cada linea de una lista, y como se leen sus nombres
    ("b18", 0xA000, 2), ("b19", 0xA000, 2), ("b1A", 0xA000, 16), ("b1B", 0xA000, 10),    # b00:44D5, con el indice en E
]
DESPACHA = {}
CIEGOS_SIN_DESTINO = {}


if __name__ == "__main__":
    import sys
    if len(sys.argv) == 3 and sys.argv[1] == "org":
        print("%#06x" % MODULOS["b" + sys.argv[2].upper()][2])
