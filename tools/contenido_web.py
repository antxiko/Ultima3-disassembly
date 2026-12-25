#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Ultima - Kyoufu no Exodus'
EDITOR = 'Origin Systems / Pony Canyon'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/Ultima3-disassembly'
SHA1 = '18be429f8b5c7bc4775c99292110aa09341cd644'
TAM = 262144
CODIGO = 48636
DATOS = 213508
RUTINAS = 2020
INSTRUCCIONES = 26392
COMENTARIOS = 12472


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Ultima - Kyoufu no Exodus</em> es un juego de Richard A. Garriott y Origin Systems, en la versi&oacute;n de Pony '
       'Canyon, para MSX. Todos los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de '
       'preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Ultima - Kyoufu no Exodus</em> is a Richard A. Garriott and Origin Systems, in the Pony Canyon version game for the '
       'MSX. All rights in the game remain with their holders. This is preservation, study and documentation work, and the image '
       'of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Ultima - Kyoufu no Exodus (MSX2) - desensamblado comentado',
        'claim': 'El tercer Ultima, en japon&eacute;s y para MSX2: cuatro h&eacute;roes, dos lunas y un demonio que est&aacute; '
                 'a punto de despertar. Aqu&iacute; est&aacute;n <b>los dos mundos</b>, <b>los siete calabozos</b>, <b>todos los '
                 'textos traducidos</b> y la partida acabada. Y sus secretos: <b>el compositor y el autor, escondidos en dos '
                 'pueblos</b>, una orden para sobornar guardias y <b>trozos de la versi&oacute;n de Famicom</b> olvidados '
                 'dentro.',
        'ficha': ['<b>Richard A. Garriott</b>',
                  '&copy; <b>Origin Systems</b>',
                  '&copy; <b>Pony Canyon</b>',
                  '<b>MSX2</b>, <b>256 KB</b>',
                  'Volcado <b>18be429f...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Ultima - Kyoufu no Exodus (MSX2) - commented disassembly',
        'claim': 'The third Ultima, in Japanese and for the MSX2: four heroes, two moons and a demon about to wake. Here are '
                 '<b>both worlds</b>, <b>the seven dungeons</b>, <b>every text translated</b> and the game finished. And its '
                 'secrets: <b>the composer and the author, hidden in two towns</b>, an order to bribe guards and <b>pieces of '
                 'the Famicom version</b> left inside.',
        'ficha': ['<b>Richard A. Garriott</b>',
                  '&copy; <b>Origin Systems</b>',
                  '&copy; <b>Pony Canyon</b>',
                  '<b>MSX2</b>, <b>256 KB</b>',
                  'Dump <b>18be429f...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is about, the heroes and the orders',
   'de qu&eacute; va, los h&eacute;roes y las &oacute;rdenes'),
  ('THE-WORLD.html',
   'EL-MUNDO.html',
   'The world',
   'El mundo',
   'both maps, the moons and where to dig',
   'los dos mapas, las lunas y d&oacute;nde se cava'),
  ('TOWNS-AND-CASTLES.html',
   'PUEBLOS-Y-CASTILLOS.html',
   'Towns and castles',
   'Pueblos y castillos',
   'all the plans and what everyone says',
   'todos los planos y lo que dice cada cual'),
  ('THE-DUNGEONS.html',
   'LOS-CALABOZOS.html',
   'The dungeons',
   'Los calabozos',
   'all seven, floor by floor',
   'los siete, piso a piso'),
  ('THE-TRADES.html',
   'LOS-OFICIOS.html',
   'The trades',
   'Los oficios',
   'five races and eleven trades',
   'cinco razas y once oficios'),
  ('THE-MONSTERS.html',
   'LOS-MONSTRUOS.html',
   'The monsters',
   'Los monstruos',
   'the twenty-two, and where they appear',
   'los veintid&oacute;s, y d&oacute;nde salen'),
  ('THE-RULES.html',
   'LAS-REGLAS.html',
   'The rules',
   'Las reglas',
   'fights, spells, shops and objects',
   'peleas, hechizos, tiendas y objetos'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'from power-up to the credits',
   'de encender a los cr&eacute;ditos'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the title, the letters and the people',
   'la portada, las letras y la gente'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'twelve tunes and twenty noises',
   'doce m&uacute;sicas y veinte ruidos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'all 669, translated', 'los 669, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the hidden authors, the bribe and what was left inside',
   'los autores escondidos, el soborno y lo que qued&oacute; dentro')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the figures, who made it and the copies',
   'las cifras, qui&eacute;n lo hizo y las copias')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'
