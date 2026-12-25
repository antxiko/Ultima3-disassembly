; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 0F
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS t_mensajes_1: Donde empieza cada una de las 256 frases de la gente
;   (las que faltan apuntan a "todavia no")
;   0xa000..0xa200  (512 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0F, en 0xA000: los textos, segunda parte, y los nombres de los monstruos =====
; ----------------------------------------------------------------------
DATA_t_mensajes_1:
	defb 002h,0a2h	; a000
	defb 023h,0a2h	; a002
	defb 046h,0a2h	; a004
	defb 05fh,0a2h	; a006
	defb 079h,0a2h	; a008
	defb 092h,0a2h	; a00a
	defb 0aah,0a2h	; a00c
	defb 0cbh,0a2h	; a00e
	defb 0dfh,0a2h	; a010
	defb 0f4h,0a2h	; a012
	defb 012h,0a3h	; a014
	defb 02bh,0a3h	; a016
	defb 052h,0a3h	; a018
	defb 063h,0a3h	; a01a
	defb 080h,0a3h	; a01c
	defb 098h,0a3h	; a01e
	defb 0afh,0a3h	; a020
	defb 0c6h,0a3h	; a022
	defb 0dch,0a3h	; a024
	defb 0f9h,0a3h	; a026
	defb 017h,0a4h	; a028
	defb 02bh,0a4h	; a02a
	defb 042h,0a4h	; a02c
	defb 056h,0a4h	; a02e
	defb 069h,0a4h	; a030
	defb 074h,0a4h	; a032
	defb 089h,0a4h	; a034
	defb 0a7h,0a4h	; a036
	defb 0b6h,0a4h	; a038
	defb 0d0h,0a4h	; a03a
	defb 0efh,0a4h	; a03c
	defb 011h,0a5h	; a03e
	defb 02bh,0a5h	; a040
	defb 054h,0a5h	; a042
	defb 066h,0a5h	; a044
	defb 078h,0a5h	; a046
	defb 08bh,0a5h	; a048
	defb 0a9h,0a5h	; a04a
	defb 0d4h,0a5h	; a04c
	defb 0e4h,0a5h	; a04e
	defb 000h,0a6h	; a050
	defb 01dh,0a6h	; a052
	defb 039h,0a6h	; a054
	defb 04dh,0a6h	; a056
	defb 06ah,0a6h	; a058
	defb 08bh,0a6h	; a05a
	defb 0a6h,0a6h	; a05c
	defb 0eah,0a6h	; a05e
	defb 026h,0a7h	; a060
	defb 047h,0a7h	; a062
	defb 05ch,0a7h	; a064
	defb 075h,0a7h	; a066
	defb 08ah,0a7h	; a068
	defb 017h,0a8h	; a06a
	defb 033h,0a8h	; a06c
	defb 056h,0a8h	; a06e
	defb 065h,0a8h	; a070
	defb 088h,0a8h	; a072
	defb 088h,0a8h	; a074
	defb 093h,0a8h	; a076
	defb 0b8h,0a8h	; a078
	defb 0e7h,0a8h	; a07a
	defb 0feh,0a8h	; a07c
	defb 01dh,0a9h	; a07e
	defb 03fh,0a9h	; a080
	defb 05fh,0a9h	; a082
	defb 07eh,0a9h	; a084
	defb 0c2h,0a9h	; a086
	defb 0e3h,0a9h	; a088
	defb 0fbh,0a9h	; a08a
	defb 00ah,0aah	; a08c
	defb 02ch,0aah	; a08e
	defb 047h,0aah	; a090
	defb 074h,0aah	; a092
	defb 092h,0aah	; a094
	defb 0a2h,0aah	; a096
	defb 0c1h,0aah	; a098
	defb 013h,0abh	; a09a
	defb 02eh,0abh	; a09c
	defb 043h,0abh	; a09e
	defb 04dh,0abh	; a0a0
	defb 05dh,0abh	; a0a2
	defb 06fh,0abh	; a0a4
	defb 09bh,0abh	; a0a6
	defb 081h,0abh	; a0a8
	defb 0a5h,0abh	; a0aa
	defb 0bbh,0abh	; a0ac
	defb 011h,0ach	; a0ae
	defb 025h,0ach	; a0b0
	defb 043h,0ach	; a0b2
	defb 076h,0ach	; a0b4
	defb 096h,0ach	; a0b6
	defb 0bdh,0ach	; a0b8
	defb 0d3h,0ach	; a0ba
	defb 0e3h,0ach	; a0bc
	defb 0f7h,0ach	; a0be
	defb 009h,0adh	; a0c0
	defb 027h,0adh	; a0c2
	defb 03fh,0adh	; a0c4
	defb 061h,0adh	; a0c6
	defb 093h,0adh	; a0c8
	defb 0a8h,0adh	; a0ca
	defb 0cbh,0adh	; a0cc
	defb 008h,0aeh	; a0ce
	defb 022h,0aeh	; a0d0
	defb 0e0h,0adh	; a0d2
	defb 036h,0aeh	; a0d4
	defb 043h,0aeh	; a0d6
	defb 09ah,0aeh	; a0d8
	defb 0bah,0aeh	; a0da
	defb 0e3h,0aeh	; a0dc
	defb 0f8h,0aeh	; a0de
	defb 00ch,0afh	; a0e0
	defb 021h,0afh	; a0e2
	defb 036h,0afh	; a0e4
	defb 053h,0afh	; a0e6
	defb 075h,0afh	; a0e8
	defb 094h,0afh	; a0ea
	defb 0bah,0afh	; a0ec
	defb 0d5h,0afh	; a0ee
	defb 0f3h,0afh	; a0f0
	defb 00ah,0b0h	; a0f2
	defb 01bh,0b0h	; a0f4
	defb 028h,0b0h	; a0f6
	defb 090h,0b0h	; a0f8
	defb 0a7h,0b0h	; a0fa
	defb 046h,0b0h	; a0fc
	defb 05eh,0b0h	; a0fe
	defb 074h,0b0h	; a100
	defb 0fah,0b0h	; a102
	defb 018h,0b1h	; a104
	defb 038h,0b1h	; a106
	defb 056h,0b1h	; a108
	defb 084h,0b1h	; a10a
	defb 097h,0b1h	; a10c
	defb 0a9h,0b1h	; a10e
	defb 0b9h,0b1h	; a110
	defb 0ddh,0b1h	; a112
	defb 0f8h,0b1h	; a114
	defb 00ch,0b2h	; a116
	defb 017h,0b2h	; a118
	defb 02eh,0b2h	; a11a
	defb 04ah,0b2h	; a11c
	defb 06ah,0b2h	; a11e
	defb 0a9h,0b2h	; a120
	defb 0c7h,0b2h	; a122
	defb 0eah,0b2h	; a124
	defb 08ch,0b2h	; a126
	defb 005h,0b3h	; a128
	defb 022h,0b3h	; a12a
	defb 040h,0b3h	; a12c
	defb 057h,0b3h	; a12e
	defb 06ah,0b3h	; a130
	defb 083h,0b3h	; a132
	defb 097h,0b3h	; a134
	defb 0b5h,0b3h	; a136
	defb 0d9h,0b3h	; a138
	defb 0e4h,0b3h	; a13a
	defb 0f9h,0b3h	; a13c
	defb 019h,0b4h	; a13e
	defb 03eh,0b4h	; a140
	defb 054h,0b4h	; a142
	defb 071h,0b4h	; a144
	defb 08eh,0b4h	; a146
	defb 0a2h,0b4h	; a148
	defb 0b3h,0b4h	; a14a
	defb 0c7h,0b4h	; a14c
	defb 0e9h,0b4h	; a14e
	defb 001h,0b5h	; a150
	defb 01dh,0b5h	; a152
	defb 036h,0b5h	; a154
	defb 04eh,0b5h	; a156
	defb 06ch,0b5h	; a158
	defb 07dh,0b5h	; a15a
	defb 093h,0b5h	; a15c
	defb 0bfh,0b5h	; a15e
	defb 0d6h,0b5h	; a160
	defb 00ah,0b6h	; a162
	defb 0f3h,0b5h	; a164
	defb 01ch,0b6h	; a166
	defb 032h,0b6h	; a168
	defb 082h,0b6h	; a16a
	defb 062h,0b6h	; a16c
	defb 0c3h,0b6h	; a16e
	defb 0dch,0b6h	; a170
	defb 0f1h,0b6h	; a172
	defb 010h,0b7h	; a174
	defb 033h,0b7h	; a176
	defb 04eh,0b7h	; a178
	defb 067h,0b7h	; a17a
	defb 079h,0b7h	; a17c
	defb 08ch,0b7h	; a17e
	defb 0a1h,0b7h	; a180
	defb 0bdh,0b7h	; a182
	defb 0d9h,0b7h	; a184
	defb 0edh,0b7h	; a186
	defb 00bh,0b8h	; a188
	defb 033h,0b8h	; a18a
	defb 068h,0b8h	; a18c
	defb 033h,0b8h	; a18e
	defb 04ah,0b8h	; a190
	defb 0a0h,0b8h	; a192
	defb 0b2h,0b8h	; a194
	defb 0ddh,0b8h	; a196
	defb 0fbh,0b8h	; a198
	defb 023h,0b9h	; a19a
	defb 03eh,0b9h	; a19c
	defb 051h,0b9h	; a19e
	defb 061h,0b9h	; a1a0
	defb 090h,0b9h	; a1a2
	defb 0afh,0b9h	; a1a4
	defb 0d3h,0b9h	; a1a6
	defb 0efh,0b9h	; a1a8
	defb 014h,0bah	; a1aa
	defb 03bh,0bah	; a1ac
	defb 05bh,0bah	; a1ae
	defb 077h,0bah	; a1b0
	defb 0bfh,0bah	; a1b2
	defb 0d2h,0bah	; a1b4
	defb 000h,0bbh	; a1b6
	defb 015h,0bbh	; a1b8
	defb 02ch,0bbh	; a1ba
	defb 0d7h,0abh	; a1bc
	defb 065h,0aeh	; a1be
	defb 0b8h,0a7h	; a1c0
	defb 084h,0b8h	; a1c2
	defb 0a2h,0b6h	; a1c4
	defb 0ddh,0a7h	; a1c6
	defb 0a6h,0a9h	; a1c8
	defb 0d0h,0b0h	; a1ca
	defb 031h,0bbh	; a1cc
	defb 031h,0bbh	; a1ce
	defb 031h,0bbh	; a1d0
	defb 031h,0bbh	; a1d2
	defb 031h,0bbh	; a1d4
	defb 031h,0bbh	; a1d6
	defb 031h,0bbh	; a1d8
	defb 031h,0bbh	; a1da
	defb 031h,0bbh	; a1dc
	defb 031h,0bbh	; a1de
	defb 031h,0bbh	; a1e0
	defb 031h,0bbh	; a1e2
	defb 031h,0bbh	; a1e4
	defb 031h,0bbh	; a1e6
	defb 031h,0bbh	; a1e8
	defb 031h,0bbh	; a1ea
	defb 031h,0bbh	; a1ec
	defb 031h,0bbh	; a1ee
	defb 031h,0bbh	; a1f0
	defb 031h,0bbh	; a1f2
	defb 031h,0bbh	; a1f4
	defb 031h,0bbh	; a1f6
	defb 031h,0bbh	; a1f8
	defb 031h,0bbh	; a1fa
	defb 031h,0bbh	; a1fc
	defb 031h,0bbh	; a1fe

; ----------------------------------------------------------------------
; DATOS sobra_texto_2: Restos de textos: ninguna tabla apunta aqui
;   0xa200..0xa202  (2 bytes)
DATA_sobra_texto_2:
	defb 031h,0bbh	; a200

; ----------------------------------------------------------------------
; DATOS m1_00: Frase 00: ¿Eh? ¿Que vais a acabar con Exodus? Hay que tener
;   valor.
;   0xa202..0xa223  (33 bytes)
DATA_m1_00:
	defb 004h,07dh,047h,04bh,052h,053h,0fbh,050h,02dh,0fdh,010h,002h,00ch,0fbh,00ch,016h	; a202  .}GKRS.P-.......
	defb 000h,002h,008h,019h,006h,0fdh,025h,003h,007h,006h,0fbh,000h,001h,029h,015h,001h	; a212  ......%......)..
	defb 0ffh	; a222

; ----------------------------------------------------------------------
; DATOS m1_01: Frase 01: Este es un buen pueblo. Podríais quedaros para
;   siempre… ¿Ya os vais?
;   0xa223..0xa246  (35 bytes)
DATA_m1_01:
	defb 00ah,00ah,01ah,000h,002h,002h,01fh,011h,010h,0fbh,006h,027h,0fdh,00dh,0fbh,02fh	; a223  ...........'.../
	defb 014h,000h,002h,02ah,01ah,0fbh,002h,002h,019h,016h,0fdh,002h,02fh,013h,00ch,01fh	; a233  ...*......../...
	defb 003h,019h,0ffh	; a243

; ----------------------------------------------------------------------
; DATOS m1_02: Frase 02: ¡Ah, si sois vosotros! Cuánto nos encontramos.
;   0xa246..0xa25f  (25 bytes)
DATA_m1_02:
	defb 005h,005h,000h,001h,015h,010h,010h,011h,013h,0fbh,00ch,010h,006h,0fdh,026h,008h	; a246  ..............&.
	defb 000h,005h,001h,002h,00ch,01fh,00dh,015h,0ffh	; a256  .........

; ----------------------------------------------------------------------
; DATOS m1_03: Frase 03: Estoy deseando que volvamos a vernos.
;   0xa25f..0xa279  (26 bytes)
DATA_m1_03:
	defb 01ch,010h,010h,01bh,0fbh,0fdh,005h,001h,002h,00dh,029h,019h,006h,0fbh,0fdh,010h	; a25f  ..........).....
	defb 019h,00ch,020h,013h,0fbh,00dh,00ch,0fbh,030h,0ffh	; a26f  .. .....0.

; ----------------------------------------------------------------------
; DATOS m1_04: Frase 04: Cuando sea mayor, dejadme ir con vosotros.
;   0xa279..0xa292  (25 bytes)
DATA_m1_04:
	defb 01eh,0fbh,008h,023h,0fdh,005h,005h,007h,008h,000h,015h,02fh,010h,027h,0fdh,015h	; a279  ...#......./.'..
	defb 006h,01fh,016h,000h,002h,02ah,013h,018h,0ffh	; a289  .....*...

; ----------------------------------------------------------------------
; DATOS m1_05: Frase 05: No os olvidéis de mí, ¿eh? Me lo prometéis.
;   0xa292..0xa2aa  (24 bytes)
DATA_m1_05:
	defb 02ch,010h,00ch,019h,00ah,014h,0fdh,02ch,00dh,02ah,015h,002h,013h,0fbh,018h,0fdh	; a292  ,......,.*......
	defb 024h,008h,00fh,008h,010h,0fbh,026h,0ffh	; a2a2  $.....&.

; ----------------------------------------------------------------------
; DATOS m1_06: Frase 06: ¿Así que vais a derrotar a Exodus? No volveréis
;   vivos.
;   0xa2aa..0xa2cb  (33 bytes)
DATA_m1_06:
	defb 00fh,003h,006h,000h,047h,04bh,052h,053h,0fbh,050h,02dh,0fdh,010h,005h,00ch,016h	; a2aa  ....GKRS.P-.....
	defb 000h,002h,008h,019h,006h,0fdh,002h,007h,013h,01ah,000h,006h,004h,02ah,01fh,002h	; a2ba  .............*..
	defb 0ffh	; a2ca

; ----------------------------------------------------------------------
; DATOS m1_07: Frase 07: Qué buen tiempo hace. Un día perfecto para lavar la
;   ropa.
;   0xa2cb..0xa2df  (20 bytes)
DATA_m1_07:
	defb 026h,002h,000h,005h,013h,02eh,007h,018h,0fdh,00eh,02eh,010h,008h,01bh,0fbh,026h	; a2cb  &..............&
	defb 028h,026h,018h,0ffh	; a2db

; ----------------------------------------------------------------------
; DATOS m1_08: Frase 08: Esto es el hospital. Pasen, por favor.
;   0xa2df..0xa2f4  (21 bytes)
DATA_m1_08:
	defb 0f6h,01bh,0fbh,032h,003h,002h,02eh,013h,0fbh,00dh,0fdh,015h,006h,01dh,000h,014h	; a2df  ...2............
	defb 0fbh,003h,00fh,0fbh,0ffh	; a2ef

; ----------------------------------------------------------------------
; DATOS m1_09: Frase 09: Si falla la resurrección, se quedan en cenizas.
;   0xa2f4..0xa312  (30 bytes)
DATA_m1_09:
	defb 002h,007h,006h,004h,027h,00dh,019h,016h,0fdh,00ch,02fh,01ah,0fch,002h,00dh,029h	; a2f4  ....'...../....)
	defb 014h,0fdh,01ah,002h,016h,000h,015h,02fh,011h,030h,003h,019h,026h,0ffh	; a304  ......./.0..&.

; ----------------------------------------------------------------------
; DATOS m1_0a: Frase 0A: ¡Bienvenidos! Este es el castillo de Lord British.
;   0xa312..0xa32b  (25 bytes)
DATA_m1_0a:
	defb 026h,003h,00ah,00fh,07ch,0fdh,06eh,07bh,057h,0fbh,05fh,0fbh,06bh,056h,077h,072h	; a312  &...|.n{W._.kVwr
	defb 04fh,074h,019h,0fdh,005h,00ch,02bh,01dh,0ffh	; a322  Ot....+..

; ----------------------------------------------------------------------
; DATOS m1_0b: Frase 0B: ¡Deprisa, valientes! ¡Exodus está a punto de
;   despertar!
;   0xa32b..0xa352  (39 bytes)
DATA_m1_0b:
	defb 002h,00fh,009h,0fbh,07ch,025h,003h,00ch,030h,010h,011h,026h,0fdh,047h,04bh,052h	; a32b  ....|%..0..&.GKR
	defb 053h,0fbh,050h,01ah,000h,002h,01fh,016h,023h,0fdh,022h,00bh,0fbh,022h,026h,003h	; a33b  S.P.....#.".."&.
	defb 014h,00ch,013h,002h,029h,07ch,0ffh	; a34b

; ----------------------------------------------------------------------
; DATOS m1_0c: Frase 0C: Yo protejo el castillo.
;   0xa352..0xa363  (17 bytes)
DATA_m1_0c:
	defb 0f6h,048h,06dh,01ah,000h,005h,00ch,02bh,02dh,0fdh,01fh,023h,02fh,013h,002h,029h	; a352  .Hm....+-..#/..)
	defb 0ffh	; a362

; ----------------------------------------------------------------------
; DATOS m1_0d: Frase 0D: Las cuatro tablillas, en los cuatro altares. No lo
;   olvidéis.
;   0xa363..0xa380  (29 bytes)
DATA_m1_0d:
	defb 03ch,012h,019h,000h,00eh,007h,01ah,0fbh,02eh,01ah,0fdh,03ch,012h,019h,000h,00bh	; a363  <..........<....
	defb 002h,010h,0fbh,02eh,016h,0fdh,02ch,00dh,02ah,029h,015h,026h,0ffh	; a373  ......,.*).&.

; ----------------------------------------------------------------------
; DATOS m1_0e: Frase 0E: Para seguir adelante hay que estar preparado para
;   todo.
;   0xa380..0xa398  (24 bytes)
DATA_m1_0e:
	defb 0f6h,00ah,019h,00bh,007h,01dh,000h,00dh,00dh,021h,016h,01ah,0fdh,006h,008h,00ah	; a380  .........!......
	defb 0fbh,006h,0fbh,002h,029h,00fh,0fbh,0ffh	; a390  ....)...

; ----------------------------------------------------------------------
; DATOS m1_0f: Frase 0F: Cuando acabéis lo que habéis venido a hacer,
;   marchaos.
;   0xa398..0xa3af  (23 bytes)
DATA_m1_0f:
	defb 026h,003h,00ch,0fbh,006h,0fbh,000h,00dh,02eh,010h,0fbh,027h,0fdh,00dh,008h,0fbh	; a398  &..........'....
	defb 016h,000h,010h,011h,00bh,02ah,0ffh	; a3a8

; ----------------------------------------------------------------------
; DATOS m1_10: Frase 10: ¿Habéis oído hablar de Dawn?
;   0xa3af..0xa3c6  (23 bytes)
DATA_m1_10:
	defb 057h,0fbh,07bh,071h,019h,000h,01ah,015h,00ch,02dh,0fdh,007h,002h,010h,00ah,014h	; a3af  W.{q.....-......
	defb 006h,0fbh,000h,001h,029h,006h,0f7h	; a3bf

; ----------------------------------------------------------------------
; DATOS m1_11: Frase 11: Es un pueblo de lo más misterioso.
;   0xa3c6..0xa3dc  (22 bytes)
DATA_m1_11:
	defb 001h,00fh,00ah,01ah,000h,00ch,0fbh,012h,016h,0fdh,01ch,00ch,007h,0fbh,015h,000h	; a3c6  ................
	defb 01fh,011h,00ch,0fbh,030h,0ffh	; a3d6

; ----------------------------------------------------------------------
; DATOS m1_12: Frase 12: Ocho hacia el oeste y treinta y cinco hacia el sur.
;   Esperad allí el amanecer.
;   0xa3dc..0xa3f9  (29 bytes)
DATA_m1_12:
	defb 016h,00ch,01dh,040h,0fdh,020h,015h,020h,01dh,03bh,03dh,000h,00fh,00ah,013h,0fbh	; a3dc  ...@. . ..=.....
	defb 0fdh,026h,001h,009h,02dh,000h,01fh,012h,006h,0fbh,026h,002h,0ffh	; a3ec  .&..-.....&..

; ----------------------------------------------------------------------
; DATOS m1_13: Frase 13: Si os quedáis sin comida, igual os morís de hambre.
;   0xa3f9..0xa417  (30 bytes)
DATA_m1_13:
	defb 010h,01dh,0fbh,023h,019h,006h,0fbh,000h,015h,008h,015h,029h,014h,0fdh,003h,004h	; a3f9  ...#.......)....
	defb 00ch,0fbh,016h,00dh,029h,006h,023h,0fdh,00ch,02ah,015h,002h,026h,0ffh	; a409  ....).#..*..&.

; ----------------------------------------------------------------------
; DATOS m1_14: Frase 14: Dicen que los cofres tienen trampas.
;   0xa417..0xa42b  (20 bytes)
DATA_m1_14:
	defb 010h,006h,027h,01ah,0fbh,00ah,016h,01ah,0fdh,02ch,015h,006h,0fbh,001h,029h,00fh	; a417  ..'......,....).
	defb 003h,010h,0fbh,0ffh	; a427

; ----------------------------------------------------------------------
; DATOS m1_15: Frase 15: ¿Vosotros también habéis venido a ver al rey?
;   0xa42b..0xa442  (23 bytes)
DATA_m1_15:
	defb 007h,020h,010h,011h,023h,000h,005h,003h,00bh,01fh,016h,0fdh,001h,002h,016h,000h	; a42b  . ..#...........
	defb 007h,010h,019h,006h,002h,07dh,0ffh	; a43b

; ----------------------------------------------------------------------
; DATOS m1_16: Frase 16: ¿No seréis los descendientes de Loto? (Loto es el
;   héroe de Dragon Quest.)
;   0xa442..0xa456  (20 bytes)
DATA_m1_16:
	defb 001h,015h,010h,006h,0fbh,010h,01ah,000h,0fdh,06eh,057h,019h,00ch,00fh,02eh,013h	; a442  .........nW.....
	defb 0fbh,01ah,07dh,0f7h	; a452

; ----------------------------------------------------------------------
; DATOS m1_17: Frase 17: ¡No me digas! ¿Pero seguíais vivos?
;   0xa456..0xa469  (19 bytes)
DATA_m1_17:
	defb 003h,02fh,00fh,07bh,07ch,000h,01fh,010h,0fbh,0fdh,002h,007h,013h,000h,002h,010h	; a456  ./.{|...........
	defb 019h,07dh,0ffh	; a466

; ----------------------------------------------------------------------
; DATOS m1_18: Frase 18: No, claro, no puede ser.
;   0xa469..0xa474  (11 bytes)
DATA_m1_18:
	defb 00fh,02eh,015h,02ch,009h,000h,015h,002h,02ch,018h,0ffh	; a469  ...,....,..

; ----------------------------------------------------------------------
; DATOS m1_19: Frase 19: Volved sin falta, ¿eh?
;   0xa474..0xa489  (21 bytes)
DATA_m1_19:
	defb 0f6h,006h,015h,027h,00dh,0fbh,000h,006h,004h,02fh,013h,0fdh,008h,029h,019h,00ch	; a474  ...'...../...)..
	defb 0fbh,030h,00fh,0fbh,0ffh	; a484

; ----------------------------------------------------------------------
; DATOS m1_1a: Frase 1A: Cuando ganéis experiencia, venid a ver al rey.
;   0xa489..0xa4a7  (30 bytes)
DATA_m1_1a:
	defb 009h,002h,009h,02eh,02dh,000h,012h,02eh,010h,0fbh,027h,0fdh,005h,003h,00bh,01fh	; a489  ....-.....'.....
	defb 016h,0fdh,001h,002h,016h,008h,029h,019h,00ch,0fbh,030h,00fh,0fbh,0ffh	; a499  ......)...0...

; ----------------------------------------------------------------------
; DATOS m1_1b: Frase 1B: El rey es muy bueno.
;   0xa4a7..0xa4b6  (15 bytes)
DATA_m1_1b:
	defb 0f6h,005h,003h,00bh,01fh,01ah,0fdh,024h,00bh,00ch,002h,006h,010h,026h,0ffh	; a4a7  .......$.....&.

; ----------------------------------------------------------------------
; DATOS m1_1c: Frase 1C: Seguro que el rey os dará ánimos.
;   0xa4b6..0xa4d0  (26 bytes)
DATA_m1_1c:
	defb 005h,003h,00bh,01fh,01ah,000h,007h,02fh,014h,0fdh,011h,006h,027h,012h,0fbh,009h	; a4b6  ......./....'...
	defb 013h,0fdh,008h,02ah,029h,01ah,00dh,0fbh,026h,0ffh	; a4c6  ...*)...&.

; ----------------------------------------------------------------------
; DATOS m1_1d: Frase 1D: Si os cansáis por el camino, usad una tienda de
;   campaña.
;   0xa4d0..0xa4ef  (31 bytes)
DATA_m1_1d:
	defb 010h,01bh,0fbh,019h,000h,014h,011h,031h,003h,013h,0fbh,0fdh,012h,006h,02ah,010h	; a4d0  .......1......*.
	defb 027h,000h,056h,071h,057h,02dh,0fdh,012h,006h,003h,014h,002h,002h,026h,0ffh	; a4e0  '.VqW-.......&.

; ----------------------------------------------------------------------
; DATOS m1_1e: Frase 1E: Las puertas de la luna llevan a otra dimensión. Es
;   todo lo que sé.
;   0xa4ef..0xa511  (34 bytes)
DATA_m1_1e:
	defb 064h,07bh,071h,04ch,0fbh,07bh,057h,01ah,0fdh,002h,00ch,0fbh,009h,0fbh,02eh,01dh	; a4ef  d{qL.{W.........
	defb 019h,000h,014h,01bh,0fbh,027h,0fdh,00fh,02ah,00ch,006h,000h,00ch,027h,015h,002h	; a4ff  .....'..*....'..
	defb 019h,0ffh	; a50f

; ----------------------------------------------------------------------
; DATOS m1_1f: Frase 1F: Encerrad a Exodus sin falta.
;   0xa511..0xa52b  (26 bytes)
DATA_m1_1f:
	defb 047h,04bh,052h,053h,0fbh,050h,02dh,000h,006h,015h,027h,00dh,0fbh,0fdh,01ch,003h	; a511  GKRS.P-...'.....
	defb 00ch,0fbh,00ah,022h,013h,000h,007h,013h,018h,0ffh	; a521  ..."......

; ----------------------------------------------------------------------
; DATOS m1_20: Frase 20: Se rumorea que en la tienda de objetos de algún
;   pueblo tienen un pico.
;   0xa52b..0xa554  (41 bytes)
DATA_m1_20:
	defb 003h,02ch,00bh,013h,0fbh,01ah,0fdh,014h,0fbh,00ah,006h,019h,000h,01fh,011h,019h	; a52b  .,..............
	defb 0fdh,014h,0fbh,003h,008h,0fbh,024h,006h,0fbh,0fdh,012h,029h,01ah,00ch,02dh,0fdh	; a53b  ......$....)..-.
	defb 023h,02fh,013h,002h,029h,027h,00ch,002h,0ffh	; a54b  #/..)'...

; ----------------------------------------------------------------------
; DATOS m1_21: Frase 21: Este es el pueblo de Royal City.
;   0xa554..0xa566  (18 bytes)
DATA_m1_21:
	defb 00ah,00ah,01ah,0fdh,06eh,045h,067h,06ch,04fh,056h,077h,019h,0fdh,01fh,011h,010h	; a554  ....nEglOVw.....
	defb 0fbh,0ffh	; a564

; ----------------------------------------------------------------------
; DATOS m1_22: Frase 22: Id al pueblo de Dawn.
;   0xa566..0xa578  (18 bytes)
DATA_m1_22:
	defb 057h,0fbh,07bh,071h,019h,01fh,011h,01dh,0fdh,002h,02fh,013h,000h,020h,015h,00bh	; a566  W.{q....../.. ..
	defb 02ah,0ffh	; a576

; ----------------------------------------------------------------------
; DATOS m1_23: Frase 23: Exodus. Un monstruo terrible.
;   0xa578..0xa58b  (19 bytes)
DATA_m1_23:
	defb 0f6h,047h,04bh,052h,053h,0fbh,050h,0fdh,00ah,02ch,002h,000h,01fh,023h,019h,00ch	; a578  .GKRS.P..,...#..
	defb 0fbh,030h,0ffh	; a588

; ----------------------------------------------------------------------
; DATOS m1_24: Frase 24: Eso es. Exodus está más allá de la serpiente roja.
;   0xa58b..0xa5a9  (30 bytes)
DATA_m1_24:
	defb 00fh,003h,00ch,0fbh,030h,000h,047h,04bh,052h,053h,0fbh,050h,01ah,0fdh,001h,006h	; a58b  ....0.GKRS.P....
	defb 002h,000h,060h,05eh,0fbh,019h,0fdh,00bh,007h,016h,000h,002h,029h,0ffh	; a59b  ..`^........).

; ----------------------------------------------------------------------
; DATOS m1_25: Frase 25: Si despierta Exodus, ¿qué será de nosotros? ¡Ay, qué
;   miedo!
;   0xa5a9..0xa5d4  (43 bytes)
DATA_m1_25:
	defb 047h,04bh,052h,053h,0fbh,050h,006h,0fbh,022h,00bh,0fbh,022h,029h,014h,0fdh,02ch	; a5a9  GKRS.P.."..")..,
	defb 010h,00ch,010h,011h,01ah,000h,014h,0fbh,003h,015h,029h,019h,0fdh,013h,0fbh,00ch	; a5b9  ..........).....
	defb 032h,003h,006h,000h,005h,005h,07ch,00ah,02ch,002h,0ffh	; a5c9  2.....|.,..

; ----------------------------------------------------------------------
; DATOS m1_26: Frase 26: He venido a comprar una armadura.
;   0xa5d4..0xa5e4  (16 bytes)
DATA_m1_26:
	defb 0f6h,048h,06dh,01ah,000h,026h,02bh,002h,02dh,0fdh,006h,002h,016h,007h,010h,0ffh	; a5d4  .Hm..&+.-.......

; ----------------------------------------------------------------------
; DATOS m1_27: Frase 27: Sin la armadura de la tierra no hay victoria.
;   0xa5e4..0xa600  (28 bytes)
DATA_m1_27:
	defb 010h,0fbh,002h,011h,019h,000h,026h,02bh,002h,02dh,0fdh,023h,010h,018h,01ah,0fbh	; a5e4  ......&+.-.#....
	defb 000h,00ch,032h,003h,028h,01ah,0fdh,015h,002h,00fh,0fbh,0ffh	; a5f4  ..2.(.......

; ----------------------------------------------------------------------
; DATOS m1_28: Frase 28: Dicen que sin la espada del cielo no se puede ganar.
;   0xa600..0xa61d  (29 bytes)
DATA_m1_28:
	defb 015h,02eh,013h,0fbh,023h,000h,013h,02eh,019h,012h,029h,007h,0fbh,02dh,0fdh,023h	; a600  ....#.....)..-.#
	defb 010h,015h,002h,014h,0fdh,006h,013h,015h,002h,00fh,003h,026h,0ffh	; a610  ...........&.

; ----------------------------------------------------------------------
; DATOS m1_29: Frase 29: Hay que encontrar la Ambrosia perdida.
;   0xa61d..0xa639  (28 bytes)
DATA_m1_29:
	defb 003h,00ch,015h,02ch,02ah,010h,0fdh,044h,071h,05fh,0fbh,06eh,04fh,044h,02dh,0fdh	; a61d  ...,*..Dq_.nOD-.
	defb 00bh,006h,0fbh,00ch,010h,0fbh,00dh,019h,00ch,0fbh,030h,0ffh	; a62d  ..........0.

; ----------------------------------------------------------------------
; DATOS m1_2a: Frase 2A: En este pueblo hay cuatro tiendas.
;   0xa639..0xa64d  (20 bytes)
DATA_m1_2a:
	defb 00ah,019h,01fh,011h,016h,01ah,0fdh,005h,020h,00eh,006h,0fbh,000h,03ch,009h,02eh	; a639  ........ ....<..
	defb 001h,029h,02ch,0ffh	; a649

; ----------------------------------------------------------------------
; DATOS m1_2b: Frase 2B: ¿Me ayudáis a doblar grullas de papel? ¿No? ¡Tacaños!
;   0xa64d..0xa66a  (29 bytes)
DATA_m1_2b:
	defb 012h,029h,02dh,000h,005h,02fh,013h,0fdh,002h,010h,010h,0fbh,009h,01fh,00eh,02eh	; a64d  .)-../..........
	defb 006h,07dh,0fdh,010h,0fbh,022h,015h,019h,000h,009h,011h,07bh,0ffh	; a65d  .}...".....{.

; ----------------------------------------------------------------------
; DATOS m1_2c: Frase 2C: ¿Cuándo cayó Mondain? A mí nadie me ha dicho nada.
;   0xa66a..0xa68b  (33 bytes)
DATA_m1_2c:
	defb 002h,012h,066h,071h,056h,0fbh,045h,071h,01ah,0fdh,01eh,02bh,02eh,010h,0fbh,02eh	; a66a  ..fqV.Eq...+....
	defb 00ch,0fbh,030h,0fdh,02ch,00ch,030h,000h,007h,002h,013h,005h,027h,02eh,00fh,0fbh	; a67a  ..0.,.0.....'...
	defb 0ffh	; a68a

; ----------------------------------------------------------------------
; DATOS m1_2d: Frase 2D: Si tenéis hambre, id a la tienda de comida.
;   0xa68b..0xa6a6  (27 bytes)
DATA_m1_2d:
	defb 005h,015h,006h,006h,0fbh,000h,00dh,002h,010h,027h,0fdh,010h,01dh,0fbh,023h,019h	; a68b  .........'....#.
	defb 024h,01dh,0fdh,002h,008h,014h,000h,002h,002h,026h,0ffh	; a69b  $........&.

; ----------------------------------------------------------------------
; DATOS m1_2e: Frase 2E: Dicen que al nordeste de este pueblo hay una cueva.
;   Pero nadie ha vuelto vivo de ella. Es una cueva espantosa.
;   0xa6a6..0xa6ea  (68 bytes)
DATA_m1_2e:
	defb 00ah,019h,01fh,011h,019h,000h,01eh,008h,014h,003h,016h,0fdh,014h,0fbh,003h,008h	; a6a6  ................
	defb 012h,006h,0fbh,000h,001h,029h,00fh,003h,00ch,0fbh,030h,0fdh,0fdh,00ch,006h,00ch	; a6b6  .....)....0.....
	defb 000h,010h,0fbh,02ah,023h,000h,002h,007h,013h,0fdh,006h,004h,02fh,010h,023h,019h	; a6c6  ...*#......./.#.
	defb 01ah,000h,002h,015h,002h,0fdh,005h,00fh,02bh,00ch,002h,014h,0fbh,003h,008h,012h	; a6d6  ........+.......
	defb 00ch,0fbh,030h,0ffh	; a6e6

; ----------------------------------------------------------------------
; DATOS m1_2f: Frase 2F: Cuentan que en las cuevas sopla un viento extraño, y
;   que cuando sopla llega la oscuridad.
;   0xa6ea..0xa726  (60 bytes)
DATA_m1_2f:
	defb 014h,0fbh,003h,008h,012h,013h,0fbh,01ah,0fdh,01ch,00ch,007h,0fbh,015h,000h,006h	; a6ea  ................
	defb 00eh,0fbh,006h,0fbh,0fdh,01ch,008h,014h,002h,003h,0fdh,01ch,00ch,007h,0fbh,015h	; a6fa  ................
	defb 000h,006h,00eh,0fbh,006h,0fbh,0fdh,01ch,008h,014h,000h,010h,011h,01fh,011h,0fdh	; a70a  ................
	defb 024h,020h,006h,0fbh,000h,005h,014h,00dh,0fbh,02ah,029h,0ffh	; a71a  $ .......*).

; ----------------------------------------------------------------------
; DATOS m1_30: Frase 30: Dicen que en las cuevas viven monstruos muy fuertes.
;   0xa726..0xa747  (33 bytes)
DATA_m1_30:
	defb 014h,0fbh,003h,008h,012h,016h,01ah,0fdh,014h,013h,023h,012h,026h,002h,000h,01fh	; a726  ..........#.&...
	defb 023h,019h,006h,0fbh,0fdh,00dh,02eh,013h,0fbh,002h,029h,00fh,003h,00ch,0fbh,030h	; a736  #.........)....0
	defb 0ffh	; a746

; ----------------------------------------------------------------------
; DATOS m1_31: Frase 31: He oído que en las cuevas hay fuentes.
;   0xa747..0xa75c  (21 bytes)
DATA_m1_31:
	defb 014h,0fbh,003h,008h,012h,016h,01ah,0fdh,002h,00dh,0fbh,020h,006h,0fbh,000h,001h	; a747  ........... ....
	defb 029h,014h,007h,008h,0ffh	; a757

; ----------------------------------------------------------------------
; DATOS m1_32: Frase 32: Soy Mackie, la famosa gal chiflada.
;   0xa75c..0xa775  (25 bytes)
DATA_m1_32:
	defb 001h,010h,00ch,000h,062h,072h,04ah,07bh,0fdh,003h,02ch,00bh,019h,0fdh,05fh,0fch	; a75c  ....brJ{..,..._.
	defb 072h,055h,071h,04ah,0fbh,073h,06ch,026h,0ffh	; a76c  rUqJ.sl&.

; ----------------------------------------------------------------------
; DATOS m1_33: Frase 33: Ji, ji. Bienvenidos a la Royal Post.
;   0xa775..0xa78a  (21 bytes)
DATA_m1_33:
	defb 059h,04dh,059h,04dh,072h,0fdh,06eh,045h,067h,06ch,061h,0fch,050h,057h,01dh,0fdh	; a775  YMYMr.nEgla.PW..
	defb 026h,003h,00ah,00fh,0ffh	; a785

; ----------------------------------------------------------------------
; DATOS m1_34: Frase 34: ¿Vais a derrotar a Exodus? Pues lo primero es
;   conseguir la marca del rey.
;   0xa78a..0xa7b8  (46 bytes)
DATA_m1_34:
	defb 047h,04bh,052h,053h,0fbh,050h,02dh,0fdh,010h,005h,00ch,016h,000h,002h,008h,019h	; a78a  GKRS.P-.........
	defb 006h,0fdh,0fdh,00fh,02ah,016h,01ah,000h,01fh,00dh,0fbh,0fdh,005h,003h,019h,00ch	; a79a  ....*...........
	defb 029h,00ch,02dh,0fdh,013h,016h,002h,02ah,029h,00ah,014h,010h,0fbh,0ffh	; a7aa  ).-....*).....

; ----------------------------------------------------------------------
; DATOS m1_e0: Frase E0: Se rumorea que en algún sitio hay otro rey.
;   0xa7b8..0xa7dd  (37 bytes)
DATA_m1_e0:
	defb 003h,02ch,00bh,013h,0fbh,01ah,000h,014h,0fbh,00ah,006h,016h,0fdh,023h,003h,01bh	; a7b8  .,...........#..
	defb 014h,028h,000h,005h,003h,00bh,01fh,006h,0fbh,0fdh,002h,029h,014h,002h,003h,00ah	; a7c8  .(.........)....
	defb 014h,00ch,0fbh,030h,0ffh	; a7d8

; ----------------------------------------------------------------------
; DATOS m1_e3: Frase E3: Antes este era un país en paz. Pero los monstruos han
;   vuelto y ahora da miedo.
;   0xa7dd..0xa817  (58 bytes)
DATA_m1_e3:
	defb 00ah,019h,008h,016h,023h,000h,021h,006h,00ch,01ah,0fdh,01dh,002h,02ch,015h,008h	; a7dd  ....#.!......,..
	defb 016h,000h,010h,0fbh,02fh,010h,019h,016h,0fdh,0fdh,01fh,023h,019h,006h,0fbh,000h	; a7ed  ..../......#....
	defb 026h,020h,006h,0fbh,004h,02fh,013h,0fdh,005h,00fh,02bh,00ch,002h,000h,008h,016h	; a7fd  & .../....+.....
	defb 016h,0fdh,015h,02fh,013h,00ch,01fh,02fh,010h,0ffh	; a80d  .../.../..

; ----------------------------------------------------------------------
; DATOS m1_35: Frase 35: Yew está rodeado de bosque. Es un pueblo muy bonito.
;   0xa817..0xa833  (28 bytes)
DATA_m1_35:
	defb 068h,07bh,019h,000h,01fh,011h,01ah,0fdh,023h,028h,016h,000h,006h,00ah,01fh,02ah	; a817  h{......#(.....*
	defb 010h,0fdh,014h,013h,023h,000h,026h,002h,01fh,011h,026h,0ffh	; a827  ....#.&...&.

; ----------------------------------------------------------------------
; DATOS m1_36: Frase 36: Yew está en medio del bosque. La primera vez igual
;   cuesta encontrarlo.
;   0xa833..0xa856  (35 bytes)
DATA_m1_36:
	defb 068h,07bh,019h,01fh,011h,01ah,000h,023h,028h,019h,015h,006h,0fdh,01ah,00ch,0fbh	; a833  h{.....#(.......
	defb 022h,013h,019h,000h,01bh,014h,016h,01ah,0fdh,02ch,006h,028h,016h,008h,002h,006h	; a843  "........,.(....
	defb 023h,018h,0ffh	; a853

; ----------------------------------------------------------------------
; DATOS m1_37: Frase 37: Bienvenidos a la plaza de la luz.
;   0xa856..0xa865  (15 bytes)
DATA_m1_37:
	defb 026h,003h,00ah,00fh,0fdh,01bh,006h,028h,019h,01bh,02bh,01ah,0fbh,01dh,0ffh	; a856  &......(..+....

; ----------------------------------------------------------------------
; DATOS m1_38: Frase 38: Se rumorea que en las montañas del sudoeste hay otro
;   pueblo.
;   0xa865..0xa888  (35 bytes)
DATA_m1_38:
	defb 00ah,019h,01fh,011h,019h,000h,015h,02eh,00eh,002h,019h,0fdh,024h,01fh,019h,015h	; a865  ............$...
	defb 006h,016h,023h,000h,01fh,011h,006h,0fbh,0fdh,001h,029h,014h,019h,000h,003h,02ch	; a875  ..#.......)....,
	defb 00bh,026h,0ffh	; a885

; ----------------------------------------------------------------------
; DATOS m1_39: Frase 39: Tengo hambre.
;   0xa888..0xa893  (11 bytes)
DATA_m1_39:
	defb 0f6h,005h,015h,006h,006h,0fbh,000h,00dh,002h,010h,0ffh	; a888  ...........

; ----------------------------------------------------------------------
; DATOS m1_3b: Frase 3B: Soy Goto. La música de Ultima la he hecho yo.
;   0xa893..0xa8b8  (37 bytes)
DATA_m1_3b:
	defb 02ch,010h,00ch,006h,0fbh,000h,04dh,0fbh,057h,046h,013h,0fbh,00dh,0fdh,046h,06ch	; a893  ,.....M.WF....Fl
	defb 056h,077h,062h,019h,000h,005h,02eh,006h,0fbh,008h,02dh,0fdh,012h,008h,02fh,010h	; a8a3  Vwb.......-.../.
	defb 02eh,010h,0fbh,026h,0ffh	; a8b3

; ----------------------------------------------------------------------
; DATOS m1_3c: Frase 3C: Me encanta Noriko Hidaka. Ahora voy a verla, a
;   llevarle flores.
;   0xa8b8..0xa8e7  (47 bytes)
DATA_m1_3c:
	defb 061h,0fbh,04bh,000h,01bh,010h,0fbh,006h,019h,028h,00ah,0fdh,010h,0fbh,002h,00dh	; a8b8  a.K......(......
	defb 007h,015h,02eh,010h,0fbh,0fdh,0fdh,002h,01fh,006h,027h,000h,005h,01ah,015h,02dh	; a8c8  ..........'....-
	defb 0fdh,023h,02fh,013h,000h,001h,002h,016h,0fdh,002h,008h,02eh,010h,0fbh,0ffh	; a8d8  .#/............

; ----------------------------------------------------------------------
; DATOS m1_3d: Frase 3D: Es que estoy un poco sordo. Perdonad.
;   0xa8e7..0xa8fe  (23 bytes)
DATA_m1_3d:
	defb 02ch,00ch,030h,000h,020h,020h,006h,0fbh,0fdh,014h,005h,002h,019h,00ch,0fbh,030h	; a8e7  ,.0.  .........0
	defb 0fdh,00dh,01fh,02eh,019h,003h,0ffh	; a8f7

; ----------------------------------------------------------------------
; DATOS m1_3e: Frase 3E: No malgastéis el dinero: comprad armas buenas.
;   0xa8fe..0xa91d  (31 bytes)
DATA_m1_3e:
	defb 021h,010h,0fbh,012h,0fbh,006h,002h,000h,00eh,00dh,0fbh,016h,0fdh,012h,026h,002h	; a8fe  !.............&.
	defb 000h,01ch,0fbh,007h,02dh,0fdh,006h,003h,019h,00ch,0fbh,030h,00fh,0fbh,0ffh	; a90e  ....-......0...

; ----------------------------------------------------------------------
; DATOS m1_3f: Frase 3F: Al oeste de este pueblo está Moon. Vale la pena ir.
;   0xa91d..0xa93f  (34 bytes)
DATA_m1_3f:
	defb 00ah,019h,01fh,011h,019h,000h,016h,00ch,016h,0fdh,064h,07bh,071h,019h,01fh,011h	; a91d  ..........d{q...
	defb 006h,0fbh,000h,001h,029h,0fdh,002h,02fh,013h,020h,029h,014h,000h,002h,002h,00eh	; a92d  ....)../. ).....
	defb 0fbh,0ffh	; a93d

; ----------------------------------------------------------------------
; DATOS m1_40: Frase 40: En la iglesia se me tranquiliza el alma. ¿Y a
;   vosotros?
;   0xa93f..0xa95f  (32 bytes)
DATA_m1_40:
	defb 007h,032h,003h,006h,002h,016h,000h,002h,029h,014h,0fdh,00ah,00ah,02bh,006h,0fbh	; a93f  .2......)....+..
	defb 000h,024h,00dh,01fh,029h,019h,0fdh,001h,015h,010h,01ah,000h,014h,0fbh,003h,0ffh	; a94f  .$..)...........

; ----------------------------------------------------------------------
; DATOS m1_41: Frase 41: Robar es lo mismo que coger. Pero hay que tener
;   cuidado.
;   0xa95f..0xa97e  (31 bytes)
DATA_m1_41:
	defb 017h,00dh,021h,00ah,014h,01ah,0fdh,014h,029h,00ah,014h,014h,000h,005h,015h,00ch	; a95f  ..!.....).......
	defb 0fbh,026h,0fdh,013h,0fbh,023h,000h,007h,02dh,012h,009h,015h,002h,014h,0ffh	; a96f  .&...#..-......

; ----------------------------------------------------------------------
; DATOS m1_42: Frase 42: Cuando me cure iré a ver a Noriko Hidaka y le llevaré
;   flores.
;   0xa97e..0xa9a6  (40 bytes)
DATA_m1_42:
	defb 01bh,0fbh,032h,003h,007h,006h,0fbh,000h,015h,005h,02fh,010h,027h,0fdh,01bh,010h	; a97e  ..2......./.'...
	defb 0fbh,006h,019h,028h,00ah,016h,000h,01ah,015h,02dh,0fdh,023h,02fh,013h,000h,001h	; a98e  ...(.....-.#/...
	defb 002h,016h,002h,008h,02eh,010h,0fbh,0ffh	; a99e  ........

; ----------------------------------------------------------------------
; DATOS m1_e4: Frase E4: Rezad. La oración despierta la voz de Dios.
;   0xa9a6..0xa9c2  (28 bytes)
DATA_m1_e4:
	defb 0f0h,002h,019h,028h,015h,00bh,002h,0fdh,002h,019h,028h,01ah,000h,006h,020h,019h	; a9a6  ...(......(... .
	defb 0fdh,00ah,004h,02dh,000h,026h,01bh,0fbh,005h,00ah,00dh,0ffh	; a9b6  ...-.&......

; ----------------------------------------------------------------------
; DATOS m1_43: Frase 43: No confiéis solo en las armas: haceos fuertes
;   vosotros.
;   0xa9c2..0xa9e3  (33 bytes)
DATA_m1_43:
	defb 0f6h,012h,026h,002h,000h,01ch,0fbh,007h,000h,01ah,0fbh,006h,028h,016h,0fdh,010h	; a9c2  ..&.........(...
	defb 026h,027h,00dh,0fbh,016h,000h,011h,006h,027h,02dh,0fdh,012h,009h,015h,00bh,02ah	; a9d2  &'......'-.....*
	defb 0ffh	; a9e2

; ----------------------------------------------------------------------
; DATOS m1_44: Frase 44: Hay que ofrecer las tablillas en los altares.
;   0xa9e3..0xa9fb  (24 bytes)
DATA_m1_44:
	defb 00eh,007h,01ah,0fbh,02eh,02dh,000h,00bh,002h,010h,0fbh,02eh,016h,0fdh,00fh,015h	; a9e3  .....-..........
	defb 004h,029h,00ah,014h,00ch,0fbh,030h,0ffh	; a9f3  .)....0.

; ----------------------------------------------------------------------
; DATOS m1_45: Frase 45: Bienvenidos a Montor East.
;   0xa9fb..0xaa0a  (15 bytes)
DATA_m1_45:
	defb 066h,071h,053h,07bh,045h,07bh,050h,057h,01dh,0fdh,026h,003h,00ah,00fh,0ffh	; a9fb  fqS{E{PW..&....

; ----------------------------------------------------------------------
; DATOS m1_46: Frase 46: En el castillo de Exodus solo sirve la espada del
;   cielo.
;   0xaa0a..0xaa2c  (34 bytes)
DATA_m1_46:
	defb 0f6h,047h,04bh,052h,053h,0fbh,050h,00ch,0fbh,032h,003h,013h,0fbh,01ah,0fdh,013h	; aa0a  .GKRS.P..2......
	defb 02eh,019h,012h,029h,007h,0fbh,00ch,006h,0fdh,024h,008h,016h,000h,010h,010h,015h	; aa1a  ...).....$......
	defb 002h,0ffh	; aa2a

; ----------------------------------------------------------------------
; DATOS m1_47: Frase 47: Tenéis que conseguir la espada del cielo, esté donde
;   esté.
;   0xaa2c..0xaa47  (27 bytes)
DATA_m1_47:
	defb 014h,0fbh,00ah,006h,013h,0fbh,000h,013h,02eh,019h,012h,029h,007h,0fbh,02dh,0fdh	; aa2c  ...........)..-.
	defb 013h,016h,000h,002h,02ah,029h,00ah,014h,010h,0fbh,0ffh	; aa3c  ....*).....

; ----------------------------------------------------------------------
; DATOS m1_48: Frase 48: Las cuatro marcas os salvarán. No hay nada que temer.
;   Tened valor.
;   0xaa47..0xaa74  (45 bytes)
DATA_m1_48:
	defb 03ch,012h,019h,000h,00ch,029h,00ch,01ah,0fdh,015h,02eh,00ch,0fbh,027h,02dh,000h	; aa47  <....).......'-.
	defb 00dh,008h,003h,0fdh,0fdh,005h,00fh,02ah,029h,00ah,014h,01ah,000h,015h,002h,0fdh	; aa57  .......*).......
	defb 025h,003h,007h,02dh,000h,023h,012h,00ah,014h,00ch,0fbh,030h,0ffh	; aa67  %..-.#.....0.

; ----------------------------------------------------------------------
; DATOS m1_49: Frase 49: ¡Una isla volcánica en mitad del mar! Este mundo se
;   acaba.
;   0xaa74..0xaa92  (30 bytes)
DATA_m1_49:
	defb 003h,020h,019h,000h,01fh,02eh,015h,006h,016h,0fdh,006h,00bh,0fbh,02eh,014h,003h	; aa74  . ..............
	defb 006h,0fbh,0fdh,00ah,019h,026h,023h,000h,005h,02ch,028h,010h,0fbh,0ffh	; aa84  .....&#..,(...

; ----------------------------------------------------------------------
; DATOS m1_4a: Frase 4A: Esto es Montor East.
;   0xaa92..0xaaa2  (16 bytes)
DATA_m1_4a:
	defb 00ah,00ah,01ah,0fdh,066h,071h,053h,07bh,045h,07bh,050h,057h,00ch,0fbh,030h,0ffh	; aa92  ....fqS{E{PW..0.

; ----------------------------------------------------------------------
; DATOS m1_4b: Frase 4B: Montor East y Montor West son pueblos gemelos.
;   0xaaa2..0xaac1  (31 bytes)
DATA_m1_4b:
	defb 066h,071h,053h,07bh,045h,07bh,050h,057h,014h,0fdh,066h,071h,053h,07bh,046h,047h	; aaa2  fqS{E{PW..fqS{FG
	defb 050h,057h,01ah,0fdh,01ch,010h,00ah,0fbh,019h,000h,01fh,011h,015h,019h,0ffh	; aab2  PW.............

; ----------------------------------------------------------------------
; DATOS m1_4c: Frase 4C: Se rumorea que unos valientes han salido de viaje
;   para derrotar a Exodus. ¿Eh? ¿Que sois vosotros? Perdonad mis modales.
;   0xaac1..0xab13  (82 bytes)
DATA_m1_4c:
	defb 003h,02ch,00bh,013h,0fbh,01ah,000h,047h,04bh,052h,053h,0fbh,050h,02dh,0fdh,010h	; aac1  .,.....GKRS.P-..
	defb 005h,00dh,010h,022h,016h,000h,025h,003h,00ch,030h,006h,0fbh,0fdh,010h,01bh,0fbh	; aad1  ..."..%..0......
	defb 010h,0fbh,02fh,010h,027h,00ch,002h,02ch,0fdh,004h,02fh,000h,001h,015h,010h,010h	; aae1  ../.'..,../.....
	defb 011h,006h,0fbh,00fh,019h,0fdh,025h,003h,00ch,030h,019h,000h,006h,010h,006h,0fbh	; aaf1  ......%..0......
	defb 010h,07dh,0fdh,01ch,0fbh,02ah,002h,02dh,005h,025h,029h,00ch,008h,010h,0fbh,00bh	; ab01  .}...*.-.%).....
	defb 002h,0ffh	; ab11

; ----------------------------------------------------------------------
; DATOS m1_4d: Frase 4D: Soy Eiji, esa enfermedad tan terrible de la que se
;   habla. (Juego de palabras: «Eiji», nombre de chico, suena como «eizu»,
;   sida.)
;   0xab13..0xab2e  (27 bytes)
DATA_m1_4d:
	defb 02ch,010h,00ch,01ah,000h,004h,002h,00ch,0fbh,0fdh,003h,02ch,00bh,019h,000h,00ah	; ab13  ,..........,....
	defb 02ch,002h,0fdh,01bh,0fbh,032h,003h,007h,015h,019h,0ffh	; ab23  ,....2.....

; ----------------------------------------------------------------------
; DATOS m1_4e: Frase 4E: ¿Habéis ido al pueblo de Montor West?
;   0xab2e..0xab43  (21 bytes)
DATA_m1_4e:
	defb 066h,071h,053h,07bh,046h,047h,050h,057h,019h,0fdh,01fh,011h,016h,000h,002h,02fh	; ab2e  fqS{FGPW......./
	defb 010h,006h,002h,07dh,0f7h	; ab3e

; ----------------------------------------------------------------------
; DATOS m1_4f: Frase 4F: Es bonito, ¿verdad?
;   0xab43..0xab4d  (10 bytes)
DATA_m1_4f:
	defb 002h,002h,01fh,011h,000h,010h,0fbh,02bh,003h,0ffh	; ab43  .......+..

; ----------------------------------------------------------------------
; DATOS m1_50: Frase 50: Recuerdos al hombre de la cárcel.
;   0xab4d..0xab5d  (16 bytes)
DATA_m1_50:
	defb 02bh,003h,024h,019h,000h,005h,014h,00ah,016h,0fdh,026h,02bh,00ch,008h,015h,0ffh	; ab4d  +.$.......&+....

; ----------------------------------------------------------------------
; DATOS m1_51: Frase 51: Sí, sí. Qué buen tiempo hace.
;   0xab5d..0xab6f  (18 bytes)
DATA_m1_51:
	defb 01ah,002h,000h,01ah,002h,0fdh,026h,002h,000h,013h,02eh,007h,000h,00ch,0fbh,030h	; ab5d  ......&........0
	defb 018h,0ffh	; ab6d

; ----------------------------------------------------------------------
; DATOS m1_52: Frase 52: Si queréis un barco, quitádselo a otro.
;   0xab6f..0xab81  (18 bytes)
DATA_m1_52:
	defb 01ch,018h,006h,0fbh,000h,01eh,00ch,008h,01ah,0fbh,0fdh,003h,01ah,0fbh,002h,014h	; ab6f  ................
	defb 02ah,0ffh	; ab7f

; ----------------------------------------------------------------------
; DATOS m1_54: Frase 54: La arena del tiempo tiene el poder de parar el
;   tiempo.
;   0xab81..0xab9b  (26 bytes)
DATA_m1_54:
	defb 014h,007h,019h,00dh,015h,000h,016h,01ah,0fdh,014h,007h,02dh,000h,014h,022h,029h	; ab81  ...........-..")
	defb 0fdh,011h,006h,027h,006h,0fbh,000h,001h,029h,0ffh	; ab91  ...'....).

; ----------------------------------------------------------------------
; DATOS m1_53: Frase 53: Vamos a jugar, vamos a jugar.
;   0xab9b..0xaba5  (10 bytes)
DATA_m1_53:
	defb 001h,00fh,01eh,0fbh,000h,001h,00fh,01eh,0fbh,0ffh	; ab9b  ..........

; ----------------------------------------------------------------------
; DATOS m1_55: Frase 55: Me gustaría ir con vosotros.
;   0xaba5..0xabbb  (22 bytes)
DATA_m1_55:
	defb 0f6h,02ch,010h,00ch,023h,000h,002h,02fh,00ch,032h,016h,0fdh,002h,007h,010h,002h	; aba5  .,..#../.2......
	defb 019h,010h,0fbh,006h,0fbh,0ffh	; abb5

; ----------------------------------------------------------------------
; DATOS m1_56: Frase 56: Os lo diré: las marcas os ayudarán.
;   0xabbb..0xabd7  (28 bytes)
DATA_m1_56:
	defb 005h,00ch,004h,026h,003h,0fdh,00ch,029h,00ch,01ah,000h,005h,01fh,004h,010h,011h	; abbb  ...&...)........
	defb 02dh,0fdh,010h,00dh,009h,013h,008h,02ah,029h,00fh,0fbh,0ffh	; abcb  -......*)...

; ----------------------------------------------------------------------
; DATOS m1_de: Frase DE: Si tenéis la espada del sol, la fuerza del sol
;   brotará en vosotros y podréis con cualquier monstruo.
;   0xabd7..0xac11  (58 bytes)
DATA_m1_de:
	defb 010h,002h,026h,003h,019h,012h,029h,007h,0fbh,02dh,0fdh,023h,013h,01ah,0fbh,000h	; abd7  ..&...)..-.#....
	defb 010h,002h,026h,003h,019h,0fdh,011h,006h,027h,006h,0fbh,000h,02ch,002h,013h,008h	; abe7  ..&.....'...,...
	defb 029h,0fdh,00fh,00ch,013h,000h,014h,0fbh,02eh,015h,01fh,023h,019h,013h,0fbh,023h	; abf7  )..........#...#
	defb 0fdh,010h,005h,00eh,029h,010h,0fbh,02bh,003h,0ffh	; ac07  ....)..+..

; ----------------------------------------------------------------------
; DATOS m1_57: Frase 57: Este es el pueblo de Montor West.
;   0xac11..0xac25  (20 bytes)
DATA_m1_57:
	defb 00ah,00ah,01ah,0fdh,066h,071h,053h,07bh,046h,047h,050h,057h,019h,0fdh,01fh,011h	; ac11  ....fqS{FGPW....
	defb 013h,0fbh,00dh,0ffh	; ac21

; ----------------------------------------------------------------------
; DATOS m1_58: Frase 58: Me gustas, pero seamos amigos.
;   0xac25..0xac43  (30 bytes)
DATA_m1_58:
	defb 001h,015h,010h,019h,000h,00ah,014h,01ah,0fdh,00dh,007h,010h,0fbh,009h,014h,0fbh	; ac25  ................
	defb 0fdh,014h,023h,010h,0fbh,011h,013h,0fbh,000h,002h,01fh,00ch,032h,0ffh	; ac35  ..#.........2.

; ----------------------------------------------------------------------
; DATOS m1_59: Frase 59: ¡Uy! ¡Hip! ¡Dejaos ya de Famicom y a dormir, que
;   mañana no habrá quien os levante!
;   0xac43..0xac76  (51 bytes)
DATA_m1_59:
	defb 046h,045h,07bh,07ch,000h,05eh,072h,04bh,0fdh,05fh,076h,063h,04dh,071h,000h,015h	; ac43  FE{|.^rK._vcMq..
	defb 02eh,006h,0fdh,024h,02fh,013h,015h,002h,013h,0fbh,0fdh,01ah,024h,008h,000h,018h	; ac53  ...$/.......$...
	defb 029h,02eh,010h,0fbh,00fh,0fbh,07bh,0fdh,001h,00ch,010h,000h,018h,021h,002h,00fh	; ac63  ).....{......!..
	defb 0fbh,07bh,0ffh	; ac73

; ----------------------------------------------------------------------
; DATOS m1_5a: Frase 5A: El abuelo se ha muerto. El abuelo se ha muerto.
;   0xac76..0xac96  (32 bytes)
DATA_m1_5a:
	defb 00ch,0fbh,002h,00bh,02eh,006h,0fbh,000h,00ch,02eh,00ch,0fbh,01fh,02fh,010h,0fdh	; ac76  ............./..
	defb 00ch,0fbh,002h,00bh,02eh,006h,0fbh,000h,00ch,02eh,00ch,0fbh,01fh,02fh,010h,0ffh	; ac86  ............./..

; ----------------------------------------------------------------------
; DATOS m1_5b: Frase 5B: Ya sé que estáis ocupados con lo de Exodus, pero
;   pasaos por la prisión.
;   0xac96..0xacbd  (39 bytes)
DATA_m1_5b:
	defb 0f6h,047h,04bh,052h,053h,0fbh,050h,010h,002h,00ch,0fbh,013h,0fbh,0fdh,002h,00fh	; ac96  .GKRS.P.........
	defb 006h,0fbh,00ch,002h,010h,0fbh,02bh,003h,006h,0fbh,0fdh,006h,02eh,00ah,0fbh,008h	; aca6  ......+.........
	defb 016h,023h,000h,002h,009h,026h,0ffh	; acb6

; ----------------------------------------------------------------------
; DATOS m1_5c: Frase 5C: Parece que un preso sabe un secreto.
;   0xacbd..0xacd3  (22 bytes)
DATA_m1_5c:
	defb 00bh,0fbh,002h,016h,02eh,006h,0fbh,000h,01bh,020h,012h,02dh,0fdh,00ch,02fh,013h	; acbd  ......... .-../.
	defb 002h,029h,027h,00ch,002h,0ffh	; accd

; ----------------------------------------------------------------------
; DATOS m1_5d: Frase 5D: Vaya, qué gente tan guapa.
;   0xacd3..0xace3  (16 bytes)
DATA_m1_5d:
	defb 001h,027h,000h,00ah,011h,027h,0fdh,050h,056h,04ah,015h,000h,006h,010h,018h,0ffh	; acd3  .'...'.PVJ......

; ----------------------------------------------------------------------
; DATOS m1_5e: Frase 5E: A vosotros os hace falta maquillaje.
;   0xace3..0xacf7  (20 bytes)
DATA_m1_5e:
	defb 001h,02eh,010h,010h,011h,000h,009h,00ch,032h,003h,0fdh,00ah,002h,02eh,00ch,0fbh	; ace3  ........2.......
	defb 030h,015h,002h,0ffh	; acf3

; ----------------------------------------------------------------------
; DATOS m1_5f: Frase 5F: ¡Eh! ¡Eh! ¡Fuera! ¡Fuera!
;   0xacf7..0xad09  (18 bytes)
DATA_m1_5f:
	defb 04dh,06ah,07ch,000h,04dh,06ah,07ch,0fdh,006h,004h,02ah,07ch,000h,006h,004h,02ah	; acf7  Mj|.Mj|...*|...*
	defb 07ch,0ffh	; ad07

; ----------------------------------------------------------------------
; DATOS m1_60: Frase 60: ¡Sacadme de aquí antes de que se acabe el mundo!
;   0xad09..0xad27  (30 bytes)
DATA_m1_60:
	defb 00ah,019h,026h,006h,0fbh,000h,005h,02ch,029h,01fh,004h,016h,0fdh,001h,010h,00ch	; ad09  ..&....,).......
	defb 02dh,000h,00ah,00ah,006h,027h,0fdh,010h,0fbh,00ch,013h,026h,07ch,0ffh	; ad19  -....'.....&|.

; ----------------------------------------------------------------------
; DATOS m1_61: Frase 61: Que hayan cogido a alguien como yo… Qué vergüenza.
;   0xad27..0xad3f  (24 bytes)
DATA_m1_61:
	defb 0f6h,048h,06dh,014h,00ch,010h,00ah,014h,006h,0fbh,0fdh,012h,006h,01fh,029h,014h	; ad27  .Hm...........).
	defb 01ah,000h,015h,00bh,009h,015h,002h,0ffh	; ad37  ........

; ----------------------------------------------------------------------
; DATOS m1_62: Frase 62: Os diré una cosa: si rezáis en los templos, pasará
;   algo bueno.
;   0xad3f..0xad61  (34 bytes)
DATA_m1_62:
	defb 005h,00ch,004h,013h,024h,02bh,003h,0fdh,00ch,02eh,013h,0fbh,02eh,013h,0fbh,000h	; ad3f  ....$+..........
	defb 002h,019h,029h,014h,0fdh,026h,002h,00ah,014h,006h,0fbh,000h,005h,007h,029h,00fh	; ad4f  ..)..&........).
	defb 0fbh,0ffh	; ad5f

; ----------------------------------------------------------------------
; DATOS m1_63: Frase 63: El de la tienda de armas del pueblo de al lado es
;   tonto. Aunque a mí el robo me salió mal.
;   0xad61..0xad93  (50 bytes)
DATA_m1_63:
	defb 014h,015h,028h,01fh,011h,019h,0fdh,01ch,0fbh,007h,024h,019h,000h,048h,067h,04fh	; ad61  ..(.......$..HgO
	defb 0fbh,01ah,0fdh,01fh,017h,009h,010h,0fbh,00eh,0fbh,0fdh,048h,06dh,01ah,000h,017h	; ad71  ...........Hm...
	defb 00dh,021h,019h,016h,0fdh,00ch,02fh,01ah,0fch,002h,000h,00ch,010h,009h,014h,0fbh	; ad81  .!..../.........
	defb 015h,0ffh	; ad91

; ----------------------------------------------------------------------
; DATOS m1_64: Frase 64: ¿Sabéis quién soy yo?
;   0xad93..0xada8  (21 bytes)
DATA_m1_64:
	defb 02ch,010h,00ch,006h,0fbh,000h,010h,0fbh,02ah,010h,0fbh,006h,07dh,0fdh,02ch,006h	; ad93  ,.......*...}.,.
	defb 028h,01fh,00dh,006h,0f7h	; ada3

; ----------------------------------------------------------------------
; DATOS m1_65: Frase 65: ¡Sorpresa! Soy Richard Garriott.
;   0xada8..0xadcb  (35 bytes)
DATA_m1_65:
	defb 00fh,02ah,01ah,000h,048h,057h,0fbh,06eh,04ah,07ch,0fdh,01eh,0fbh,008h,006h,0fbh	; ada8  .*..HW.nJ|......
	defb 000h,06bh,054h,073h,07bh,057h,0fbh,0fdh,04ah,0fbh,073h,06bh,07ah,072h,057h,010h	; adb8  .kTs{W..J.skzrW.
	defb 0fbh,026h,0ffh	; adc8

; ----------------------------------------------------------------------
; DATOS m1_66: Frase 66: El que ha hecho Ultima soy yo.
;   0xadcb..0xade0  (21 bytes)
DATA_m1_66:
	defb 046h,06ch,056h,077h,062h,02dh,012h,008h,02fh,010h,019h,01ah,0fdh,061h,0fbh,04bh	; adcb  FlVwb-../....a.K
	defb 000h,015h,019h,00bh,0ffh	; addb

; ----------------------------------------------------------------------
; DATOS m1_69: Frase 69: Con un amuleto protector es más difícil que os roben.
;   0xade0..0xae08  (40 bytes)
DATA_m1_69:
	defb 024h,008h,026h,009h,019h,01ch,010h,0fbh,02dh,0fdh,020h,016h,000h,012h,009h,029h	; ade0  $.&.....-. ....)
	defb 014h,0fdh,0fdh,023h,011h,023h,019h,02dh,000h,014h,027h,02ah,016h,008h,008h,0fdh	; adf0  ...#.#.-..'*....
	defb 015h,029h,00fh,003h,00ch,0fbh,030h,0ffh	; ae00  .)....0.

; ----------------------------------------------------------------------
; DATOS m1_67: Frase 67: Llevar una gema de gitana es muy útil.
;   0xae08..0xae22  (26 bytes)
DATA_m1_67:
	defb 04fh,0fbh,05fh,0fch,04fh,07bh,019h,010h,01fh,02dh,0fdh,023h,02fh,013h,002h,029h	; ae08  O._.O{...-.#/..)
	defb 014h,000h,01dh,0fbh,02eh,028h,010h,0fbh,026h,0ffh	; ae18  .....(..&.

; ----------------------------------------------------------------------
; DATOS m1_68: Frase 68: ¡Es una maldición! ¡La maldición de Minax!
;   0xae22..0xae36  (20 bytes)
DATA_m1_68:
	defb 010h,010h,028h,00ch,0fbh,030h,0fdh,063h,058h,04bh,050h,019h,000h,010h,010h,028h	; ae22  ..(..0.cXKP....(
	defb 00ch,0fbh,030h,0ffh	; ae32

; ----------------------------------------------------------------------
; DATOS m1_6a: Frase 6A: ¿Vosotros quiénes sois?
;   0xae36..0xae43  (13 bytes)
DATA_m1_6a:
	defb 0f6h,005h,01fh,004h,027h,000h,015h,016h,023h,019h,010h,0fbh,0ffh	; ae36  ....'...#....

; ----------------------------------------------------------------------
; DATOS m1_6b: Frase 6B: Enseñad las marcas al rey. El rey os ayudará.
;   0xae43..0xae65  (34 bytes)
DATA_m1_6b:
	defb 005h,003h,00bh,01fh,016h,000h,00ch,029h,00ch,02dh,0fdh,020h,00eh,02bh,000h,005h	; ae43  .......).-. .+..
	defb 003h,00bh,01fh,006h,0fbh,0fdh,010h,00dh,009h,013h,008h,02ah,029h,010h,0fbh,02bh	; ae53  ...........*)..+
	defb 003h,0ffh	; ae63

; ----------------------------------------------------------------------
; DATOS m1_df: Frase DF: La armadura de dragón está hecha de escamas de
;   dragón. Aguanta los ataques de cualquier monstruo.
;   0xae65..0xae9a  (53 bytes)
DATA_m1_df:
	defb 028h,031h,003h,019h,026h,02bh,002h,01ah,0fdh,028h,031h,003h,019h,003h,02bh,00ah	; ae65  (1..&+...(1...+.
	defb 013h,0fbh,0fdh,013h,0fbh,007h,013h,002h,029h,0fdh,014h,0fbh,02eh,015h,000h,01fh	; ae75  ........).......
	defb 023h,019h,019h,0fdh,00ah,003h,009h,0fbh,007h,02dh,023h,0fdh,01ch,00eh,002h,013h	; ae85  #........-#.....
	defb 0fbh,008h,02ah,029h,0ffh	; ae95

; ----------------------------------------------------------------------
; DATOS m1_6c: Frase 6C: Este es el pueblo de Moon. Es el más animado de por
;   aquí.
;   0xae9a..0xaeba  (32 bytes)
DATA_m1_6c:
	defb 00ah,00ah,01ah,000h,064h,07bh,071h,019h,01fh,011h,0fdh,00ah,019h,01dh,02eh,013h	; ae9a  ....d{q.........
	defb 0fbh,01ah,0fdh,002h,011h,01ah,0fbh,02eh,000h,016h,007h,0fbh,024h,006h,026h,0ffh	; aeaa  ............$.&.

; ----------------------------------------------------------------------
; DATOS m1_6d: Frase 6D: Yo he estado al otro lado del remolino. Era un sitio
;   aterrador.
;   0xaeba..0xaee3  (41 bytes)
DATA_m1_6d:
	defb 02ch,010h,00ch,01ah,0fdh,003h,00dh,0fbh,019h,000h,021h,00ah,003h,016h,0fdh,002h	; aeba  ,.........!.....
	defb 02fh,010h,00ah,014h,006h,0fbh,001h,029h,0fdh,014h,013h,023h,000h,00ah,02ch,002h	; aeca  /......)...#..,.
	defb 014h,00ah,02bh,0fdh,010h,0fbh,02fh,010h,0ffh	; aeda  ..+.../..

; ----------------------------------------------------------------------
; DATOS m1_6e: Frase 6E: Que Dios os proteja.
;   0xaee3..0xaef8  (21 bytes)
DATA_m1_6e:
	defb 0f6h,006h,020h,019h,000h,00ah,0fbh,006h,00ah,0fbh,006h,0fbh,0fdh,001h,028h,01fh	; aee3  .. ...........(.
	defb 00dh,026h,003h,016h,0ffh	; aef3

; ----------------------------------------------------------------------
; DATOS m1_6f: Frase 6F: Buscad el verdadero templo.
;   0xaef8..0xaf0c  (20 bytes)
DATA_m1_6f:
	defb 01fh,00ah,014h,019h,000h,00ch,02eh,013h,0fbh,02eh,02dh,0fdh,00bh,006h,0fbh,00ch	; aef8  ..........-.....
	defb 015h,00bh,002h,0ffh	; af08

; ----------------------------------------------------------------------
; DATOS m1_70: Frase 70: ¿Sabéis lo de la armadura poderosa?
;   0xaf0c..0xaf21  (21 bytes)
DATA_m1_70:
	defb 012h,026h,002h,000h,026h,02bh,002h,019h,00ah,014h,02dh,0fdh,00ch,02fh,013h,002h	; af0c  .&..&+....-../..
	defb 029h,006h,019h,07dh,0f7h	; af1c

; ----------------------------------------------------------------------
; DATOS m1_71: Frase 71: Pues conseguidla cuanto antes.
;   0xaf21..0xaf36  (21 bytes)
DATA_m1_71:
	defb 015h,027h,01ah,0fbh,000h,01ah,024h,008h,000h,013h,016h,0fdh,002h,02ah,029h,00ah	; af21  .'....$......*).
	defb 014h,00ch,0fbh,030h,0ffh	; af31

; ----------------------------------------------------------------------
; DATOS m1_72: Frase 72: Dicen que en algún sitio está la armadura de la
;   tierra.
;   0xaf36..0xaf53  (29 bytes)
DATA_m1_72:
	defb 014h,0fbh,00ah,006h,016h,0fdh,010h,0fbh,002h,011h,019h,026h,02bh,002h,006h,0fbh	; af36  ...........&+...
	defb 0fdh,001h,029h,014h,000h,002h,003h,00ah,014h,00ch,0fbh,030h,0ffh	; af46  ..)........0.

; ----------------------------------------------------------------------
; DATOS m1_73: Frase 73: Exodus es muy fuerte, ¿no? ¿De verdad podréis con él?
;   0xaf53..0xaf75  (34 bytes)
DATA_m1_73:
	defb 047h,04bh,052h,053h,0fbh,050h,02fh,013h,0fdh,012h,026h,002h,02eh,010h,0fbh,02fh	; af53  GKRS.P/...&..../
	defb 013h,018h,0fdh,01eh,02eh,014h,016h,000h,010h,002h,00ch,0fbh,013h,0fbh,007h,029h	; af63  ...............)
	defb 019h,0ffh	; af73

; ----------------------------------------------------------------------
; DATOS m1_74: Frase 74: Yo sé más de Ultima que vosotros.
;   0xaf75..0xaf94  (31 bytes)
DATA_m1_74:
	defb 007h,020h,026h,028h,000h,01eh,0fbh,008h,019h,01eh,003h,006h,0fbh,0fdh,046h,06ch	; af75  . &(..........Fl
	defb 056h,077h,062h,02dh,0fdh,026h,008h,000h,00ch,02fh,013h,002h,029h,026h,0ffh	; af85  Vwb-.&.../..)&.

; ----------------------------------------------------------------------
; DATOS m1_75: Frase 75: En Sosaria hay unas puertas misteriosas que se abren
;   con las fases de la luna.
;   0xaf94..0xafba  (38 bytes)
DATA_m1_75:
	defb 052h,07bh,04eh,06bh,044h,016h,01ah,000h,012h,007h,019h,0fdh,020h,011h,006h,009h	; af94  R{NkD....... ...
	defb 013h,0fbh,000h,01bh,027h,008h,0fdh,01ch,00ch,007h,0fbh,015h,000h,014h,01bh,0fbh	; afa4  ....'...........
	defb 027h,006h,0fbh,001h,029h,0ffh	; afb4

; ----------------------------------------------------------------------
; DATOS m1_76: Frase 76: Con la diarrea y la fiebre me he quedado en los
;   huesos.
;   0xafba..0xafd5  (27 bytes)
DATA_m1_76:
	defb 009h,0fbh,028h,014h,000h,01bh,0fbh,018h,012h,013h,0fbh,0fdh,009h,0fbh,02fh,00fh	; afba  ..(.........../.
	defb 028h,014h,0fdh,024h,00eh,010h,02eh,013h,0fbh,00dh,0ffh	; afca  (..$.......

; ----------------------------------------------------------------------
; DATOS m1_77: Frase 77: Mis hijos no estudian nada.
;   0xafd5..0xaff3  (30 bytes)
DATA_m1_77:
	defb 003h,011h,019h,000h,00ah,014h,0fbh,023h,02fh,010h,027h,0fdh,011h,02fh,014h,023h	; afd5  .......#/.'../.#
	defb 000h,01dh,0fbh,02eh,007h,032h,003h,0fdh,00ch,015h,002h,019h,026h,0ffh	; afe5  .....2......&.

; ----------------------------------------------------------------------
; DATOS m1_78: Frase 78: Soy Mariko. Estoy a dieta.
;   0xaff3..0xb00a  (23 bytes)
DATA_m1_78:
	defb 0f6h,001h,010h,00ch,000h,01fh,028h,00ah,0fdh,002h,01fh,000h,053h,0fbh,045h,047h	; aff3  ......(.....S.EG
	defb 072h,057h,00ch,013h,029h,019h,0ffh	; b003

; ----------------------------------------------------------------------
; DATOS m1_79: Frase 79: ¡Qué alegría! ¡Siete kilos menos!
;   0xb00a..0xb01b  (17 bytes)
DATA_m1_79:
	defb 003h,02ah,01bh,0fch,07bh,000h,03fh,04ah,06eh,023h,0fdh,01dh,02fh,010h,019h,026h	; b00a  .*..{.?Jn#../..&
	defb 0ffh	; b01a

; ----------------------------------------------------------------------
; DATOS m1_7a: Frase 7A: ¿Vosotros quiénes sois?
;   0xb01b..0xb028  (13 bytes)
DATA_m1_7a:
	defb 0f6h,005h,01fh,004h,027h,000h,015h,016h,023h,019h,010h,0fbh,0ffh	; b01b  ....'...#....

; ----------------------------------------------------------------------
; DATOS m1_7b: Frase 7B: No lo olvidéis: hay que poner la marca en la mano con
;   hierro candente.
;   0xb028..0xb046  (30 bytes)
DATA_m1_7b:
	defb 02ch,00dh,02ah,029h,015h,0fdh,024h,009h,010h,000h,013h,012h,013h,0fbh,000h,013h	; b028  ,.*)..$.........
	defb 016h,0fdh,00ch,029h,00ch,02dh,000h,012h,009h,029h,019h,010h,0fbh,0ffh	; b038  ...).-...)....

; ----------------------------------------------------------------------
; DATOS m1_7e: Frase 7E: ¿Habéis ido ya al pueblo de Death Gulch?
;   0xb046..0xb05e  (24 bytes)
DATA_m1_7e:
	defb 056h,0fbh,050h,049h,0fbh,06ch,054h,019h,01fh,011h,016h,01ah,0fdh,023h,003h,000h	; b046  V.PI.lT......#..
	defb 002h,007h,01fh,00ch,010h,006h,07dh,0f7h	; b056  ......}.

; ----------------------------------------------------------------------
; DATOS m1_7f: Frase 7F: El guardia de ese pueblo es un caradura, ¿verdad?
;   0xb05e..0xb074  (22 bytes)
DATA_m1_7f:
	defb 001h,019h,01fh,011h,019h,000h,01ah,0fbh,02eh,016h,02eh,01ah,0fdh,00dh,0fbh,029h	; b05e  ...............)
	defb 002h,013h,0fbh,00ch,032h,0ffh	; b06e

; ----------------------------------------------------------------------
; DATOS m1_80: Frase 80: En Death Gulch hay una entrada secreta.
;   0xb074..0xb090  (28 bytes)
DATA_m1_80:
	defb 056h,0fbh,050h,049h,0fbh,06ch,054h,016h,01ah,0fdh,01bh,020h,012h,019h,000h,002h	; b074  V.PI.lT.... ....
	defb 028h,008h,0fbh,011h,006h,0fbh,0fdh,001h,029h,019h,026h,0ffh	; b084  (.......).&.

; ----------------------------------------------------------------------
; DATOS m1_7c: Frase 7C: ¿Dawn? No me suena de nada.
;   0xb090..0xb0a7  (23 bytes)
DATA_m1_7c:
	defb 0f6h,057h,0fbh,07bh,071h,07dh,000h,007h,002h,010h,00ah,014h,023h,0fdh,015h,002h	; b090  .W.{q}......#...
	defb 013h,0fbh,00dh,00ch,0fbh,030h,0ffh	; b0a0

; ----------------------------------------------------------------------
; DATOS m1_7d: Frase 7D: No se lo digáis a nadie: Dawn es un pueblo misterioso
;   que aparece dentro del bosque.
;   0xb0a7..0xb0d0  (41 bytes)
DATA_m1_7d:
	defb 015h,002h,00ch,032h,00ch,0fbh,030h,006h,0fbh,000h,057h,0fbh,07bh,071h,01ah,0fdh	; b0a7  ...2..0...W.{q..
	defb 023h,028h,019h,015h,006h,016h,000h,001h,027h,02ch,02ah,029h,0fdh,01ch,00ch,007h	; b0b7  #(......',*)....
	defb 0fbh,015h,000h,01fh,011h,00ch,0fbh,030h,0ffh	; b0c7  .......0.

; ----------------------------------------------------------------------
; DATOS m1_e5: Frase E5: ¿Sabéis una cosa? Con la marca del fuego se puede
;   andar por sitios que queman.
;   0xb0d0..0xb0fa  (42 bytes)
DATA_m1_e5:
	defb 018h,004h,000h,00ch,02fh,013h,029h,07dh,0fdh,01bh,019h,00ch,029h,00ch,006h,0fbh	; b0d0  ..../.)}....)...
	defb 000h,001h,02ah,01ah,0fbh,0fdh,0fdh,001h,012h,002h,000h,01ah,0fbh,00ch,032h,013h	; b0e0  ..*...........2.
	defb 0fbh,023h,0fdh,001h,029h,009h,029h,019h,026h,0ffh	; b0f0  .#..).).&.

; ----------------------------------------------------------------------
; DATOS m1_81: Frase 81: Este es el pueblo de Grey. No alteréis la paz.
;   0xb0fa..0xb118  (30 bytes)
DATA_m1_81:
	defb 00ah,00ah,01ah,000h,04bh,0fbh,06dh,045h,019h,01fh,011h,010h,0fbh,0fdh,01fh,011h	; b0fa  ....K.mE........
	defb 019h,000h,01dh,002h,02ch,02dh,0fdh,020h,010h,0fbh,00dh,015h,026h,0ffh	; b10a  ....,-. ....&.

; ----------------------------------------------------------------------
; DATOS m1_82: Frase 82: El alcohol es la vida. ¿Qué tiene de malo estar
;   borracho?
;   0xb118..0xb138  (32 bytes)
DATA_m1_82:
	defb 00bh,009h,00ah,00fh,000h,00ch,0fbh,02eh,00eh,002h,010h,0fbh,0fdh,026h,02fh,01ah	; b118  .............&/.
	defb 0fch,027h,02fh,013h,002h,013h,0fdh,015h,016h,006h,0fbh,000h,02ch,029h,002h,0ffh	; b128  .'/.........,)..

; ----------------------------------------------------------------------
; DATOS m1_83: Frase 83: Vais por ahí ligando con todas las chicas, ¿verdad?
;   0xb138..0xb156  (30 bytes)
DATA_m1_83:
	defb 001h,011h,00ah,011h,019h,000h,005h,02eh,015h,019h,00ah,016h,0fdh,00ah,004h,02dh	; b138  ...............-
	defb 000h,006h,009h,013h,002h,029h,02eh,0fdh,013h,0fbh,00ch,032h,07dh,0ffh	; b148  .....).....2}.

; ----------------------------------------------------------------------
; DATOS m1_84: Frase 84: Si os cansáis por el camino, usad una tienda de
;   campaña. Las venden en esa tienda.
;   0xb156..0xb184  (46 bytes)
DATA_m1_84:
	defb 010h,01bh,0fbh,019h,014h,011h,031h,003h,013h,0fbh,0fdh,012h,006h,02ah,010h,027h	; b156  ......1......*.'
	defb 000h,056h,071h,057h,02dh,0fdh,012h,006h,003h,014h,002h,002h,026h,0fdh,00fh,00ah	; b166  .VqW-.......&...
	defb 019h,005h,020h,00eh,013h,0fbh,0fdh,003h,02fh,013h,002h,029h,026h,0ffh	; b176  .. ...../..)&.

; ----------------------------------------------------------------------
; DATOS m1_85: Frase 85: ¿Conocéis la armadura de la tierra?
;   0xb184..0xb197  (19 bytes)
DATA_m1_85:
	defb 010h,0fbh,002h,011h,019h,026h,02bh,002h,02dh,0fdh,00ch,02fh,013h,002h,029h,006h	; b184  .....&+.-../..).
	defb 002h,07dh,0f7h	; b194

; ----------------------------------------------------------------------
; DATOS m1_86: Frase 86: Es la que protege del demonio.
;   0xb197..0xb1a9  (18 bytes)
DATA_m1_86:
	defb 00fh,02ah,01ah,000h,001h,008h,01fh,006h,027h,019h,0fdh,01fh,023h,028h,006h,0fbh	; b197  .*......'...#(..
	defb 020h,0ffh	; b1a7

; ----------------------------------------------------------------------
; DATOS m1_87: Frase 87: La pista está en Dawn.
;   0xb1a9..0xb1b9  (16 bytes)
DATA_m1_87:
	defb 013h,006h,0fbh,006h,028h,01ah,0fdh,057h,0fbh,07bh,071h,016h,001h,029h,026h,0ffh	; b1a9  ....(..W.{q..)&.

; ----------------------------------------------------------------------
; DATOS m1_88: Frase 88: Si venís del castillo, contadme algo del rey.
;   0xb1b9..0xb1dd  (36 bytes)
DATA_m1_88:
	defb 005h,00ch,02bh,006h,027h,000h,007h,010h,019h,015h,027h,0fdh,005h,003h,00bh,01fh	; b1b9  ..+.'.....'.....
	defb 019h,000h,01ah,015h,00ch,02dh,0fdh,007h,006h,00eh,013h,008h,010h,0fbh,00bh,027h	; b1c9  .....-.........'
	defb 02eh,006h,07ch,0ffh	; b1d9

; ----------------------------------------------------------------------
; DATOS m1_89: Frase 89: La abuela todavía no ha comido.
;   0xb1dd..0xb1f8  (27 bytes)
DATA_m1_89:
	defb 01ah,0fbh,001h,011h,030h,02eh,01ah,0fdh,01fh,010h,0fbh,000h,00ah,0fbh,01ah,02eh	; b1dd  ....0...........
	defb 02dh,0fdh,010h,01dh,0fbh,013h,000h,002h,015h,002h,0ffh	; b1ed  -..........

; ----------------------------------------------------------------------
; DATOS m1_8a: Frase 8A: ¿Habéis visto a mi mujer?
;   0xb1f8..0xb20c  (20 bytes)
DATA_m1_8a:
	defb 003h,011h,019h,000h,01ah,0fbh,001h,00bh,02eh,02dh,0fdh,020h,015h,006h,02fh,010h	; b1f8  .........-. ../.
	defb 006h,019h,07dh,0f7h	; b208

; ----------------------------------------------------------------------
; DATOS m1_8b: Frase 8B: ¿Dónde estaba?
;   0xb20c..0xb217  (11 bytes)
DATA_m1_8b:
	defb 014h,0fbh,00ah,016h,000h,002h,010h,006h,019h,07dh,0ffh	; b20c  .........}.

; ----------------------------------------------------------------------
; DATOS m1_8c: Frase 8C: Sin comer ni nada… ¿Adónde se habrá ido?
;   0xb217..0xb22e  (23 bytes)
DATA_m1_8c:
	defb 022h,00ch,023h,000h,008h,02ch,02eh,013h,0fbh,0fdh,014h,0fbh,00ah,01dh,000h,002h	; b217  ".#..,..........
	defb 02fh,010h,02eh,00ch,0fbh,030h,0ffh	; b227

; ----------------------------------------------------------------------
; DATOS m1_8d: Frase 8D: Yo Catherine. Yo no entender bien idioma.
;   0xb22e..0xb24a  (28 bytes)
DATA_m1_8d:
	defb 06fh,053h,04fh,000h,04ah,073h,04eh,06bh,071h,0fdh,06fh,053h,04fh,000h,04dh,057h	; b22e  oSO.JsNkq.oSO.MW
	defb 05dh,0fbh,0fdh,069h,04bh,000h,06fh,049h,06ah,058h,045h,0ffh	; b23e  ]..iK.oIjXE.

; ----------------------------------------------------------------------
; DATOS m1_8e: Frase 8E: Dicen que al otro lado del mar también hay pueblos.
;   Llevadme, anda.
;   0xb24a..0xb26a  (32 bytes)
DATA_m1_8e:
	defb 003h,020h,019h,000h,006h,015h,010h,016h,023h,0fdh,01fh,011h,006h,0fbh,000h,001h	; b24a  . ......#.......
	defb 029h,027h,00ch,002h,019h,0fdh,018h,004h,000h,012h,02ah,013h,02fh,013h,026h,0ffh	; b25a  )'........*./.&.

; ----------------------------------------------------------------------
; DATOS m1_8f: Frase 8F: Mi padre también se fue a por Exodus y no ha vuelto.
;   0xb26a..0xb28c  (34 bytes)
DATA_m1_8f:
	defb 01eh,0fbh,008h,019h,000h,005h,014h,003h,00bh,02eh,023h,0fdh,047h,04bh,052h,053h	; b26a  ..........#.GKRS
	defb 0fbh,050h,010h,002h,00ch,0fbh,016h,0fdh,002h,02fh,010h,007h,028h,015h,02eh,010h	; b27a  .P......./..(...
	defb 0fbh,0ffh	; b28a

; ----------------------------------------------------------------------
; DATOS m1_93: Frase 93: Más vale llevar muchas velas, así no pasaréis apuros.
;   0xb28c..0xb2a9  (29 bytes)
DATA_m1_93:
	defb 02bh,003h,00fh,008h,01ah,000h,010h,008h,00bh,02eh,0fdh,023h,02fh,013h,002h,010h	; b28c  +..........#/...
	defb 01eh,003h,006h,0fbh,0fdh,00ah,01fh,027h,015h,002h,00fh,0fbh,0ffh	; b29c  .......'.....

; ----------------------------------------------------------------------
; DATOS m1_90: Frase 90: No bebáis de las fuentes de las cuevas.
;   0xb2a9..0xb2c7  (30 bytes)
DATA_m1_90:
	defb 014h,0fbh,003h,008h,012h,019h,0fdh,002h,00dh,0fbh,020h,019h,000h,020h,00dh,0fbh	; b2a9  .......... .. ..
	defb 02dh,0fdh,019h,02eh,013h,0fbh,01ah,000h,015h,027h,02eh,00fh,0fbh,0ffh	; b2b9  -........'....

; ----------------------------------------------------------------------
; DATOS m1_91: Frase 91: Si os cansáis en una cueva, bebed de una fuente.
;   0xb2c7..0xb2ea  (35 bytes)
DATA_m1_91:
	defb 014h,0fbh,003h,008h,012h,013h,0fbh,0fdh,012h,006h,02ah,010h,014h,007h,01ah,000h	; b2c7  ..........*.....
	defb 002h,00dh,0fbh,020h,019h,0fdh,020h,00dh,0fbh,02dh,000h,019h,021h,006h,0fbh,000h	; b2d7  ... .. ..-..!...
	defb 026h,002h,0ffh	; b2e7

; ----------------------------------------------------------------------
; DATOS m1_92: Frase 92: Soy yo, mujer. ¡Qué fuerte! Pero si nos hemos visto
;   antes.
;   0xb2ea..0xb305  (27 bytes)
DATA_m1_92:
	defb 001h,010h,00ch,026h,000h,001h,010h,00ch,0fdh,024h,010h,0fbh,07bh,000h,00bh,02fh	; b2ea  ...&.....$..{../
	defb 007h,0fdh,001h,02fh,010h,00ch,0fbh,030h,015h,002h,0ffh	; b2fa  .../...0...

; ----------------------------------------------------------------------
; DATOS m1_94: Frase 94: Las puertas de la luna te llevan lejísimos en un
;   instante.
;   0xb305..0xb322  (29 bytes)
DATA_m1_94:
	defb 064h,07bh,071h,04ch,0fbh,07bh,057h,01ah,0fdh,010h,011h,01fh,011h,000h,014h,005h	; b305  d{qL.{W.........
	defb 008h,01dh,0fdh,01ah,00ah,02eh,013h,0fbh,000h,008h,02ah,029h,0ffh	; b315  ..........*).

; ----------------------------------------------------------------------
; DATOS m1_95: Frase 95: Bienvenidos a Devil Guard. Estaréis cansados.
;   0xb322..0xb340  (30 bytes)
DATA_m1_95:
	defb 056h,0fbh,05eh,0fbh,06ch,049h,0fbh,07bh,057h,0fbh,01dh,000h,026h,003h,00ah,00fh	; b322  V.^.lI.{W...&...
	defb 0fdh,005h,012h,006h,02ah,019h,00ah,014h,013h,0fbh,00ch,032h,003h,0ffh	; b332  ....*......2..

; ----------------------------------------------------------------------
; DATOS m1_96: Frase 96: Dicen que la serpiente se asusta al ver la marca.
;   0xb340..0xb357  (23 bytes)
DATA_m1_96:
	defb 060h,05eh,0fbh,01ah,000h,00ch,029h,00ch,02dh,020h,029h,014h,0fdh,005h,014h,0fbh	; b340  `^....).- ).....
	defb 02bh,008h,00fh,003h,010h,0fbh,0ffh	; b350

; ----------------------------------------------------------------------
; DATOS m1_97: Frase 97: ¿Tomamos algo juntos?
;   0xb357..0xb36a  (19 bytes)
DATA_m1_97:
	defb 0f6h,002h,02fh,00ch,032h,016h,000h,00bh,009h,013h,0fbh,023h,0fdh,019h,01fh,015h	; b357  ../.2......#....
	defb 002h,006h,0ffh	; b367

; ----------------------------------------------------------------------
; DATOS m1_98: Frase 98: Dicen que en algún sitio hay una cueva de llamas.
;   0xb36a..0xb383  (25 bytes)
DATA_m1_98:
	defb 014h,0fbh,00ah,006h,016h,0fdh,01eh,019h,005h,019h,014h,0fbh,003h,008h,012h,006h	; b36a  ................
	defb 0fbh,0fdh,001h,029h,027h,00ch,002h,026h,0ffh	; b37a  ...)'..&.

; ----------------------------------------------------------------------
; DATOS m1_99: Frase 99: He venido a comprar una tinaja.
;   0xb383..0xb397  (20 bytes)
DATA_m1_99:
	defb 0f6h,020h,00dh,0fbh,006h,0fbh,022h,02dh,000h,006h,002h,016h,0fdh,007h,010h,019h	; b383  . ...."-........
	defb 00ch,0fbh,030h,0ffh	; b393

; ----------------------------------------------------------------------
; DATOS m1_9a: Frase 9A: Si queréis las marcas, id a las cuevas.
;   0xb397..0xb3b5  (30 bytes)
DATA_m1_9a:
	defb 00ch,029h,00ch,02dh,000h,013h,016h,002h,02ah,010h,002h,0fdh,019h,015h,027h,000h	; b397  .).-....*.....'.
	defb 014h,0fbh,003h,008h,012h,01dh,0fdh,002h,008h,006h,0fbh,026h,002h,0ffh	; b3a7  ...........&..

; ----------------------------------------------------------------------
; DATOS m1_9b: Frase 9B: Según la tradición de este pueblo, a la serpiente la
;   puede el sonido de una flauta.
;   0xb3b5..0xb3d9  (36 bytes)
DATA_m1_9b:
	defb 00ah,019h,01fh,011h,019h,000h,002h,002h,012h,010h,004h,0fdh,013h,0fbh,01ah,000h	; b3b5  ................
	defb 060h,05eh,0fbh,01ah,000h,01ch,004h,019h,018h,016h,0fdh,026h,02ch,002h,00fh,003h	; b3c5  `^.........&,...
	defb 00ch,0fbh,030h,0ffh	; b3d5

; ----------------------------------------------------------------------
; DATOS m1_9c: Frase 9C: ¡S-s-socorro, un sobón!
;   0xb3d9..0xb3e4  (11 bytes)
DATA_m1_9c:
	defb 0f6h,011h,000h,011h,000h,011h,006h,02eh,026h,07bh,0ffh	; b3d9  ........&{.

; ----------------------------------------------------------------------
; DATOS m1_9d: Frase 9D: ¿Otra vez vosotros? Voy a llamar a alguien.
;   0xb3e4..0xb3f9  (21 bytes)
DATA_m1_9d:
	defb 01fh,010h,000h,001h,02eh,010h,010h,011h,015h,019h,0fdh,01bh,014h,02dh,000h,026h	; b3e4  .............-.&
	defb 01ch,0fbh,02ch,026h,0ffh	; b3f4

; ----------------------------------------------------------------------
; DATOS m1_9e: Frase 9E: Últimamente hay muchos terremotos. ¿Ha pasado algo?
;   0xb3f9..0xb419  (32 bytes)
DATA_m1_9e:
	defb 00bh,002h,007h,02eh,0fdh,00ch,0fbh,00ch,02eh,006h,0fbh,000h,005h,005h,002h,009h	; b3f9  ................
	defb 014h,0fbh,0fdh,015h,016h,006h,000h,001h,02fh,010h,02eh,013h,0fbh,00dh,006h,0ffh	; b409  ......../.......

; ----------------------------------------------------------------------
; DATOS m1_9f: Frase 9F: Si habéis llegado hasta este pueblo, ya sabréis lo
;   que son las puertas de la luna.
;   0xb419..0xb43e  (37 bytes)
DATA_m1_9f:
	defb 00ah,019h,01fh,011h,01dh,000h,00ah,027h,02ah,010h,019h,0fdh,015h,027h,000h,064h	; b419  .......'*....'.d
	defb 07bh,071h,04ch,0fbh,07bh,057h,019h,0fdh,00ah,014h,01ah,000h,005h,02ch,006h,028h	; b429  {qL.{W.......,.(
	defb 00ch,0fbh,030h,015h,0ffh	; b439

; ----------------------------------------------------------------------
; DATOS m1_a0: Frase A0: Parece que hay un catarro muy malo.
;   0xb43e..0xb454  (22 bytes)
DATA_m1_a0:
	defb 0f6h,02ch,029h,002h,000h,049h,051h,0fbh,006h,0fbh,0fdh,01ah,024h,02fh,013h,002h	; b43e  .,)..IQ.....$/..
	defb 029h,027h,00ch,002h,02ch,0ffh	; b44e

; ----------------------------------------------------------------------
; DATOS m1_a1: Frase A1: A los guardias, un detallito en la mano. Es lo mejor.
;   0xb454..0xb471  (29 bytes)
DATA_m1_a1:
	defb 0f1h,01ah,0fbh,02eh,016h,02eh,000h,016h,01ah,0fdh,05dh,058h,04bh,0fbh,050h,06bh	; b454  ..........]XK.Pk
	defb 0fdh,00fh,02ah,006h,0fbh,000h,002h,011h,01ah,0fbh,02eh,026h,0ffh	; b464  ..*........&.

; ----------------------------------------------------------------------
; DATOS m1_a2: Frase A2: Las puertas de la luna salen con las fases de las dos
;   lunas.
;   0xb471..0xb48e  (29 bytes)
DATA_m1_a2:
	defb 03ah,012h,019h,000h,012h,007h,019h,020h,011h,006h,009h,013h,0fbh,0fdh,064h,07bh	; b471  :...... ......d{
	defb 071h,04ch,0fbh,07bh,057h,01ah,0fdh,001h,027h,02ch,02ah,029h,0ffh	; b481  qL.{W...',*).

; ----------------------------------------------------------------------
; DATOS m1_a3: Frase A3: Este es Death Gulch, un pueblo entre montañas.
;   0xb48e..0xb4a2  (20 bytes)
DATA_m1_a3:
	defb 00ah,00ah,01ah,000h,024h,01fh,001h,002h,019h,01fh,011h,0fdh,056h,0fbh,050h,049h	; b48e  ....$.......V.PI
	defb 0fbh,06ch,054h,0ffh	; b49e

; ----------------------------------------------------------------------
; DATOS m1_a4: Frase A4: Eh, vosotros: por aquí no se pasa.
;   0xb4a2..0xb4b3  (17 bytes)
DATA_m1_a4:
	defb 0f6h,005h,01fh,004h,027h,000h,00ah,00ah,02dh,0fdh,014h,003h,00bh,02eh,00fh,0fbh	; b4a2  ....'...-.......
	defb 0ffh	; b4b2

; ----------------------------------------------------------------------
; DATOS m1_a5: Frase A5: No vendréis con las manos vacías, ¿verdad?
;   0xb4b3..0xb4c7  (20 bytes)
DATA_m1_a5:
	defb 01fh,00bh,006h,000h,013h,01ch,0fbh,027h,00ch,0fbh,030h,0fdh,015h,002h,010h,0fbh	; b4b3  .......'..0.....
	defb 02bh,003h,015h,0ffh	; b4c3

; ----------------------------------------------------------------------
; DATOS m1_a6: Frase A6: El guardia de este pueblo es un caradura. Tened
;   cuidado.
;   0xb4c7..0xb4e9  (34 bytes)
DATA_m1_a6:
	defb 00ah,019h,01fh,011h,019h,000h,01ah,0fbh,02eh,016h,02eh,01ah,0fdh,00dh,0fbh,029h	; b4c7  ...............)
	defb 002h,019h,026h,0fdh,007h,02dh,012h,009h,010h,01eh,003h,006h,0fbh,000h,002h,002h	; b4d7  ..&..-..........
	defb 02ch,0ffh	; b4e7

; ----------------------------------------------------------------------
; DATOS m1_a7: Frase A7: Con las manos vacías no os digo nada.
;   0xb4e9..0xb501  (24 bytes)
DATA_m1_a7:
	defb 0f6h,013h,01ch,0fbh,027h,00ch,0fbh,030h,000h,015h,016h,023h,0fdh,005h,00ch,004h	; b4e9  ....'..0...#....
	defb 013h,000h,024h,027h,02eh,00fh,0fbh,0ffh	; b4f9  ..$'....

; ----------------------------------------------------------------------
; DATOS m1_a8: Frase A8: Encerrad a Exodus con las cuatro tablillas.
;   0xb501..0xb51d  (28 bytes)
DATA_m1_a8:
	defb 047h,04bh,052h,053h,0fbh,050h,01ah,0fdh,03ch,012h,019h,000h,00eh,007h,01ah,0fbh	; b501  GKRS.P..<.......
	defb 02eh,013h,0fbh,0fdh,01ch,003h,00ch,0fbh,00ah,022h,02bh,0ffh	; b511  ........."+.

; ----------------------------------------------------------------------
; DATOS m1_a9: Frase A9: ¡Leed libros, leed libros! ¡Hay que leer!
;   0xb51d..0xb536  (25 bytes)
DATA_m1_a9:
	defb 01eh,02eh,02dh,026h,022h,000h,01eh,02eh,02dh,026h,022h,0fdh,01eh,02eh,02dh,000h	; b51d  ..-&"...-&"...-.
	defb 026h,01fh,015h,007h,030h,002h,006h,02eh,0ffh	; b52d  &...0....

; ----------------------------------------------------------------------
; DATOS m1_aa: Frase AA: Compradme un libro de poemas que he escrito yo.
;   0xb536..0xb54e  (24 bytes)
DATA_m1_aa:
	defb 02ch,010h,00ch,019h,000h,006h,002h,010h,0fdh,00ch,00ch,031h,003h,02dh,0fdh,006h	; b536  ,..........1.-..
	defb 02fh,013h,008h,010h,0fbh,00bh,002h,0ffh	; b546  /.......

; ----------------------------------------------------------------------
; DATOS m1_ab: Frase AB: ¿N-no seréis periodistas de «Fraitē»? (Suena a
;   «Friday», una revista de escándalos.)
;   0xb54e..0xb56c  (30 bytes)
DATA_m1_ab:
	defb 005h,000h,005h,01fh,004h,010h,011h,0fdh,05fh,06ah,045h,056h,07bh,019h,000h,007h	; b54e  ........_jEV{...
	defb 00ch,030h,00ch,0fbh,030h,0fdh,015h,002h,010h,0fbh,02bh,003h,015h,0f7h	; b55e  .0..0.....+...

; ----------------------------------------------------------------------
; DATOS m1_ac: Frase AC: ¡S-sin violencia, por favor!
;   0xb56c..0xb57d  (17 bytes)
DATA_m1_ac:
	defb 01eh,0fbh,000h,01eh,0fbh,003h,028h,032h,008h,01ah,0fdh,002h,009h,015h,002h,026h	; b56c  ......(2.......&
	defb 0ffh	; b57c

; ----------------------------------------------------------------------
; DATOS m1_ad: Frase AD: ¿Entonces sois de «Fōsuka»? (Suena a «Focus», otra
;   revista igual.)
;   0xb57d..0xb593  (22 bytes)
DATA_m1_ad:
	defb 00fh,02ah,00ch,0fbh,030h,000h,01fh,00bh,006h,0fdh,05fh,07ah,07bh,050h,049h,019h	; b57d  .*..0....._z{PI.
	defb 007h,00ch,030h,006h,07dh,0ffh	; b58d

; ----------------------------------------------------------------------
; DATOS m1_ae: Frase AE: Según la leyenda, muy cerca de este pueblo está la
;   cueva de la luna.
;   0xb593..0xb5bf  (44 bytes)
DATA_m1_ae:
	defb 013h,0fbh,02eh,00eh,012h,013h,0fbh,01ah,000h,00ah,019h,01fh,011h,019h,0fdh,00dh	; b593  ................
	defb 008h,0fbh,011h,006h,008h,016h,000h,012h,007h,019h,014h,0fbh,003h,0fdh,008h,012h	; b5a3  ................
	defb 006h,0fbh,000h,001h,029h,014h,019h,00ah,014h,010h,0fbh,0ffh	; b5b3  ....).......

; ----------------------------------------------------------------------
; DATOS m1_af: Frase AF: Soy Noriko. Voy a la guardería.
;   0xb5bf..0xb5d6  (23 bytes)
DATA_m1_af:
	defb 02ch,010h,00ch,000h,019h,028h,00ah,0fdh,026h,003h,011h,004h,02eh,016h,0fdh,006h	; b5bf  ,....(..&.......
	defb 026h,02fh,013h,002h,029h,019h,0ffh	; b5cf

; ----------------------------------------------------------------------
; DATOS m1_b0: Frase B0: El pan de aquí está muy rico. ¿Tú también has venido
;   a comprar?
;   0xb5d6..0xb5f3  (29 bytes)
DATA_m1_b0:
	defb 00ah,00ah,019h,000h,05dh,0fch,071h,01ah,0fdh,005h,002h,00ch,002h,019h,026h,018h	; b5d6  ....].q.......&.
	defb 0fdh,001h,015h,010h,023h,000h,006h,002h,016h,007h,010h,019h,0ffh	; b5e6  ....#........

; ----------------------------------------------------------------------
; DATOS m1_b2: Frase B2: Dicen que en algún sitio hay un pico de plata.
;   0xb5f3..0xb60a  (23 bytes)
DATA_m1_b2:
	defb 014h,0fbh,00ah,006h,016h,0fdh,007h,0fbh,02eh,019h,012h,029h,01ah,00ch,006h,0fbh	; b5f3  ...........)....
	defb 0fdh,001h,029h,014h,002h,003h,0ffh	; b603

; ----------------------------------------------------------------------
; DATOS m1_b1: Frase B1: Ahora mismo las patatas están de oferta.
;   0xb60a..0xb61c  (18 bytes)
DATA_m1_b1:
	defb 002h,01fh,000h,061h,0fch,056h,057h,006h,0fbh,0fdh,005h,014h,008h,013h,0fbh,00dh	; b60a  ...a.VW.........
	defb 026h,0ffh	; b61a

; ----------------------------------------------------------------------
; DATOS m1_b3: Frase B3: Para pasar por aquí hace falta una marca.
;   0xb61c..0xb632  (22 bytes)
DATA_m1_b3:
	defb 00ah,00ah,02dh,000h,014h,005h,029h,016h,01ah,0fdh,00ch,029h,00ch,006h,0fbh,000h	; b61c  ..-...)....)....
	defb 01bh,012h,026h,003h,026h,0ffh	; b62c

; ----------------------------------------------------------------------
; DATOS m1_b4: Frase B4: A partir de aquí hay lava, es muy peligroso. Si
;   apreciáis la vida, no os acerquéis.
;   0xb632..0xb662  (48 bytes)
DATA_m1_b4:
	defb 00ah,019h,00bh,007h,01ah,000h,007h,009h,02eh,015h,0fdh,026h,003h,006h,0fbh,02eh	; b632  ...........&....
	defb 011h,010h,002h,010h,0fbh,0fdh,0fdh,002h,019h,011h,006h,0fbh,000h,005h,00ch,009h	; b642  ................
	defb 02ah,01ah,0fbh,0fdh,011h,006h,012h,0fbh,006h,017h,000h,00ah,014h,010h,0fbh,0ffh	; b652  *...............

; ----------------------------------------------------------------------
; DATOS m1_b6: Frase B6: Dicen que Dawn aparece cuando coinciden las dos lunas
;   nuevas.
;   0xb662..0xb682  (32 bytes)
DATA_m1_b6:
	defb 057h,0fbh,07bh,071h,01ah,000h,00ch,02eh,009h,0fbh,012h,006h,0fbh,0fdh,006h,00bh	; b662  W.{q............
	defb 015h,029h,014h,000h,001h,027h,02ch,02ah,029h,0fdh,00fh,003h,00ch,0fbh,030h,0ffh	; b672  .)...',*).....0.

; ----------------------------------------------------------------------
; DATOS m1_b5: Frase B5: Para conseguir la armadura poderosa hace falta una
;   herramienta.
;   0xb682..0xb6a2  (32 bytes)
DATA_m1_b5:
	defb 012h,026h,002h,000h,026h,02bh,002h,02dh,0fdh,013h,016h,002h,02ah,029h,016h,01ah	; b682  .&..&+.-....*)..
	defb 0fdh,014h,0fbh,003h,008h,0fbh,006h,0fbh,000h,01bh,012h,026h,003h,010h,0fbh,0ffh	; b692  ...........&....

; ----------------------------------------------------------------------
; DATOS m1_e2: Frase E2: Para derrotar a Exodus hay que ir a Ambrosia.
;   0xb6a2..0xb6c3  (33 bytes)
DATA_m1_e2:
	defb 047h,04bh,052h,053h,0fbh,050h,02dh,0fdh,010h,005h,00dh,016h,01ah,0fdh,0fdh,044h	; b6a2  GKRS.P-........D
	defb 071h,05fh,0fbh,06eh,04fh,044h,01dh,0fdh,002h,006h,018h,01ah,0fbh,015h,027h,017h	; b6b2  q_.nOD........'.
	defb 0ffh	; b6c2

; ----------------------------------------------------------------------
; DATOS m1_b7: Frase B7: Bienvenidos a Fawn. Habréis venido cansados.
;   0xb6c3..0xb6dc  (25 bytes)
DATA_m1_b7:
	defb 05fh,07ah,07bh,071h,01dh,000h,026h,003h,00ah,00fh,0fdh,005h,012h,006h,02ah,010h	; b6c3  _z{q..&.......*.
	defb 0fbh,02fh,010h,013h,0fbh,00ch,032h,003h,0ffh	; b6d3  ./....2..

; ----------------------------------------------------------------------
; DATOS m1_b8: Frase B8: ¿Buscáis una espada poderosa?
;   0xb6dc..0xb6f1  (21 bytes)
DATA_m1_b8:
	defb 012h,026h,002h,000h,012h,029h,007h,0fbh,02dh,0fdh,005h,00bh,006h,0fbh,00ch,013h	; b6dc  .&...)..-.......
	defb 0fbh,00dh,006h,07dh,0f7h	; b6ec

; ----------------------------------------------------------------------
; DATOS m1_b9: Frase B9: Pues dicen que está en alguna parte del ancho mar.
;   0xb6f1..0xb710  (31 bytes)
DATA_m1_b9:
	defb 00fh,02ah,015h,027h,000h,01bh,02bh,002h,003h,020h,019h,0fdh,014h,0fbh,00ah,006h	; b6f1  .*.'..+.. ......
	defb 016h,000h,001h,029h,014h,002h,003h,0fdh,01ah,015h,00ch,013h,0fbh,00dh,0ffh	; b701  ...)...........

; ----------------------------------------------------------------------
; DATOS m1_ba: Frase BA: Lo siento, pero de la armadura poderosa no sé nada.
;   0xb710..0xb733  (35 bytes)
DATA_m1_ba:
	defb 00bh,0fbh,02eh,018h,02eh,015h,006h,0fbh,027h,0fdh,012h,026h,002h,000h,026h,02bh	; b710  ........'..&..&+
	defb 002h,019h,00ah,014h,01ah,0fdh,015h,016h,023h,000h,00ch,027h,015h,002h,019h,013h	; b720  ........#..'....
	defb 0fbh,00dh,0ffh	; b730

; ----------------------------------------------------------------------
; DATOS m1_bb: Frase BB: Es un secreto, pero aquí también hay casino.
;   0xb733..0xb74e  (27 bytes)
DATA_m1_bb:
	defb 01bh,020h,012h,010h,0fbh,009h,014h,0fbh,000h,00ah,00ah,016h,01ah,0fdh,049h,04fh	; b733  . ............IO
	defb 0fbh,05ch,023h,000h,001h,029h,02eh,010h,0fbh,026h,0ffh	; b743  .\#..)...&.

; ----------------------------------------------------------------------
; DATOS m1_bc: Frase BC: Maldita sea. Hoy también he perdido el dinero.
;   0xb74e..0xb767  (25 bytes)
DATA_m1_bc:
	defb 04bh,052h,072h,000h,007h,032h,003h,023h,0fdh,01fh,010h,000h,005h,006h,018h,02dh	; b74e  KRr..2.#.......-
	defb 0fdh,00dh,02fh,013h,00ch,01fh,02fh,010h,0ffh	; b75e  ../.../..

; ----------------------------------------------------------------------
; DATOS m1_bd: Frase BD: Ahora voy a la iglesia.
;   0xb767..0xb779  (18 bytes)
DATA_m1_bd:
	defb 0f6h,002h,01fh,000h,007h,032h,003h,006h,002h,01dh,0fdh,002h,008h,014h,00ah,02bh	; b767  .....2.........+
	defb 026h,0ffh	; b777

; ----------------------------------------------------------------------
; DATOS m1_be: Frase BE: Rezar a Dios es muy importante.
;   0xb779..0xb78c  (19 bytes)
DATA_m1_be:
	defb 006h,020h,00bh,01fh,016h,000h,002h,019h,029h,00ah,014h,01ah,0fdh,010h,002h,00eh	; b779  . ......).......
	defb 012h,026h,0ffh	; b789

; ----------------------------------------------------------------------
; DATOS m1_bf: Frase BF: ¿Habéis ido ya a la plaza de la luz?
;   0xb78c..0xb7a1  (21 bytes)
DATA_m1_bf:
	defb 0f6h,01bh,006h,028h,019h,01bh,02bh,01ah,0fbh,016h,01ah,0fdh,023h,003h,000h,002h	; b78c  ...(..+.....#...
	defb 02fh,010h,019h,07dh,0ffh	; b79c

; ----------------------------------------------------------------------
; DATOS m1_c0: Frase C0: Si rezáis en la plaza de la luz, pasa algo bueno.
;   0xb7a1..0xb7bd  (28 bytes)
DATA_m1_c0:
	defb 01bh,006h,028h,019h,01bh,02bh,01ah,0fbh,013h,0fbh,0fdh,002h,019h,029h,014h,000h	; b7a1  ..(..+.......)..
	defb 002h,002h,00ah,014h,006h,0fbh,0fdh,001h,029h,019h,026h,0ffh	; b7b1  ........).&.

; ----------------------------------------------------------------------
; DATOS m1_c1: Frase C1: Contra la serpiente roja sirve la marca de la
;   serpiente.
;   0xb7bd..0xb7d9  (28 bytes)
DATA_m1_c1:
	defb 001h,006h,002h,000h,060h,05eh,0fbh,016h,01ah,0fdh,060h,05eh,0fbh,019h,000h,00ch	; b7bd  ....`^....`^....
	defb 029h,00ch,006h,0fbh,0fdh,025h,003h,00ah,003h,010h,0fbh,0ffh	; b7cd  )....%......

; ----------------------------------------------------------------------
; DATOS m1_c2: Frase C2: Ya va siendo hora de dejar la Famicom e irse a
;   dormir.
;   0xb7d9..0xb7ed  (20 bytes)
DATA_m1_c2:
	defb 00fh,02bh,00fh,02bh,000h,05fh,076h,063h,04dh,071h,0fdh,024h,022h,013h,000h,018h	; b7d9  .+.+._vcMq.$"...
	defb 015h,00bh,002h,0ffh	; b7e9

; ----------------------------------------------------------------------
; DATOS m1_c3: Frase C3: ¡Columnas de fuego en el mar! Es el fin del mundo.
;   0xb7ed..0xb80b  (30 bytes)
DATA_m1_c3:
	defb 003h,020h,019h,015h,006h,016h,0fdh,01bh,01ah,0fbh,00ch,027h,006h,0fbh,086h,086h	; b7ed  . .........'....
	defb 086h,0fdh,00ah,019h,026h,019h,000h,005h,02ch,028h,00ch,0fbh,030h,0ffh	; b7fd  ....&...,(..0.

; ----------------------------------------------------------------------
; DATOS m1_c4: Frase C4: ¿Es verdad que Exodus va a atacarnos muy pronto?
;   0xb80b..0xb833  (40 bytes)
DATA_m1_c4:
	defb 023h,003h,00dh,008h,0fbh,000h,047h,04bh,052h,053h,0fbh,050h,006h,0fbh,0fdh,005h	; b80b  #.....GKRS.P....
	defb 00fh,02fh,013h,008h,029h,014h,002h,003h,019h,01ah,0fdh,01eh,02eh,014h,003h,015h	; b81b  ./..)...........
	defb 019h,013h,0fbh,00ch,032h,003h,006h,0ffh	; b82b  ....2...

; ----------------------------------------------------------------------
; DATOS m1_c5: Frase C5: De los picos no sé nada.
;   0xb833..0xb84a  (23 bytes)
DATA_m1_c5:
	defb 0f6h,012h,029h,01ah,00ch,019h,000h,00ah,014h,015h,014h,0fbh,0fdh,007h,002h,010h	; b833  ..).............
	defb 00ah,014h,023h,000h,015h,002h,0ffh	; b843

; ----------------------------------------------------------------------
; DATOS m1_c8: Frase C8: Es un secreto, pero el pico de plata está en la cueva
;   de la muerte.
;   0xb84a..0xb868  (30 bytes)
DATA_m1_c8:
	defb 01bh,020h,012h,010h,0fbh,006h,0fbh,0fdh,007h,0fbh,02eh,019h,012h,029h,01ah,00ch	; b84a  . ...........)..
	defb 01ah,0fdh,00ch,019h,014h,0fbh,003h,008h,012h,016h,000h,001h,029h,0ffh	; b85a  ............).

; ----------------------------------------------------------------------
; DATOS m1_c6: Frase C6: La comida de aquí es suave y con mucho cuerpo.
;   0xb868..0xb884  (28 bytes)
DATA_m1_c6:
	defb 00ah,00ah,019h,000h,010h,01dh,0fbh,023h,019h,01ah,0fdh,01fh,02fh,010h,028h,014h	; b868  .......#..../.(.
	defb 00ch,013h,0fdh,00ah,008h,006h,0fbh,001h,029h,019h,026h,0ffh	; b878  ........).&.

; ----------------------------------------------------------------------
; DATOS m1_e1: Frase E1: Hay que darse prisa o Exodus despertará.
;   0xb884..0xb8a0  (28 bytes)
DATA_m1_e1:
	defb 002h,00fh,006h,0fbh,018h,01ah,0fbh,0fdh,047h,04bh,052h,053h,0fbh,050h,006h,0fbh	; b884  ........GKRS.P..
	defb 0fdh,022h,00bh,0fbh,022h,013h,00ch,01fh,003h,00fh,0fbh,0ffh	; b894  ."..".......

; ----------------------------------------------------------------------
; DATOS m1_c9: Frase C9: Esto es Dawn, el pueblo del amanecer.
;   0xb8a0..0xb8b2  (18 bytes)
DATA_m1_c9:
	defb 00ah,00ah,01ah,000h,057h,0fbh,07bh,071h,0fdh,026h,001h,009h,019h,01fh,011h,010h	; b8a0  ....W.{q.&......
	defb 0fbh,0ffh	; b8b0

; ----------------------------------------------------------------------
; DATOS m1_ca: Frase CA: Ambrosia está al otro lado del remolino. Llevad
;   muchas llaves.
;   0xb8b2..0xb8dd  (43 bytes)
DATA_m1_ca:
	defb 044h,071h,05fh,0fbh,06eh,04fh,044h,01ah,0fdh,003h,00dh,0fbh,019h,000h,021h,00ah	; b8b2  Dq_.nOD.......!.
	defb 003h,016h,000h,001h,029h,02ch,0fdh,0fdh,006h,007h,0fbh,02dh,000h,010h,008h,00bh	; b8c2  ....),.....-....
	defb 02eh,0fdh,023h,02fh,013h,002h,008h,00ah,014h,018h,0ffh	; b8d2  ..#/.......

; ----------------------------------------------------------------------
; DATOS m1_cb: Frase CB: Soy minero. Estoy buscando el pico de oro.
;   0xb8dd..0xb8fb  (30 bytes)
DATA_m1_cb:
	defb 005h,02ah,01ah,000h,010h,02eh,00ah,003h,01ch,0fdh,005h,003h,00ah,0fbh,02eh,019h	; b8dd  .*..............
	defb 012h,029h,01ah,00ch,02dh,0fdh,00bh,006h,0fbh,00ch,013h,002h,029h,0ffh	; b8ed  .)..-.......).

; ----------------------------------------------------------------------
; DATOS m1_cc: Frase CC: Podéis quedaros aquí. Hasta aquí no llegará ni
;   Exodus.
;   0xb8fb..0xb923  (40 bytes)
DATA_m1_cc:
	defb 005h,01fh,004h,00bh,02eh,006h,0fbh,010h,000h,00ah,00ah,016h,0fdh,002h,029h,006h	; b8fb  ..............).
	defb 0fbh,026h,002h,000h,047h,04bh,052h,053h,0fbh,050h,023h,0fdh,00ah,00ah,016h,01ah	; b90b  .&..GKRS.P#.....
	defb 000h,024h,02fh,013h,00ah,01fh,002h,0ffh	; b91b  .$/.....

; ----------------------------------------------------------------------
; DATOS m1_cd: Frase CD: La espada del cielo está bajo tierra. Buscadla con
;   cuidado.
;   0xb923..0xb93e  (27 bytes)
DATA_m1_cd:
	defb 013h,02eh,019h,012h,029h,007h,0fbh,01ah,0fdh,012h,011h,019h,015h,006h,0fdh,00ah	; b923  ....)...........
	defb 00ah,02bh,00ch,013h,000h,00bh,006h,0fbh,00eh,026h,0ffh	; b933  .+.......&.

; ----------------------------------------------------------------------
; DATOS m1_ce: Frase CE: ¡Cavad aquí, guau, guau! Era broma.
;   0xb93e..0xb951  (19 bytes)
DATA_m1_ce:
	defb 0f6h,00ah,00ah,01eh,02ah,000h,06fh,071h,06fh,071h,0fdh,015h,07bh,02eh,011h,030h	; b93e  ....*.oqoq..{..0
	defb 02fh,013h,0ffh	; b94e

; ----------------------------------------------------------------------
; DATOS m1_cf: Frase CF: Compradme uno a mí también.
;   0xb951..0xb961  (16 bytes)
DATA_m1_cf:
	defb 02ch,010h,00ch,016h,023h,0fdh,006h,02fh,013h,011h,032h,003h,010h,0fbh,002h,0ffh	; b951  ,...#../..2.....

; ----------------------------------------------------------------------
; DATOS m1_d0: Frase D0: He cavado en un montón de sitios buscando la espada
;   del cielo y ya estoy harto.
;   0xb961..0xb990  (47 bytes)
DATA_m1_d0:
	defb 013h,02eh,019h,012h,029h,007h,0fbh,02dh,0fdh,00bh,006h,0fbh,00ch,013h,000h,001h	; b961  ....)..-........
	defb 011h,00ah,011h,0fdh,01eh,02fh,013h,020h,010h,019h,010h,0fbh,006h,0fbh,0fdh,00bh	; b971  ...../. ........
	defb 006h,0fbh,00ch,000h,012h,006h,02ah,013h,0fdh,00ch,01fh,02fh,010h,026h,0ffh	; b981  ......*..../.&.

; ----------------------------------------------------------------------
; DATOS m1_d1: Frase D1: Acabaos Ultima antes de que me haga mayor.
;   0xb990..0xb9af  (31 bytes)
DATA_m1_d1:
	defb 01eh,0fbh,008h,006h,0fbh,000h,005h,014h,015h,016h,015h,029h,0fdh,01fh,013h,0fbh	; b990  ...........)....
	defb 016h,01ah,000h,046h,06ch,056h,077h,062h,02dh,0fdh,005h,004h,013h,018h,0ffh	; b9a0  ...FlVwb-......

; ----------------------------------------------------------------------
; DATOS m1_d2: Frase D2: El cuerno de plata tiene el poder de dormir a la
;   serpiente.
;   0xb9af..0xb9d3  (36 bytes)
DATA_m1_d2:
	defb 007h,0fbh,02eh,019h,012h,019h,01ch,0fbh,004h,01ah,000h,060h,05eh,0fbh,02dh,0fdh	; b9af  ...........`^.-.
	defb 018h,021h,027h,00eh,029h,011h,006h,027h,02dh,023h,02fh,013h,0fdh,002h,029h,02eh	; b9bf  .!'.)..'-#/...).
	defb 010h,0fbh,026h,0ffh	; b9cf

; ----------------------------------------------------------------------
; DATOS m1_d3: Frase D3: Por cierto, Yasushi Akimoto se está haciendo rico con
;   los derechos de autor.
;   0xb9d3..0xb9ef  (28 bytes)
DATA_m1_d3:
	defb 00fh,02ah,016h,00ch,013h,023h,0fdh,001h,007h,023h,014h,024h,00dh,00ch,01ah,0fdh	; b9d3  .*...#...#.$....
	defb 045h,071h,051h,0fbh,045h,015h,028h,007h,02eh,010h,0fbh,0ffh	; b9e3  EqQ.E.(.....

; ----------------------------------------------------------------------
; DATOS m1_d4: Frase D4: Je, je, je. Pronto amanecerá. Marchaos cuanto antes.
;   0xb9ef..0xba14  (37 bytes)
DATA_m1_d4:
	defb 05eh,072h,000h,05eh,072h,000h,05eh,072h,0fdh,023h,003h,00dh,008h,0fbh,000h,026h	; b9ef  ^r.^r.^r.#.....&
	defb 001h,009h,00ch,0fbh,030h,0fdh,01ah,024h,008h,000h,010h,011h,00bh,029h,006h,0fbh	; b9ff  ....0..$.....)..
	defb 026h,002h,00fh,0fbh,0ffh	; ba0f

; ----------------------------------------------------------------------
; DATOS m1_d5: Frase D5: Para conseguir un barco, venced a los piratas y
;   quitádselo.
;   0xba14..0xba3b  (39 bytes)
DATA_m1_d5:
	defb 01ch,018h,02dh,000h,013h,016h,002h,02ah,029h,016h,01ah,0fdh,006h,002h,00fh,0fbh	; ba14  ..-....*).......
	defb 008h,02dh,000h,024h,02fh,012h,009h,013h,0fdh,01ch,018h,02dh,000h,003h,01ah,0fbh	; ba24  .-.$/......-....
	defb 003h,014h,002h,002h,00eh,0fbh,0ffh	; ba34

; ----------------------------------------------------------------------
; DATOS m1_d6: Frase D6: Para conseguir un arma poderosa hace falta una
;   herramienta.
;   0xba3b..0xba5b  (32 bytes)
DATA_m1_d6:
	defb 012h,026h,002h,000h,01ch,0fbh,007h,02dh,0fdh,013h,016h,002h,02ah,029h,016h,01ah	; ba3b  .&.....-....*)..
	defb 0fdh,014h,0fbh,003h,008h,0fbh,006h,0fbh,000h,01bh,012h,026h,003h,010h,0fbh,0ffh	; ba4b  ...........&....

; ----------------------------------------------------------------------
; DATOS m1_d7: Frase D7: ¡Ay, qué monas! ¿Dónde os habéis comprado esa ropa?
;   0xba5b..0xba77  (28 bytes)
DATA_m1_d7:
	defb 001h,027h,000h,005h,02fh,00ch,030h,02ah,07bh,0fdh,00fh,019h,000h,01ch,008h,0fdh	; ba5b  .'../.0*{.......
	defb 014h,0fbh,00ah,013h,0fbh,000h,006h,02fh,010h,019h,07dh,0ffh	; ba6b  ......./..}.

; ----------------------------------------------------------------------
; DATOS m1_d8: Frase D8: Sin el pico de oro no encontraréis la armadura de la
;   tierra.
;   0xba77..0xba9c  (37 bytes)
DATA_m1_d8:
	defb 005h,003h,00ah,0fbh,02eh,019h,012h,029h,01ah,00ch,006h,0fbh,0fdh,015h,009h,02ah	; ba77  .......).......*
	defb 01ah,0fbh,0fdh,0fdh,010h,0fbh,002h,011h,019h,026h,02bh,002h,01ah,0fdh,020h,012h	; ba87  .........&+... .
	defb 006h,029h,01fh,002h,0ffh	; ba97

; ----------------------------------------------------------------------
; DATOS sobra_texto_3: Restos de textos: ninguna tabla apunta aqui
;   0xba9c..0xbabf  (35 bytes)
DATA_sobra_texto_3:
	defb 007h,0fbh,02eh,019h,012h,029h,01ah,00ch,006h,0fbh,0fdh,015h,009h,02ah,01ah,0fbh	; ba9c  .....).......*..
	defb 0fdh,0fdh,010h,0fbh,002h,011h,019h,026h,02bh,002h,01ah,0fdh,020h,012h,006h,029h	; baac  .......&+... ..)
	defb 01fh,002h,0ffh	; babc

; ----------------------------------------------------------------------
; DATOS m1_d9: Frase D9: Esto es Ambrosia.
;   0xbabf..0xbad2  (19 bytes)
DATA_m1_d9:
	defb 00ah,00ah,01ah,000h,044h,071h,05fh,0fbh,06eh,04fh,044h,0fdh,013h,0fbh,00dh,00ch	; babf  ....Dq_.nOD.....
	defb 0fbh,030h,0ffh	; bacf

; ----------------------------------------------------------------------
; DATOS m1_da: Frase DA: Recorred cada rincón del mundo: bajo la tierra,
;   dentro de los bosques y hasta las islas del confín del mar.
;   0xbad2..0xbb00  (46 bytes)
DATA_m1_da:
	defb 00eh,006h,002h,019h,000h,00dh,020h,00dh,0fbh,020h,0fdh,011h,019h,00fh,00ah,000h	; bad2  ...... .. ......
	defb 023h,028h,019h,005h,008h,0fdh,0fdh,003h,020h,019h,01ah,013h,019h,000h,00ch,01fh	; bae2  #(...... .......
	defb 01fh,013h,0fbh,023h,0fdh,010h,01bh,0fbh,00dh,029h,019h,010h,0fbh,0ffh	; baf2  ...#.....)....

; ----------------------------------------------------------------------
; DATOS m1_db: Frase DB: Con Saramando se vuelve de la muerte.
;   0xbb00..0xbb15  (21 bytes)
DATA_m1_db:
	defb 04eh,06ah,062h,071h,057h,0fbh,013h,0fbh,0fdh,00ch,000h,006h,027h,000h,026h,020h	; bb00  NjbqW.......'.&
	defb 006h,0fbh,004h,029h,0ffh	; bb10

; ----------------------------------------------------------------------
; DATOS m1_dc: Frase DC: Si os quedáis en cenizas, resucitad con Rīnka.
;   0xbb15..0xbb2c  (23 bytes)
DATA_m1_dc:
	defb 01ah,002h,016h,015h,02fh,010h,027h,0fdh,06bh,045h,071h,049h,013h,0fbh,0fdh,01ch	; bb15  ..../.'.kEqI....
	defb 02fh,006h,012h,00bh,00eh,026h,0ffh	; bb25

; ----------------------------------------------------------------------
; DATOS m1_dd: Frase DD: ¡Hiiiii!
;   0xbb2c..0xbb31  (5 bytes)
DATA_m1_dd:
	defb 05eh,05eh,07bh,071h,0ffh	; bb2c

; ----------------------------------------------------------------------
; DATOS m1_e6: Frase E6: Todavía no.
;   0xbb31..0xbb39  (8 bytes)
DATA_m1_e6:
	defb 01fh,010h,0fbh,000h,001h,006h,02eh,0ffh	; bb31  ........

; ----------------------------------------------------------------------
; DATOS m0_e6: Mensaje E6: ¿Será esto el otro mundo? Entonces ha sonado una
;   voz que te llamaba:
;   0xbb39..0xbb5b  (34 bytes)
DATA_m0_e6:
	defb 00ch,00ah,0fbh,019h,00eh,006h,002h,015h,019h,006h,0fdh,00ch,006h,00ch,000h,00fh	; bb39  ................
	defb 019h,014h,007h,0fdh,007h,020h,02dh,000h,026h,01ch,0fbh,00ah,004h,006h,0fbh,00ch	; bb49  ..... -.&.......
	defb 010h,0ffh	; bb59

; ----------------------------------------------------------------------
; DATOS m0_e7: Mensaje E7: ¡{nombre}!
;   0xbb5b..0xbb5e  (3 bytes)
DATA_m0_e7:
	defb 0f3h,026h,0ffh	; bb5b

; ----------------------------------------------------------------------
; DATOS m0_e8: Mensaje E8: Y te has despertado.
;   0xbb5e..0xbb6c  (14 bytes)
DATA_m0_e8:
	defb 00fh,00ch,013h,000h,007h,020h,01ah,000h,022h,00bh,0fbh,022h,010h,0ffh	; bb5e  ..... ..".."..

; ----------------------------------------------------------------------
; DATOS m0_e9: Mensaje E9: Bienvenidos.
;   0xbb6c..0xbb75  (9 bytes)
DATA_m0_e9:
	defb 002h,027h,02fh,00ch,030h,002h,01fh,00eh,0ffh	; bb6c  .'/.0....

; ----------------------------------------------------------------------
; DATOS m0_ea: Mensaje EA: El alma de {nombre} ha vuelto.
;   0xbb75..0xbb88  (19 bytes)
DATA_m0_ea:
	defb 0f3h,019h,000h,010h,01fh,00ch,002h,006h,0fbh,0fdh,01ch,02fh,006h,012h,00ch,01fh	; bb75  .........../....
	defb 00ch,010h,0ffh	; bb85

; ----------------------------------------------------------------------
; DATOS m0_eb: Mensaje EB: Ya está usted bien.
;   0xbb88..0xbb99  (17 bytes)
DATA_m0_eb:
	defb 023h,003h,000h,010h,0fbh,002h,00ch,0fbh,032h,003h,01ch,0fbh,013h,0fbh,00dh,026h	; bb88  #.......2......&
	defb 0ffh	; bb98

; ----------------------------------------------------------------------
; DATOS m0_ec: Mensaje EC: La operación ha sido un éxito.
;   0xbb99..0xbba9  (16 bytes)
DATA_m0_ec:
	defb 00ch,031h,00ch,0fbh,031h,012h,01ah,0fdh,00eh,002h,00ah,003h,013h,0fbh,00dh,0ffh	; bb99  .1..1...........

; ----------------------------------------------------------------------
; DATOS m0_ed: Mensaje ED: Lo siento, pero lo lleva puesto y no se lo puedo
;   comprar.
;   0xbba9..0xbbc8  (31 bytes)
DATA_m0_ed:
	defb 00bh,0fbh,02eh,018h,02eh,013h,0fbh,00dh,006h,0fbh,0fdh,00fh,003h,01bh,0fbh,00ch	; bba9  ................
	defb 013h,002h,029h,019h,013h,0fbh,0fdh,01bh,007h,014h,02ah,01fh,00eh,02eh,0ffh	; bbb9  ..).......*....

; ----------------------------------------------------------------------
; DATOS m0_ee: Mensaje EE: El barco se ha hundido en el remolino.
;   0xbbc8..0xbbd8  (16 bytes)
DATA_m0_ee:
	defb 01ch,018h,01ah,000h,003h,00dh,0fbh,016h,0fdh,01fh,007h,00ah,01fh,02ah,010h,0ffh	; bbc8  .............*..

; ----------------------------------------------------------------------
; DATOS m0_ef: Mensaje EF: ¿Cuánto tiempo habrá pasado?
;   0xbbd8..0xbbef  (23 bytes)
DATA_m0_ef:
	defb 014h,0fbh,02ah,008h,0fbh,027h,002h,019h,014h,007h,006h,0fbh,0fdh,010h,02fh,010h	; bbd8  ..*..'......../.
	defb 019h,010h,0fbh,02bh,003h,006h,0ffh	; bbe8

; ----------------------------------------------------------------------
; DATOS m0_f0: Mensaje F0: Al volver en ti, estabas tirado en una costa
;   desconocida.
;   0xbbef..0xbc09  (26 bytes)
DATA_m0_f0:
	defb 007h,006h,0fbh,012h,008h,014h,0fdh,020h,00ch,027h,017h,000h,006h,002h,006h,0fbh	; bbef  ....... .'......
	defb 02eh,016h,0fdh,010h,005h,02ah,013h,002h,010h,0ffh	; bbff  .....*....

; ----------------------------------------------------------------------
; DATOS m0_f1: Mensaje F1: Lo siento, pero con eso no trabajamos aquí.
;   0xbc09..0xbc2b  (34 bytes)
DATA_m0_f1:
	defb 00bh,0fbh,02eh,018h,02eh,013h,0fbh,00dh,006h,0fbh,0fdh,00fh,02ah,01ah,000h,003h	; bc09  ............*...
	defb 011h,013h,0fbh,01ah,0fdh,014h,028h,001h,012h,006h,02fh,013h,005h,028h,01fh,00eh	; bc19  ......(.../..(..
	defb 02eh,0ffh	; bc29

; ----------------------------------------------------------------------
; DATOS m0_f2: Mensaje F2: Han aparecido: {cifra}.
;   0xbc2b..0xbc35  (10 bytes)
DATA_m0_f2:
	defb 0f4h,006h,0fbh,0fdh,001h,027h,02ch,02ah,010h,0ffh	; bc2b  .....',*..

; ----------------------------------------------------------------------
; DATOS m0_f3: Mensaje F3: Entregado.
;   0xbc35..0xbc3c  (7 bytes)
DATA_m0_f3:
	defb 02ch,010h,00ch,01fh,00ch,010h,0ffh	; bc35

; ----------------------------------------------------------------------
; DATOS m0_f4: Mensaje F4: No se puede dar.
;   0xbc3c..0xbc43  (7 bytes)
DATA_m0_f4:
	defb 02ch,010h,00eh,01fh,00eh,02eh,0ffh	; bc3c

; ----------------------------------------------------------------------
; DATOS m0_f5: Mensaje F5: No se puede usar.
;   0xbc43..0xbc4a  (7 bytes)
DATA_m0_f5:
	defb 012h,006h,004h,01fh,00eh,02eh,0ffh	; bc43

; ----------------------------------------------------------------------
; DATOS m0_f6: Mensaje F6: Ha fallado.
;   0xbc4a..0xbc52  (8 bytes)
DATA_m0_f6:
	defb 00ch,02fh,01ah,0fch,002h,00ch,010h,0ffh	; bc4a  ./......

; ----------------------------------------------------------------------
; DATOS m0_f7: Mensaje F7: Os han descubierto.
;   0xbc52..0xbc58  (6 bytes)
DATA_m0_f7:
	defb 020h,012h,006h,02fh,010h,0ffh	; bc52

; ----------------------------------------------------------------------
; DATOS m0_f8: Mensaje F8: Al sonar el cuerno de plata, la serpiente roja se
;   ha hundido en el fondo del mar.
;   0xbc58..0xbc82  (42 bytes)
DATA_m0_f8:
	defb 007h,0fbh,02eh,019h,012h,019h,01ch,0fbh,004h,02dh,000h,01ch,008h,014h,0fdh,001h	; bc58  .........-......
	defb 006h,007h,01dh,01bh,0fbh,01ah,0fdh,0fdh,003h,020h,019h,00fh,00ah,01dh,014h,0fdh	; bc68  ......... ......
	defb 00ch,00dh,0fbh,02eh,013h,0fbh,002h,02fh,010h,0ffh	; bc78  ......./..

; ----------------------------------------------------------------------
; DATOS m0_f9: Mensaje F9: ¿Quién paga?
;   0xbc82..0xbc95  (19 bytes)
DATA_m0_f9:
	defb 014h,0fbh,015h,010h,006h,0fbh,0fdh,005h,00ch,01ah,027h,002h,016h,015h,028h,01fh	; bc82  ..........'...(.
	defb 00dh,006h,0ffh	; bc92

; ----------------------------------------------------------------------
; DATOS m0_fa: Mensaje FA: De pronto, {nombre} tenía un ankh en la mano.
;   0xbc95..0xbcb3  (30 bytes)
DATA_m0_fa:
	defb 01ch,014h,000h,007h,006h,0fbh,012h,008h,014h,0fdh,0f3h,019h,013h,016h,0fdh,044h	; bc95  ...............D
	defb 071h,04bh,006h,0fbh,000h,016h,007h,0fbh,027h,02ah,013h,002h,010h,0ffh	; bca5  qK......'*....

; ----------------------------------------------------------------------
; DATOS m0_fb: Mensaje FB: (vacío)
;   0xbcb3..0xbcb4  (1 bytes)
DATA_m0_fb:
	defb 0ffh	; bcb3

; ----------------------------------------------------------------------
; DATOS sobra_texto_4: Restos de textos: ninguna tabla apunta aqui
;   0xbcb4..0xbd00  (76 bytes)
DATA_sobra_texto_4:
	defb 00ch,013h,000h,007h,020h,01ah,000h,022h,00bh,0fbh,022h,010h,0ffh,002h,027h,02fh	; bcb4  .... ..".."...'/
	defb 00ch,030h,002h,01fh,00eh,0ffh,0f3h,019h,000h,010h,01fh,00ch,002h,006h,0fbh,0fdh	; bcc4  .0..............
	defb 01ch,02fh,006h,012h,00ch,01fh,00ch,010h,0ffh,023h,003h,000h,010h,0fbh,002h,00ch	; bcd4  ./.......#......
	defb 0fbh,032h,003h,01ch,0fbh,013h,0fbh,00dh,026h,0ffh,00ch,031h,00ch,0fbh,031h,012h	; bce4  .2......&..1..1.
	defb 01ah,0fdh,00eh,002h,00ah,003h,013h,0fbh,00dh,0ffh,00bh,0fbh	; bcf4  ............

; ----------------------------------------------------------------------
; DATOS t_nombres: Donde empieza el nombre de cada uno de los 61 monstruos y
;   personajes
;   0xbd00..0xbd7a  (122 bytes)
DATA_t_nombres:
	defb 07ah,0bdh	; bd00
	defb 07eh,0bdh	; bd02
	defb 085h,0bdh	; bd04
	defb 08bh,0bdh	; bd06
	defb 090h,0bdh	; bd08
	defb 098h,0bdh	; bd0a
	defb 09eh,0bdh	; bd0c
	defb 0a3h,0bdh	; bd0e
	defb 0a6h,0bdh	; bd10
	defb 0b0h,0bdh	; bd12
	defb 0b7h,0bdh	; bd14
	defb 0bfh,0bdh	; bd16
	defb 0c4h,0bdh	; bd18
	defb 0cch,0bdh	; bd1a
	defb 0d2h,0bdh	; bd1c
	defb 0d8h,0bdh	; bd1e
	defb 0dfh,0bdh	; bd20
	defb 0e6h,0bdh	; bd22
	defb 0edh,0bdh	; bd24
	defb 0f3h,0bdh	; bd26
	defb 0f9h,0bdh	; bd28
	defb 002h,0beh	; bd2a
	defb 00bh,0beh	; bd2c
	defb 07ah,0bdh	; bd2e
	defb 07ah,0bdh	; bd30
	defb 07ah,0bdh	; bd32
	defb 07ah,0bdh	; bd34
	defb 07ah,0bdh	; bd36
	defb 07ah,0bdh	; bd38
	defb 07ah,0bdh	; bd3a
	defb 011h,0beh	; bd3c
	defb 016h,0beh	; bd3e
	defb 01bh,0beh	; bd40
	defb 01fh,0beh	; bd42
	defb 025h,0beh	; bd44
	defb 02bh,0beh	; bd46
	defb 02fh,0beh	; bd48
	defb 035h,0beh	; bd4a
	defb 03bh,0beh	; bd4c
	defb 041h,0beh	; bd4e
	defb 045h,0beh	; bd50
	defb 04bh,0beh	; bd52
	defb 050h,0beh	; bd54
	defb 054h,0beh	; bd56
	defb 05bh,0beh	; bd58
	defb 060h,0beh	; bd5a
	defb 065h,0beh	; bd5c
	defb 06bh,0beh	; bd5e
	defb 071h,0beh	; bd60
	defb 077h,0beh	; bd62
	defb 07ah,0beh	; bd64
	defb 07eh,0beh	; bd66
	defb 084h,0beh	; bd68
	defb 08ah,0beh	; bd6a
	defb 090h,0beh	; bd6c
	defb 096h,0beh	; bd6e
	defb 09ch,0beh	; bd70
	defb 0a2h,0beh	; bd72
	defb 0a8h,0beh	; bd74
	defb 0aeh,0beh	; bd76
	defb 0b6h,0beh	; bd78

; ----------------------------------------------------------------------
; DATOS nombre_00: 00h, 17h, 18h, 19h, 1Ah, 1Bh, 1Ch, 1Dh: Orco
;   0xbd7a..0xbd7e  (4 bytes)
DATA_nombre_00:
	defb 048h,07bh,04bh,0ffh	; bd7a

; ----------------------------------------------------------------------
; DATOS nombre_01: 01h: Goblin
;   0xbd7e..0xbd85  (7 bytes)
DATA_nombre_01:
	defb 04dh,0fbh,05fh,0fbh,06bh,071h,0ffh	; bd7e

; ----------------------------------------------------------------------
; DATOS nombre_02: 02h: Esqueleto
;   0xbd85..0xbd8b  (6 bytes)
DATA_nombre_02:
	defb 050h,04ch,06ch,057h,071h,0ffh	; bd85

; ----------------------------------------------------------------------
; DATOS nombre_03: 03h: Ghoul
;   0xbd8b..0xbd90  (5 bytes)
DATA_nombre_03:
	defb 04bh,0fbh,07bh,06ch,0ffh	; bd8b

; ----------------------------------------------------------------------
; DATOS nombre_04: 04h: Gigante
;   0xbd90..0xbd98  (8 bytes)
DATA_nombre_04:
	defb 04fh,0fbh,073h,045h,044h,071h,057h,0ffh	; bd90  O.sEDqW.

; ----------------------------------------------------------------------
; DATOS nombre_05: 05h: Gólem
;   0xbd98..0xbd9e  (6 bytes)
DATA_nombre_05:
	defb 04dh,0fbh,07bh,06dh,064h,0ffh	; bd98

; ----------------------------------------------------------------------
; DATOS nombre_06: 06h: Titán
;   0xbd9e..0xbda3  (5 bytes)
DATA_nombre_06:
	defb 053h,045h,053h,071h,0ffh	; bd9e

; ----------------------------------------------------------------------
; DATOS nombre_07: 07h: Carterista
;   0xbda3..0xbda6  (3 bytes)
DATA_nombre_07:
	defb 00dh,028h,0ffh	; bda3

; ----------------------------------------------------------------------
; DATOS nombre_08: 08h: Bandolero
;   0xbda6..0xbdb0  (10 bytes)
DATA_nombre_08:
	defb 05fh,0fbh,06bh,04ah,0fbh,073h,071h,057h,0fbh,0ffh	; bda6  _.kJ.sqW..

; ----------------------------------------------------------------------
; DATOS nombre_09: 09h: Pincher
;   0xbdb0..0xbdb7  (7 bytes)
DATA_nombre_09:
	defb 05eh,0fch,071h,054h,073h,07bh,0ffh	; bdb0

; ----------------------------------------------------------------------
; DATOS nombre_0a: 0Ah: Bradle
;   0xbdb7..0xbdbf  (8 bytes)
DATA_nombre_0a:
	defb 05fh,0fbh,06dh,045h,057h,0fbh,06ch,0ffh	; bdb7  _.mEW.l.

; ----------------------------------------------------------------------
; DATOS nombre_0b: 0Bh: Snatch
;   0xbdbf..0xbdc4  (5 bytes)
DATA_nombre_0b:
	defb 050h,058h,072h,054h,0ffh	; bdbf

; ----------------------------------------------------------------------
; DATOS nombre_0c: 0Ch: Gárgola
;   0xbdc4..0xbdcc  (8 bytes)
DATA_nombre_0c:
	defb 049h,0fbh,07bh,04dh,0fbh,045h,06ch,0ffh	; bdc4  I.{M.El.

; ----------------------------------------------------------------------
; DATOS nombre_0d: 0Dh: Manes
;   0xbdcc..0xbdd2  (6 bytes)
DATA_nombre_0d:
	defb 062h,07bh,05bh,045h,050h,0ffh	; bdcc

; ----------------------------------------------------------------------
; DATOS nombre_0e: 0Eh: Demonio
;   0xbdd2..0xbdd8  (6 bytes)
DATA_nombre_0e:
	defb 056h,0fbh,07bh,066h,071h,0ffh	; bdd2

; ----------------------------------------------------------------------
; DATOS nombre_0f: 0Fh: Grifo
;   0xbdd8..0xbddf  (7 bytes)
DATA_nombre_0f:
	defb 04bh,0fbh,06bh,05fh,077h,071h,0ffh	; bdd8

; ----------------------------------------------------------------------
; DATOS nombre_10: 10h: Wyvern
;   0xbddf..0xbde6  (7 bytes)
DATA_nombre_10:
	defb 06fh,045h,05dh,0fbh,07bh,071h,0ffh	; bddf

; ----------------------------------------------------------------------
; DATOS nombre_11: 11h: Dragón
;   0xbde6..0xbded  (7 bytes)
DATA_nombre_11:
	defb 057h,0fbh,06ah,04dh,0fbh,071h,0ffh	; bde6

; ----------------------------------------------------------------------
; DATOS nombre_12: 12h: Diablo
;   0xbded..0xbdf3  (6 bytes)
DATA_nombre_12:
	defb 056h,0fbh,05eh,0fbh,06ch,0ffh	; bded

; ----------------------------------------------------------------------
; DATOS nombre_13: 13h: Balron
;   0xbdf3..0xbdf9  (6 bytes)
DATA_nombre_13:
	defb 05dh,0fbh,06ch,06eh,071h,0ffh	; bdf3

; ----------------------------------------------------------------------
; DATOS nombre_14: 14h: Serpiente marina
;   0xbdf9..0xbe02  (9 bytes)
DATA_nombre_14:
	defb 04fh,07bh,04eh,07bh,05dh,0fch,071h,057h,0ffh	; bdf9  O{N{].qW.

; ----------------------------------------------------------------------
; DATOS nombre_15: 15h: Man-o-war
;   0xbe02..0xbe0b  (9 bytes)
DATA_nombre_15:
	defb 062h,071h,000h,048h,000h,046h,07ah,07bh,0ffh	; be02  bq.H.Fz{.

; ----------------------------------------------------------------------
; DATOS nombre_16: 16h: Piratas
;   0xbe0b..0xbe11  (6 bytes)
DATA_nombre_16:
	defb 006h,002h,00fh,0fbh,008h,0ffh	; be0b

; ----------------------------------------------------------------------
; DATOS nombre_1e: 1Eh: El rey
;   0xbe11..0xbe16  (5 bytes)
DATA_nombre_1e:
	defb 005h,003h,00bh,01fh,0ffh	; be11

; ----------------------------------------------------------------------
; DATOS nombre_1f: 1Fh: Sacerdote
;   0xbe16..0xbe1b  (5 bytes)
DATA_nombre_1f:
	defb 00ch,02eh,01ch,0fch,0ffh	; be16

; ----------------------------------------------------------------------
; DATOS nombre_20: 20h: Soldado
;   0xbe1b..0xbe1f  (4 bytes)
DATA_nombre_20:
	defb 01dh,002h,00ch,0ffh	; be1b

; ----------------------------------------------------------------------
; DATOS nombre_21: 21h: Mercader
;   0xbe1f..0xbe25  (6 bytes)
DATA_nombre_21:
	defb 00ch,032h,003h,016h,02eh,0ffh	; be1f

; ----------------------------------------------------------------------
; DATOS nombre_22: 22h: Mercader
;   0xbe25..0xbe2b  (6 bytes)
DATA_nombre_22:
	defb 00ch,032h,003h,016h,02eh,0ffh	; be25

; ----------------------------------------------------------------------
; DATOS nombre_23: 23h: Suelo
;   0xbe2b..0xbe2f  (4 bytes)
DATA_nombre_23:
	defb 05fh,06eh,044h,0ffh	; be2b

; ----------------------------------------------------------------------
; DATOS nombre_24: 24h: Mercader
;   0xbe2f..0xbe35  (6 bytes)
DATA_nombre_24:
	defb 00ch,032h,003h,016h,02eh,0ffh	; be2f

; ----------------------------------------------------------------------
; DATOS nombre_25: 25h: Mercader
;   0xbe35..0xbe3b  (6 bytes)
DATA_nombre_25:
	defb 00ch,032h,003h,016h,02eh,0ffh	; be35

; ----------------------------------------------------------------------
; DATOS nombre_26: 26h: Adivino
;   0xbe3b..0xbe41  (6 bytes)
DATA_nombre_26:
	defb 003h,027h,015h,002h,00ch,0ffh	; be3b

; ----------------------------------------------------------------------
; DATOS nombre_27: 27h: Hombre
;   0xbe41..0xbe45  (4 bytes)
DATA_nombre_27:
	defb 005h,014h,00ah,0ffh	; be41

; ----------------------------------------------------------------------
; DATOS nombre_28: 28h: Niño
;   0xbe45..0xbe4b  (6 bytes)
DATA_nombre_28:
	defb 00ch,032h,003h,018h,02eh,0ffh	; be45

; ----------------------------------------------------------------------
; DATOS nombre_29: 29h: Payaso
;   0xbe4b..0xbe50  (5 bytes)
DATA_nombre_29:
	defb 05eh,0fch,047h,06eh,0ffh	; be4b

; ----------------------------------------------------------------------
; DATOS nombre_2a: 2Ah: Mujer
;   0xbe50..0xbe54  (4 bytes)
DATA_nombre_2a:
	defb 005h,02eh,015h,0ffh	; be50

; ----------------------------------------------------------------------
; DATOS nombre_2b: 2Bh: Niña
;   0xbe54..0xbe5b  (7 bytes)
DATA_nombre_2b:
	defb 00ch,032h,003h,00ch,0fbh,032h,0ffh	; be54

; ----------------------------------------------------------------------
; DATOS nombre_2c: 2Ch: Guardia
;   0xbe5b..0xbe60  (5 bytes)
DATA_nombre_2c:
	defb 00ch,031h,004h,002h,0ffh	; be5b

; ----------------------------------------------------------------------
; DATOS nombre_2d: 2Dh: Anciana
;   0xbe60..0xbe65  (5 bytes)
DATA_nombre_2d:
	defb 02bh,003h,01ah,0fbh,0ffh	; be60

; ----------------------------------------------------------------------
; DATOS nombre_2e: 2Eh: Anciano
;   0xbe65..0xbe6b  (6 bytes)
DATA_nombre_2e:
	defb 02bh,003h,00ch,0fbh,02eh,0ffh	; be65

; ----------------------------------------------------------------------
; DATOS nombre_2f: 2Fh: Camarero
;   0xbe6b..0xbe71  (6 bytes)
DATA_nombre_2f:
	defb 05dh,0fbh,07bh,056h,071h,0ffh	; be6b

; ----------------------------------------------------------------------
; DATOS nombre_30: 30h: Camarero
;   0xbe71..0xbe77  (6 bytes)
DATA_nombre_30:
	defb 05dh,0fbh,07bh,056h,071h,0ffh	; be71

; ----------------------------------------------------------------------
; DATOS nombre_31: 31h: Caballo
;   0xbe77..0xbe7a  (3 bytes)
DATA_nombre_31:
	defb 003h,01fh,0ffh	; be77

; ----------------------------------------------------------------------
; DATOS nombre_32: 32h: Médico
;   0xbe7a..0xbe7e  (4 bytes)
DATA_nombre_32:
	defb 002h,00ch,030h,0ffh	; be7a

; ----------------------------------------------------------------------
; DATOS nombre_33: 33h: Sombra (しゃどう: suena a «shadow»; es una suposición)
;   0xbe7e..0xbe84  (6 bytes)
DATA_nombre_33:
	defb 00ch,030h,014h,0fbh,003h,0ffh	; be7e

; ----------------------------------------------------------------------
; DATOS nombre_34: 34h: Sombra (しゃどう: suena a «shadow»; es una suposición)
;   0xbe84..0xbe8a  (6 bytes)
DATA_nombre_34:
	defb 00ch,030h,014h,0fbh,003h,0ffh	; be84

; ----------------------------------------------------------------------
; DATOS nombre_35: 35h: Sombra (しゃどう: suena a «shadow»; es una suposición)
;   0xbe8a..0xbe90  (6 bytes)
DATA_nombre_35:
	defb 00ch,030h,014h,0fbh,003h,0ffh	; be8a

; ----------------------------------------------------------------------
; DATOS nombre_36: 36h: Sombra (しゃどう: suena a «shadow»; es una suposición)
;   0xbe90..0xbe96  (6 bytes)
DATA_nombre_36:
	defb 00ch,030h,014h,0fbh,003h,0ffh	; be90

; ----------------------------------------------------------------------
; DATOS nombre_37: 37h: Sombra (しゃどう: suena a «shadow»; es una suposición)
;   0xbe96..0xbe9c  (6 bytes)
DATA_nombre_37:
	defb 00ch,030h,014h,0fbh,003h,0ffh	; be96

; ----------------------------------------------------------------------
; DATOS nombre_38: 38h: Sombra (しゃどう: suena a «shadow»; es una suposición)
;   0xbe9c..0xbea2  (6 bytes)
DATA_nombre_38:
	defb 00ch,030h,014h,0fbh,003h,0ffh	; be9c

; ----------------------------------------------------------------------
; DATOS nombre_39: 39h: Sombra (しゃどう: suena a «shadow»; es una suposición)
;   0xbea2..0xbea8  (6 bytes)
DATA_nombre_39:
	defb 00ch,030h,014h,0fbh,003h,0ffh	; bea2

; ----------------------------------------------------------------------
; DATOS nombre_3a: 3Ah: Sombra (しゃどう: suena a «shadow»; es una suposición)
;   0xbea8..0xbeae  (6 bytes)
DATA_nombre_3a:
	defb 00ch,030h,014h,0fbh,003h,0ffh	; bea8

; ----------------------------------------------------------------------
; DATOS nombre_3b: 3Bh: Noriko Hidaka
;   0xbeae..0xbeb6  (8 bytes)
DATA_nombre_3b:
	defb 01bh,010h,0fbh,006h,019h,028h,00ah,0ffh	; beae  .....(..

; ----------------------------------------------------------------------
; DATOS nombre_3c: 3Ch: Remolino
;   0xbeb6..0xbeba  (4 bytes)
DATA_nombre_3c:
	defb 003h,00dh,0fbh,0ffh	; beb6

; ----------------------------------------------------------------------
; DATOS sobra_texto_5: Relleno
;   0xbeba..0xbfa0  (230 bytes)
DATA_sobra_texto_5:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; befa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf9a

; ----------------------------------------------------------------------
; DATOS arranque_famicom: Restos de la version de Famicom: 48 bytes de codigo
;   de 6502. Pone a cero 2000h, espera dos veces a 2002h, escribe el banco en
;   9FFFh bit a bit (el mapper MMC1) y salta a C000h
;   0xbfa0..0xbfd0  (48 bytes)
DATA_arranque_famicom:
	defb 0a9h,000h,08dh,000h,020h,0a2h,002h,0adh,002h,020h,010h,0fbh,0cah,0d0h,0f8h,009h	; bfa0  .... .... ......
	defb 0ffh,08dh,0ffh,09fh,0a9h,01eh,020h,0bch,0ffh,04ch,000h,0c0h,08dh,0ffh,09fh,04ah	; bfb0  ...... ..L.....J
	defb 08dh,0ffh,09fh,04ah,08dh,0ffh,09fh,04ah,08dh,0ffh,09fh,04ah,08dh,0ffh,09fh,060h	; bfc0  ...J...J...J...`

; ----------------------------------------------------------------------
; DATOS sobra_texto_6: Relleno
;   0xbfd0..0xbff0  (32 bytes)
DATA_sobra_texto_6:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe0  ................

; ----------------------------------------------------------------------
; DATOS vectores_famicom: Y sus vectores: RTI en FFF0h, y NMI, RESET e IRQ
;   (FFF0h, FFA0h y FFF0h); el juego corria en 8000h a BFFFh, igual que aqui
;   0xbff0..0xc000  (16 bytes)
DATA_vectores_famicom:
	defb 040h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0ffh,0a0h,0ffh,0f0h,0ffh	; bff0  @...............
