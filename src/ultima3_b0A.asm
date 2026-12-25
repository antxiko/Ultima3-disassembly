; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 0A
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS t_juegos: Los juegos de letras: 0 mapas (y 1 y 2, sus letras que se
;   mueven), 3 calabozo, 5 fuentes, 6 marcas, 7 el Rey del Tiempo y 8 la
;   escena de salida
;   0xa000..0xa014  (20 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0A, en 0xA000: las letras de los sitios y la gente de cada lugar =====
; ----------------------------------------------------------------------
DATA_t_juegos:
	defb 03ch,0a0h	; a000
	defb 0b2h,0a3h	; a002
	defb 0f2h,0a7h	; a004
	defb 0b2h,0aah	; a006
	defb 000h,000h	; a008
	defb 027h,0b0h	; a00a
	defb 0c4h,0b2h	; a00c
	defb 0d3h,0b3h	; a00e
	defb 002h,0b7h	; a010
	defb 000h,000h	; a012

; ----------------------------------------------------------------------
; DATOS t_gente_de: Donde empieza la gente de cada lugar, del 0 al 13h (el 2 y
;   el 6 no tienen)
;   0xa014..0xa03c  (40 bytes)
DATA_t_gente_de:
	defb 069h,0bdh	; a014
	defb 0b5h,0bah	; a016
	defb 000h,000h	; a018
	defb 0b9h,0bch	; a01a
	defb 081h,0bbh	; a01c
	defb 085h,0b8h	; a01e
	defb 000h,000h	; a020
	defb 0f1h,0b9h	; a022
	defb 0e9h,0bbh	; a024
	defb 009h,0b9h	; a026
	defb 029h,0b8h	; a028
	defb 05dh,0bch	; a02a
	defb 029h,0bdh	; a02c
	defb 051h,0bah	; a02e
	defb 019h,0bbh	; a030
	defb 091h,0b9h	; a032
	defb 0e1h,0bdh	; a034
	defb 0e1h,0bdh	; a036
	defb 0e1h,0bdh	; a038
	defb 0e1h,0bdh	; a03a

; ----------------------------------------------------------------------
; DATOS juego_mapas_mide: Cuanto miden, comprimidos, los dibujos y los colores
;   0xa03c..0xa040  (4 bytes)
DATA_juego_mapas_mide:
	defb 065h,002h	; a03c
	defb 00dh,001h	; a03e

; ----------------------------------------------------------------------
; DATOS juego_mapas_dibujo: Los dibujos
;   0xa040..0xa2a5  (613 bytes)
DATA_juego_mapas_dibujo:
	defb 003h,0ffh,0ffh,0efh,089h,0ffh,001h,0fdh,08dh,0ffh,033h,000h,01fh,07fh,0f9h,0dbh	; a040  ..........3.....
	defb 06ah,01ch,000h,01eh,030h,07ch,014h,072h,068h,034h,000h,01eh,03bh,078h,05eh,064h	; a050  j...0|.rh4...x^d
	defb 02ah,01ch,000h,019h,034h,076h,05ah,04ah,02ch,074h,000h,000h,001h,021h,027h,076h	; a060  *...4vZJ,t...!'v
	defb 06dh,0cdh,0cch,000h,000h,004h,08ch,05eh,01fh,03ch,038h,0ceh,0e6h,07bh,080h,021h	; a070  m......^.<8..{.!
	defb 04ah,073h,000h,038h,028h,0bdh,00eh,004h,084h,0ceh,000h,01fh,00ch,09fh,003h,00fh	; a080  Js.8(...........
	defb 01fh,0c0h,0c0h,08fh,0d3h,0f1h,0c0h,0f0h,0f8h,003h,007h,0a0h,0c8h,070h,0a8h,0d2h	; a090  .............p..
	defb 0edh,027h,011h,00bh,001h,001h,085h,053h,0b9h,0ceh,004h,000h,000h,001h,003h,007h	; a0a0  .'.....S........
	defb 00fh,017h,02fh,0ffh,0ffh,07fh,03fh,01fh,00fh,007h,003h,05eh,0bfh,0f6h,06eh,0dah	; a0b0  ../...?....^..n.
	defb 02ah,013h,020h,046h,063h,031h,0b5h,0b7h,0d3h,06ch,020h,0ddh,000h,004h,0f0h,0c0h	; a0c0  *. Fc1...l .....
	defb 080h,00ah,080h,02ah,005h,000h,00fh,003h,001h,050h,080h,054h,003h,000h,002h,000h	; a0d0  ...*.....P.T....
	defb 082h,02ah,003h,000h,040h,000h,082h,054h,080h,000h,001h,001h,093h,000h,001h,020h	; a0e0  .*..@..T.......
	defb 084h,000h,005h,040h,000h,010h,040h,004h,081h,000h,016h,002h,000h,040h,000h,002h	; a0f0  ...@..@......@..
	defb 040h,000h,000h,008h,004h,040h,000h,008h,000h,000h,040h,000h,000h,040h,002h,000h	; a100  @....@....@..@..
	defb 000h,080h,0f7h,001h,000h,080h,07fh,001h,000h,080h,0f7h,001h,000h,080h,07fh,001h	; a110  ................
	defb 000h,080h,0f7h,001h,000h,080h,07fh,001h,000h,080h,0f7h,001h,000h,080h,07fh,002h	; a120  ................
	defb 000h,000h,084h,07fh,001h,000h,084h,0feh,001h,000h,083h,06dh,002h,000h,000h,083h	; a130  ...........m....
	defb 0b6h,0deh,000h,018h,0ffh,0ffh,0c0h,0bfh,07fh,07fh,000h,000h,0ffh,0ffh,001h,0f0h	; a140  ................
	defb 0e0h,0e0h,000h,000h,076h,076h,070h,03fh,01fh,04fh,000h,0ffh,080h,0e0h,045h,0c0h	; a150  ....vvp?.O....E.
	defb 081h,023h,007h,0ffh,01fh,00ch,008h,088h,0fch,087h,002h,002h,08fh,0d3h,061h,020h	; a160  .#............a
	defb 070h,098h,00fh,009h,003h,084h,0fch,082h,081h,0c1h,021h,011h,011h,0e0h,040h,021h	; a170  p.........!...@!
	defb 073h,08eh,004h,004h,000h,097h,037h,077h,0f7h,0f7h,0f0h,0e0h,000h,0e9h,0ech,0eeh	; a180  s.....7w........
	defb 0efh,0efh,00fh,007h,0c0h,097h,037h,077h,0f7h,0f7h,0f0h,0e0h,003h,0e9h,0ech,0eeh	; a190  ......7w........
	defb 0efh,0efh,00fh,007h,081h,001h,001h,015h,080h,01fh,005h,0c0h,0f0h,0c0h,000h,050h	; a1a0  ...............P
	defb 080h,0f0h,001h,0aah,080h,0ffh,005h,0fch,0f8h,0c8h,0c8h,0aah,080h,0ffh,024h,07fh	; a1b0  ..............$.
	defb 03fh,027h,027h,0e6h,0e7h,0f7h,0feh,07fh,0ech,098h,0f0h,0c9h,08dh,01eh,07fh,0b3h	; a1c0  ?''.............
	defb 038h,017h,00fh,0c8h,0a8h,078h,0f0h,0f0h,0f8h,0dch,03ch,019h,00bh,001h,00ch,01dh	; a1d0  8....x....<.....
	defb 00dh,01bh,013h,0deh,000h,081h,006h,003h,01fh,0c0h,080h,082h,000h,009h,0f8h,003h	; a1e0  ................
	defb 001h,000h,0f8h,09bh,09ah,0fah,0fah,080h,000h,00ch,01fh,0d9h,059h,05fh,05fh,000h	; a1f0  ............Y__.
	defb 000h,003h,00fh,03eh,0eah,0ffh,080h,056h,005h,0c0h,0f0h,07ch,057h,0ffh,080h,06ah	; a200  ...>...V...|W..j
	defb 080h,056h,005h,0ffh,07fh,003h,0ffh,007h,080h,06ah,047h,0ffh,0feh,0c0h,0ffh,0e0h	; a210  .V.......jG.....
	defb 088h,011h,022h,044h,022h,044h,088h,011h,088h,011h,022h,044h,022h,044h,088h,011h	; a220  .."D"D...."D"D..
	defb 088h,011h,022h,044h,022h,044h,088h,011h,088h,011h,022h,044h,022h,044h,088h,011h	; a230  .."D"D...."D"D..
	defb 001h,002h,002h,007h,009h,009h,006h,002h,080h,040h,070h,048h,0c8h,078h,020h,020h	; a240  .........@pH.x
	defb 001h,000h,038h,05ch,006h,006h,003h,001h,0c0h,040h,043h,08eh,098h,0b0h,0e0h,0c0h	; a250  ..8\.....@C.....
	defb 0ffh,007h,080h,000h,01bh,03eh,0f9h,08ch,080h,0f0h,0fch,03eh,01eh,00fh,09fh,098h	; a260  .....>.....>....
	defb 004h,07fh,0f8h,0f8h,08fh,031h,063h,07fh,0cch,0cfh,0feh,000h,07eh,098h,030h,037h	; a270  .....1c.....~.07
	defb 0ddh,000h,020h,00fh,000h,07fh,083h,0f8h,00ch,006h,0f8h,08fh,00fh,019h,0cch,0ceh	; a280  .. .............
	defb 0ceh,0feh,000h,087h,01ch,039h,07fh,007h,007h,003h,000h,000h,0f8h,0feh,0feh,0f7h	; a290  .....9..........
	defb 0dfh,0ffh,0feh,0bdh,0ffh	; a2a0

; ----------------------------------------------------------------------
; DATOS juego_mapas_color: Los colores
;   0xa2a5..0xa3b2  (269 bytes)
DATA_juego_mapas_color:
	defb 09dh,067h,080h,076h,004h,071h,071h,076h,016h,084h,076h,001h,016h,084h,076h,001h	; a2a5  .g.v.qqv..v...v.
	defb 016h,084h,076h,001h,016h,091h,076h,081h,016h,082h,076h,080h,016h,001h,076h,080h	; a2b5  ..v...v...v...v.
	defb 016h,080h,021h,002h,012h,012h,080h,016h,080h,021h,085h,012h,002h,016h,016h,083h	; a2c5  ..!......!......
	defb 012h,002h,016h,016h,085h,096h,085h,06dh,085h,091h,083h,09dh,002h,091h,091h,0ddh	; a2d5  .......m........
	defb 000h,080h,061h,082h,021h,080h,061h,082h,021h,001h,0d1h,084h,021h,001h,0d1h,084h	; a2e5  ..a.!.a.!...!...
	defb 021h,09dh,0cdh,080h,01ch,001h,0dch,088h,01ch,001h,0dch,080h,01ch,001h,0dch,089h	; a2f5  !...............
	defb 01ch,020h,0d0h,0d0h,0e0h,0e0h,0d0h,0e0h,020h,0e0h,0d0h,0d0h,0e0h,0e0h,0d0h,0e0h	; a305  . ...... .......
	defb 020h,0e0h,0d0h,0e0h,020h,0e0h,0d0h,0e0h,020h,0e0h,0d0h,0e0h,020h,0e0h,0d0h,0e0h	; a315   ... ... ... ...
	defb 020h,0e0h,08dh,0e1h,08dh,0c1h,0ddh,000h,080h,01dh,082h,06dh,080h,01dh,087h,06dh	; a325   ..........m...m
	defb 003h,01dh,06dh,01dh,082h,06dh,080h,01dh,09dh,016h,084h,0e1h,001h,0ech,084h,0e1h	; a335  ..m..m..........
	defb 001h,0ech,084h,0e1h,001h,0ech,084h,0e1h,001h,0ech,085h,0f1h,080h,031h,086h,0f1h	; a345  .............1..
	defb 081h,0f4h,081h,0f1h,081h,0f4h,09dh,0f1h,0ddh,000h,082h,0d6h,003h,0c6h,06ch,06ch	; a355  ..............ll
	defb 082h,0d6h,003h,0c6h,06ch,06ch,084h,0dch,001h,0d6h,084h,0dch,001h,0d6h,082h,0f1h	; a365  ....ll..........
	defb 001h,041h,084h,0f1h,001h,041h,083h,0f1h,081h,041h,081h,0f1h,081h,041h,09dh,0f3h	; a375  .A...A...A...A..
	defb 09dh,0f6h,083h,0c1h,002h,0cdh,0cdh,084h,0c1h,080h,0cdh,002h,0c1h,0c1h,080h,0cdh	; a385  ................
	defb 003h,0c1h,0cdh,0cdh,080h,0c1h,080h,0cdh,0ddh,000h,080h,0c1h,081h,0cdh,080h,0c1h	; a395  ................
	defb 081h,0cdh,002h,0c1h,0c1h,080h,0cdh,08ah,0c1h,09dh,0d1h,09dh,011h	; a3a5  .............

; ----------------------------------------------------------------------
; DATOS mueve_0: Las letras que se mueven, primer cuadro: 544 bytes de dibujo
;   y 544 de color
;   0xa3b2..0xa7f2  (1088 bytes)
DATA_mueve_0:
	defb 004h,080h,009h,012h,054h,014h,050h,048h	; a3b2  ....T.PH
	defb 002h,0d0h,001h,078h,084h,030h,009h,004h	; a3ba  ...x.0..
	defb 020h,010h,08ch,021h,00eh,000h,00bh,040h	; a3c2   ..!...@
	defb 012h,00ah,02ah,028h,04ah,090h,004h,020h	; a3ca  ..*(J..
	defb 001h,002h,005h,04fh,05fh,05fh,03fh,03fh	; a3d2  ...O__??
	defb 000h,01ch,0e0h,0f8h,0fch,0fah,0fdh,0fch	; a3da  ........
	defb 03fh,0bfh,05fh,03fh,00fh,003h,01ch,000h	; a3e2  ?._?....
	defb 0fch,0fch,0fch,0fah,0fah,0d2h,020h,040h	; a3ea  ...... @
	defb 000h,0c0h,000h,000h,007h,01dh,000h,000h	; a3f2  ........
	defb 060h,000h,000h,000h,000h,098h,000h,000h	; a3fa  `.......
	defb 000h,030h,000h,000h,03ch,066h,000h,000h	; a402  .0..<f..
	defb 030h,078h,08ch,000h,000h,006h,0c0h,000h	; a40a  0x......
	defb 000h,0c0h,000h,000h,007h,01dh,000h,000h	; a412  ........
	defb 060h,000h,000h,000h,000h,098h,000h,000h	; a41a  `.......
	defb 040h,022h,004h,010h,049h,026h,0dah,06dh	; a422  @"..I&.m
	defb 030h,044h,010h,042h,028h,056h,0f5h,0deh	; a42a  0D.B(V..
	defb 040h,0d0h,0a0h,048h,0a0h,084h,040h,0a8h	; a432  @..H..@.
	defb 060h,000h,000h,000h,000h,098h,000h,000h	; a43a  `.......
	defb 0c0h,0d0h,044h,0a0h,0d0h,0a2h,088h,040h	; a442  ..D....@
	defb 030h,078h,08ch,000h,000h,006h,0c0h,000h	; a44a  0x......
	defb 077h,0dbh,066h,0a9h,040h,010h,004h,000h	; a452  w.f.@...
	defb 06eh,0b7h,04dh,022h,008h,080h,010h,000h	; a45a  n.M"....
	defb 000h,030h,000h,000h,03ch,066h,000h,000h	; a462  .0..<f..
	defb 030h,078h,08ch,000h,000h,006h,0c0h,000h	; a46a  0x......
	defb 000h,0c0h,000h,000h,007h,01dh,000h,000h	; a472  ........
	defb 002h,00bh,027h,005h,00bh,082h,013h,007h	; a47a  ..'.....
	defb 000h,030h,000h,000h,03ch,066h,000h,000h	; a482  .0..<f..
	defb 029h,005h,002h,00bh,005h,013h,047h,00ah	; a48a  ).....G.
	defb 064h,0d0h,0a2h,088h,0c0h,050h,0c8h,0a0h	; a492  d....P..
	defb 060h,000h,000h,000h,000h,098h,000h,000h	; a49a  `.......
	defb 0d2h,0e0h,044h,0b0h,0c9h,0a6h,0dah,06dh	; a4a2  ..D....m
	defb 030h,044h,010h,042h,028h,056h,0f5h,0deh	; a4aa  0D.B(V..
	defb 07bh,0d6h,0a3h,04ah,0a1h,084h,040h,0a8h	; a4b2  {..J..@.
	defb 07eh,0ebh,037h,048h,002h,098h,000h,000h	; a4ba  ~.7H....
	defb 0c0h,0d0h,044h,0a0h,0d0h,0a2h,088h,040h	; a4c2  ..D....@
	defb 030h,078h,08ch,000h,000h,006h,0c0h,000h	; a4ca  0x......
	defb 077h,0dbh,066h,0a9h,040h,010h,004h,000h	; a4d2  w.f.@...
	defb 06eh,0b7h,04dh,026h,00bh,085h,013h,002h	; a4da  n.M&....
	defb 000h,030h,000h,000h,03ch,066h,000h,000h	; a4e2  .0..<f..
	defb 025h,003h,00bh,005h,042h,017h,00bh,006h	; a4ea  %...B...
	defb 000h,0c0h,000h,000h,007h,01dh,000h,000h	; a4f2  ........
	defb 002h,00bh,027h,005h,00bh,082h,013h,007h	; a4fa  ..'.....
	defb 000h,030h,004h,040h,011h,06ah,0dfh,07bh	; a502  .0.@.j.{
	defb 029h,085h,012h,083h,025h,0dbh,05fh,0eeh	; a50a  )...%._.
	defb 06fh,0d9h,0a5h,050h,002h,000h,020h,00ch	; a512  o..P.. .
	defb 076h,09dh,052h,025h,000h,010h,0c0h,006h	; a51a  v.R%....
	defb 012h,040h,004h,010h,049h,026h,0dah,06dh	; a522  .@..I&.m
	defb 020h,004h,010h,042h,028h,056h,0f5h,0deh	; a52a   ..B(V..
	defb 040h,0d0h,0a0h,048h,0a0h,084h,040h,0a8h	; a532  @..H..@.
	defb 006h,00dh,023h,005h,002h,013h,005h,003h	; a53a  ..#.....
	defb 0c0h,0d0h,044h,0a0h,0d0h,0a2h,088h,040h	; a542  ..D....@
	defb 025h,003h,00bh,002h,041h,007h,013h,006h	; a54a  %...A...
	defb 06fh,0d9h,0e5h,050h,0e8h,0c2h,0a0h,044h	; a552  o..P...D
	defb 076h,09dh,052h,025h,000h,010h,0c0h,006h	; a55a  v.R%....
	defb 0a2h,0d0h,0a4h,050h,0d9h,0a6h,0dah,06dh	; a562  ...P...m
	defb 020h,004h,010h,042h,028h,056h,0f5h,0deh	; a56a   ..B(V..
	defb 076h,0ddh,0b2h,058h,0e5h,090h,042h,0a8h	; a572  v..X..B.
	defb 0f6h,0dfh,0b7h,04bh,016h,053h,005h,003h	; a57a  ...K.S..
	defb 0c0h,0d0h,044h,0a0h,0d0h,0a0h,088h,040h	; a582  ..D....@
	defb 025h,003h,00bh,002h,041h,007h,013h,006h	; a58a  %...A...
	defb 06eh,0b9h,04ah,0a4h,000h,008h,003h,060h	; a592  n.J....`
	defb 0f6h,09bh,0a7h,00ah,017h,043h,005h,022h	; a59a  .....C."
	defb 004h,020h,008h,042h,014h,06ah,0afh,07bh	; a5a2  . .B.j.{
	defb 045h,00bh,025h,00ah,09bh,065h,05bh,0b6h	; a5aa  E.%..e[.
	defb 040h,088h,0a0h,0d0h,0a0h,044h,0d0h,0c0h	; a5b2  @....D..
	defb 006h,013h,007h,041h,002h,00bh,003h,025h	; a5ba  ...A...%
	defb 0a8h,042h,090h,0e5h,058h,0b2h,0ddh,076h	; a5c2  .B..X..v
	defb 003h,005h,053h,016h,04bh,0b7h,0dfh,0f6h	; a5ca  ..S.K...
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a5d2  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a5da  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a5e2  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a5ea  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; a5f2  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; a5fa  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; a602  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; a60a  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a612  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a61a  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a622  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a62a  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a632  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a63a  44444444
	defb 034h,034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a642  44......
	defb 034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a64a  4.......
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a652  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a65a  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a662  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a66a  44444444
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h	; a672  .......4
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h	; a67a  .......4
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a682  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a68a  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a692  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a69a  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a6a2  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a6aa  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a6b2  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a6ba  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a6c2  ........
	defb 034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a6ca  4.......
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a6d2  ........
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,034h,034h,034h	; a6da  .....444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a6e2  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a6ea  44444444
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h	; a6f2  .......4
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a6fa  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a702  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a70a  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a712  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a71a  ........
	defb 034h,034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a722  44......
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a72a  ........
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h	; a732  .......4
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,034h,034h	; a73a  ......44
	defb 034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a742  4.......
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a74a  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a752  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a75a  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a762  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a76a  ........
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a772  ........
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,034h,034h	; a77a  ......44
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a782  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a78a  ........
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a792  ........
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a79a  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a7a2  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a7aa  ........
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,034h,034h	; a7b2  ......44
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a7ba  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a7c2  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a7ca  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a7d2  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a7da  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a7e2  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a7ea  ........

; ----------------------------------------------------------------------
; DATOS mueve_1: El segundo cuadro: 352 y 352
;   0xa7f2..0xaab2  (704 bytes)
DATA_mueve_1:
	defb 020h,00ch,042h,004h,005h,015h,014h,012h	; a7f2   .B.....
	defb 050h,004h,001h,0a0h,000h,058h,084h,030h	; a7fa  P....X.0
	defb 00ch,021h,01ah,000h,005h,080h,020h,00dh	; a802  .!.... .
	defb 048h,028h,088h,0a0h,020h,042h,00bh,004h	; a80a  H(.. B..
	defb 0ffh,0fbh,0f7h,0f5h,0d6h,0dah,0d0h,0e8h	; a812  ........
	defb 0ffh,0ffh,09fh,07fh,0a3h,05dh,017h,02fh	; a81a  .....]./
	defb 0f4h,0e8h,0bah,0c5h,0feh,0f1h,0ffh,0ffh	; a822  ........
	defb 017h,00bh,05bh,06bh,0afh,0efh,0dfh,0ffh	; a82a  ..[k....
	defb 000h,000h,060h,006h,00eh,019h,000h,000h	; a832  ..`.....
	defb 000h,030h,000h,000h,000h,080h,00ch,000h	; a83a  .0......
	defb 060h,000h,000h,018h,03ch,066h,000h,000h	; a842  `...<f..
	defb 000h,038h,0ceh,000h,000h,060h,00ch,000h	; a84a  .8...`..
	defb 000h,000h,060h,006h,00fh,019h,080h,000h	; a852  ..`.....
	defb 000h,0c0h,000h,000h,00ch,080h,000h,018h	; a85a  ........
	defb 001h,010h,004h,010h,049h,026h,0dah,06dh	; a862  ....I&.m
	defb 000h,044h,010h,042h,028h,056h,0f5h,0deh	; a86a  .D.B(V..
	defb 040h,0d0h,0a0h,048h,0a0h,084h,040h,0a8h	; a872  @..H..@.
	defb 000h,030h,000h,000h,00ch,000h,000h,040h	; a87a  .0.....@
	defb 0c0h,0d0h,044h,0a0h,0d0h,0a2h,088h,040h	; a882  ..D....@
	defb 000h,038h,0c6h,000h,000h,060h,00ch,000h	; a88a  .8...`..
	defb 077h,0dbh,066h,0a9h,040h,010h,004h,000h	; a892  w.f.@...
	defb 06eh,0b7h,04dh,022h,008h,080h,010h,000h	; a89a  n.M"....
	defb 018h,000h,000h,018h,038h,064h,000h,000h	; a8a2  ....8d..
	defb 000h,038h,0c6h,000h,000h,060h,00ch,000h	; a8aa  .8...`..
	defb 000h,000h,060h,006h,00fh,019h,000h,000h	; a8b2  ..`.....
	defb 002h,00bh,027h,005h,00bh,082h,013h,007h	; a8ba  ..'.....
	defb 018h,000h,000h,030h,078h,0cch,000h,000h	; a8c2  ...0x...
	defb 029h,005h,002h,00bh,005h,013h,047h,00ah	; a8ca  ).....G.
	defb 064h,0d0h,0a2h,088h,0c0h,050h,0c8h,0a0h	; a8d2  d....P..
	defb 000h,018h,000h,000h,030h,000h,040h,018h	; a8da  ....0.@.
	defb 0d2h,0e0h,044h,0b0h,0c9h,0a6h,0dah,06dh	; a8e2  ..D....m
	defb 000h,044h,010h,042h,028h,056h,0f5h,0deh	; a8ea  .D.B(V..
	defb 07bh,0d6h,0a3h,04ah,0a1h,084h,040h,0a8h	; a8f2  {..J..@.
	defb 07eh,0ebh,037h,048h,002h,000h,00ch,080h	; a8fa  ~.7H....
	defb 0c0h,0d0h,044h,0a0h,0d0h,0a2h,088h,040h	; a902  ..D....@
	defb 000h,03ch,0c6h,000h,000h,060h,00ch,000h	; a90a  .<...`..
	defb 077h,0dbh,066h,0a9h,040h,010h,004h,000h	; a912  w.f.@...
	defb 06eh,0b7h,04dh,026h,00bh,085h,013h,002h	; a91a  n.M&....
	defb 018h,000h,000h,030h,078h,0c4h,000h,000h	; a922  ...0x...
	defb 025h,003h,00bh,005h,042h,017h,00bh,006h	; a92a  %...B...
	defb 000h,000h,060h,006h,00eh,019h,000h,000h	; a932  ..`.....
	defb 002h,00bh,027h,005h,00bh,082h,013h,007h	; a93a  ..'.....
	defb 018h,000h,004h,040h,011h,06ah,0dfh,07bh	; a942  ...@.j.{
	defb 029h,085h,012h,083h,025h,0dbh,05fh,0eeh	; a94a  )...%._.
	defb 0f4h,034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a952  .4......
	defb 034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a95a  4.......
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h	; a962  .......4
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h,0f4h	; a96a  ......4.
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; a972  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; a97a  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; a982  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; a98a  aaaaaaaa
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a992  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a99a  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a9a2  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a9aa  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a9b2  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a9ba  44444444
	defb 034h,034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a9c2  44......
	defb 034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; a9ca  4.......
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a9d2  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a9da  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; a9e2  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; a9ea  44444444
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h	; a9f2  .......4
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h	; a9fa  .......4
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; aa02  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; aa0a  44444444
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; aa12  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aa1a  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; aa22  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aa2a  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aa32  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; aa3a  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; aa42  ........
	defb 034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f1h	; aa4a  4.......
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aa52  ........
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,034h,034h,034h	; aa5a  .....444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aa62  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; aa6a  44444444
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h	; aa72  .......4
	defb 0f1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aa7a  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; aa82  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aa8a  ........
	defb 034h,034h,034h,034h,034h,034h,034h,034h	; aa92  44444444
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aa9a  ........
	defb 034h,034h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aaa2  44......
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; aaaa  ........

; ----------------------------------------------------------------------
; DATOS juego_calabozo_mide: Cuanto miden, comprimidos, los dibujos y los
;   colores
;   0xaab2..0xaab6  (4 bytes)
DATA_juego_calabozo_mide:
	defb 0d0h,003h	; aab2
	defb 0a1h,001h	; aab4

; ----------------------------------------------------------------------
; DATOS juego_calabozo_dibujo: Los dibujos
;   0xaab6..0xae86  (976 bytes)
DATA_juego_calabozo_dibujo:
	defb 008h,080h,0c0h,060h,0d0h,038h,0ech,056h,03fh,085h,000h,07fh,082h,038h,05eh,0fah	; aab6  ...`.8.V?....8^.
	defb 0ffh,04dh,01eh,003h,080h,0c0h,060h,070h,0a8h,00ch,03eh,077h,001h,003h,006h,00bh	; aac6  .M....`p..>w....
	defb 01ch,037h,06ah,0fch,001h,003h,006h,00eh,015h,030h,07ch,0eeh,041h,01ch,07ah,05fh	; aad6  .7j......0|.A.z_
	defb 0ffh,0b2h,078h,0c0h,078h,0bch,0a4h,0f9h,05fh,006h,033h,006h,0fdh,01eh,06ch,01eh	; aae6  ..x.x..._.3...l.
	defb 08ah,080h,03ch,00bh,080h,038h,05eh,0fah,0ffh,04dh,01eh,003h,0f8h,01fh,06dh,026h	; aaf6  ..<..8^..M....m&
	defb 08ch,000h,038h,076h,078h,0bch,0a4h,0f9h,05fh,006h,033h,006h,0fdh,01eh,06ch,01eh	; ab06  ..8vx..._.3...l.
	defb 08ah,080h,03ch,00bh,080h,038h,05eh,0fah,0ffh,04dh,01eh,003h,0f8h,01fh,06dh,026h	; ab16  ..<..8^..M....m&
	defb 08ch,000h,038h,076h,0bfh,078h,036h,078h,051h,001h,03ch,0d0h,01eh,03dh,025h,09fh	; ab26  ..8v.x6xQ.<..=%.
	defb 0fah,060h,0cch,060h,01fh,0f8h,0b6h,064h,031h,000h,01ch,019h,06eh,001h,01ch,07ah	; ab36  .`.`...d1...n..z
	defb 05fh,0ffh,0b2h,078h,0c0h,078h,0bch,0a4h,0f9h,05fh,006h,031h,007h,0fdh,01eh,06ch	; ab46  _..x.x..._.1...l
	defb 008h,050h,0a0h,0c0h,080h,0d5h,000h,07fh,083h,03eh,05ch,078h,0b0h,0a0h,0c0h,080h	; ab56  .P.......>\x....
	defb 0bfh,078h,036h,010h,00ah,005h,003h,001h,01eh,03dh,025h,09fh,0fah,060h,08ch,0e0h	; ab66  .x6......=%..`..
	defb 0c1h,07ch,03ah,01eh,00dh,005h,003h,001h,080h,0c0h,040h,030h,078h,0bch,06ah,007h	; ab76  .|:.......@0x.j.
	defb 099h,0bdh,028h,007h,06fh,0f5h,057h,023h,080h,0c0h,0e0h,030h,0a8h,098h,026h,077h	; ab86  ..(.o.W#...0..&w
	defb 001h,003h,002h,00ch,01eh,03dh,056h,0e0h,001h,003h,007h,00ch,015h,019h,064h,0eeh	; ab96  .....=V.......d.
	defb 099h,0bdh,014h,0e0h,0f6h,0afh,0eah,0c4h,068h,0bch,058h,007h,01bh,03eh,02bh,005h	; aba6  ........h.X..>+.
	defb 0bch,050h,00eh,01eh,0afh,086h,010h,043h,098h,0bch,028h,007h,06fh,0f5h,057h,023h	; abb6  .P.....C..(.o.W#
	defb 0e7h,077h,055h,023h,08eh,080h,02ch,076h,070h,03fh,076h,00eh,001h,078h,0feh,06dh	; abc6  .wU#..,vp?v..x.m
	defb 08eh,070h,0ffh,0ddh,02eh,080h,01ch,029h,07eh,0b0h,00eh,07fh,056h,00dh,0b0h,0fch	; abd6  .p.....)~...V...
	defb 01eh,06eh,01ch,061h,0feh,0f7h,08eh,060h,0feh,03dh,00ah,070h,078h,0f5h,061h,008h	; abe6  .n.a...`.=.px.a.
	defb 0c2h,016h,03dh,01ah,0e0h,0d8h,07ch,0d4h,0a0h,0e7h,0eeh,0aah,0c4h,071h,001h,034h	; abf6  ..=...|......q.4
	defb 06eh,0d5h,000h,07fh,019h,03dh,014h,0e0h,0f6h,0afh,0eah,0c4h,068h,0bch,058h,007h	; ac06  n....=......h.X.
	defb 01bh,0beh,02bh,005h,0bfh,016h,064h,030h,0b0h,060h,0c0h,000h,098h,0beh,02ch,008h	; ac16  ..+...d0.`....,.
	defb 050h,0e0h,0c0h,080h,0fdh,068h,026h,00ch,00dh,006h,003h,000h,016h,03dh,01ah,0e0h	; ac26  P....h&......=..
	defb 0d8h,07dh,0d4h,0a0h,019h,07dh,034h,010h,00ah,007h,003h,001h,080h,040h,0a0h,070h	; ac36  .}...}4......@.p
	defb 078h,0dch,062h,09dh,0bdh,028h,007h,065h,0f1h,056h,007h,073h,080h,0c0h,060h,090h	; ac46  x.b..(.e.V.s..`.
	defb 0a8h,06ch,076h,055h,001h,002h,005h,00eh,01eh,03bh,046h,0b9h,001h,003h,006h,009h	; ac56  .lvU......F.....
	defb 015h,036h,06eh,0aah,0bdh,014h,0e0h,0a6h,08fh,06ah,0e0h,0ceh,0aah,058h,001h,033h	; ac66  .6n......j...X.3
	defb 07ah,02bh,000h,09dh,030h,00ch,09ch,0d3h,0c6h,010h,033h,0b7h,0bdh,028h,007h,065h	; ac76  z+..0.....3..(.e
	defb 0f1h,056h,007h,029h,073h,0a3h,019h,03ah,086h,0aeh,06ch,073h,055h,00ch,030h,039h	; ac86  .V.)s..:..lsU.09
	defb 0cbh,063h,008h,0cch,0edh,055h,01ah,080h,0cch,05eh,0d4h,000h,0b9h,0c5h,098h,05ch	; ac96  .c...U...^.....\
	defb 061h,075h,036h,0ceh,0aah,0bdh,014h,0e0h,0a6h,08fh,06ah,0e0h,0ceh,0d5h,000h,045h	; aca6  au6.......j....E
	defb 0aah,058h,001h,033h,07ah,02bh,000h,09dh,032h,00eh,094h,0d8h,0d0h,020h,0c0h,080h	; acb6  .X.3z+..2.... ..
	defb 0bdh,02ah,004h,058h,0f0h,060h,040h,080h,04ch,070h,029h,01bh,00bh,004h,003h,001h	; acc6  .*.X.`@.Lp).....
	defb 055h,01ah,080h,0cch,05eh,0d4h,000h,0b9h,0bdh,054h,020h,01ah,00fh,006h,002h,001h	; acd6  U...^....T .....
	defb 09ah,07dh,03eh,01fh,00eh,007h,003h,001h,018h,0ffh,099h,081h,081h,042h,03ch,000h	; ace6  .}>..........B<.
	defb 008h,03eh,02ah,022h,01ch,088h,000h,048h,059h,0beh,07ch,0f8h,070h,0e0h,0c0h,080h	; acf6  .>*"...HY.|.p...
	defb 0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h,0ffh,07fh,03fh,01fh,00fh,007h,003h,001h	; ad06  ..........?.....
	defb 07bh,03fh,01dh,00fh,005h,003h,001h,000h,0deh,0fch,0b8h,0f0h,0a0h,0c0h,080h,000h	; ad16  {?..............
	defb 06dh,03fh,016h,00fh,007h,003h,001h,000h,0b6h,0fch,068h,0f0h,0e0h,0c0h,080h,000h	; ad26  m?........h.....
	defb 0b5h,07fh,03bh,01eh,00fh,007h,003h,001h,0adh,0feh,0dch,078h,0f0h,0e0h,0c0h,080h	; ad36  ...........x....
	defb 085h,00eh,002h,000h,000h,080h,0ffh,0d8h,000h,085h,070h,00ah,06eh,0aeh,0aeh,0eeh	; ad46  ..........p.n...
	defb 04eh,00eh,02eh,00eh,0fdh,000h,080h,0ffh,01ah,000h,03ch,00bh,08eh,02eh,04eh,0eeh	; ad56  N.........<...N.
	defb 0eeh,04eh,00eh,00eh,078h,000h,0a4h,0ffh,0ffh,000h,033h,006h,077h,076h,074h,076h	; ad66  .N..x.....3.wvtv
	defb 072h,070h,074h,080h,077h,00ch,075h,076h,074h,070h,070h,076h,000h,000h,07fh,03fh	; ad76  rpt.w.uvtppv...?
	defb 07fh,07fh,081h,000h,00eh,0feh,0f0h,0e0h,0e0h,000h,000h,076h,076h,070h,03fh,01fh	; ad86  ...........vvp?.
	defb 040h,000h,000h,080h,0e0h,005h,0c0h,080h,0dch,0f0h,000h,085h,060h,085h,006h,020h	; ad96  @...........`..
	defb 060h,06fh,060h,06fh,06fh,060h,06eh,06dh,086h,076h,006h,0f6h,0f6h,006h,016h,076h	; ada6  `o`oo`nm.v.....v
	defb 060h,06eh,06fh,066h,06dh,060h,06ch,06eh,066h,016h,066h,0f6h,0f6h,086h,066h,0f6h	; adb6  `nofm`lnf.f...f.
	defb 080h,010h,001h,017h,081h,010h,080h,008h,001h,0e8h,081h,008h,008h,0c0h,0b0h,028h	; adc6  ...............(
	defb 007h,06fh,0f5h,057h,023h,081h,000h,004h,0c0h,0c0h,02ch,077h,0d5h,000h,00ch,068h	; add6  .o.W#.....,w...h
	defb 0bch,058h,007h,01bh,0bch,030h,0c0h,0bfh,01ch,060h,040h,085h,000h,010h,003h,003h	; ade6  .X...0...`@.....
	defb 034h,0eeh,003h,00dh,014h,0e0h,0f6h,0afh,0eah,0c4h,0fdh,038h,006h,002h,081h,000h	; adf6  4..........8....
	defb 010h,016h,03dh,01ah,0e0h,0d8h,03dh,00ch,003h,0c0h,070h,01ch,06bh,0f1h,056h,007h	; ae06  ..=...=...p.k.V.
	defb 073h,081h,000h,010h,0c0h,0b0h,07ch,057h,0aah,058h,001h,033h,07bh,024h,030h,0c0h	; ae16  s.....|W.X.3{$0.
	defb 033h,008h,0b0h,040h,085h,000h,010h,003h,00dh,03eh,0eah,003h,00eh,038h,0d6h,08fh	; ae26  3..@.....>...8..
	defb 06ah,0e0h,0ceh,0cch,010h,00dh,002h,081h,000h,008h,055h,01ah,080h,0cch,0deh,024h	; ae36  j.........U....$
	defb 00ch,003h,085h,0ffh,080h,081h,001h,085h,084h,081h,001h,085h,081h,081h,00eh,024h	; ae46  ...............$
	defb 024h,03ch,024h,03ch,024h,07eh,000h,000h,07eh,024h,03ch,024h,03ch,081h,024h,007h	; ae56  $<$<$~..~$<$<.$.
	defb 03ch,024h,03ch,024h,03ch,024h,038h,080h,044h,004h,018h,010h,000h,010h,0d5h,000h	; ae66  <$<$<$8.D.......
	defb 080h,060h,002h,06fh,06fh,080h,060h,080h,006h,002h,0f6h,0f6h,080h,006h,085h,0ffh	; ae76  .`.oo.`.........

; ----------------------------------------------------------------------
; DATOS juego_calabozo_color: Los colores
;   0xae86..0xb027  (417 bytes)
DATA_juego_calabozo_color:
	defb 081h,0a1h,087h,091h,006h,0a1h,091h,091h,0a1h,0a1h,09ah,081h,091h,089h,0a1h,081h	; ae86  ................
	defb 091h,085h,0a1h,004h,091h,0a1h,0a1h,09ah,081h,091h,004h,0a1h,0a1h,09ah,09ah,081h	; ae96  ................
	defb 091h,001h,09ah,082h,091h,002h,0a1h,0a9h,080h,0a1h,001h,09ah,081h,091h,001h,09ah	; aea6  ................
	defb 082h,091h,006h,0a1h,0a1h,091h,091h,099h,099h,081h,091h,001h,099h,083h,091h,001h	; aeb6  ................
	defb 099h,080h,091h,001h,099h,081h,091h,001h,099h,084h,091h,001h,09ah,082h,091h,006h	; aec6  ................
	defb 0a1h,0a9h,0a1h,0a1h,09ah,09ah,081h,091h,001h,09ah,082h,091h,082h,0a1h,001h,09ah	; aed6  ................
	defb 081h,091h,004h,0a1h,0a1h,09ah,09ah,081h,091h,001h,09ah,084h,091h,0d5h,000h,080h	; aee6  ................
	defb 0a1h,082h,091h,001h,09ah,084h,091h,004h,0a1h,0a1h,09ah,09ah,081h,091h,080h,0a1h	; aef6  ................
	defb 082h,091h,004h,0a1h,091h,091h,0a1h,081h,091h,004h,0a1h,091h,091h,0a1h,087h,091h	; af06  ................
	defb 006h,0a1h,091h,0a1h,091h,091h,0a1h,087h,091h,006h,0a1h,091h,0a1h,091h,091h,0a1h	; af16  ................
	defb 081h,091h,004h,0a1h,091h,091h,0a1h,083h,091h,001h,0a1h,081h,091h,005h,0a1h,0a1h	; af26  ................
	defb 091h,091h,0a1h,087h,091h,003h,0a1h,091h,0a1h,080h,091h,002h,0a1h,0a1h,080h,091h	; af36  ................
	defb 001h,0a1h,081h,091h,004h,0a1h,091h,091h,0a1h,080h,091h,001h,0a1h,081h,091h,001h	; af46  ................
	defb 0a1h,080h,091h,001h,0a1h,080h,091h,001h,0a1h,081h,091h,005h,0a1h,0a1h,091h,091h	; af56  ................
	defb 0a1h,087h,091h,002h,0a1h,091h,0d5h,000h,004h,0a1h,091h,091h,0a1h,081h,091h,004h	; af66  ................
	defb 0a1h,091h,091h,0a1h,088h,091h,001h,0a1h,08ch,091h,005h,0a1h,0a1h,091h,091h,0a1h	; af76  ................
	defb 0f9h,091h,0d5h,000h,0aeh,091h,002h,0a8h,0a8h,082h,098h,095h,0a8h,003h,091h,0a8h	; af86  ................
	defb 0a8h,082h,098h,08dh,081h,080h,098h,001h,018h,084h,098h,001h,018h,082h,098h,002h	; af96  ................
	defb 018h,0a8h,081h,098h,004h,0a8h,098h,018h,0a8h,081h,098h,006h,0a8h,091h,018h,098h	; afa6  ................
	defb 098h,018h,080h,098h,005h,091h,018h,098h,098h,018h,080h,098h,087h,091h,003h,0aah	; afb6  ................
	defb 091h,088h,080h,091h,0d5h,000h,08dh,091h,008h,099h,091h,0aah,099h,088h,091h,091h	; afc6  ................
	defb 099h,087h,091h,003h,0aah,099h,081h,090h,091h,080h,041h,082h,0f4h,080h,041h,087h	; afd6  ..........A...A.
	defb 0f4h,003h,014h,0f4h,041h,082h,0f4h,080h,041h,0bdh,091h,004h,0a1h,091h,091h,0a1h	; afe6  ....A...A.......
	defb 087h,091h,002h,0a1h,091h,0d5h,000h,004h,0a1h,091h,091h,0a1h,088h,091h,001h,0a1h	; aff6  ................
	defb 083h,091h,006h,0a1h,091h,0a1h,091h,091h,0a1h,088h,091h,005h,0a1h,0a1h,091h,091h	; b006  ................
	defb 0a1h,0c1h,091h,08dh,081h,085h,089h,095h,081h,085h,091h,0d5h,000h,08dh,091h,085h	; b016  ................
	defb 011h	; b026

; ----------------------------------------------------------------------
; DATOS juego_fuentes_mide: Cuanto miden, comprimidos, los dibujos y los
;   colores
;   0xb027..0xb02b  (4 bytes)
DATA_juego_fuentes_mide:
	defb 0e1h,001h	; b027
	defb 0b8h,000h	; b029

; ----------------------------------------------------------------------
; DATOS juego_fuentes_dibujo: Los dibujos
;   0xb02b..0xb20c  (481 bytes)
DATA_juego_fuentes_dibujo:
	defb 086h,000h,007h,022h,02ah,022h,02ah,0e3h,008h,05dh,085h,000h,008h,008h,0e3h,022h	; b02b  ..."*"*..]....."
	defb 02ah,022h,02ah,022h,01ch,082h,000h,00eh,080h,000h,080h,001h,003h,00fh,0bch,0f0h	; b03b  *"*"............
	defb 0c0h,0c0h,0e0h,080h,080h,001h,080h,003h,007h,001h,000h,0f8h,07eh,0beh,0ceh,0f0h	; b04b  ............~...
	defb 080h,0ffh,008h,080h,0c0h,0f0h,03dh,00fh,003h,003h,007h,085h,000h,005h,01fh,07eh	; b05b  ......=........~
	defb 07dh,073h,00fh,080h,0ffh,003h,000h,000h,080h,080h,0c0h,001h,080h,082h,000h,00ch	; b06b  }s..............
	defb 0e0h,0f8h,0fch,0fch,01ch,01ch,03eh,07fh,007h,01fh,03fh,03fh,084h,0fch,001h,0f8h	; b07b  ......>...??....
	defb 084h,03fh,001h,01fh,080h,000h,003h,001h,0f8h,0feh,080h,0ffh,007h,07fh,03fh,09fh	; b08b  .?............?.
	defb 040h,040h,020h,020h,083h,0ffh,002h,0fdh,0f9h,085h,090h,008h,0ffh,0feh,0feh,0e9h	; b09b  @@  ............
	defb 002h,002h,004h,004h,080h,000h,005h,080h,01fh,07fh,0ffh,0ffh,085h,008h,083h,0ffh	; b0ab  ................
	defb 002h,0bfh,09fh,085h,0f8h,085h,01fh,002h,0f8h,070h,083h,000h,002h,01fh,00eh,082h	; b0bb  .........p......
	defb 01ch,019h,008h,0f9h,0f9h,0f1h,0f3h,0f3h,0e3h,0e7h,0c7h,090h,090h,098h,088h,08ch	; b0cb  ................
	defb 084h,086h,082h,08fh,01fh,03fh,07fh,0feh,0fch,00fh,007h,083h,002h,012h,000h,000h	; b0db  .....?..........
	defb 008h,008h,018h,010h,030h,020h,060h,040h,09fh,09fh,08fh,0cfh,0cfh,0c7h,0e7h,0e3h	; b0eb  ....0 `@........
	defb 083h,040h,01fh,000h,000h,0f1h,0f8h,0fch,0feh,07fh,03fh,0f0h,0e0h,000h,0fch,0f9h	; b0fb  .@........?.....
	defb 0f7h,00fh,0cfh,0d7h,0bah,000h,07eh,03eh,0beh,0c0h,080h,000h,000h,03ch,07ch,078h	; b10b  ......~>.....<|x
	defb 078h,000h,080h,078h,086h,000h,005h,07eh,07ch,07dh,003h,001h,080h,000h,007h,03fh	; b11b  x..x...~|}.....?
	defb 09fh,0efh,0f0h,0f3h,0ebh,05dh,085h,000h,005h,03ch,03eh,01eh,01eh,000h,080h,01eh	; b12b  .....]...<>.....
	defb 001h,000h,080h,0feh,001h,000h,080h,0efh,001h,000h,080h,0feh,001h,000h,080h,0efh	; b13b  ................
	defb 001h,000h,080h,0feh,001h,000h,080h,0efh,001h,000h,080h,0feh,001h,000h,080h,0efh	; b14b  ................
	defb 003h,078h,078h,000h,082h,078h,085h,000h,003h,078h,078h,000h,082h,078h,08dh,000h	; b15b  .xx..x...xx..x..
	defb 003h,01eh,01eh,000h,082h,01eh,085h,000h,003h,01eh,01eh,000h,082h,01eh,005h,000h	; b16b  ................
	defb 03eh,07eh,0feh,003h,080h,0f8h,050h,000h,0f8h,0fch,0feh,000h,07fh,03fh,03fh,007h	; b17b  >~....P......??.
	defb 0fch,0e4h,0f7h,002h,0ebh,06bh,02dh,0c0h,02fh,04fh,08fh,040h,08fh,0aeh,06ch,0ffh	; b18b  .....k-./O.@..l.
	defb 082h,030h,07eh,0feh,0feh,07eh,000h,07fh,001h,0fch,0feh,07eh,03fh,08eh,0c1h,0ffh	; b19b  .0~..~.....~?...
	defb 0f0h,0e7h,0efh,007h,0e0h,0f6h,0ffh,00fh,02fh,0f7h,0f3h,0f0h,0e6h,00fh,0bfh,0ffh	; b1ab  ......../.......
	defb 082h,030h,07eh,0feh,0feh,07eh,000h,07fh,000h,0fch,0f8h,070h,020h,080h,080h,0ffh	; b1bb  .0~..~.....p ...
	defb 0f0h,0e4h,0e8h,000h,0e0h,0c0h,080h,085h,000h,010h,0ffh,002h,030h,01eh,00eh,006h	; b1cb  ............0...
	defb 002h,000h,07fh,001h,0fch,0feh,07eh,03fh,08eh,0c1h,085h,000h,008h,00fh,02fh,037h	; b1db  ......~?....../7
	defb 013h,000h,006h,003h,001h,09dh,000h,008h,00eh,05fh,07fh,07fh,0e0h,0f8h,0fch,0fch	; b1eb  ........._......
	defb 085h,000h,084h,0fch,001h,0f8h,085h,000h,085h,0f8h,085h,000h,002h,0f8h,070h,08bh	; b1fb  ..............p.
	defb 000h	; b20b

; ----------------------------------------------------------------------
; DATOS juego_fuentes_color: Los colores
;   0xb20c..0xb2c4  (184 bytes)
DATA_juego_fuentes_color:
	defb 085h,041h,084h,0f1h,001h,0f4h,085h,041h,001h,0f4h,083h,0f1h,001h,041h,084h,0f1h	; b20c  .A.....A.....A..
	defb 001h,041h,080h,0f1h,082h,0f4h,002h,041h,0f1h,082h,0a1h,001h,0f1h,085h,0f4h,080h	; b21c  .A.....A........
	defb 0f1h,082h,0f4h,085h,041h,085h,0f4h,002h,041h,041h,082h,0a1h,001h,041h,085h,011h	; b22c  ....A...AA...A..
	defb 004h,0f1h,041h,0a1h,0a1h,080h,0fah,001h,0f1h,085h,011h,087h,0f1h,009h,041h,041h	; b23c  ..A...........AA
	defb 0f4h,0f4h,0f1h,0f1h,0f4h,0f1h,0f1h,082h,0f4h,085h,0f1h,086h,0f4h,002h,0f1h,0f1h	; b24c  ................
	defb 082h,0f4h,008h,0f1h,0f1h,041h,041h,0f4h,0f4h,0f1h,0f1h,085h,0f4h,085h,0f1h,085h	; b25c  .....AA.........
	defb 011h,085h,0f1h,002h,011h,011h,081h,041h,081h,0f1h,081h,041h,087h,0f1h,085h,0f4h	; b26c  .......A...A....
	defb 081h,0f1h,004h,0f4h,0f4h,041h,041h,08dh,0f4h,085h,0f1h,085h,0f4h,081h,0f1h,002h	; b27c  .....AA.........
	defb 0f4h,0f4h,0ffh,041h,09dh,041h,005h,0f1h,0f4h,0f4h,0f5h,051h,080h,0f5h,005h,0f1h	; b28c  ...A.A.....Q....
	defb 0f4h,0f4h,0f1h,0f1h,080h,0f5h,002h,051h,0f5h,081h,0f1h,003h,0f4h,0f4h,051h,082h	; b29c  .......Q......Q.
	defb 0f1h,002h,0f4h,0f4h,0ddh,061h,085h,041h,085h,0f1h,085h,041h,085h,0f1h,081h,0a1h	; b2ac  .....a.A...A....
	defb 080h,0fah,0a8h,0f1h,081h,041h,087h,0f1h	; b2bc  .....A..

; ----------------------------------------------------------------------
; DATOS juego_marcas_mide: Cuanto miden, comprimidos, los dibujos y los
;   colores
;   0xb2c4..0xb2c8  (4 bytes)
DATA_juego_marcas_mide:
	defb 0dch,000h	; b2c4
	defb 02fh,000h	; b2c6

; ----------------------------------------------------------------------
; DATOS juego_marcas_dibujo: Los dibujos
;   0xb2c8..0xb3a4  (220 bytes)
DATA_juego_marcas_dibujo:
	defb 022h,000h,000h,03dh,0dfh,0ffh,038h,000h,007h,038h,0fch,0ffh,0cfh,007h,007h,00fh	; b2c8  "..=..8..8......
	defb 0feh,03fh,07fh,0f0h,0e3h,0e7h,0ffh,07eh,03ch,0fch,0f0h,000h,0e0h,0f0h,030h,018h	; b2d8  .?.....~<.....0.
	defb 00fh,001h,001h,083h,003h,002h,080h,080h,083h,0c0h,004h,003h,003h,00ah,00fh,081h	; b2e8  ................
	defb 001h,004h,0c0h,0c0h,050h,0f0h,081h,080h,02bh,000h,041h,0e3h,041h,063h,077h,07eh	; b2f8  ....P...+.A.Acw~
	defb 07eh,000h,082h,0c7h,082h,0c6h,0eeh,07eh,07eh,07ch,061h,07dh,07ch,07eh,07eh,07fh	; b308  ~......~~|a}|~~.
	defb 000h,03eh,086h,0beh,03eh,07eh,07eh,0feh,000h,078h,0bch,0fch,0f9h,052h,004h,048h	; b318  .>..>~~..x...R.H
	defb 010h,000h,07fh,080h,082h,000h,001h,020h,084h,040h,003h,000h,0feh,001h,082h,000h	; b328  ....... .@......
	defb 009h,0fdh,01eh,02ch,09eh,04ah,020h,010h,009h,004h,084h,002h,080h,003h,007h,007h	; b338  ...,.J .........
	defb 006h,006h,002h,000h,000h,080h,081h,0c0h,005h,080h,000h,00fh,00dh,00ah,082h,007h	; b348  ................
	defb 0d5h,000h,004h,0e0h,0e0h,060h,0a0h,081h,0c0h,084h,040h,008h,020h,010h,048h,004h	; b358  .....`....@. .H.
	defb 052h,0b9h,0fch,028h,083h,000h,003h,080h,07fh,000h,084h,002h,001h,004h,082h,000h	; b368  R..(............
	defb 02bh,001h,0feh,000h,008h,012h,020h,04ah,09eh,014h,000h,03eh,078h,0bch,0a4h,0f9h	; b378  +..... J...>x...
	defb 05fh,006h,033h,006h,0fdh,01eh,06ch,01eh,08ah,080h,03ch,00bh,080h,038h,05eh,0fah	; b388  _.3...l...<..8^.
	defb 0ffh,04dh,01eh,003h,0f8h,01fh,06dh,026h,08ch,000h,038h,076h	; b398  .M....m&..8v

; ----------------------------------------------------------------------
; DATOS juego_marcas_color: Los colores
;   0xb3a4..0xb3d3  (47 bytes)
DATA_juego_marcas_color:
	defb 0a5h,051h,085h,091h,080h,051h,086h,091h,081h,081h,09dh,051h,09dh,091h,001h,099h	; b3a4  .Q...Q.....Q....
	defb 08ch,091h,095h,051h,0d5h,000h,085h,051h,0afh,091h,002h,099h,099h,081h,091h,001h	; b3b4  ...Q...Q........
	defb 099h,083h,091h,001h,099h,080h,091h,001h,099h,081h,091h,001h,099h,084h,091h	; b3c4  ...............

; ----------------------------------------------------------------------
; DATOS juego_tiempo_mide: Cuanto miden, comprimidos, los dibujos y los
;   colores
;   0xb3d3..0xb3d7  (4 bytes)
DATA_juego_tiempo_mide:
	defb 0e6h,001h	; b3d3
	defb 045h,001h	; b3d5

; ----------------------------------------------------------------------
; DATOS juego_tiempo_dibujo: Los dibujos
;   0xb3d7..0xb5bd  (486 bytes)
DATA_juego_tiempo_dibujo:
	defb 024h,078h,0bch,0a4h,0f9h,05fh,006h,033h,006h,0fdh,01eh,06ch,01eh,08ah,080h,03ch	; b3d7  $x..._.3...l...<
	defb 00bh,080h,038h,05eh,0fah,0ffh,04dh,01eh,003h,0f8h,01fh,06dh,026h,08ch,000h,038h	; b3e7  ..8^..M....m&..8
	defb 076h,000h,000h,0a4h,0f9h,081h,000h,001h,0fdh,082h,000h,01bh,03ch,00bh,080h,038h	; b3f7  v...........<..8
	defb 05eh,0fah,0ffh,04dh,01eh,003h,0f8h,01fh,06dh,026h,08ch,000h,038h,076h,078h,0bch	; b407  ^..M....m&..8vx.
	defb 0a4h,0f9h,05fh,006h,033h,006h,0fdh,080h,000h,05ch,080h,080h,03ch,00bh,080h,038h	; b417  .._.3....\..<..8
	defb 05eh,0fah,0ffh,04dh,01eh,003h,0f8h,01fh,06dh,026h,08ch,000h,038h,076h,078h,0bch	; b427  ^..M....m&..8vx.
	defb 0a4h,0f9h,05fh,006h,033h,006h,0fdh,01eh,06ch,01eh,08ah,080h,03ch,00bh,080h,038h	; b437  .._.3...l...<..8
	defb 05eh,0fah,0ffh,04dh,01eh,003h,0f8h,01fh,06dh,026h,08ch,000h,038h,076h,078h,0bch	; b447  ^..M....m&..8vx.
	defb 0a4h,0f9h,05fh,006h,033h,006h,0fdh,01eh,06ch,01eh,08ah,080h,03ch,0efh,0f1h,0bfh	; b457  .._.3...l...<...
	defb 0f7h,0ffh,0ffh,07fh,0fbh,006h,0ffh,0fbh,0ffh,0dfh,0ffh,083h,038h,076h,078h,0bch	; b467  ............8vx.
	defb 0a4h,0f9h,05fh,006h,033h,006h,0d5h,000h,07fh,0fdh,01eh,06ch,01eh,08ah,080h,03ch	; b477  .._.3......l...<
	defb 00bh,0c0h,0f8h,0feh,0ffh,0efh,0f9h,038h,000h,0f8h,01fh,06dh,026h,00ch,000h,038h	; b487  .......8...m&..8
	defb 076h,078h,0bch,0a4h,0f9h,05fh,006h,033h,006h,0fdh,01eh,06ch,01eh,08ah,080h,03ch	; b497  vx..._.3...l...<
	defb 0efh,0f1h,0fbh,0dfh,0f7h,0ffh,07dh,0ffh,03eh,0ffh,0fbh,07fh,0feh,0bfh,0c3h,038h	; b4a7  ......}.>......8
	defb 076h,078h,0bch,0a4h,0f9h,05fh,006h,033h,006h,0fdh,01eh,06ch,01eh,08ah,080h,03ch	; b4b7  vx..._.3...l...<
	defb 0fbh,080h,038h,05eh,0fah,0ffh,04dh,01eh,003h,0bfh,07fh,07fh,03fh,07fh,083h,038h	; b4c7  ..8^..M.....?..8
	defb 076h,078h,0bch,0a4h,078h,003h,007h,03fh,07fh,0fdh,01eh,06ch,01eh,080h,0f0h,0feh	; b4d7  vx..x..?...l....
	defb 0efh,0f7h,0ffh,0ffh,07fh,0ffh,0fbh,0ffh,006h,0ffh,0fbh,07fh,0feh,0ffh,083h,038h	; b4e7  ...............8
	defb 076h,01eh,02ch,016h,003h,015h,005h,00ah,00eh,006h,0fdh,01eh,06ch,01eh,00ah,000h	; b4f7  v.,.........l...
	defb 03ch,00bh,006h,00ch,00ah,016h,014h,080h,028h,018h,0f8h,01fh,06dh,026h,08ch,000h	; b507  <.......(...m&..
	defb 038h,076h,078h,0bch,0a4h,0f9h,05fh,006h,013h,040h,0fdh,01eh,06ch,01eh,08ah,080h	; b517  8vx..._..@..l...
	defb 03ch,00bh,0d5h,000h,07fh,030h,008h,008h,018h,030h,050h,050h,078h,0f8h,01fh,06dh	; b527  <....0...0PPx..m
	defb 026h,00ch,000h,038h,076h,01ch,02ch,02ch,038h,050h,024h,020h,050h,0fdh,01eh,06ch	; b537  &..8v.,,8P$ P..l
	defb 01eh,00ah,000h,03ch,00bh,070h,060h,040h,040h,070h,030h,028h,028h,0f8h,01fh,06dh	; b547  ...<.p`@@p0((..m
	defb 026h,08ch,000h,038h,076h,018h,02ch,016h,003h,015h,005h,00ah,006h,0fdh,01eh,06ch	; b557  &..8v.,........l
	defb 01eh,00ah,000h,03ch,00bh,006h,00ch,00ah,016h,014h,028h,02ch,03ch,0f8h,01fh,06dh	; b567  ...<......(,<..m
	defb 026h,08ch,000h,038h,076h,01ch,02ch,02ch,038h,014h,03ch,014h,016h,0fdh,01eh,06ch	; b577  &..8v.,,8.<....l
	defb 01eh,00ah,000h,03ch,00bh,01ch,04eh,007h,017h,005h,08eh,03dh,0ebh,0f8h,01fh,06dh	; b587  ...<..N....=...m
	defb 026h,00ch,080h,0e0h,07eh,07ah,03ah,02ah,02dh,037h,03fh,03fh,07fh,0fdh,01eh,06ch	; b597  &...~z:*-7??...l
	defb 01eh,080h,0f0h,0feh,011h,0efh,0f7h,0ffh,0ffh,07fh,0ffh,0fbh,0ffh,006h,0ffh,0fbh	; b5a7  ................
	defb 07fh,0feh,0ffh,083h,038h,076h	; b5b7

; ----------------------------------------------------------------------
; DATOS juego_tiempo_color: Los colores
;   0xb5bd..0xb702  (325 bytes)
DATA_juego_tiempo_color:
	defb 004h,0a1h,0a1h,09ah,09ah,081h,091h,001h,09ah,082h,091h,002h,0a1h,0a9h,080h,0a1h	; b5bd  ................
	defb 001h,09ah,081h,091h,001h,09ah,082h,091h,081h,0a1h,002h,011h,011h,081h,091h,001h	; b5cd  ................
	defb 011h,082h,091h,002h,0a1h,0a9h,080h,0a1h,001h,09ah,081h,091h,001h,09ah,082h,091h	; b5dd  ................
	defb 081h,0a1h,002h,09ah,09ah,081h,091h,001h,011h,082h,091h,002h,0a1h,0a9h,080h,0a1h	; b5ed  ................
	defb 001h,09ah,081h,091h,001h,09ah,082h,091h,006h,0a1h,0a1h,091h,091h,099h,099h,081h	; b5fd  ................
	defb 091h,001h,099h,083h,091h,001h,099h,080h,091h,001h,099h,081h,091h,001h,099h,084h	; b60d  ................
	defb 091h,004h,0a1h,0a1h,09ah,09ah,081h,091h,001h,09ah,082h,091h,003h,031h,03fh,031h	; b61d  .............1?1
	defb 083h,03fh,001h,031h,082h,03fh,001h,031h,081h,0a1h,002h,09ah,09ah,081h,091h,0d5h	; b62d  .?.1.?.1........
	defb 000h,001h,09ah,082h,091h,002h,0a1h,0a9h,080h,031h,006h,03fh,03fh,031h,031h,091h	; b63d  .........1.??11.
	defb 09ah,082h,091h,081h,0a1h,002h,09ah,09ah,081h,091h,001h,09ah,082h,091h,003h,031h	; b64d  ...............1
	defb 03fh,031h,082h,03fh,002h,031h,031h,082h,03fh,001h,031h,081h,0a1h,002h,09ah,09ah	; b65d  ?1.?.11.?.1.....
	defb 081h,091h,001h,09ah,082h,091h,002h,031h,03fh,080h,0a1h,001h,09ah,081h,091h,001h	; b66d  .......1?.......
	defb 03fh,082h,031h,081h,0a1h,002h,09ah,091h,081h,031h,001h,09ah,080h,091h,080h,031h	; b67d  ?.1......1.....1
	defb 084h,03fh,002h,031h,031h,082h,03fh,003h,031h,0a1h,0a1h,085h,031h,001h,09ah,082h	; b68d  .?.11.?.1...1...
	defb 091h,002h,0a1h,0a9h,085h,031h,001h,09ah,082h,091h,081h,0a1h,002h,09ah,09ah,080h	; b69d  .....1..........
	defb 091h,002h,031h,09ah,082h,091h,002h,0a1h,0a9h,0d5h,000h,085h,031h,001h,09ah,082h	; b6ad  ..1.........1...
	defb 091h,002h,0a1h,0a1h,085h,031h,001h,099h,083h,091h,001h,099h,085h,031h,001h,099h	; b6bd  .....1.......1..
	defb 084h,091h,085h,031h,001h,09ah,082h,091h,002h,0a1h,0a9h,085h,031h,001h,09ah,082h	; b6cd  ...1........1...
	defb 091h,002h,0a1h,0a1h,085h,031h,001h,099h,083h,091h,001h,099h,085h,031h,001h,099h	; b6dd  .....1.......1..
	defb 081h,091h,088h,031h,001h,09ah,080h,091h,080h,031h,084h,03fh,002h,031h,031h,082h	; b6ed  ...1.....1.?.11.
	defb 03fh,003h,031h,0a1h,0a1h	; b6fd

; ----------------------------------------------------------------------
; DATOS juego_escena_mide: Cuanto miden, comprimidos, los dibujos y los
;   colores
;   0xb702..0xb706  (4 bytes)
DATA_juego_escena_mide:
	defb 0d8h,000h	; b702
	defb 04bh,000h	; b704

; ----------------------------------------------------------------------
; DATOS juego_escena_dibujo: Los dibujos
;   0xb706..0xb7de  (216 bytes)
DATA_juego_escena_dibujo:
	defb 083h,000h,002h,0ffh,0a2h,083h,000h,00bh,080h,080h,0f7h,01ch,014h,01ch,014h,01ch	; b706  ................
	defb 014h,01ch,080h,080h,003h,001h,001h,080h,000h,020h,001h,083h,0c7h,0feh,0fch,0ech	; b716  ......... ......
	defb 0feh,0ffh,080h,0c1h,0e3h,07fh,03fh,037h,07fh,0ffh,000h,000h,002h,00eh,03eh,070h	; b726  ......?7......>p
	defb 080h,0c0h,000h,000h,040h,070h,07ch,01eh,001h,003h,08eh,000h,080h,0c0h,001h,080h	; b736  ....@p|.........
	defb 089h,000h,00bh,01ch,036h,06fh,00bh,01bh,03bh,03bh,000h,003h,007h,003h,080h,0fbh	; b746  ....6o..........
	defb 001h,0f9h,085h,03bh,084h,0fdh,011h,0f9h,0c0h,060h,030h,0b8h,0bfh,09fh,0c7h,0d0h	; b756  .........`0.....
	defb 003h,006h,00ch,01dh,0fdh,0f9h,0e3h,00bh,085h,0dfh,085h,0fbh,008h,000h,0c0h,0e0h	; b766  ................
	defb 0c0h,0dfh,0dfh,09fh,0bfh,0d5h,000h,010h,0fdh,01eh,06ch,01eh,08ah,080h,03ch,00bh	; b776  ..........l...<.
	defb 00eh,05eh,07fh,07fh,0e0h,0c0h,0e0h,0e2h,084h,0bfh,004h,09fh,0e2h,0e2h,0f6h,081h	; b786  .^..............
	defb 0f4h,001h,0f8h,085h,03bh,00ah,0f9h,0f9h,0f0h,0f2h,0f2h,0e2h,0e6h,0c6h,03bh,03ah	; b796  ...............:
	defb 082h,038h,009h,010h,08eh,01ch,03dh,07dh,0fbh,0f3h,00fh,01fh,085h,0dfh,085h,0fbh	; b7a6  .8....=}........
	defb 002h,0dfh,09fh,080h,0bfh,005h,03fh,07fh,07fh,0fbh,0f9h,080h,0fdh,00bh,0fch,0feh	; b7b6  ......?.........
	defb 0feh,09fh,09fh,00fh,04fh,04fh,047h,067h,063h,085h,0f8h,00ah,071h,038h,0bch,0beh	; b7c6  ....OOGgc...q8..
	defb 0dfh,0cfh,0f0h,0f8h,0f8h,070h,083h,000h	; b7d6  .....p..

; ----------------------------------------------------------------------
; DATOS juego_escena_color: Los colores
;   0xb7de..0xb829  (75 bytes)
DATA_juego_escena_color:
	defb 09dh,0b1h,002h,0f1h,0f1h,083h,0fbh,002h,0f1h,0f1h,089h,0fbh,002h,01bh,01bh,083h	; b7de  ................
	defb 0fbh,002h,01bh,01bh,08eh,041h,083h,0b1h,086h,041h,004h,0f1h,0f1h,0b1h,0b1h,080h	; b7ee  .....A...A......
	defb 0fbh,096h,0f1h,001h,01bh,084h,0fbh,001h,01bh,094h,0fbh,085h,0f1h,0d5h,000h,008h	; b7fe  ................
	defb 0fdh,01eh,06ch,01eh,08ah,080h,03ch,00bh,081h,0b1h,080h,0fbh,0a1h,0f1h,080h,0b1h	; b80e  ..l...<.........
	defb 087h,0f1h,09dh,0fbh,097h,0f1h,081h,041h,002h,0f1h,0f1h	; b81e  .......A...

; ----------------------------------------------------------------------
; DATOS gente_sosaria: La gente de Sosaria: 22 fichas (figura y bit 7, si no
;   se mueve; frase; X; Y) y FFh. No se usa: 4917 no se llama en el mundo,
;   donde los monstruos se siembran
;   0xb829..0xb882  (89 bytes)
DATA_gente_sosaria:
	defb 015h,000h,004h,003h	; b829
	defb 016h,000h,00ah,00bh	; b82d
	defb 017h,000h,01ah,004h	; b831
	defb 019h,000h,021h,00ah	; b835
	defb 01ah,000h,028h,011h	; b839
	defb 015h,000h,00ah,010h	; b83d
	defb 016h,000h,022h,00eh	; b841
	defb 017h,000h,014h,01ch	; b845
	defb 019h,000h,007h,01bh	; b849
	defb 01ah,000h,008h,02ch	; b84d
	defb 015h,000h,01dh,023h	; b851
	defb 016h,000h,038h,021h	; b855
	defb 017h,000h,038h,02ch	; b859
	defb 019h,000h,029h,02ch	; b85d
	defb 01ah,000h,017h,037h	; b861
	defb 015h,000h,03ch,035h	; b865
	defb 01eh,000h,02eh,03bh	; b869
	defb 018h,000h,013h,03dh	; b86d
	defb 01bh,000h,005h,029h	; b871
	defb 018h,000h,015h,008h	; b875
	defb 01bh,000h,032h,00eh	; b879
	defb 01ch,000h,03ah,01bh	; b87d
	defb 0ffh	; b881

; ----------------------------------------------------------------------
; DATOS gente_sosaria_cola: Detras del FFh
;   0xb882..0xb885  (3 bytes)
DATA_gente_sosaria_cola:
	defb 0ffh,0ffh,0ffh	; b882

; ----------------------------------------------------------------------
; DATOS gente_lord_british: La gente de el castillo de Lord British: 32 fichas
;   (figura y bit 7, si no se mueve; frase; X; Y) y FFh
;   0xb885..0xb906  (129 bytes)
DATA_gente_lord_british:
	defb 082h,00ah,01eh,039h	; b885
	defb 082h,00ah,022h,039h	; b889
	defb 082h,00ch,031h,00ah	; b88d
	defb 08eh,00eh,02bh,020h	; b891
	defb 090h,010h,030h,032h	; b895
	defb 00dh,013h,01ah,023h	; b899
	defb 00ch,016h,010h,015h	; b89d
	defb 009h,014h,018h,019h	; b8a1
	defb 082h,00ah,01fh,013h	; b8a5
	defb 082h,00ah,021h,013h	; b8a9
	defb 00ch,01eh,00bh,035h	; b8ad
	defb 082h,015h,00bh,00bh	; b8b1
	defb 010h,019h,01eh,010h	; b8b5
	defb 00ch,01bh,020h,02dh	; b8b9
	defb 00ch,01eh,030h,028h	; b8bd
	defb 08dh,01fh,010h,019h	; b8c1
	defb 082h,00ah,01fh,026h	; b8c5
	defb 082h,00ah,021h,026h	; b8c9
	defb 008h,0f0h,015h,02ch	; b8cd
	defb 094h,0f1h,02ah,01ah	; b8d1
	defb 00ch,008h,031h,017h	; b8d5
	defb 08eh,00eh,02bh,02fh	; b8d9
	defb 089h,020h,026h,032h	; b8dd
	defb 002h,00bh,035h,00bh	; b8e1
	defb 00ch,0dbh,030h,02ch	; b8e5
	defb 080h,0fch,020h,00eh	; b8e9
	defb 009h,020h,027h,028h	; b8ed
	defb 084h,0dah,012h,011h	; b8f1
	defb 00ch,0f8h,012h,021h	; b8f5
	defb 085h,000h,008h,015h	; b8f9
	defb 009h,01dh,03dh,000h	; b8fd
	defb 00ch,00ah,02dh,03ah	; b901
	defb 0ffh	; b905

; ----------------------------------------------------------------------
; DATOS gente_lord_british_cola: Detras del FFh
;   0xb906..0xb909  (3 bytes)
DATA_gente_lord_british_cola:
	defb 0ffh,0ffh,0ffh	; b906

; ----------------------------------------------------------------------
; DATOS gente_royal_city: La gente de Royal City: 33 fichas (figura y bit 7,
;   si no se mueve; frase; X; Y) y FFh
;   0xb909..0xb98e  (133 bytes)
DATA_gente_royal_city:
	defb 08fh,029h,020h,004h	; b909
	defb 092h,0f5h,011h,00ch	; b90d
	defb 091h,0f5h,011h,00eh	; b911
	defb 009h,025h,00eh,012h	; b915
	defb 010h,02ch,014h,011h	; b919
	defb 00fh,02eh,01fh,011h	; b91d
	defb 083h,0f2h,028h,011h	; b921
	defb 08ch,028h,003h,03dh	; b925
	defb 084h,0f3h,032h,012h	; b929
	defb 009h,026h,036h,016h	; b92d
	defb 00ch,02bh,02ah,015h	; b931
	defb 082h,021h,007h,01eh	; b935
	defb 082h,021h,007h,022h	; b939
	defb 00ch,02ah,01bh,020h	; b93d
	defb 00ch,02ah,025h,020h	; b941
	defb 009h,02dh,020h,025h	; b945
	defb 009h,000h,031h,020h	; b949
	defb 082h,021h,039h,01eh	; b94d
	defb 082h,021h,039h,022h	; b951
	defb 010h,02fh,033h,02eh	; b955
	defb 08ch,033h,034h,033h	; b959
	defb 006h,0f4h,030h,033h	; b95d
	defb 00ch,001h,017h,032h	; b961
	defb 08fh,023h,027h,028h	; b965
	defb 090h,022h,00ch,033h	; b969
	defb 00fh,031h,021h,039h	; b96d
	defb 00ah,004h,037h,038h	; b971
	defb 010h,030h,033h,008h	; b975
	defb 00ch,032h,00fh,008h	; b979
	defb 089h,034h,02ch,012h	; b97d
	defb 09dh,0fdh,013h,033h	; b981
	defb 00fh,0e0h,03dh,000h	; b985
	defb 009h,0e3h,03eh,03eh	; b989
	defb 0ffh	; b98d

; ----------------------------------------------------------------------
; DATOS gente_royal_city_cola: Detras del FFh
;   0xb98e..0xb991  (3 bytes)
DATA_gente_royal_city_cola:
	defb 0ffh,0ffh,0ffh	; b98e

; ----------------------------------------------------------------------
; DATOS gente_fawn: La gente de Fawn: 23 fichas (figura y bit 7, si no se
;   mueve; frase; X; Y) y FFh
;   0xb991..0xb9ee  (93 bytes)
DATA_gente_fawn:
	defb 082h,0b7h,005h,01fh	; b991
	defb 082h,0b7h,005h,023h	; b995
	defb 08ch,0b8h,010h,021h	; b999
	defb 009h,0b7h,010h,01ah	; b99d
	defb 009h,0b7h,010h,028h	; b9a1
	defb 00ch,0c2h,018h,013h	; b9a5
	defb 00ch,007h,01eh,009h	; b9a9
	defb 006h,0f6h,020h,00ch	; b9ad
	defb 084h,0c7h,023h,00ch	; b9b1
	defb 00fh,0c3h,029h,00bh	; b9b5
	defb 009h,0c1h,034h,00eh	; b9b9
	defb 00ah,0bbh,021h,01bh	; b9bd
	defb 08dh,0bfh,01ch,01dh	; b9c1
	defb 091h,0f5h,02bh,018h	; b9c5
	defb 009h,0bch,02ch,01ah	; b9c9
	defb 084h,0fah,02dh,017h	; b9cd
	defb 00dh,005h,021h,029h	; b9d1
	defb 014h,0f1h,02ah,028h	; b9d5
	defb 00ch,008h,02ch,02dh	; b9d9
	defb 009h,0c4h,014h,02ch	; b9dd
	defb 08ch,0c6h,017h,031h	; b9e1
	defb 086h,0f4h,01dh,033h	; b9e5
	defb 00ch,0bdh,019h,036h	; b9e9
	defb 0ffh	; b9ed

; ----------------------------------------------------------------------
; DATOS gente_fawn_cola: Detras del FFh
;   0xb9ee..0xb9f1  (3 bytes)
DATA_gente_fawn_cola:
	defb 0ffh,0ffh,0ffh	; b9ee

; ----------------------------------------------------------------------
; DATOS gente_yew: La gente de Yew: 23 fichas (figura y bit 7, si no se mueve;
;   frase; X; Y) y FFh
;   0xb9f1..0xba4e  (93 bytes)
DATA_gente_yew:
	defb 00ch,035h,00bh,021h	; b9f1
	defb 08ch,036h,016h,020h	; b9f5
	defb 002h,03fh,00eh,00ch	; b9f9
	defb 006h,0f4h,01fh,00eh	; b9fd
	defb 009h,03ah,01dh,010h	; ba01
	defb 090h,03dh,022h,011h	; ba05
	defb 08ch,008h,02dh,00bh	; ba09
	defb 094h,0f1h,034h,006h	; ba0d
	defb 010h,002h,038h,011h	; ba11
	defb 00ch,038h,039h,01fh	; ba15
	defb 00ch,041h,029h,027h	; ba19
	defb 081h,037h,02dh,02dh	; ba1d
	defb 081h,037h,033h,02dh	; ba21
	defb 081h,037h,033h,033h	; ba25
	defb 081h,037h,02dh,033h	; ba29
	defb 00ah,042h,02ch,006h	; ba2d
	defb 00fh,003h,00eh,02eh	; ba31
	defb 00ch,040h,014h,02eh	; ba35
	defb 00ch,040h,00dh,032h	; ba39
	defb 081h,0f9h,031h,01fh	; ba3d
	defb 081h,0e4h,031h,01dh	; ba41
	defb 08fh,03eh,034h,00dh	; ba45
	defb 00ah,03ch,014h,019h	; ba49
	defb 0ffh	; ba4d

; ----------------------------------------------------------------------
; DATOS gente_yew_cola: Detras del FFh
;   0xba4e..0xba51  (3 bytes)
DATA_gente_yew_cola:
	defb 0ffh,0ffh,0ffh	; ba4e

; ----------------------------------------------------------------------
; DATOS gente_moon: La gente de Moon: 24 fichas (figura y bit 7, si no se
;   mueve; frase; X; Y) y FFh
;   0xba51..0xbab2  (97 bytes)
DATA_gente_moon:
	defb 081h,06eh,00eh,010h	; ba51
	defb 00ch,06ch,01eh,017h	; ba55
	defb 00ah,074h,024h,021h	; ba59
	defb 011h,0f5h,02eh,00dh	; ba5d
	defb 009h,06dh,02ah,011h	; ba61
	defb 009h,000h,030h,013h	; ba65
	defb 08ch,001h,030h,010h	; ba69
	defb 08ch,077h,034h,020h	; ba6d
	defb 08ch,078h,035h,020h	; ba71
	defb 00ch,008h,02eh,02dh	; ba75
	defb 014h,0f1h,02fh,035h	; ba79
	defb 089h,076h,036h,035h	; ba7d
	defb 089h,070h,036h,02dh	; ba81
	defb 00ch,007h,024h,030h	; ba85
	defb 006h,0f4h,012h,033h	; ba89
	defb 00ah,073h,011h,030h	; ba8d
	defb 08dh,005h,015h,02fh	; ba91
	defb 081h,0f9h,01eh,027h	; ba95
	defb 001h,0f9h,01fh,027h	; ba99
	defb 00fh,07ch,02ah,036h	; ba9d
	defb 00ch,07eh,034h,008h	; baa1
	defb 08eh,07ah,009h,01eh	; baa5
	defb 08eh,07ah,009h,022h	; baa9
	defb 009h,075h,00fh,020h	; baad
	defb 0ffh	; bab1

; ----------------------------------------------------------------------
; DATOS gente_moon_cola: Detras del FFh
;   0xbab2..0xbab5  (3 bytes)
DATA_gente_moon_cola:
	defb 0ffh,0ffh,0ffh	; bab2

; ----------------------------------------------------------------------
; DATOS gente_montor_east: La gente de Montor East: 24 fichas (figura y bit 7,
;   si no se mueve; frase; X; Y) y FFh
;   0xbab5..0xbb16  (97 bytes)
DATA_gente_montor_east:
	defb 003h,0f2h,01ah,009h	; bab5
	defb 090h,043h,01ah,00ch	; bab9
	defb 004h,0f3h,026h,00ah	; babd
	defb 089h,046h,027h,00dh	; bac1
	defb 010h,002h,032h,00ah	; bac5
	defb 009h,04dh,02ah,011h	; bac9
	defb 00ch,007h,015h,00ch	; bacd
	defb 009h,04eh,00ch,015h	; bad1
	defb 08ch,045h,007h,01ch	; bad5
	defb 00ah,053h,009h,02dh	; bad9
	defb 009h,052h,016h,01ah	; badd
	defb 00fh,04ah,020h,018h	; bae1
	defb 00fh,051h,039h,01ah	; bae5
	defb 081h,048h,02fh,025h	; bae9
	defb 00ch,045h,020h,020h	; baed
	defb 00ch,04bh,018h,028h	; baf1
	defb 009h,049h,01ch,02eh	; baf5
	defb 08ch,04ch,023h,02ch	; baf9
	defb 092h,0f5h,021h,032h	; bafd
	defb 009h,054h,02fh,036h	; bb01
	defb 082h,055h,020h,039h	; bb05
	defb 08eh,045h,00fh,01dh	; bb09
	defb 08eh,045h,00fh,023h	; bb0d
	defb 089h,0deh,03ch,03ch	; bb11
	defb 0ffh	; bb15

; ----------------------------------------------------------------------
; DATOS gente_montor_east_cola: Detras del FFh
;   0xbb16..0xbb19  (3 bytes)
DATA_gente_montor_east_cola:
	defb 0ffh,0ffh,0ffh	; bb16

; ----------------------------------------------------------------------
; DATOS gente_montor_west: La gente de Montor West: 25 fichas (figura y bit 7,
;   si no se mueve; frase; X; Y) y FFh
;   0xbb19..0xbb7e  (101 bytes)
DATA_gente_montor_west:
	defb 082h,057h,011h,00eh	; bb19
	defb 082h,057h,013h,010h	; bb1d
	defb 00fh,05ah,016h,011h	; bb21
	defb 00ch,060h,01ah,00ah	; bb25
	defb 009h,063h,026h,00ah	; bb29
	defb 002h,061h,026h,010h	; bb2d
	defb 08eh,05fh,020h,013h	; bb31
	defb 00ch,05dh,032h,016h	; bb35
	defb 082h,057h,033h,010h	; bb39
	defb 084h,0f3h,033h,01ah	; bb3d
	defb 083h,0f2h,033h,025h	; bb41
	defb 00ah,067h,030h,02ah	; bb45
	defb 00fh,068h,01eh,020h	; bb49
	defb 009h,05bh,012h,01ah	; bb4d
	defb 082h,057h,00dh,032h	; bb51
	defb 011h,0f5h,01ah,032h	; bb55
	defb 092h,0f5h,026h,032h	; bb59
	defb 086h,0f4h,020h,035h	; bb5d
	defb 089h,064h,019h,02fh	; bb61
	defb 00dh,058h,022h,02fh	; bb65
	defb 009h,059h,027h,02fh	; bb69
	defb 082h,057h,031h,033h	; bb6d
	defb 08eh,06ah,00fh,01dh	; bb71
	defb 08eh,06ah,00fh,023h	; bb75
	defb 002h,0dfh,008h,002h	; bb79
	defb 0ffh	; bb7d

; ----------------------------------------------------------------------
; DATOS gente_montor_west_cola: Detras del FFh
;   0xbb7e..0xbb81  (3 bytes)
DATA_gente_montor_west_cola:
	defb 0ffh,0ffh,0ffh	; bb7e

; ----------------------------------------------------------------------
; DATOS gente_grey: La gente de Grey: 25 fichas (figura y bit 7, si no se
;   mueve; frase; X; Y) y FFh
;   0xbb81..0xbbe6  (101 bytes)
DATA_gente_grey:
	defb 082h,081h,006h,01fh	; bb81
	defb 082h,081h,006h,021h	; bb85
	defb 010h,090h,03fh,000h	; bb89
	defb 010h,091h,03fh,03fh	; bb8d
	defb 087h,093h,01fh,013h	; bb91
	defb 004h,0f6h,021h,013h	; bb95
	defb 08ah,084h,020h,018h	; bb99
	defb 012h,0f5h,027h,016h	; bb9d
	defb 00ch,083h,02bh,019h	; bba1
	defb 009h,082h,024h,01bh	; bba5
	defb 086h,0f4h,01ah,017h	; bba9
	defb 010h,088h,017h,019h	; bbad
	defb 00ch,092h,003h,02ah	; bbb1
	defb 00ah,08fh,004h,014h	; bbb5
	defb 00ch,08eh,018h,02fh	; bbb9
	defb 010h,08ah,03dh,01fh	; bbbd
	defb 00ch,08dh,01bh,029h	; bbc1
	defb 083h,0f2h,01ch,02dh	; bbc5
	defb 084h,0f3h,024h,02dh	; bbc9
	defb 082h,081h,02ah,029h	; bbcd
	defb 082h,081h,02ah,02ah	; bbd1
	defb 089h,094h,010h,01dh	; bbd5
	defb 084h,0fah,025h,013h	; bbd9
	defb 00fh,089h,00ch,005h	; bbdd
	defb 009h,085h,025h,02ah	; bbe1
	defb 0ffh	; bbe5

; ----------------------------------------------------------------------
; DATOS gente_grey_cola: Detras del FFh
;   0xbbe6..0xbbe9  (3 bytes)
DATA_gente_grey_cola:
	defb 0ffh,0ffh,0ffh	; bbe6

; ----------------------------------------------------------------------
; DATOS gente_death_gulch: La gente de Death Gulch: 28 fichas (figura y bit 7,
;   si no se mueve; frase; X; Y) y FFh
;   0xbbe9..0xbc5a  (113 bytes)
DATA_gente_death_gulch:
	defb 08eh,0a4h,00ah,00bh	; bbe9
	defb 08eh,0a4h,016h,00bh	; bbed
	defb 08eh,0a4h,00bh,020h	; bbf1
	defb 08eh,0a4h,028h,01dh	; bbf5
	defb 08eh,0a4h,028h,023h	; bbf9
	defb 08eh,0a7h,028h,021h	; bbfd
	defb 08eh,0a7h,028h,01fh	; bc01
	defb 003h,0f2h,010h,009h	; bc05
	defb 010h,0a9h,00fh,00ch	; bc09
	defb 002h,0b5h,02bh,003h	; bc0d
	defb 082h,0b4h,03ah,009h	; bc11
	defb 08ch,0b3h,03ah,00bh	; bc15
	defb 081h,0a7h,03dh,020h	; bc19
	defb 08ch,0b3h,03ah,036h	; bc1d
	defb 082h,0b4h,02dh,038h	; bc21
	defb 00ch,0aah,032h,031h	; bc25
	defb 00dh,0afh,029h,033h	; bc29
	defb 084h,0f3h,010h,036h	; bc2d
	defb 009h,0b2h,019h,02dh	; bc31
	defb 00ch,0a6h,004h,021h	; bc35
	defb 006h,0f4h,034h,023h	; bc39
	defb 011h,0f5h,034h,01eh	; bc3d
	defb 009h,0aeh,032h,020h	; bc41
	defb 00ch,0b0h,035h,021h	; bc45
	defb 08ch,0b1h,038h,023h	; bc49
	defb 090h,0b6h,038h,020h	; bc4d
	defb 00ch,0a3h,019h,016h	; bc51
	defb 00ch,0e5h,032h,00dh	; bc55
	defb 0ffh	; bc59

; ----------------------------------------------------------------------
; DATOS gente_death_gulch_cola: Detras del FFh
;   0xbc5a..0xbc5d  (3 bytes)
DATA_gente_death_gulch_cola:
	defb 0ffh,0ffh,0ffh	; bc5a

; ----------------------------------------------------------------------
; DATOS gente_devil_guard: La gente de Devil Guard: 22 fichas (figura y bit 7,
;   si no se mueve; frase; X; Y) y FFh
;   0xbc5d..0xbcb6  (89 bytes)
DATA_gente_devil_guard:
	defb 082h,095h,00fh,01eh	; bc5d
	defb 00ch,09eh,018h,021h	; bc61
	defb 082h,095h,00fh,033h	; bc65
	defb 087h,0f6h,032h,033h	; bc69
	defb 00fh,099h,02dh,031h	; bc6d
	defb 001h,09fh,030h,02ch	; bc71
	defb 00fh,003h,038h,02bh	; bc75
	defb 00ch,008h,026h,022h	; bc79
	defb 014h,0f1h,02ch,022h	; bc7d
	defb 086h,0f4h,02ah,01dh	; bc81
	defb 009h,097h,02ch,014h	; bc85
	defb 00ch,09ch,01ah,016h	; bc89
	defb 084h,0f7h,008h,00eh	; bc8d
	defb 013h,0ddh,00ah,009h	; bc91
	defb 013h,0ddh,00eh,00ah	; bc95
	defb 013h,0ddh,00bh,012h	; bc99
	defb 092h,0f5h,031h,00ch	; bc9d
	defb 009h,096h,030h,011h	; bca1
	defb 090h,09bh,035h,010h	; bca5
	defb 00ch,007h,024h,00fh	; bca9
	defb 08ch,0a0h,028h,023h	; bcad
	defb 08fh,0a2h,01ah,02ah	; bcb1
	defb 0ffh	; bcb5

; ----------------------------------------------------------------------
; DATOS gente_devil_guard_cola: Detras del FFh
;   0xbcb6..0xbcb9  (3 bytes)
DATA_gente_devil_guard_cola:
	defb 0ffh,0ffh,0ffh	; bcb6

; ----------------------------------------------------------------------
; DATOS gente_dawn: La gente de Dawn: 27 fichas (figura y bit 7, si no se
;   mueve; frase; X; Y) y FFh
;   0xbcb9..0xbd26  (109 bytes)
DATA_gente_dawn:
	defb 089h,0c9h,008h,020h	; bcb9
	defb 08fh,0d4h,039h,006h	; bcbd
	defb 00ch,0d7h,003h,002h	; bcc1
	defb 084h,0f2h,014h,013h	; bcc5
	defb 083h,0f3h,01bh,011h	; bcc9
	defb 00ah,0d2h,01eh,015h	; bccd
	defb 087h,0f6h,022h,013h	; bcd1
	defb 002h,0d5h,023h,018h	; bcd5
	defb 08dh,005h,025h,011h	; bcd9
	defb 084h,0f7h,029h,013h	; bcdd
	defb 00fh,0cdh,030h,01ah	; bce1
	defb 00ah,0d1h,032h,03dh	; bce5
	defb 08ch,0f8h,033h,01fh	; bce9
	defb 089h,0d8h,038h,025h	; bced
	defb 010h,0cch,013h,021h	; bcf1
	defb 009h,0d3h,00bh,034h	; bcf5
	defb 08ch,008h,011h,028h	; bcf9
	defb 094h,0f1h,011h,02eh	; bcfd
	defb 00ch,0cah,018h,02eh	; bd01
	defb 00dh,0ceh,01ah,028h	; bd05
	defb 086h,0f4h,01dh,02bh	; bd09
	defb 009h,0cbh,019h,036h	; bd0d
	defb 088h,0f0h,025h,030h	; bd11
	defb 002h,0d6h,02ah,02bh	; bd15
	defb 009h,0d0h,02eh,02dh	; bd19
	defb 012h,0f5h,02dh,031h	; bd1d
	defb 013h,0ddh,02ch,017h	; bd21
	defb 0ffh	; bd25

; ----------------------------------------------------------------------
; DATOS gente_dawn_cola: Detras del FFh
;   0xbd26..0xbd29  (3 bytes)
DATA_gente_dawn_cola:
	defb 0ffh,0ffh,0ffh	; bd26

; ----------------------------------------------------------------------
; DATOS gente_ambrosia: La gente de Ambrosia: 15 fichas (figura y bit 7, si no
;   se mueve; frase; X; Y) y FFh
;   0xbd29..0xbd66  (61 bytes)
DATA_gente_ambrosia:
	defb 09ch,000h,023h,00ah	; bd29
	defb 09ch,000h,012h,039h	; bd2d
	defb 09ch,000h,02bh,03ah	; bd31
	defb 08fh,0d9h,020h,030h	; bd35
	defb 016h,000h,01fh,006h	; bd39
	defb 016h,000h,020h,006h	; bd3d
	defb 01bh,000h,024h,03ch	; bd41
	defb 017h,000h,006h,03dh	; bd45
	defb 015h,000h,005h,02ch	; bd49
	defb 015h,000h,009h,02ch	; bd4d
	defb 01ah,000h,02eh,009h	; bd51
	defb 08ch,0f8h,02dh,00bh	; bd55
	defb 01ah,000h,03eh,01bh	; bd59
	defb 01ah,000h,025h,037h	; bd5d
	defb 081h,0dch,02ch,00dh	; bd61
	defb 0ffh	; bd65

; ----------------------------------------------------------------------
; DATOS gente_ambrosia_cola: Detras del FFh
;   0xbd66..0xbd69  (3 bytes)
DATA_gente_ambrosia_cola:
	defb 0ffh,0ffh,0ffh	; bd66

; ----------------------------------------------------------------------
; DATOS gente_exodus: La gente de el castillo de Exodus: 29 fichas (figura y
;   bit 7, si no se mueve; frase; X; Y) y FFh
;   0xbd69..0xbdde  (117 bytes)
DATA_gente_exodus:
	defb 01ah,000h,03ah,01bh	; bd69
	defb 01ah,000h,030h,01dh	; bd6d
	defb 01ah,000h,02eh,01dh	; bd71
	defb 01ah,000h,029h,019h	; bd75
	defb 01ah,000h,021h,014h	; bd79
	defb 01ah,000h,01eh,014h	; bd7d
	defb 01ah,000h,01ch,01eh	; bd81
	defb 01ah,000h,01ah,01eh	; bd85
	defb 01ah,000h,012h,017h	; bd89
	defb 01ah,000h,00ah,01dh	; bd8d
	defb 01ah,000h,008h,01dh	; bd91
	defb 01ah,000h,020h,02ah	; bd95
	defb 01ah,000h,022h,030h	; bd99
	defb 01ah,000h,01eh,030h	; bd9d
	defb 01bh,000h,01ah,039h	; bda1
	defb 01bh,000h,026h,039h	; bda5
	defb 01ah,000h,00bh,029h	; bda9
	defb 01ah,000h,034h,028h	; bdad
	defb 01ah,000h,00fh,00ch	; bdb1
	defb 01ah,000h,020h,035h	; bdb5
	defb 01ah,000h,02eh,02fh	; bdb9
	defb 01ah,000h,02ah,022h	; bdbd
	defb 01ah,000h,010h,02fh	; bdc1
	defb 01ah,000h,00eh,026h	; bdc5
	defb 01ah,000h,001h,00eh	; bdc9
	defb 01ah,000h,016h,015h	; bdcd
	defb 01ah,000h,029h,015h	; bdd1
	defb 01ah,000h,037h,021h	; bdd5
	defb 01ah,000h,012h,021h	; bdd9
	defb 0ffh	; bddd

; ----------------------------------------------------------------------
; DATOS gente_exodus_cola: Detras del FFh
;   0xbdde..0xbde1  (3 bytes)
DATA_gente_exodus_cola:
	defb 0ffh,0ffh,0ffh	; bdde

; ----------------------------------------------------------------------
; DATOS gente_templo_destreza: La gente de el templo de la destreza (amor), el
;   templo de la fe (luna), el templo de la magia (sol), el templo de la
;   fuerza (muerte): 4 fichas (figura y bit 7, si no se mueve; frase; X; Y) y
;   FFh
;   0xbde1..0xbdf2  (17 bytes)
DATA_gente_templo_destreza:
	defb 081h,0fbh,01fh,011h	; bde1
	defb 081h,0fbh,018h,01fh	; bde5
	defb 081h,0fbh,036h,018h	; bde9
	defb 081h,0fbh,01fh,028h	; bded
	defb 0ffh	; bdf1

; ----------------------------------------------------------------------
; DATOS hueco_a: Relleno
;   0xbdf2..0xc000  (526 bytes)
DATA_hueco_a:
	defb 0ffh,0ffh,0ffh,01ah,000h,029h,019h,01ah,000h,021h,014h,01ah,000h,01eh,000h,000h	; bdf2  .....)...!......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bea2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bec2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bed2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bee2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bef2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfa2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfe2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bff2  ..............
