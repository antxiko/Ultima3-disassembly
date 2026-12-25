# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `ultima3.rom` (262.144 bytes, sha1 `18be429f8b5c7bc4775c99292110aa09341cd644`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el reensamblado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y la ROM de un MSX2)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes | 262.144 |
| de ellos, código | 48.636 |
| y datos, con nombre | 213.508 |
| bytes sin identificar | 0 |
| instrucciones | 26.392 |
| instrucciones comentadas | 12.472 (47,3 %) |
| rutinas y etiquetas | 2.020 |

Son 32 bancos, y cada uno tiene su listado. Está escrito en C.

**Comparado con el cartucho ejecutado**, y sale igual: 27 mapas, 348 figuras, 4.491 vistas de calabozo, la portada, los once retratos y los diez campos de batalla. Todo está medido en nuestro emulador, no en un MSX2.

**Lo que no hemos probado:** la iglesia con unas cenizas, el médico curando, vender en las tiendas, ganar en el casino, los robos y la mayoría de los hechizos. Eso está leído en el programa.

## Cómo se muere sin morir

Al caer los cuatro, el programa no va a ninguna pantalla de derrota. Llama a `tras_la_muerte`, 0xA2C3, que devuelve la vida al primero, le da 100 raciones y lo pone delante del rey.

## Quién lo hizo

Según los créditos del cartucho:

| | |
|---|---|
| Diseño original | Richard A. Garriott |
| Programa de MSX2 | Hiroyuki Fujiwara, Satoru Miki |
| Programa de Famicom | Takaaki Ushiki, Yoshihiko Nakazawa, Tomohiro Hori, Naoki Koga, Saeko Suda |
| Textos | Yasushi Akimoto |
| Música | Tsugutoshi Goto |
| Personajes | Atsushi Fujimori |
| Ilustración | Tadashi Tsukada |
| Dirección | Kunihiko Kagawa, Junichi Ishii |
| Producción | Masaichiro Hirano, Yasuo Hattori; Newtopia Planning |

Fujiwara y Miki hicieron también [Project A2](https://antxiko.github.io/ProjectA2-disassembly/es/) y [Super Runner](https://antxiko.github.io/SuperRunner-disassembly/es/).

**El cartucho no lleva año.** El de 1987 sale de la [base de datos de openMSX](https://github.com/openMSX/openMSX/blob/master/share/softwaredb.xml).

## Los otros volcados

- Uno solo cambia **el relleno del final**, que no se usa. No sabemos cuál de los dos es el original.
- Hay una traducción parcial al inglés, hecha por un aficionado.
