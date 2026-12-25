; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 0E
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS t_mensajes_0: Donde empieza cada uno de los 256 mensajes del juego
;   (corren hasta el banco 0F)
;   0x8000..0x8200  (512 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0E, en 0x8000: los textos, primera parte =====
; ----------------------------------------------------------------------
DATA_t_mensajes_0:
	defb 000h,082h	; 8000
	defb 029h,082h	; 8002
	defb 049h,082h	; 8004
	defb 053h,082h	; 8006
	defb 079h,082h	; 8008
	defb 0a6h,082h	; 800a
	defb 0c8h,082h	; 800c
	defb 0f3h,082h	; 800e
	defb 0f3h,082h	; 8010
	defb 0f3h,082h	; 8012
	defb 0f3h,082h	; 8014
	defb 0f3h,082h	; 8016
	defb 0f3h,082h	; 8018
	defb 0f3h,082h	; 801a
	defb 0f3h,082h	; 801c
	defb 0f3h,082h	; 801e
	defb 0fdh,082h	; 8020
	defb 00dh,083h	; 8022
	defb 018h,083h	; 8024
	defb 029h,083h	; 8026
	defb 031h,083h	; 8028
	defb 034h,083h	; 802a
	defb 03ch,083h	; 802c
	defb 045h,083h	; 802e
	defb 055h,083h	; 8030
	defb 06fh,083h	; 8032
	defb 079h,083h	; 8034
	defb 086h,083h	; 8036
	defb 096h,083h	; 8038
	defb 0a6h,083h	; 803a
	defb 0b8h,083h	; 803c
	defb 0c0h,083h	; 803e
	defb 0ceh,083h	; 8040
	defb 0dah,083h	; 8042
	defb 0ech,083h	; 8044
	defb 0fdh,083h	; 8046
	defb 009h,084h	; 8048
	defb 014h,084h	; 804a
	defb 027h,084h	; 804c
	defb 02eh,084h	; 804e
	defb 037h,084h	; 8050
	defb 049h,084h	; 8052
	defb 055h,084h	; 8054
	defb 061h,084h	; 8056
	defb 071h,084h	; 8058
	defb 07eh,084h	; 805a
	defb 094h,084h	; 805c
	defb 0a2h,084h	; 805e
	defb 0b5h,084h	; 8060
	defb 0c4h,084h	; 8062
	defb 0e8h,084h	; 8064
	defb 0f2h,084h	; 8066
	defb 008h,085h	; 8068
	defb 02bh,085h	; 806a
	defb 034h,085h	; 806c
	defb 056h,085h	; 806e
	defb 077h,085h	; 8070
	defb 095h,085h	; 8072
	defb 0b3h,085h	; 8074
	defb 0e3h,085h	; 8076
	defb 018h,086h	; 8078
	defb 044h,086h	; 807a
	defb 088h,086h	; 807c
	defb 091h,086h	; 807e
	defb 0b2h,086h	; 8080
	defb 0d2h,086h	; 8082
	defb 0f1h,086h	; 8084
	defb 006h,087h	; 8086
	defb 011h,087h	; 8088
	defb 01fh,087h	; 808a
	defb 02fh,087h	; 808c
	defb 039h,087h	; 808e
	defb 04ah,087h	; 8090
	defb 070h,087h	; 8092
	defb 08ch,087h	; 8094
	defb 0a7h,087h	; 8096
	defb 0c3h,087h	; 8098
	defb 0dfh,087h	; 809a
	defb 0f3h,087h	; 809c
	defb 006h,088h	; 809e
	defb 01bh,088h	; 80a0
	defb 02eh,088h	; 80a2
	defb 040h,088h	; 80a4
	defb 052h,088h	; 80a6
	defb 076h,088h	; 80a8
	defb 088h,088h	; 80aa
	defb 091h,088h	; 80ac
	defb 0eeh,088h	; 80ae
	defb 008h,089h	; 80b0
	defb 00fh,089h	; 80b2
	defb 08fh,089h	; 80b4
	defb 0a9h,089h	; 80b6
	defb 0b7h,089h	; 80b8
	defb 0d7h,089h	; 80ba
	defb 000h,08ah	; 80bc
	defb 02ch,08ah	; 80be
	defb 052h,08ah	; 80c0
	defb 07ah,08ah	; 80c2
	defb 084h,08ah	; 80c4
	defb 08eh,08ah	; 80c6
	defb 02ch,08bh	; 80c8
	defb 041h,08bh	; 80ca
	defb 048h,08bh	; 80cc
	defb 057h,08bh	; 80ce
	defb 084h,08bh	; 80d0
	defb 099h,08bh	; 80d2
	defb 0aah,08bh	; 80d4
	defb 0c0h,08bh	; 80d6
	defb 0f4h,08bh	; 80d8
	defb 09bh,08ah	; 80da
	defb 0aeh,08ah	; 80dc
	defb 0dch,08ah	; 80de
	defb 02eh,08ch	; 80e0
	defb 048h,08ch	; 80e2
	defb 062h,08ch	; 80e4
	defb 071h,08ch	; 80e6
	defb 08dh,08ch	; 80e8
	defb 0ach,08ch	; 80ea
	defb 0c4h,08ch	; 80ec
	defb 0ddh,08ch	; 80ee
	defb 0f2h,08ch	; 80f0
	defb 007h,08dh	; 80f2
	defb 01eh,08dh	; 80f4
	defb 017h,090h	; 80f6
	defb 055h,090h	; 80f8
	defb 093h,090h	; 80fa
	defb 035h,08dh	; 80fc
	defb 049h,08dh	; 80fe
	defb 069h,08dh	; 8100
	defb 077h,08dh	; 8102
	defb 080h,08dh	; 8104
	defb 08ch,08dh	; 8106
	defb 0a6h,08dh	; 8108
	defb 0b6h,08dh	; 810a
	defb 0d2h,08dh	; 810c
	defb 0e5h,08dh	; 810e
	defb 000h,08eh	; 8110
	defb 02ah,08eh	; 8112
	defb 025h,08bh	; 8114
	defb 03ah,08eh	; 8116
	defb 0feh,08ah	; 8118
	defb 064h,08eh	; 811a
	defb 072h,08eh	; 811c
	defb 07fh,08eh	; 811e
	defb 090h,08eh	; 8120
	defb 0aah,08eh	; 8122
	defb 0bbh,08eh	; 8124
	defb 0d2h,08eh	; 8126
	defb 0e7h,08eh	; 8128
	defb 007h,08fh	; 812a
	defb 00dh,08fh	; 812c
	defb 028h,08fh	; 812e
	defb 047h,08fh	; 8130
	defb 00fh,08bh	; 8132
	defb 076h,08fh	; 8134
	defb 07fh,08fh	; 8136
	defb 09bh,08fh	; 8138
	defb 0a7h,08fh	; 813a
	defb 0bbh,08fh	; 813c
	defb 0d9h,08fh	; 813e
	defb 0d0h,090h	; 8140
	defb 0ffh,090h	; 8142
	defb 008h,091h	; 8144
	defb 049h,091h	; 8146
	defb 088h,091h	; 8148
	defb 0c6h,091h	; 814a
	defb 005h,092h	; 814c
	defb 01bh,092h	; 814e
	defb 02fh,092h	; 8150
	defb 042h,092h	; 8152
	defb 056h,092h	; 8154
	defb 0f8h,092h	; 8156
	defb 05ah,093h	; 8158
	defb 0a8h,093h	; 815a
	defb 063h,094h	; 815c
	defb 0d7h,094h	; 815e
	defb 094h,095h	; 8160
	defb 00ah,096h	; 8162
	defb 029h,096h	; 8164
	defb 048h,096h	; 8166
	defb 093h,096h	; 8168
	defb 099h,096h	; 816a
	defb 0e0h,096h	; 816c
	defb 0feh,096h	; 816e
	defb 032h,097h	; 8170
	defb 064h,097h	; 8172
	defb 091h,097h	; 8174
	defb 0c2h,097h	; 8176
	defb 0fbh,097h	; 8178
	defb 022h,098h	; 817a
	defb 056h,098h	; 817c
	defb 08fh,098h	; 817e
	defb 0d0h,098h	; 8180
	defb 0e0h,098h	; 8182
	defb 0f0h,098h	; 8184
	defb 008h,099h	; 8186
	defb 025h,099h	; 8188
	defb 043h,099h	; 818a
	defb 05ah,099h	; 818c
	defb 06dh,099h	; 818e
	defb 084h,099h	; 8190
	defb 09ch,099h	; 8192
	defb 0b4h,099h	; 8194
	defb 029h,09ah	; 8196
	defb 093h,09ah	; 8198
	defb 0fbh,09ah	; 819a
	defb 017h,08bh	; 819c
	defb 023h,08eh	; 819e
	defb 058h,09bh	; 81a0
	defb 0eeh,09bh	; 81a2
	defb 0bch,09ch	; 81a4
	defb 075h,09dh	; 81a6
	defb 09bh,09dh	; 81a8
	defb 0c4h,09dh	; 81aa
	defb 0efh,09dh	; 81ac
	defb 006h,09eh	; 81ae
	defb 014h,09eh	; 81b0
	defb 01ch,09eh	; 81b2
	defb 02ch,09eh	; 81b4
	defb 03fh,09eh	; 81b6
	defb 03fh,09eh	; 81b8
	defb 04bh,09eh	; 81ba
	defb 068h,09eh	; 81bc
	defb 074h,09eh	; 81be
	defb 099h,09eh	; 81c0
	defb 0b4h,09eh	; 81c2
	defb 0bbh,09eh	; 81c4
	defb 0ceh,09eh	; 81c6
	defb 0ebh,09eh	; 81c8
	defb 00eh,09fh	; 81ca
	defb 039h,0bbh	; 81cc
	defb 05bh,0bbh	; 81ce
	defb 05eh,0bbh	; 81d0
	defb 06ch,0bbh	; 81d2
	defb 075h,0bbh	; 81d4
	defb 088h,0bbh	; 81d6
	defb 099h,0bbh	; 81d8
	defb 0a9h,0bbh	; 81da
	defb 0c8h,0bbh	; 81dc
	defb 0d8h,0bbh	; 81de
	defb 0efh,0bbh	; 81e0
	defb 009h,0bch	; 81e2
	defb 02bh,0bch	; 81e4
	defb 035h,0bch	; 81e6
	defb 03ch,0bch	; 81e8
	defb 043h,0bch	; 81ea
	defb 04ah,0bch	; 81ec
	defb 052h,0bch	; 81ee
	defb 058h,0bch	; 81f0
	defb 082h,0bch	; 81f2
	defb 095h,0bch	; 81f4
	defb 0b3h,0bch	; 81f6
	defb 0b3h,0bch	; 81f8
	defb 0b3h,0bch	; 81fa
	defb 0b3h,0bch	; 81fc
	defb 0b3h,0bch	; 81fe

; ----------------------------------------------------------------------
; DATOS m0_00: Mensaje 00: Hablar / Magia / Luchar / Estado / Objeto / Dar /
;   Coger / Escalera / Otras
;   0x8200..0x8229  (41 bytes)
DATA_m0_00:
	defb 01ah,015h,00dh,0fdh,01fh,01eh,003h,0fdh,010h,010h,006h,003h,0fdh,050h,056h,07bh	; 8200  .............PV{
	defb 053h,050h,0fdh,014h,0fbh,003h,008h,0fbh,0fdh,02ch,010h,00dh,0fdh,014h,029h,0fdh	; 8210  SP.......,....).
	defb 01ah,00ch,00ah,0fbh,0fdh,00fh,019h,010h,0ffh	; 8220  .........

; ----------------------------------------------------------------------
; DATOS m0_01: Mensaje 01: Comida / Oro / Caballo / Orden / Regalo / Rezar
;   0x8229..0x8249  (32 bytes)
DATA_m0_01:
	defb 00ch,032h,008h,028h,032h,003h,0fdh,04dh,0fbh,07bh,06ch,057h,0fbh,0fdh,003h,01fh	; 8229  .2.(2..M.{lW....
	defb 0fdh,010h,002h,02ah,012h,0fdh,005h,008h,028h,023h,019h,0fdh,002h,019h,029h,0ffh	; 8239  ...*....(#....).

; ----------------------------------------------------------------------
; DATOS m0_02: Mensaje 02: No hay nadie.
;   0x8249..0x8253  (10 bytes)
DATA_m0_02:
	defb 010h,0fbh,02ah,023h,000h,002h,01fh,00eh,02eh,0ffh	; 8249  ..*#......

; ----------------------------------------------------------------------
; DATOS m0_03: Mensaje 03: Kunte / Medora / Rā / Shīra / Ūra / Medorasu /
;   Karūra / Gomedora / Merā / Ashuramu / Dakunte / Todomera / Arutera /
;   Dakumente / Dakini / Namusokia (los 16 hechizos de ma…
;   0x8253..0x8279  (38 bytes)
DATA_m0_03:
	defb 04bh,071h,056h,0fdh,065h,057h,0fbh,06ah,0fdh,06ah,07bh,0fdh,04fh,07bh,06ah,0fdh	; 8253  KqV.eW.j.j{.O{j.
	defb 046h,07bh,06ah,0fdh,065h,057h,0fbh,06ah,050h,0fdh,049h,06ch,07bh,06ah,0fdh,04dh	; 8263  F{j.eW.jP.Il{j.M
	defb 0fbh,065h,057h,0fbh,06ah,0fdh	; 8273

; ----------------------------------------------------------------------
; DATOS m0_04: Mensaje 04: Merā / Ashuramu / Dakunte / Todomera / Arutera /
;   Dakumente / Dakini / Namusokia (la segunda página de los de magia); y
;   siguen los de fe
;   0x8279..0x82a6  (45 bytes)
DATA_m0_04:
	defb 065h,06ah,07bh,0fdh,044h,04fh,074h,06ah,064h,0fdh,053h,0fbh,04bh,071h,056h,0fdh	; 8279  ej{.DOtjd.S.KqV.
	defb 057h,057h,0fbh,065h,06ah,0fdh,044h,06ch,056h,06ah,0fdh,053h,0fbh,04bh,065h,071h	; 8289  WW.ej.DlVj.S.Keq
	defb 056h,0fdh,053h,0fbh,04ah,059h,0fdh,058h,064h,052h,04ah,044h,0fdh	; 8299  V.S.JY.XdRJD.

; ----------------------------------------------------------------------
; DATOS m0_05: Mensaje 05: Kūn / Unemu / Ari / Mī / Ūda / Shīda / Yōda /
;   Arukoto / Sekuito / Homī / Arinami / Bieda / Sukūn / Saramando / Esukūn /
;   Rīnka (los 16 hechizos de fe); y «No hay nada»
;   0x82a6..0x82c8  (34 bytes)
DATA_m0_05:
	defb 04bh,07bh,071h,0fdh,046h,05bh,064h,0fdh,044h,06bh,0fdh,063h,07bh,0fdh,046h,07bh	; 82a6  K{q.F[d.Dk.c{.F{
	defb 053h,0fbh,0fdh,04fh,07bh,053h,0fbh,0fdh,069h,07bh,053h,0fbh,0fdh,044h,06ch,04dh	; 82b6  S..O{S..i{S..DlM
	defb 057h,0fdh	; 82c6

; ----------------------------------------------------------------------
; DATOS m0_06: Mensaje 06: Sekuito / Homī / Arinami / Bieda / Sukūn /
;   Saramando / Esukūn / Rīnka (la segunda página de los de fe); y «No hay
;   nada»
;   0x82c8..0x82f3  (43 bytes)
DATA_m0_06:
	defb 051h,04bh,045h,057h,0fdh,061h,063h,07bh,0fdh,044h,06bh,058h,063h,0fdh,05eh,0fbh	; 82c8  QKEW.ac{.DkXc.^.
	defb 047h,053h,0fbh,0fdh,050h,04bh,07bh,071h,0fdh,04eh,06ah,062h,071h,057h,0fbh,0fdh	; 82d8  GS..PK{q.NjbqW..
	defb 047h,050h,04bh,07bh,071h,0fdh,06bh,045h,071h,049h,0fdh	; 82e8  GPK{q.kEqI.

; ----------------------------------------------------------------------
; DATOS m0_07: Mensaje 07: No hay nada.
;   0x82f3..0x82fd  (10 bytes)
DATA_m0_07:
	defb 015h,016h,023h,000h,001h,028h,01fh,00eh,02eh,0ffh	; 82f3  ..#..(....

; ----------------------------------------------------------------------
; DATOS m0_10: Mensaje 10: {nombre} ha conseguido {cosa} de oro.
;   0x82fd..0x830d  (16 bytes)
DATA_m0_10:
	defb 0f3h,01ah,0fdh,0f5h,090h,098h,095h,08dh,02dh,0fdh,013h,016h,002h,02ah,010h,0ffh	; 82fd  ........-....*..

; ----------------------------------------------------------------------
; DATOS m0_11: Mensaje 11: Aquí no hay ninguna escalera.
;   0x830d..0x8318  (11 bytes)
DATA_m0_11:
	defb 01ah,00ch,00ah,0fbh,015h,02eh,006h,015h,002h,026h,0ffh	; 830d  .........&.

; ----------------------------------------------------------------------
; DATOS m0_12: Mensaje 12: Habéis repartido la comida entre todos.
;   0x8318..0x8329  (17 bytes)
DATA_m0_12:
	defb 00ch,032h,008h,028h,032h,003h,02dh,0fdh,020h,02eh,015h,013h,0fbh,02ch,009h,010h	; 8318  .2.(2.-. ....,..
	defb 0ffh	; 8328

; ----------------------------------------------------------------------
; DATOS m0_13: Mensaje 13: No tenéis caballos.
;   0x8329..0x8331  (8 bytes)
DATA_m0_13:
	defb 003h,01fh,01ah,002h,01fh,00eh,02eh,0ffh	; 8329  ........

; ----------------------------------------------------------------------
; DATOS m0_14: Mensaje 14: OK
;   0x8331..0x8334  (3 bytes)
DATA_m0_14:
	defb 098h,094h,0ffh	; 8331

; ----------------------------------------------------------------------
; DATOS m0_15: Mensaje 15: No tienes tanto.
;   0x8334..0x833c  (8 bytes)
DATA_m0_15:
	defb 00fh,02eh,015h,016h,015h,002h,026h,0ffh	; 8334  ......&.

; ----------------------------------------------------------------------
; DATOS m0_16: Mensaje 16: Os habéis cambiado de sitio.
;   0x833c..0x8345  (9 bytes)
DATA_m0_16:
	defb 00ah,003h,010h,002h,00ch,01fh,00ch,010h,0ffh	; 833c  .........

; ----------------------------------------------------------------------
; DATOS m0_17: Mensaje 17: Pero la magia no ha hecho efecto.
;   0x8345..0x8355  (16 bytes)
DATA_m0_17:
	defb 00ch,006h,00ch,0fdh,01fh,01eh,003h,01ah,000h,007h,006h,015h,006h,02fh,010h,0ffh	; 8345  ............./..

; ----------------------------------------------------------------------
; DATOS m0_18: Mensaje 18: Lo sentimos mucho. Todavía no está hecho.
;   0x8355..0x836f  (26 bytes)
DATA_m0_18:
	defb 023h,003h,00ch,02ch,009h,000h,001h,028h,01fh,00eh,02eh,0fdh,01fh,010h,0fbh,000h	; 8355  #..,...(........
	defb 013h,0fbh,007h,013h,005h,028h,01fh,00eh,02eh,0ffh	; 8365  .....(....

; ----------------------------------------------------------------------
; DATOS m0_19: Mensaje 19: Fe / Magia
;   0x836f..0x8379  (10 bytes)
DATA_m0_19:
	defb 01eh,003h,028h,007h,0fdh,01fh,028h,032h,008h,0ffh	; 836f  ..(...(2..

; ----------------------------------------------------------------------
; DATOS m0_1a: Mensaje 1A: Todo se ha iluminado a tu alrededor.
;   0x8379..0x8386  (13 bytes)
DATA_m0_1a:
	defb 001h,010h,028h,006h,0fbh,001h,006h,029h,008h,015h,02fh,010h,0ffh	; 8379  ..(....)../..

; ----------------------------------------------------------------------
; DATOS m0_1b: Mensaje 1B: Bajáis un piso.
;   0x8386..0x8396  (16 bytes)
DATA_m0_1b:
	defb 002h,02fh,006h,002h,00ch,010h,016h,0fdh,002h,014h,0fbh,003h,00ch,01fh,00dh,0ffh	; 8386  ./..............

; ----------------------------------------------------------------------
; DATOS m0_1c: Mensaje 1C: Subís un piso.
;   0x8396..0x83a6  (16 bytes)
DATA_m0_1c:
	defb 002h,02fh,006h,002h,003h,004h,016h,0fdh,002h,014h,0fbh,003h,00ch,01fh,00dh,0ffh	; 8396  ./..............

; ----------------------------------------------------------------------
; DATOS m0_1d: Mensaje 1D: Todo se ha iluminado todavía más.
;   0x83a6..0x83b8  (18 bytes)
DATA_m0_1d:
	defb 001h,010h,028h,006h,0fbh,002h,02fh,00fh,003h,0fdh,001h,006h,029h,008h,015h,02fh	; 83a6  ..(.../.....)../
	defb 010h,0ffh	; 83b6

; ----------------------------------------------------------------------
; DATOS m0_1e: Mensaje 1E: Os trasladáis.
;   0x83b8..0x83c0  (8 bytes)
DATA_m0_1e:
	defb 002h,014h,0fbh,003h,00ch,01fh,00dh,0ffh	; 83b8  ........

; ----------------------------------------------------------------------
; DATOS m0_1f: Mensaje 1F: Volvéis a la superficie.
;   0x83c0..0x83ce  (14 bytes)
DATA_m0_1f:
	defb 011h,00ch,0fbh,032h,003h,016h,0fdh,023h,014h,0fbh,028h,01fh,00dh,0ffh	; 83c0  ...2...#..(...

; ----------------------------------------------------------------------
; DATOS m0_20: Mensaje 20: Desplegáis el mapa.
;   0x83ce..0x83da  (12 bytes)
DATA_m0_20:
	defb 062h,072h,05fh,0fch,02dh,000h,01bh,027h,007h,01fh,00dh,0ffh	; 83ce  br_.-..'....

; ----------------------------------------------------------------------
; DATOS m0_21: Mensaje 21: Luchar / Magia / Objeto
;   0x83da..0x83ec  (18 bytes)
DATA_m0_21:
	defb 000h,010h,010h,006h,003h,0fdh,000h,01fh,01eh,003h,0fdh,000h,014h,0fbh,003h,008h	; 83da  ................
	defb 0fbh,0ffh	; 83ea

; ----------------------------------------------------------------------
; DATOS m0_22: Mensaje 22: {nombre} ha recibido {cosa} de daño.
;   0x83ec..0x83fd  (17 bytes)
DATA_m0_22:
	defb 0f3h,01ah,0fdh,0f5h,019h,053h,0fbh,065h,07bh,04fh,0fbh,02dh,0fdh,003h,009h,010h	; 83ec  .....S.e{O.-....
	defb 0ffh	; 83fc

; ----------------------------------------------------------------------
; DATOS m0_23: Mensaje 23: {nombre} ha acabado con {cifra}.
;   0x83fd..0x8409  (12 bytes)
DATA_m0_23:
	defb 0f3h,01ah,0fdh,0f4h,02dh,0fdh,024h,02fh,012h,009h,010h,0ffh	; 83fd  ....-.$/....

; ----------------------------------------------------------------------
; DATOS m0_24: Mensaje 24: El ataque ha fallado.
;   0x8409..0x8414  (11 bytes)
DATA_m0_24:
	defb 00ah,003h,009h,0fbh,007h,00ch,02fh,01ah,0fch,002h,0ffh	; 8409  ....../....

; ----------------------------------------------------------------------
; DATOS m0_25: Mensaje 25: Yo no sé usar la magia.
;   0x8414..0x8427  (19 bytes)
DATA_m0_25:
	defb 02ch,010h,00ch,01ah,000h,01fh,01eh,003h,015h,02eh,013h,0fdh,012h,006h,004h,01fh	; 8414  ,...............
	defb 00eh,02eh,0ffh	; 8424

; ----------------------------------------------------------------------
; DATOS m0_26: Mensaje 26: ¿En qué dirección?
;   0x8427..0x842e  (7 bytes)
DATA_m0_26:
	defb 01eh,003h,00ah,003h,01ah,07dh,0ffh	; 8427

; ----------------------------------------------------------------------
; DATOS m0_27: Mensaje 27: En diagonal no se puede.
;   0x842e..0x8437  (9 bytes)
DATA_m0_27:
	defb 015h,015h,022h,01ah,000h,053h,0fbh,065h,0ffh	; 842e  .."..S.e.

; ----------------------------------------------------------------------
; DATOS m0_28: Mensaje 28: {nombre} ha hecho {cosa} de daño.
;   0x8437..0x8449  (18 bytes)
DATA_m0_28:
	defb 0f3h,01ah,0fdh,0f5h,019h,053h,0fbh,065h,07bh,04fh,0fbh,02dh,0fdh,001h,010h,004h	; 8437  .....S.e{O.-....
	defb 010h,0ffh	; 8447

; ----------------------------------------------------------------------
; DATOS m0_29: Mensaje 29: {nombre} ha muerto.
;   0x8449..0x8455  (12 bytes)
DATA_m0_29:
	defb 0f3h,01ah,0fdh,00ch,02eh,013h,0fbh,00ch,01fh,02fh,010h,0ffh	; 8449  ........./..

; ----------------------------------------------------------------------
; DATOS m0_2a: Mensaje 2A: Habéis aniquilado a: {cifra}.
;   0x8455..0x8461  (12 bytes)
DATA_m0_2a:
	defb 0f4h,02dh,0fdh,00eh,0fbh,02eh,022h,012h,00bh,00eh,010h,0ffh	; 8455  .-....".....

; ----------------------------------------------------------------------
; DATOS m0_2b: Mensaje 2B: El grupo ha sido aniquilado.
;   0x8461..0x8471  (16 bytes)
DATA_m0_2b:
	defb 05dh,0fch,07bh,056h,077h,01ah,000h,0fdh,00eh,0fbh,02eh,022h,012h,00ch,010h,0ffh	; 8461  ].{Vw......"....

; ----------------------------------------------------------------------
; DATOS m0_2c: Mensaje 2C: Por ahí no se puede ir.
;   0x8471..0x847e  (13 bytes)
DATA_m0_2c:
	defb 00fh,02fh,011h,016h,01ah,000h,0fdh,002h,009h,015h,002h,026h,0ffh	; 8471  ./.........&.

; ----------------------------------------------------------------------
; DATOS m0_2d: Mensaje 2D: ¡Una trampa! {nombre} ha recibido {cosa} de daño.
;   0x847e..0x8494  (22 bytes)
DATA_m0_2d:
	defb 02ch,015h,010h,0fbh,000h,0f3h,01ah,0fdh,0f5h,019h,053h,0fbh,065h,07bh,04fh,0fbh	; 847e  ,.........S.e{O.
	defb 02dh,0fdh,003h,009h,010h,0ffh	; 848e

; ----------------------------------------------------------------------
; DATOS m0_2e: Mensaje 2E: {nombre} está envenenado.
;   0x8494..0x84a2  (14 bytes)
DATA_m0_2e:
	defb 0f3h,01ah,0fdh,014h,0fbh,008h,016h,000h,005h,006h,00bh,02ah,010h,0ffh	; 8494  ...........*..

; ----------------------------------------------------------------------
; DATOS m0_2f: Mensaje 2F: ¡Una trampa! Pero {nombre} la ha esquivado.
;   0x84a2..0x84b5  (19 bytes)
DATA_m0_2f:
	defb 02ch,015h,010h,0fbh,0fdh,00ch,006h,00ch,000h,0f3h,01ah,0fdh,003h,01fh,008h,026h	; 84a2  ,..............&
	defb 009h,010h,0ffh	; 84b2

; ----------------------------------------------------------------------
; DATOS m0_30: Mensaje 30: {nombre} no lleva nada.
;   0x84b5..0x84c4  (15 bytes)
DATA_m0_30:
	defb 0f3h,01ah,000h,015h,016h,023h,0fdh,023h,02fh,013h,002h,01fh,00eh,02eh,0ffh	; 84b5  .....#.#/......

; ----------------------------------------------------------------------
; DATOS m0_31: Mensaje 31: Habéis descansado en la tienda. Todos han
;   recuperado fuerzas.
;   0x84c4..0x84e8  (36 bytes)
DATA_m0_31:
	defb 056h,071h,057h,013h,0fbh,000h,025h,02fh,008h,028h,024h,00dh,020h,0fdh,00eh,0fbh	; 84c4  VqW...%/.($. ...
	defb 02eh,002h,02eh,019h,000h,010h,002h,028h,032h,008h,006h,0fbh,0fdh,006h,002h,01ch	; 84d4  .......(2.......
	defb 008h,00ch,010h,0ffh	; 84e4

; ----------------------------------------------------------------------
; DATOS m0_32: Mensaje 32: El tiempo se ha parado.
;   0x84e8..0x84f2  (10 bytes)
DATA_m0_32:
	defb 014h,007h,006h,0fbh,000h,014h,01fh,02fh,010h,0ffh	; 84e8  ......./..

; ----------------------------------------------------------------------
; DATOS m0_33: Mensaje 33: Un viento tibio os ha acariciado la cara.
;   0x84f2..0x8508  (22 bytes)
DATA_m0_33:
	defb 015h,01fh,001h,010h,010h,006h,002h,000h,006h,00eh,0fbh,006h,0fbh,0fdh,01eh,005h	; 84f2  ................
	defb 02dh,000h,015h,022h,010h,0ffh	; 8502

; ----------------------------------------------------------------------
; DATOS m0_34: Mensaje 34: Pero ha soplado un viento extraño y todo se ha
;   quedado a oscuras.
;   0x8508..0x852b  (35 bytes)
DATA_m0_34:
	defb 00ch,006h,00ch,000h,01ch,00ch,007h,0fbh,015h,006h,00eh,0fbh,006h,0fbh,0fdh,01ch	; 8508  ................
	defb 002h,013h,000h,01fh,02ch,028h,01ah,0fdh,008h,027h,008h,015h,02fh,013h,00ch,01fh	; 8518  ....,(...'../...
	defb 02fh,010h,0ffh	; 8528

; ----------------------------------------------------------------------
; DATOS m0_35: Mensaje 35: Subir / Bajar
;   0x852b..0x8534  (9 bytes)
DATA_m0_35:
	defb 019h,01eh,0fbh,029h,0fdh,005h,028h,029h,0ffh	; 852b  ...)..().

; ----------------------------------------------------------------------
; DATOS m0_36: Mensaje 36: ¡Un gremlin! Le ha robado la comida a {nombre}.
;   0x8534..0x8556  (34 bytes)
DATA_m0_36:
	defb 04bh,0fbh,06dh,064h,06bh,071h,006h,0fbh,000h,001h,027h,02ch,02ah,010h,0fdh,0fdh	; 8534  K.mdkq....',*...
	defb 0fdh,0f3h,01ah,0fdh,00ch,032h,008h,028h,032h,003h,02dh,0fdh,017h,00dh,01fh,02ah	; 8544  .....2.(2.-....*
	defb 010h,0ffh	; 8554

; ----------------------------------------------------------------------
; DATOS m0_37: Mensaje 37: Habéis encontrado la marca de la serpiente. ¿Quién
;   se la pone?
;   0x8556..0x8577  (33 bytes)
DATA_m0_37:
	defb 01dh,01bh,0fbh,019h,00ch,029h,00ch,02dh,0fdh,01ah,02fh,009h,02eh,00ch,010h,0fdh	; 8556  .....).-../.....
	defb 0fdh,010h,0fbh,02ah,006h,0fbh,00ch,029h,00ch,02dh,0fdh,005h,00ch,01fh,00dh,006h	; 8566  ...*...).-......
	defb 0ffh	; 8576

; ----------------------------------------------------------------------
; DATOS m0_38: Mensaje 38: Al apretar el brazo contra la marca, la señal se ha
;   quedado grabada en él.
;   0x8577..0x8595  (30 bytes)
DATA_m0_38:
	defb 003h,013h,0fbh,02dh,00ch,029h,00ch,016h,0fdh,005h,00ch,012h,009h,029h,014h,0fdh	; 8577  ...-.).......)..
	defb 003h,013h,0fbh,016h,000h,001h,014h,006h,0fbh,019h,00ah,02fh,010h,0ffh	; 8587  .........../..

; ----------------------------------------------------------------------
; DATOS m0_39: Mensaje 39: Aquí hay una fuente. ¿Quién bebe?
;   0x8595..0x85b3  (30 bytes)
DATA_m0_39:
	defb 00ah,00ah,016h,01ah,000h,002h,00dh,0fbh,020h,006h,0fbh,0fdh,001h,028h,01fh,00dh	; 8595  ........ ....(..
	defb 0fdh,010h,0fbh,02ah,006h,0fbh,000h,019h,020h,01fh,00dh,006h,07dh,0ffh	; 85a5  ...*.... ...}.

; ----------------------------------------------------------------------
; DATOS m0_3a: Mensaje 3A: {nombre} ha tomado un sorbo de la fuente. El agua
;   está buenísima y le ha devuelto las fuerzas.
;   0x85b3..0x85e3  (48 bytes)
DATA_m0_3a:
	defb 0f3h,006h,0fbh,002h,00dh,0fbh,020h,019h,0fdh,020h,00dh,0fbh,02dh,000h,01bh,014h	; 85b3  ...... .. ..-...
	defb 008h,011h,019h,021h,014h,0fdh,0fdh,014h,013h,023h,005h,002h,00ch,002h,020h,00dh	; 85c3  ...!.....#.... .
	defb 0fbh,013h,0fbh,0fdh,011h,006h,027h,006h,0fbh,000h,02ch,002h,013h,007h,010h,0ffh	; 85d3  ......'...,.....

; ----------------------------------------------------------------------
; DATOS m0_3b: Mensaje 3B: {nombre} ha tomado un sorbo de la fuente. Tenía
;   veneno, y {nombre} se ha envenenado.
;   0x85e3..0x8618  (53 bytes)
DATA_m0_3b:
	defb 0f3h,006h,0fbh,002h,00dh,0fbh,020h,019h,0fdh,020h,00dh,0fbh,02dh,000h,01bh,014h	; 85e3  ...... .. ..-...
	defb 008h,011h,019h,021h,014h,0fdh,0fdh,014h,0fbh,008h,006h,0fbh,000h,01ah,002h,02fh	; 85f3  ...!.........../
	defb 013h,002h,013h,0fdh,0f3h,01ah,014h,0fbh,008h,016h,0fdh,005h,006h,00bh,02ah,013h	; 8603  ..............*.
	defb 00ch,01fh,02fh,010h,0ffh	; 8613

; ----------------------------------------------------------------------
; DATOS m0_3c: Mensaje 3C: {nombre} ha tomado un sorbo de la fuente. Sabía
;   raro y se ha puesto malo.
;   0x8618..0x8644  (44 bytes)
DATA_m0_3c:
	defb 0f3h,006h,0fbh,002h,00dh,0fbh,020h,019h,0fdh,020h,00dh,0fbh,02dh,000h,01bh,014h	; 8618  ...... .. ..-...
	defb 008h,011h,019h,021h,014h,0fdh,0fdh,01dh,02eh,015h,001h,00ch,0fbh,006h,0fbh,00ch	; 8628  ...!............
	defb 013h,0fdh,007h,023h,011h,02ch,029h,008h,015h,02fh,010h,0ffh	; 8638  ...#.,)../..

; ----------------------------------------------------------------------
; DATOS m0_3d: Mensaje 3D: {nombre} ha tomado un sorbo de la fuente. El agua
;   fresca le ha limpiado el veneno del cuerpo, y se siente como nuevo.
;   0x8644..0x8688  (68 bytes)
DATA_m0_3d:
	defb 0f3h,006h,0fbh,002h,00dh,0fbh,020h,019h,0fdh,020h,00dh,0fbh,02dh,000h,01bh,014h	; 8644  ...... .. ..-...
	defb 008h,011h,019h,021h,014h,0fdh,0fdh,00bh,02ch,024h,006h,015h,020h,00dh,0fbh,013h	; 8654  ...!....,$.. ...
	defb 0fbh,0fdh,006h,027h,010h,0fbh,006h,027h,000h,014h,0fbh,008h,006h,0fbh,017h,009h	; 8664  ...'...'........
	defb 0fdh,0fdh,00dh,006h,0fbh,00dh,006h,0fbh,00ch,002h,000h,007h,023h,011h,016h,0fdh	; 8674  ............#...
	defb 015h,02fh,010h,0ffh	; 8684

; ----------------------------------------------------------------------
; DATOS m0_3e: Mensaje 3E: Habéis abierto la puerta.
;   0x8688..0x8691  (9 bytes)
DATA_m0_3e:
	defb 057h,0fbh,044h,02dh,000h,001h,009h,010h,0ffh	; 8688  W.D-.....

; ----------------------------------------------------------------------
; DATOS m0_3f: Mensaje 3F: Habéis encontrado la marca de la fuerza. ¿Quién se
;   la pone?
;   0x8691..0x86b2  (33 bytes)
DATA_m0_3f:
	defb 011h,006h,027h,019h,00ch,029h,00ch,02dh,0fdh,01ah,02fh,009h,02eh,00ch,010h,0fdh	; 8691  ..'..).-../.....
	defb 0fdh,010h,0fbh,02ah,006h,0fbh,00ch,029h,00ch,02dh,0fdh,005h,00ch,01fh,00dh,006h	; 86a1  ...*...).-......
	defb 0ffh	; 86b1

; ----------------------------------------------------------------------
; DATOS m0_40: Mensaje 40: Habéis encontrado la marca del rey. ¿Quién se la
;   pone?
;   0x86b2..0x86d2  (32 bytes)
DATA_m0_40:
	defb 005h,003h,019h,00ch,029h,00ch,02dh,0fdh,01ah,02fh,009h,02eh,00ch,010h,0fdh,0fdh	; 86b2  ....).-../......
	defb 010h,0fbh,02ah,006h,0fbh,00ch,029h,00ch,02dh,0fdh,005h,00ch,01fh,00dh,006h,0ffh	; 86c2  ..*...).-.......

; ----------------------------------------------------------------------
; DATOS m0_41: Mensaje 41: Habéis encontrado la marca del fuego. ¿Quién se la
;   pone?
;   0x86d2..0x86f1  (31 bytes)
DATA_m0_41:
	defb 01bh,019h,00ch,029h,00ch,02dh,0fdh,01ah,02fh,009h,02eh,00ch,010h,0fdh,0fdh,010h	; 86d2  ...).-../.......
	defb 0fbh,02ah,006h,0fbh,00ch,029h,00ch,02dh,0fdh,005h,00ch,01fh,00dh,006h,0ffh	; 86e2  .*...).-.......

; ----------------------------------------------------------------------
; DATOS m0_42: Mensaje 42: El veneno ha desaparecido del cuerpo de {nombre}.
;   0x86f1..0x8706  (21 bytes)
DATA_m0_42:
	defb 0f3h,019h,006h,027h,010h,0fbh,006h,027h,0fdh,014h,0fbh,008h,006h,0fbh,000h,007h	; 86f1  ...'...'........
	defb 004h,00bh,02fh,010h,0ffh	; 8701

; ----------------------------------------------------------------------
; DATOS m0_43: Mensaje 43: {nombre} está muerto.
;   0x8706..0x8711  (11 bytes)
DATA_m0_43:
	defb 0f3h,01ah,0fdh,00ch,02eh,013h,0fbh,002h,01fh,00dh,0ffh	; 8706  ...........

; ----------------------------------------------------------------------
; DATOS m0_44: Mensaje 44: {nombre} es ceniza.
;   0x8711..0x871f  (14 bytes)
DATA_m0_44:
	defb 0f3h,01ah,0fdh,01ah,002h,016h,000h,015h,02fh,013h,002h,01fh,00dh,0ffh	; 8711  ......../.....

; ----------------------------------------------------------------------
; DATOS m0_45: Mensaje 45: {nombre} ha renacido de sus cenizas.
;   0x871f..0x872f  (16 bytes)
DATA_m0_45:
	defb 0f3h,01ah,0fdh,01ah,002h,006h,027h,000h,026h,020h,006h,0fbh,004h,02fh,010h,0ffh	; 871f  ......'.& .../..

; ----------------------------------------------------------------------
; DATOS m0_46: Mensaje 46: {nombre} ha vuelto a la vida.
;   0x872f..0x8739  (10 bytes)
DATA_m0_46:
	defb 0f3h,01ah,0fdh,002h,007h,006h,004h,02fh,010h,0ffh	; 872f  ......./..

; ----------------------------------------------------------------------
; DATOS m0_47: Mensaje 47: {nombre} se ha convertido en ceniza.
;   0x8739..0x874a  (17 bytes)
DATA_m0_47:
	defb 0f3h,01ah,01ah,002h,016h,0fdh,000h,015h,02fh,013h,00ch,01fh,002h,01fh,00ch,010h	; 8739  ......../.......
	defb 0ffh	; 8749

; ----------------------------------------------------------------------
; DATOS m0_48: Mensaje 48: Ha sonado una voz. Lo que tienes delante es el
;   vientre de Exodus.
;   0x874a..0x8770  (38 bytes)
DATA_m0_48:
	defb 00ah,004h,006h,0fbh,000h,01bh,01bh,0fbh,002h,010h,0fdh,022h,019h,01fh,004h,016h	; 874a  ..........."....
	defb 000h,001h,029h,019h,01ah,0fdh,047h,04bh,052h,053h,0fbh,050h,019h,000h,010h,002h	; 875a  ..)...GKRS.P....
	defb 014h,0fbh,003h,010h,0fbh,0ffh	; 876a

; ----------------------------------------------------------------------
; DATOS m0_49: Mensaje 49: Pon la tablilla correcta en el primer altar.
;   0x8770..0x878c  (28 bytes)
DATA_m0_49:
	defb 010h,0fbh,002h,002h,011h,019h,00bh,002h,010h,0fbh,02eh,016h,0fdh,010h,010h,0fbh	; 8770  ................
	defb 00ch,002h,00eh,007h,01ah,0fbh,02eh,02dh,0fdh,005h,009h,0ffh	; 8780  .......-....

; ----------------------------------------------------------------------
; DATOS m0_4a: Mensaje 4A: Pon la tablilla correcta en el segundo altar.
;   0x878c..0x87a7  (27 bytes)
DATA_m0_4a:
	defb 010h,0fbh,002h,016h,019h,00bh,002h,010h,0fbh,02eh,016h,0fdh,010h,010h,0fbh,00ch	; 878c  ................
	defb 002h,00eh,007h,01ah,0fbh,02eh,02dh,0fdh,005h,009h,0ffh	; 879c  ......-....

; ----------------------------------------------------------------------
; DATOS m0_4b: Mensaje 4B: Pon la tablilla correcta en el tercer altar.
;   0x87a7..0x87c3  (28 bytes)
DATA_m0_4b:
	defb 010h,0fbh,002h,00bh,02eh,019h,00bh,002h,010h,0fbh,02eh,016h,0fdh,010h,010h,0fbh	; 87a7  ................
	defb 00ch,002h,00eh,007h,01ah,0fbh,02eh,02dh,0fdh,005h,009h,0ffh	; 87b7  .......-....

; ----------------------------------------------------------------------
; DATOS m0_4c: Mensaje 4C: Pon la tablilla correcta en el cuarto altar.
;   0x87c3..0x87df  (28 bytes)
DATA_m0_4c:
	defb 010h,0fbh,002h,026h,02eh,019h,00bh,002h,010h,0fbh,02eh,016h,0fdh,010h,010h,0fbh	; 87c3  ...&............
	defb 00ch,002h,00eh,007h,01ah,0fbh,02eh,02dh,0fdh,005h,009h,0ffh	; 87d3  .......-....

; ----------------------------------------------------------------------
; DATOS m0_4d: Mensaje 4D: Tablilla: Muerte / Sol / Amor / Luna
;   0x87df..0x87f3  (20 bytes)
DATA_m0_4d:
	defb 000h,00eh,007h,01ah,0fbh,02eh,0fdh,00ch,0fdh,010h,002h,026h,003h,0fdh,001h,002h	; 87df  ...........&....
	defb 0fdh,012h,007h,0ffh	; 87ef

; ----------------------------------------------------------------------
; DATOS m0_4e: Mensaje 4E: Habéis colocado la tablilla del amor.
;   0x87f3..0x8806  (19 bytes)
DATA_m0_4e:
	defb 001h,002h,019h,000h,00eh,007h,01ah,0fbh,02eh,02dh,0fdh,051h,072h,057h,00ch,01fh	; 87f3  .........-.QrW..
	defb 00ch,010h,0ffh	; 8803

; ----------------------------------------------------------------------
; DATOS m0_4f: Mensaje 4F: Habéis colocado la tablilla del sol.
;   0x8806..0x881b  (21 bytes)
DATA_m0_4f:
	defb 010h,002h,026h,003h,019h,000h,00eh,007h,01ah,0fbh,02eh,02dh,0fdh,051h,072h,057h	; 8806  ..&........-.QrW
	defb 00ch,01fh,00ch,010h,0ffh	; 8816

; ----------------------------------------------------------------------
; DATOS m0_50: Mensaje 50: Habéis colocado la tablilla de la luna.
;   0x881b..0x882e  (19 bytes)
DATA_m0_50:
	defb 012h,007h,019h,000h,00eh,007h,01ah,0fbh,02eh,02dh,0fdh,051h,072h,057h,00ch,01fh	; 881b  .........-.QrW..
	defb 00ch,010h,0ffh	; 882b

; ----------------------------------------------------------------------
; DATOS m0_51: Mensaje 51: Habéis colocado la tablilla de la muerte.
;   0x882e..0x8840  (18 bytes)
DATA_m0_51:
	defb 00ch,019h,000h,00eh,007h,01ah,0fbh,02eh,02dh,0fdh,051h,072h,057h,00ch,01fh,00ch	; 882e  ........-.QrW...
	defb 010h,0ffh	; 883e

; ----------------------------------------------------------------------
; DATOS m0_52: Mensaje 52: {nombre} ha desaparecido de repente.
;   0x8840..0x8852  (18 bytes)
DATA_m0_52:
	defb 0f3h,006h,0fbh,0fdh,014h,012h,00eh,0fbh,02eh,000h,00ch,032h,003h,022h,012h,00ch	; 8840  ...........2."..
	defb 010h,0ffh	; 8850

; ----------------------------------------------------------------------
; DATOS m0_53: Mensaje 53: Todos los altares han quedado sellados, y se ha
;   hecho el silencio.
;   0x8852..0x8876  (36 bytes)
DATA_m0_53:
	defb 00dh,01dh,0fbh,013h,019h,000h,00bh,002h,010h,0fbh,02eh,006h,0fbh,0fdh,01ch,003h	; 8852  ................
	defb 00ch,0fbh,027h,02ah,0fdh,001h,010h,028h,006h,0fbh,000h,00ch,00dh,0fbh,006h,016h	; 8862  ..'*...(........
	defb 015h,02fh,010h,0ffh	; 8872

; ----------------------------------------------------------------------
; DATOS m0_54: Mensaje 54: El vientre de Exodus se ha parado.
;   0x8876..0x8888  (18 bytes)
DATA_m0_54:
	defb 047h,04bh,052h,053h,0fbh,050h,019h,0fdh,010h,002h,014h,0fbh,003h,01ah,000h,024h	; 8876  GKRS.P.........$
	defb 020h,0ffh	; 8886

; ----------------------------------------------------------------------
; DATOS m0_55: Mensaje 55: Ha fallado.
;   0x8888..0x8891  (9 bytes)
DATA_m0_55:
	defb 00ch,02fh,01ah,0fch,002h,000h,00ch,010h,0ffh	; 8888  ./.......

; ----------------------------------------------------------------------
; DATOS m0_56: Mensaje 56: Una voz ha sonado de no se sabe dónde: «{nombre},
;   bienvenido. En respuesta a tu oración, te concedo el cuerno de plata.
;   Hazlo sonar cuando la serpiente te cierre el paso…
;   0x8891..0x88ee  (93 bytes)
DATA_m0_56:
	defb 014h,0fbh,00ah,006h,027h,014h,023h,015h,008h,0fdh,00ah,004h,006h,0fbh,000h,01bh	; 8891  ....'.#.........
	defb 01bh,0fbh,002h,010h,0fdh,0f3h,026h,000h,026h,008h,007h,010h,015h,0fdh,00fh,015h	; 88a1  ......&.&.......
	defb 010h,019h,000h,002h,019h,028h,016h,00ah,010h,004h,0fdh,007h,0fbh,02eh,019h,012h	; 88b1  .....(..........
	defb 019h,01ch,0fbh,004h,02dh,0fdh,00bh,00dh,0fbh,009h,026h,003h,0fdh,00fh,015h,010h	; 88c1  ....-.....&.....
	defb 019h,01fh,004h,016h,000h,01dh,01bh,0fbh,006h,0fbh,0fdh,010h,011h,01ch,00bh,006h	; 88d1  ................
	defb 0fbh,02fh,010h,014h,007h,0fdh,01ch,008h,006h,0fbh,026h,002h,0ffh	; 88e1  ./........&..

; ----------------------------------------------------------------------
; DATOS m0_57: Mensaje 57: Eres una persona de mucha fe.
;   0x88ee..0x8908  (26 bytes)
DATA_m0_57:
	defb 001h,015h,010h,01ah,0fdh,014h,013h,023h,000h,00ch,02eh,00ch,0fbh,02eh,01ch,0fbh	; 88ee  .......#........
	defb 006h,002h,0fdh,01bh,014h,013h,0fbh,00dh,018h,0ffh	; 88fe  ..........

; ----------------------------------------------------------------------
; DATOS m0_58: Mensaje 58: Gracias.
;   0x8908..0x890f  (7 bytes)
DATA_m0_58:
	defb 001h,028h,006h,0fbh,014h,003h,0ffh	; 8908

; ----------------------------------------------------------------------
; DATOS m0_59: Mensaje 59: Ha aparecido el Rey del Tiempo. «¡Valientes! Bien
;   habéis hecho en llegar hasta aquí. En honor a vuestro valor os diré el
;   secreto de las tablillas que sellan a Exodus: am…
;   0x890f..0x898f  (128 bytes)
DATA_m0_59:
	defb 014h,007h,019h,005h,003h,006h,0fbh,000h,001h,027h,02ch,02ah,010h,0fdh,0fdh,0fdh	; 890f  .........',*....
	defb 025h,003h,00ch,030h,010h,011h,026h,0fdh,026h,008h,000h,00ah,00ah,01fh,013h,0fbh	; 891f  %..0..&.&.......
	defb 01fh,002h,027h,02ah,010h,0fdh,00fh,019h,000h,025h,003h,007h,02dh,010h,010h,004h	; 892f  ..'*.....%..-...
	defb 0fdh,047h,04bh,052h,053h,0fbh,050h,02dh,01ch,003h,002h,02eh,00dh,029h,0fdh,00eh	; 893f  .GKRS.P-.....)..
	defb 007h,01ah,0fbh,02eh,019h,000h,01bh,020h,012h,02dh,0fdh,00fh,015h,010h,010h,011h	; 894f  ....... .-......
	defb 016h,000h,005h,00ch,004h,026h,003h,0fdh,001h,002h,000h,010h,002h,026h,003h,000h	; 895f  .....&.......&..
	defb 012h,007h,000h,00ch,0fdh,00ah,019h,000h,00ch,0fbh,031h,02eh,00ch,0fbh,032h,013h	; 896f  ..........1...2.
	defb 0fbh,0fdh,00bh,002h,010h,0fbh,02eh,016h,000h,005h,008h,006h,0fbh,026h,002h,0ffh	; 897f  .............&..

; ----------------------------------------------------------------------
; DATOS m0_5a: Mensaje 5A: {nombre} ha recuperado {cosa} puntos de vida.
;   0x898f..0x89a9  (26 bytes)
DATA_m0_5a:
	defb 0f3h,01ah,0fdh,0f5h,061h,0fch,045h,071h,057h,019h,0fdh,0fdh,010h,002h,028h,032h	; 898f  ....a.EqW.....(2
	defb 008h,02dh,0fdh,006h,002h,01ch,008h,00ch,010h,0ffh	; 899f  .-........

; ----------------------------------------------------------------------
; DATOS m0_5b: Mensaje 5B: Objeto / Arma / Armadura
;   0x89a9..0x89b7  (14 bytes)
DATA_m0_5b:
	defb 014h,0fbh,003h,008h,0fbh,0fdh,01ch,0fbh,007h,0fdh,026h,02bh,002h,0ffh	; 89a9  ..........&+..

; ----------------------------------------------------------------------
; DATOS m0_5c: Mensaje 5C: Habéis tocado el cuerno de plata, pero no ha pasado
;   nada.
;   0x89b7..0x89d7  (32 bytes)
DATA_m0_5c:
	defb 007h,0fbh,02eh,019h,012h,019h,01ch,0fbh,004h,02dh,000h,01ch,002h,010h,0fdh,00ch	; 89b7  .........-......
	defb 006h,00ch,000h,015h,016h,023h,000h,0fdh,005h,00ah,027h,015h,006h,02fh,010h,0ffh	; 89c7  .....#....'../..

; ----------------------------------------------------------------------
; DATOS m0_5d: Mensaje 5D: Al cavar con el pico de plata ha salido la espada
;   del cielo.
;   0x89d7..0x8a00  (41 bytes)
DATA_m0_5d:
	defb 007h,0fbh,02eh,019h,012h,029h,01ah,00ch,013h,0fbh,0fdh,00ch,0fbh,022h,02eh,02dh	; 89d7  .....).......".-
	defb 000h,01eh,028h,005h,00ah,00dh,014h,0fdh,0fdh,013h,02eh,019h,012h,029h,007h,0fbh	; 89e7  ..(..........)..
	defb 006h,0fbh,000h,013h,0fbh,013h,007h,010h,0ffh	; 89f7  .........

; ----------------------------------------------------------------------
; DATOS m0_5e: Mensaje 5E: Al cavar con el pico de oro ha salido la armadura
;   de la tierra.
;   0x8a00..0x8a2c  (44 bytes)
DATA_m0_5e:
	defb 005h,003h,00ah,0fbh,02eh,019h,012h,029h,01ah,00ch,013h,0fbh,0fdh,00ch,0fbh,022h	; 8a00  .......)......."
	defb 02eh,02dh,000h,01eh,028h,005h,00ah,00dh,014h,0fdh,0fdh,010h,0fbh,002h,011h,019h	; 8a10  .-..(...........
	defb 026h,02bh,002h,006h,0fbh,0fdh,013h,0fbh,013h,007h,010h,0ffh	; 8a20  &+..........

; ----------------------------------------------------------------------
; DATOS m0_5f: Mensaje 5F: Habéis cavado con el pico de plata, pero no ha
;   salido nada.
;   0x8a2c..0x8a52  (38 bytes)
DATA_m0_5f:
	defb 007h,0fbh,02eh,019h,012h,029h,01ah,00ch,013h,0fbh,0fdh,00ch,0fbh,022h,02eh,02dh	; 8a2c  .....).......".-
	defb 000h,01eh,028h,005h,00ah,00dh,014h,0fdh,0fdh,015h,016h,023h,000h,013h,0fbh,013h	; 8a3c  ..(........#....
	defb 00ah,015h,006h,02fh,010h,0ffh	; 8a4c

; ----------------------------------------------------------------------
; DATOS m0_60: Mensaje 60: Habéis cavado con el pico de oro, pero no ha salido
;   nada.
;   0x8a52..0x8a7a  (40 bytes)
DATA_m0_60:
	defb 005h,003h,00ah,0fbh,02eh,019h,012h,029h,01ah,00ch,013h,0fbh,0fdh,00ch,0fbh,022h	; 8a52  .......)......."
	defb 02eh,02dh,000h,01eh,028h,005h,00ah,00dh,014h,0fdh,0fdh,015h,016h,023h,000h,013h	; 8a62  .-..(........#..
	defb 0fbh,013h,00ah,015h,006h,02fh,010h,0ffh	; 8a72  ...../..

; ----------------------------------------------------------------------
; DATOS m0_61: Mensaje 61: Habéis montado a caballo.
;   0x8a7a..0x8a84  (10 bytes)
DATA_m0_61:
	defb 003h,01fh,016h,000h,019h,028h,01fh,00ch,010h,0ffh	; 8a7a  .....(....

; ----------------------------------------------------------------------
; DATOS m0_62: Mensaje 62: Os habéis bajado del caballo.
;   0x8a84..0x8a8e  (10 bytes)
DATA_m0_62:
	defb 003h,01fh,02dh,000h,005h,028h,01fh,00ch,010h,0ffh	; 8a84  ..-..(....

; ----------------------------------------------------------------------
; DATOS m0_63: Mensaje 63: {nombre} ha cogido una flor.
;   0x8a8e..0x8a9b  (13 bytes)
DATA_m0_63:
	defb 0f3h,01ah,0fdh,01ah,015h,02dh,000h,014h,028h,01fh,00ch,010h,0ffh	; 8a8e  .....-..(....

; ----------------------------------------------------------------------
; DATOS m0_6d: Mensaje 6D: {nombre} ya lleva una flor.
;   0x8a9b..0x8aae  (19 bytes)
DATA_m0_6d:
	defb 0f3h,01ah,000h,00dh,013h,0fbh,016h,0fdh,01ah,015h,02dh,000h,023h,02fh,013h,002h	; 8a9b  ..........-.#/..
	defb 01fh,00dh,0ffh	; 8aab

; ----------------------------------------------------------------------
; DATOS m0_6e: Mensaje 6E: Muchísimas gracias por una flor tan bonita. A
;   cambio, os doy el imán de corazones.
;   0x8aae..0x8adc  (46 bytes)
DATA_m0_6e:
	defb 007h,02ah,002h,015h,005h,01ah,015h,02dh,0fdh,014h,0fbh,003h,023h,001h,028h,006h	; 8aae  .*.....-....#.(.
	defb 0fbh,014h,003h,0fdh,0fdh,005h,02ah,002h,016h,000h,05dh,07bh,057h,019h,0fdh,00ch	; 8abe  ......*...]{W...
	defb 0fbh,00ch,030h,008h,02dh,0fdh,00bh,00ch,001h,009h,0fbh,01fh,00dh,0ffh	; 8ace  ..0.-.........

; ----------------------------------------------------------------------
; DATOS m0_6f: Mensaje 6F: Soy Noriko Hidaka. ¿Habéis comprado mi disco?
;   0x8adc..0x8afe  (34 bytes)
DATA_m0_6f:
	defb 01bh,010h,0fbh,006h,019h,028h,00ah,000h,013h,0fbh,00dh,0fdh,02ch,010h,00ch,019h	; 8adc  .....(......,...
	defb 000h,06dh,04dh,07bh,057h,0fbh,0fdh,006h,02fh,013h,008h,02ah,01fh,00ch,010h,006h	; 8aec  .mM{W.../..*....
	defb 07dh,0ffh	; 8afc

; ----------------------------------------------------------------------
; DATOS m0_8c: Mensaje 8C: Gracias. A que es una buena canción.
;   0x8afe..0x8b0f  (17 bytes)
DATA_m0_8c:
	defb 001h,028h,006h,0fbh,014h,003h,0fdh,002h,002h,007h,032h,008h,013h,0fbh,00ch,032h	; 8afe  .(........2....2
	defb 0ffh	; 8b0e

; ----------------------------------------------------------------------
; DATOS m0_99: Mensaje 99: ¡Mentira!
;   0x8b0f..0x8b17  (8 bytes)
DATA_m0_99:
	defb 046h,052h,01ah,0fbh,02fh,006h,028h,0ffh	; 8b0f  FR../.(.

; ----------------------------------------------------------------------
; DATOS m0_ce: Mensaje CE: No tienes nada que darle.
;   0x8b17..0x8b25  (14 bytes)
DATA_m0_ce:
	defb 02ch,010h,00dh,023h,019h,006h,0fbh,000h,001h,028h,01fh,00eh,02eh,0ffh	; 8b17  ,..#.....(....

; ----------------------------------------------------------------------
; DATOS m0_8a: Mensaje 8A: Gracias.
;   0x8b25..0x8b2c  (7 bytes)
DATA_m0_8a:
	defb 001h,028h,006h,0fbh,014h,003h,0ffh	; 8b25

; ----------------------------------------------------------------------
; DATOS m0_64: Mensaje 64: ¿Te preocupa algo? ¿Quieres que te lo adivine?
;   0x8b2c..0x8b41  (21 bytes)
DATA_m0_64:
	defb 015h,016h,006h,000h,005h,015h,024h,020h,006h,015h,0fdh,003h,027h,015h,02fh,013h	; 8b2c  ......$ ....'./.
	defb 020h,029h,006h,018h,0ffh	; 8b3c

; ----------------------------------------------------------------------
; DATOS m0_65: Mensaje 65: Sí / No
;   0x8b41..0x8b48  (7 bytes)
DATA_m0_65:
	defb 01ah,002h,0fdh,002h,002h,004h,0ffh	; 8b41

; ----------------------------------------------------------------------
; DATOS m0_66: Mensaje 66: Pues es una pena.
;   0x8b48..0x8b57  (15 bytes)
DATA_m0_66:
	defb 00fh,02ah,01ah,00bh,0fbh,02eh,018h,02eh,015h,00ah,014h,00ch,0fbh,030h,0ffh	; 8b48  .*...........0.

; ----------------------------------------------------------------------
; DATOS m0_67: Mensaje 67: Cuesta dinero: 100 GP / 300 GP / 500 GP / 700 GP /
;   900 GP
;   0x8b57..0x8b84  (45 bytes)
DATA_m0_67:
	defb 005h,006h,018h,006h,0fbh,006h,006h,029h,026h,0fdh,000h,039h,038h,038h,090h,099h	; 8b57  .......)&..988..
	defb 0fdh,000h,03bh,038h,038h,090h,099h,0fdh,000h,03dh,038h,038h,090h,099h,0fdh,000h	; 8b67  ...88....=88....
	defb 03fh,038h,038h,090h,099h,0fdh,000h,041h,038h,038h,090h,099h,0ffh	; 8b77  ?88....A88...

; ----------------------------------------------------------------------
; DATOS m0_68: Mensaje 68: Lo siento, pero no te llega el dinero.
;   0x8b84..0x8b99  (21 bytes)
DATA_m0_68:
	defb 00eh,02fh,006h,008h,010h,0fbh,009h,014h,0fbh,0fdh,005h,006h,018h,006h,0fbh,010h	; 8b84  ./..............
	defb 028h,015h,002h,026h,0ffh	; 8b94

; ----------------------------------------------------------------------
; DATOS m0_69: Mensaje 69: Vuelve cuando te preocupe algo.
;   0x8b99..0x8baa  (17 bytes)
DATA_m0_69:
	defb 015h,024h,020h,006h,0fbh,001h,02fh,010h,027h,0fdh,01fh,010h,005h,002h,013h,0fbh	; 8b99  .$ .../.'.......
	defb 0ffh	; 8ba9

; ----------------------------------------------------------------------
; DATOS m0_6a: Mensaje 6A: Soy médico. ¿Qué le ocurre?
;   0x8baa..0x8bc0  (22 bytes)
DATA_m0_6a:
	defb 02ch,010h,00ch,01ah,000h,002h,00ch,030h,013h,0fbh,00dh,0fdh,014h,0fbh,003h,00ch	; 8baa  ,......0........
	defb 01fh,00ch,010h,006h,07dh,0ffh	; 8bba

; ----------------------------------------------------------------------
; DATOS m0_6b: Mensaje 6B: Quitar el veneno, 100 GP / Recuperar la vida, 200
;   GP / Resucitar, 500 GP
;   0x8bc0..0x8bf4  (52 bytes)
DATA_m0_6b:
	defb 014h,0fbh,008h,02dh,009h,00dh,000h,000h,000h,000h,000h,000h,039h,038h,038h,090h	; 8bc0  ...-........988.
	defb 099h,0fdh,010h,002h,028h,032h,008h,019h,006h,002h,01ch,008h,000h,03ah,038h,038h	; 8bd0  ....(2.......:88
	defb 090h,099h,0fdh,002h,007h,006h,004h,027h,00eh,029h,000h,000h,000h,000h,03dh,038h	; 8be0  .......'.)....=8
	defb 038h,090h,099h,0ffh	; 8bf0

; ----------------------------------------------------------------------
; DATOS m0_6c: Mensaje 6C: Curar el catarro, 100 GP / Quitar el veneno, 100 GP
;   / Resucitar, 500 GP / Dar sangre
;   0x8bf4..0x8c2e  (58 bytes)
DATA_m0_6c:
	defb 006h,00eh,0fbh,02dh,015h,005h,00dh,000h,000h,000h,000h,000h,039h,038h,038h,090h	; 8bf4  ...-........988.
	defb 099h,0fdh,014h,0fbh,008h,02dh,009h,00dh,000h,000h,000h,000h,000h,000h,039h,038h	; 8c04  .....-........98
	defb 038h,090h,099h,0fdh,002h,007h,006h,004h,027h,00eh,029h,000h,000h,000h,000h,03dh	; 8c14  8.......'.)....=
	defb 038h,038h,090h,099h,0fdh,009h,02eh,009h,012h,0ffh	; 8c24  88........

; ----------------------------------------------------------------------
; DATOS m0_70: Mensaje 70: Creo que es demasiado tarde, pero haré todo lo que
;   pueda.
;   0x8c2e..0x8c48  (26 bytes)
DATA_m0_70:
	defb 013h,005h,008h,02ah,010h,0fbh,014h,005h,023h,002h,01fh,00dh,006h,0fbh,0fdh,013h	; 8c2e  ...*....#.......
	defb 01ah,000h,012h,008h,00ch,013h,020h,01fh,00dh,0ffh	; 8c3e  ...... ...

; ----------------------------------------------------------------------
; DATOS m0_71: Mensaje 71: Era imposible. {nombre} se ha convertido en ceniza.
;   0x8c48..0x8c62  (26 bytes)
DATA_m0_71:
	defb 024h,01ah,028h,021h,028h,013h,0fbh,00ch,010h,0fdh,0f3h,01ah,01ah,002h,016h,0fdh	; 8c48  $.(!(...........
	defb 015h,02fh,013h,00ch,01fh,002h,01fh,00ch,010h,0ffh	; 8c58  ./........

; ----------------------------------------------------------------------
; DATOS m0_72: Mensaje 72: Tienes demasiada poca vida.
;   0x8c62..0x8c71  (15 bytes)
DATA_m0_72:
	defb 010h,002h,028h,032h,008h,006h,0fbh,01bh,008h,00dh,007h,0fbh,01fh,00dh,0ffh	; 8c62  ..(2...........

; ----------------------------------------------------------------------
; DATOS m0_73: Mensaje 73: Gracias por colaborar. Tenga, un zumo.
;   0x8c71..0x8c8d  (28 bytes)
DATA_m0_73:
	defb 00ah,0fbh,007h,032h,003h,028h,032h,008h,0fdh,001h,028h,006h,0fbh,014h,003h,0fdh	; 8c71  ...2.(2...(.....
	defb 04fh,0fbh,074h,07bh,050h,02dh,014h,0fbh,003h,00fh,0fbh,0ffh	; 8c81  O.t{P-......

; ----------------------------------------------------------------------
; DATOS m0_74: Mensaje 74: A que está bueno el vino de la casa. Es que lo
;   hacemos de una manera especial.
;   0x8c8d..0x8cac  (31 bytes)
DATA_m0_74:
	defb 003h,011h,019h,00bh,009h,01ah,000h,003h,01fh,002h,010h,0fbh,02bh,0fdh,012h,008h	; 8c8d  ............+...
	defb 028h,006h,010h,006h,0fbh,0fdh,014h,008h,01dh,0fbh,012h,015h,019h,00bh,0ffh	; 8c9d  (..............

; ----------------------------------------------------------------------
; DATOS m0_75: Mensaje 75: Por lo que veo, no tiene usted nada.
;   0x8cac..0x8cc4  (24 bytes)
DATA_m0_75:
	defb 020h,010h,014h,00ah,02bh,000h,014h,0fbh,00ah,023h,0fdh,02ch,029h,008h,015h,002h	; 8cac   ...+....#.,)...
	defb 026h,003h,013h,0fbh,00dh,006h,0fbh,0ffh	; 8cbc  &.......

; ----------------------------------------------------------------------
; DATOS m0_76: Mensaje 76: Cuídese. Vuelva si le ocurre algo.
;   0x8cc4..0x8cdd  (25 bytes)
DATA_m0_76:
	defb 005h,010h,0fbh,002h,00ch,0fbh,016h,0fdh,015h,016h,006h,001h,02fh,010h,027h,000h	; 8cc4  ............/.'.
	defb 01fh,010h,0fdh,014h,0fbh,003h,00fh,0fbh,0ffh	; 8cd4  .........

; ----------------------------------------------------------------------
; DATOS m0_77: Mensaje 77: Bienvenidos. Esto es una tienda de armas.
;   0x8cdd..0x8cf2  (21 bytes)
DATA_m0_77:
	defb 002h,027h,02fh,00ch,030h,002h,01fh,00eh,0fdh,00ah,00ah,01ah,000h,01ch,0fbh,007h	; 8cdd  .'/.0...........
	defb 024h,013h,0fbh,00dh,0ffh	; 8ced

; ----------------------------------------------------------------------
; DATOS m0_78: Mensaje 78: Bienvenidos. Esto es una tienda de armaduras.
;   0x8cf2..0x8d07  (21 bytes)
DATA_m0_78:
	defb 002h,027h,02fh,00ch,030h,002h,01fh,00eh,0fdh,00ah,00ah,01ah,000h,026h,02bh,002h	; 8cf2  .'/.0........&+.
	defb 024h,013h,0fbh,00dh,0ffh	; 8d02

; ----------------------------------------------------------------------
; DATOS m0_79: Mensaje 79: Bienvenidos. Esto es una tienda de comida.
;   0x8d07..0x8d1e  (23 bytes)
DATA_m0_79:
	defb 002h,027h,02fh,00ch,030h,002h,01fh,00eh,0fdh,00ah,00ah,01ah,000h,010h,01dh,0fbh	; 8d07  .'/.0...........
	defb 023h,019h,024h,013h,0fbh,00dh,0ffh	; 8d17

; ----------------------------------------------------------------------
; DATOS m0_7a: Mensaje 7A: Bienvenidos. Esto es una tienda de objetos.
;   0x8d1e..0x8d35  (23 bytes)
DATA_m0_7a:
	defb 002h,027h,02fh,00ch,030h,002h,01fh,00eh,0fdh,00ah,00ah,01ah,000h,014h,0fbh,003h	; 8d1e  .'/.0...........
	defb 008h,0fbh,024h,013h,0fbh,00dh,0ffh	; 8d2e

; ----------------------------------------------------------------------
; DATOS m0_7e: Mensaje 7E: Beber demasiado es malo para el cuerpo.
;   0x8d35..0x8d49  (20 bytes)
DATA_m0_7e:
	defb 019h,020h,00dh,007h,0fbh,01ah,000h,006h,027h,010h,0fbh,016h,0fdh,014h,0fbh,008h	; 8d35  . ......'.......
	defb 010h,0fbh,026h,0ffh	; 8d45

; ----------------------------------------------------------------------
; DATOS m0_7f: Mensaje 7F: Te diré algo bueno: ahí detrás hacen cosas muy
;   entretenidas.
;   0x8d49..0x8d69  (32 bytes)
DATA_m0_7f:
	defb 002h,002h,00ah,014h,02dh,005h,00ch,004h,026h,003h,0fdh,003h,027h,013h,0fbh,000h	; 8d49  ....-...&...'...
	defb 005h,023h,00ch,02bh,002h,00ah,014h,02dh,0fdh,024h,02fh,013h,002h,029h,026h,0ffh	; 8d59  .#.+...-.$/..)&.

; ----------------------------------------------------------------------
; DATOS m0_80: Mensaje 80: ¿Compra o vende?
;   0x8d69..0x8d77  (14 bytes)
DATA_m0_80:
	defb 000h,006h,002h,01fh,00dh,006h,0fdh,000h,003h,028h,01fh,00dh,006h,0ffh	; 8d69  .........(....

; ----------------------------------------------------------------------
; DATOS m0_81: Mensaje 81: ¿Cuál quiere?
;   0x8d77..0x8d80  (9 bytes)
DATA_m0_81:
	defb 014h,0fbh,02ah,016h,00ch,01fh,00dh,006h,0ffh	; 8d77  ..*......

; ----------------------------------------------------------------------
; DATOS m0_82: Mensaje 82: ¿Te tomas otro?
;   0x8d80..0x8d8c  (12 bytes)
DATA_m0_82:
	defb 023h,003h,002h,02fh,01ah,0fch,002h,019h,021h,006h,018h,0ffh	; 8d80  #../....!...

; ----------------------------------------------------------------------
; DATOS m0_83: Mensaje 83: {nombre} no puede llevar esto. ¿Lo quiere
;   igualmente?
;   0x8d8c..0x8da6  (26 bytes)
DATA_m0_83:
	defb 0f3h,01ah,00ah,02ah,02dh,0fdh,00fh,003h,01bh,0fbh,013h,0fbh,007h,015h,002h,009h	; 8d8c  ...*-...........
	defb 014h,0fbh,0fdh,002h,002h,013h,0fbh,00dh,006h,0ffh	; 8d9c  ..........

; ----------------------------------------------------------------------
; DATOS m0_84: Mensaje 84: {nombre} no puede llevar más.
;   0x8da6..0x8db6  (16 bytes)
DATA_m0_84:
	defb 0f3h,01ah,00fh,02ah,002h,00ch,0fbh,032h,003h,0fdh,023h,013h,01fh,00eh,02eh,0ffh	; 8da6  ...*...2..#.....

; ----------------------------------------------------------------------
; DATOS m0_85: Mensaje 85: Muchas gracias. ¿Desea algo más?
;   0x8db6..0x8dd2  (28 bytes)
DATA_m0_85:
	defb 001h,028h,006h,0fbh,014h,003h,00ah,0fbh,00bh,0fbh,002h,01fh,00dh,0fdh,01eh,006h	; 8db6  .(..............
	defb 016h,00ah,0fbh,026h,003h,01ah,001h,028h,01fh,00dh,006h,0ffh	; 8dc6  ...&...(....

; ----------------------------------------------------------------------
; DATOS m0_86: Mensaje 86: Gracias por su compra.
;   0x8dd2..0x8de5  (19 bytes)
DATA_m0_86:
	defb 01fh,002h,014h,0fbh,001h,028h,006h,0fbh,014h,003h,0fdh,00ah,0fbh,00bh,0fbh,002h	; 8dd2  .....(..........
	defb 01fh,00dh,0ffh	; 8de2

; ----------------------------------------------------------------------
; DATOS m0_87: Mensaje 87: Lo siento, pero eso aquí no se lo podemos comprar.
;   0x8de5..0x8e00  (27 bytes)
DATA_m0_87:
	defb 00eh,02fh,006h,008h,010h,0fbh,009h,014h,0fbh,0fdh,00fh,02ah,01ah,003h,011h,013h	; 8de5  ./.........*....
	defb 0fbh,01ah,0fdh,01bh,007h,014h,02ah,01fh,00eh,02eh,0ffh	; 8df5  ......*....

; ----------------------------------------------------------------------
; DATOS m0_88: Mensaje 88: Esto es una taberna. El vaso son 10 GP. ¿Te quedas?
;   0x8e00..0x8e23  (35 bytes)
DATA_m0_88:
	defb 00ah,00ah,01ah,002h,00bh,0fbh,006h,024h,010h,0fbh,026h,0fdh,002h,02fh,01ah,0fch	; 8e00  .......$..&../..
	defb 002h,039h,038h,090h,099h,010h,0fbh,009h,014h,0fbh,0fdh,024h,02fh,013h,002h,008h	; 8e10  .98........$/...
	defb 006h,018h,0ffh	; 8e20

; ----------------------------------------------------------------------
; DATOS m0_cf: Mensaje CF: Gracias.
;   0x8e23..0x8e2a  (7 bytes)
DATA_m0_cf:
	defb 001h,028h,006h,0fbh,014h,003h,0ffh	; 8e23

; ----------------------------------------------------------------------
; DATOS m0_89: Mensaje 89: Gracias. Hasta otra.
;   0x8e2a..0x8e3a  (16 bytes)
DATA_m0_89:
	defb 001h,028h,006h,0fbh,014h,003h,0fdh,00ch,0fbh,030h,001h,000h,01fh,010h,015h,0ffh	; 8e2a  .(.......0......

; ----------------------------------------------------------------------
; DATOS m0_8b: Mensaje 8B: Esto es un establo. Tenemos caballos rápidos.
;   ¿Compráis? Los cuatro, 800 GP.
;   0x8e3a..0x8e64  (42 bytes)
DATA_m0_8b:
	defb 00ah,00ah,01ah,000h,003h,01fh,00ah,0fbh,024h,0fdh,01ah,024h,002h,003h,01fh,006h	; 8e3a  ........$..$....
	defb 0fbh,002h,029h,009h,014h,0fbh,0fdh,006h,003h,006h,018h,0fdh,03ch,014h,003h,013h	; 8e4a  ..).........<...
	defb 0fbh,040h,038h,038h,090h,099h,010h,0fbh,026h,0ffh	; 8e5a  .@88....&.

; ----------------------------------------------------------------------
; DATOS m0_8d: Mensaje 8D: Lo siento, ya no os puedo vender más.
;   0x8e64..0x8e72  (14 bytes)
DATA_m0_8d:
	defb 02ch,029h,002h,009h,014h,0fbh,023h,003h,003h,02ah,015h,002h,026h,0ffh	; 8e64  ,)....#..*..&.

; ----------------------------------------------------------------------
; DATOS m0_8e: Mensaje 8E: Vaya, qué pena.
;   0x8e72..0x8e7f  (13 bytes)
DATA_m0_8e:
	defb 00fh,003h,006h,0fdh,00fh,02ah,01ah,00bh,0fbh,02eh,018h,02eh,0ffh	; 8e72  .....*.......

; ----------------------------------------------------------------------
; DATOS m0_8f: Mensaje 8F: Son caballos rápidos. Cuidadlos.
;   0x8e7f..0x8e90  (17 bytes)
DATA_m0_8f:
	defb 01ah,024h,002h,003h,01fh,010h,0fbh,006h,027h,0fdh,010h,002h,00eh,012h,016h,015h	; 8e7f  .$......'.......
	defb 0ffh	; 8e8f

; ----------------------------------------------------------------------
; DATOS m0_90: Mensaje 90: Esto es el Departamento de Guardar. ¿Guardáis la
;   partida?
;   0x8e90..0x8eaa  (26 bytes)
DATA_m0_90:
	defb 00ah,00ah,01ah,051h,07bh,05fh,0fbh,056h,0fbh,05dh,0fch,07bh,057h,013h,0fbh,00dh	; 8e90  ...Q{_.V.].{W...
	defb 0fdh,051h,07bh,05fh,0fbh,00ch,01fh,00dh,006h,0ffh	; 8ea0  .Q{_......

; ----------------------------------------------------------------------
; DATOS m0_91: Mensaje 91: Guardado. Hasta la próxima.
;   0x8eaa..0x8ebb  (17 bytes)
DATA_m0_91:
	defb 051h,07bh,05fh,0fbh,00ch,01fh,00ch,010h,0fdh,01fh,010h,014h,0fbh,003h,00fh,0fbh	; 8eaa  Q{_.............
	defb 0ffh	; 8eba

; ----------------------------------------------------------------------
; DATOS m0_92: Mensaje 92: Esto es una iglesia. ¿Qué desea?
;   0x8ebb..0x8ed2  (23 bytes)
DATA_m0_92:
	defb 007h,032h,003h,006h,002h,013h,0fbh,00dh,0fdh,014h,0fbh,02eh,015h,00ah,0fbh,026h	; 8ebb  .2.............&
	defb 003h,013h,0fbh,00dh,006h,07dh,0ffh	; 8ecb

; ----------------------------------------------------------------------
; DATOS m0_93: Mensaje 93: Confesarse / Llamar a un alma
;   0x8ed2..0x8ee7  (21 bytes)
DATA_m0_93:
	defb 00bh,0fbh,02eh,009h,0fbh,00dh,029h,0fdh,010h,01fh,00ch,002h,02dh,026h,01bh,0fbh	; 8ed2  ......).....-&..
	defb 023h,014h,0fbh,00dh,0ffh	; 8ee2

; ----------------------------------------------------------------------
; DATOS m0_94: Mensaje 94: Rezad. Oh, Dios, salva a estas pobres ovejas.
;   0x8ee7..0x8f07  (32 bytes)
DATA_m0_94:
	defb 002h,019h,028h,015h,00bh,002h,0fdh,0fdh,0fdh,006h,020h,026h,0fdh,001h,02ch,02ah	; 8ee7  ..(....... &..,*
	defb 015h,000h,00ah,01bh,012h,00ch,0fbh,02dh,0fdh,00dh,008h,002h,010h,01fh,004h,0ffh	; 8ef7  .......-........

; ----------------------------------------------------------------------
; DATOS m0_95: Mensaje 95: ¿La de quién?
;   0x8f07..0x8f0d  (6 bytes)
DATA_m0_95:
	defb 010h,0fbh,02ah,019h,07dh,0ffh	; 8f07

; ----------------------------------------------------------------------
; DATOS m0_96: Mensaje 96: Pedimos un donativo de 900 GP. ¿Está de acuerdo?
;   0x8f0d..0x8f28  (27 bytes)
DATA_m0_96:
	defb 041h,038h,038h,090h,099h,000h,00ah,0fbh,007h,01ch,0fdh,018h,006h,0fbh,002h,01fh	; 8f0d  A88.............
	defb 00dh,006h,0fbh,002h,002h,013h,0fbh,00dh,006h,07dh,0ffh	; 8f1d  .........}.

; ----------------------------------------------------------------------
; DATOS m0_97: Mensaje 97: Parece que la oración no ha llegado. Lo sentimos
;   mucho.
;   0x8f28..0x8f47  (31 bytes)
DATA_m0_97:
	defb 002h,019h,028h,006h,0fbh,012h,003h,00ch,0fbh,015h,006h,02fh,010h,0fdh,026h,003h	; 8f28  ..(......../..&.
	defb 013h,0fbh,00dh,0fdh,023h,003h,00ch,02ch,009h,001h,028h,01fh,00eh,02eh,0ffh	; 8f38  ....#..,..(....

; ----------------------------------------------------------------------
; DATOS m0_98: Mensaje 98: Esto es un casino. Si ganas a piedra, papel o
;   tijera, tu dinero se dobla. ¿Juegas?
;   0x8f47..0x8f76  (47 bytes)
DATA_m0_98:
	defb 00ah,00ah,01ah,049h,04fh,0fbh,05ch,010h,0fbh,0fdh,00ch,0fbh,030h,02eh,009h,02eh	; 8f47  ...IO.\.....0...
	defb 00ch,013h,006h,012h,014h,0fdh,005h,006h,018h,006h,0fbh,000h,01ah,0fbh,002h,016h	; 8f57  ................
	defb 015h,029h,026h,0fdh,04ch,0fbh,07bh,064h,02dh,024h,029h,006h,018h,07dh,0ffh	; 8f67  .)&.L.{d-$)..}.

; ----------------------------------------------------------------------
; DATOS m0_9a: Mensaje 9A: Pues hasta otra.
;   0x8f76..0x8f7f  (9 bytes)
DATA_m0_9a:
	defb 00ch,0fbh,030h,001h,000h,01fh,010h,015h,0ffh	; 8f76  ..0......

; ----------------------------------------------------------------------
; DATOS m0_9b: Mensaje 9B: ¿Cuánto te juegas? 10 / 50 / 100
;   0x8f7f..0x8f9b  (28 bytes)
DATA_m0_9b:
	defb 002h,008h,027h,013h,0fbh,024h,029h,006h,018h,0fdh,000h,000h,000h,039h,038h,0fdh	; 8f7f  ..'..$)......98.
	defb 000h,000h,000h,03dh,038h,0fdh,000h,000h,039h,038h,038h,0ffh	; 8f8f  ...=8...988.

; ----------------------------------------------------------------------
; DATOS m0_9c: Mensaje 9C: Piedra / Tijeras / Papel
;   0x8f9b..0x8fa7  (12 bytes)
DATA_m0_9c:
	defb 04bh,0fbh,07bh,0fdh,054h,075h,04ah,0fdh,05dh,0fch,07bh,0ffh	; 8f9b  K.{.TuJ.].{.

; ----------------------------------------------------------------------
; DATOS m0_9d: Mensaje 9D: Enhorabuena. No se te da nada mal.
;   0x8fa7..0x8fbb  (20 bytes)
DATA_m0_9d:
	defb 005h,022h,013h,0fbh,014h,003h,0fdh,015h,006h,015h,006h,024h,029h,00ch,0fbh,030h	; 8fa7  .".........$)..0
	defb 015h,002h,006h,0ffh	; 8fb7

; ----------------------------------------------------------------------
; DATOS m0_9e: Mensaje 9E: Mala suerte. No escarmientes y vuelve.
;   0x8fbb..0x8fd9  (30 bytes)
DATA_m0_9e:
	defb 00bh,0fbh,02eh,018h,02eh,010h,0fbh,02fh,010h,015h,0fdh,00ah,02ah,016h,000h,00ah	; 8fbb  ......./....*...
	defb 028h,00dh,0fbh,016h,0fdh,01fh,010h,008h,029h,02eh,010h,0fbh,015h,0ffh	; 8fcb  (.......).....

; ----------------------------------------------------------------------
; DATOS m0_9f: Mensaje 9F: Este es el templo de la destreza. ¿Nos daría 100 GP
;   para arreglarlo?
;   0x8fd9..0x9017  (62 bytes)
DATA_m0_9f:
	defb 00ah,00ah,01ah,000h,007h,026h,003h,00bh,019h,0fdh,00ch,02eh,013h,0fbh,02eh,013h	; 8fd9  .....&..........
	defb 0fbh,00dh,0fdh,00ah,019h,00ch,02eh,013h,0fbh,02eh,02dh,0fdh,00ch,031h,003h,028h	; 8fe9  ..........-..1.(
	defb 00dh,029h,010h,022h,016h,0fdh,039h,038h,038h,090h,099h,007h,01ch,02dh,0fdh,005h	; 8ff9  .)."..988....-..
	defb 018h,006h,0fbh,002h,00ch,010h,002h,019h,013h,0fbh,00dh,006h,0fbh,0ffh	; 9009  ..............

; ----------------------------------------------------------------------
; DATOS m0_7b: Mensaje 7B: Este es el templo de la magia. ¿Nos daría 100 GP
;   para arreglarlo?
;   0x9017..0x9055  (62 bytes)
DATA_m0_7b:
	defb 00ah,00ah,01ah,000h,01fh,028h,032h,008h,019h,0fdh,00ch,02eh,013h,0fbh,02eh,013h	; 9017  .....(2.........
	defb 0fbh,00dh,0fdh,00ah,019h,00ch,02eh,013h,0fbh,02eh,02dh,0fdh,00ch,031h,003h,028h	; 9027  ..........-..1.(
	defb 00dh,029h,010h,022h,016h,0fdh,039h,038h,038h,090h,099h,007h,01ch,02dh,0fdh,005h	; 9037  .)."..988....-..
	defb 018h,006h,0fbh,002h,00ch,010h,002h,019h,013h,0fbh,00dh,006h,0fbh,0ffh	; 9047  ..............

; ----------------------------------------------------------------------
; DATOS m0_7c: Mensaje 7C: Este es el templo de la fe. ¿Nos daría 100 GP para
;   arreglarlo?
;   0x9055..0x9093  (62 bytes)
DATA_m0_7c:
	defb 00ah,00ah,01ah,000h,01eh,003h,028h,007h,019h,0fdh,00ch,02eh,013h,0fbh,02eh,013h	; 9055  ......(.........
	defb 0fbh,00dh,0fdh,00ah,019h,00ch,02eh,013h,0fbh,02eh,02dh,0fdh,00ch,031h,003h,028h	; 9065  ..........-..1.(
	defb 00dh,029h,010h,022h,016h,0fdh,039h,038h,038h,090h,099h,007h,01ch,02dh,0fdh,005h	; 9075  .)."..988....-..
	defb 018h,006h,0fbh,002h,00ch,010h,002h,019h,013h,0fbh,00dh,006h,0fbh,0ffh	; 9085  ..............

; ----------------------------------------------------------------------
; DATOS m0_7d: Mensaje 7D: Este es el templo de la fuerza. ¿Nos daría 100 GP
;   para arreglarlo?
;   0x9093..0x90d0  (61 bytes)
DATA_m0_7d:
	defb 00ah,00ah,01ah,000h,012h,026h,00bh,019h,0fdh,00ch,02eh,013h,0fbh,02eh,013h,0fbh	; 9093  .....&..........
	defb 00dh,0fdh,00ah,019h,00ch,02eh,013h,0fbh,02eh,02dh,0fdh,00ch,031h,003h,028h,00dh	; 90a3  .........-..1.(.
	defb 029h,010h,022h,016h,0fdh,039h,038h,038h,090h,099h,007h,01ch,02dh,0fdh,005h,018h	; 90b3  )."..988....-...
	defb 006h,0fbh,002h,00ch,010h,002h,019h,013h,0fbh,00dh,006h,0fbh,0ffh	; 90c3  .............

; ----------------------------------------------------------------------
; DATOS m0_a0: Mensaje A0: Muchas gracias. Ya que son tan amables, ¿nos darían
;   otros 100 GP?
;   0x90d0..0x90ff  (47 bytes)
DATA_m0_a0:
	defb 001h,028h,006h,0fbh,014h,003h,00ah,0fbh,00bh,0fbh,002h,01fh,00dh,0fdh,0fdh,0fdh	; 90d0  .(..............
	defb 005h,024h,00bh,00ch,002h,006h,010h,006h,0fbh,010h,0fdh,023h,003h,039h,038h,038h	; 90e0  .$.........#.988
	defb 090h,099h,0fdh,005h,018h,006h,0fbh,002h,013h,0fbh,007h,01fh,00dh,006h,0ffh	; 90f0  ...............

; ----------------------------------------------------------------------
; DATOS m0_a1: Mensaje A1: Es una pena.
;   0x90ff..0x9108  (9 bytes)
DATA_m0_a1:
	defb 00fh,02ah,01ah,00bh,0fbh,02eh,018h,02eh,0ffh	; 90ff  .*.......

; ----------------------------------------------------------------------
; DATOS m0_a2: Mensaje A2: ¡Oh, Dios! Por fin han aparecido los verdaderos
;   valientes. Tomad, valientes, llevaos esta tablilla del sol.
;   0x9108..0x9149  (65 bytes)
DATA_m0_a2:
	defb 005h,005h,000h,006h,020h,026h,07ch,0fdh,002h,01fh,000h,01fh,00ah,014h,019h,025h	; 9108  .... &|........%
	defb 003h,00ch,030h,006h,0fbh,0fdh,001h,027h,02ch,02ah,01fh,00ch,010h,0fdh,00bh,001h	; 9118  ..0....',*......
	defb 000h,025h,003h,00ch,030h,026h,0fdh,00ah,019h,010h,002h,026h,003h,019h,00eh,007h	; 9128  .%..0&.....&....
	defb 01ah,0fbh,02eh,02dh,0fdh,023h,02fh,013h,002h,006h,02ah,029h,006h,0fbh,026h,002h	; 9138  ...-.#/...*)..&.
	defb 0ffh	; 9148

; ----------------------------------------------------------------------
; DATOS m0_a3: Mensaje A3: ¡Oh, Dios! Por fin han aparecido los verdaderos
;   valientes. Tomad, valientes, llevaos esta tablilla de la luna.
;   0x9149..0x9188  (63 bytes)
DATA_m0_a3:
	defb 005h,005h,000h,006h,020h,026h,07ch,0fdh,002h,01fh,000h,01fh,00ah,014h,019h,025h	; 9149  .... &|........%
	defb 003h,00ch,030h,006h,0fbh,0fdh,001h,027h,02ch,02ah,01fh,00ch,010h,0fdh,00bh,001h	; 9159  ..0....',*......
	defb 000h,025h,003h,00ch,030h,026h,0fdh,00ah,019h,012h,007h,019h,00eh,007h,01ah,0fbh	; 9169  .%..0&..........
	defb 02eh,02dh,0fdh,023h,02fh,013h,002h,006h,02ah,029h,006h,0fbh,026h,002h,0ffh	; 9179  .-.#/...*)..&..

; ----------------------------------------------------------------------
; DATOS m0_a4: Mensaje A4: ¡Oh, Dios! Por fin han aparecido los verdaderos
;   valientes. Tomad, valientes, llevaos esta tablilla de la muerte.
;   0x9188..0x91c6  (62 bytes)
DATA_m0_a4:
	defb 005h,005h,000h,006h,020h,026h,07ch,0fdh,002h,01fh,000h,01fh,00ah,014h,019h,025h	; 9188  .... &|........%
	defb 003h,00ch,030h,006h,0fbh,0fdh,001h,027h,02ch,02ah,01fh,00ch,010h,0fdh,00bh,001h	; 9198  ..0....',*......
	defb 000h,025h,003h,00ch,030h,026h,0fdh,00ah,019h,00ch,019h,00eh,007h,01ah,0fbh,02eh	; 91a8  .%..0&..........
	defb 02dh,0fdh,023h,02fh,013h,002h,006h,02ah,029h,006h,0fbh,026h,002h,0ffh	; 91b8  -.#/...*)..&..

; ----------------------------------------------------------------------
; DATOS m0_a5: Mensaje A5: ¡Oh, Dios! Por fin han aparecido los verdaderos
;   valientes. Tomad, valientes, llevaos esta tablilla del amor.
;   0x91c6..0x9205  (63 bytes)
DATA_m0_a5:
	defb 005h,005h,000h,006h,020h,026h,07ch,0fdh,002h,01fh,000h,01fh,00ah,014h,019h,025h	; 91c6  .... &|........%
	defb 003h,00ch,030h,006h,0fbh,0fdh,001h,027h,02ch,02ah,01fh,00ch,010h,0fdh,00bh,001h	; 91d6  ..0....',*......
	defb 000h,025h,003h,00ch,030h,026h,0fdh,00ah,019h,001h,002h,019h,00eh,007h,01ah,0fbh	; 91e6  .%..0&..........
	defb 02eh,02dh,0fdh,023h,02fh,013h,002h,006h,02ah,029h,006h,0fbh,026h,002h,0ffh	; 91f6  .-.#/...*)..&..

; ----------------------------------------------------------------------
; DATOS m0_a6: Mensaje A6: {nombre} ha conseguido la tablilla del sol.
;   0x9205..0x921b  (22 bytes)
DATA_m0_a6:
	defb 0f3h,01ah,000h,010h,002h,026h,003h,019h,0fdh,00eh,007h,01ah,0fbh,02eh,02dh,000h	; 9205  .....&........-.
	defb 013h,016h,002h,02ah,010h,0ffh	; 9215

; ----------------------------------------------------------------------
; DATOS m0_a7: Mensaje A7: {nombre} ha conseguido la tablilla de la luna.
;   0x921b..0x922f  (20 bytes)
DATA_m0_a7:
	defb 0f3h,01ah,000h,012h,007h,019h,0fdh,00eh,007h,01ah,0fbh,02eh,02dh,000h,013h,016h	; 921b  ............-...
	defb 002h,02ah,010h,0ffh	; 922b

; ----------------------------------------------------------------------
; DATOS m0_a8: Mensaje A8: {nombre} ha conseguido la tablilla de la muerte.
;   0x922f..0x9242  (19 bytes)
DATA_m0_a8:
	defb 0f3h,01ah,000h,00ch,019h,0fdh,00eh,007h,01ah,0fbh,02eh,02dh,000h,013h,016h,002h	; 922f  ...........-....
	defb 02ah,010h,0ffh	; 923f

; ----------------------------------------------------------------------
; DATOS m0_a9: Mensaje A9: {nombre} ha conseguido la tablilla del amor.
;   0x9242..0x9256  (20 bytes)
DATA_m0_a9:
	defb 0f3h,01ah,000h,001h,002h,019h,0fdh,00eh,007h,01ah,0fbh,02eh,02dh,000h,013h,016h	; 9242  ............-...
	defb 002h,02ah,010h,0ffh	; 9252

; ----------------------------------------------------------------------
; DATOS m0_aa: Mensaje AA: (Vendemos / Compramos) Ropa de tela 75 / 60 GP;
;   ropa de cuero 195 / 160; armadura de bronce 575 / 460; de hierro 2500 /
;   2000; de acero 6130 / 4900; de dragón 8250 / 6600
;   0x9256..0x92f8  (162 bytes)
DATA_m0_aa:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,028h,018h,000h,000h	; 9256  ............(...
	defb 000h,000h,006h,002h,018h,0fdh,017h,019h,019h,01ch,008h,000h,000h,000h,000h,000h	; 9266  ................
	defb 000h,03fh,03dh,090h,099h,000h,000h,000h,03eh,038h,090h,099h,0fdh,006h,02ch,019h	; 9276  .?=.....>8....,.
	defb 01ch,008h,000h,000h,000h,000h,000h,039h,041h,03dh,090h,099h,000h,000h,039h,03eh	; 9286  .......9A=....9>
	defb 038h,090h,099h,0fdh,00eh,002h,014h,0fbh,003h,019h,026h,02bh,002h,000h,000h,03dh	; 9296  8.........&+...=
	defb 03fh,03dh,090h,099h,000h,000h,03ch,03eh,038h,090h,099h,0fdh,013h,012h,019h,026h	; 92a6  ?=....<>8......&
	defb 02bh,002h,000h,000h,000h,03ah,03dh,038h,038h,090h,099h,000h,03ah,038h,038h,038h	; 92b6  +....:=88...:888
	defb 090h,099h,0fdh,01ah,006h,0fbh,018h,019h,026h,02bh,002h,000h,000h,03eh,039h,03bh	; 92c6  ........&+...>9.
	defb 038h,090h,099h,000h,03ch,041h,038h,038h,090h,099h,0fdh,028h,031h,003h,019h,026h	; 92d6  8...<A88...(1..&
	defb 02bh,002h,000h,000h,040h,03ah,03dh,038h,090h,099h,000h,03eh,03eh,038h,038h,090h	; 92e6  +...@:=8...>>88.
	defb 099h,0ffh	; 92f6

; ----------------------------------------------------------------------
; DATOS m0_ab: Mensaje AB: Ropa de tela 75 GP / Ropa de cuero 195 / Armadura
;   de bronce 575 / de hierro 2500 / de acero 6130 / de dragón 8250
;   0x92f8..0x935a  (98 bytes)
DATA_m0_ab:
	defb 017h,019h,019h,01ch,008h,000h,000h,000h,000h,000h,000h,03fh,03dh,090h,099h,0fdh	; 92f8  ...........?=...
	defb 006h,02ch,019h,01ch,008h,000h,000h,000h,000h,000h,039h,041h,03dh,090h,099h,0fdh	; 9308  .,........9A=...
	defb 00eh,002h,014h,0fbh,003h,019h,026h,02bh,002h,000h,000h,03dh,03fh,03dh,090h,099h	; 9318  ......&+...=?=..
	defb 0fdh,013h,012h,019h,026h,02bh,002h,000h,000h,000h,03ah,03dh,038h,038h,090h,099h	; 9328  ....&+....:=88..
	defb 0fdh,01ah,006h,0fbh,018h,019h,026h,02bh,002h,000h,000h,03eh,039h,03bh,038h,090h	; 9338  ......&+...>9.8.
	defb 099h,0fdh,028h,031h,003h,019h,026h,02bh,002h,000h,000h,040h,03ah,03dh,038h,090h	; 9348  ..(1..&+...@:=8.
	defb 099h,0ffh	; 9358

; ----------------------------------------------------------------------
; DATOS m0_ac: Mensaje AC: Cinco velas 30 GP / Llave mágica 50 / Gema de
;   gitana 75 / Arena del tiempo 90 / Tienda de campaña 100
;   0x935a..0x93a8  (78 bytes)
DATA_m0_ac:
	defb 02bh,003h,00fh,008h,000h,000h,000h,000h,03dh,00ah,03bh,038h,090h,099h,0fdh,01fh	; 935a  +.......=..8....
	defb 01eh,003h,019h,006h,007h,0fbh,000h,000h,000h,000h,03dh,038h,090h,099h,0fdh,04fh	; 936a  ..........=8...O
	defb 0fbh,05fh,0fch,04fh,07bh,019h,010h,01fh,000h,000h,000h,03fh,03dh,090h,099h,0fdh	; 937a  ._.O{......?=...
	defb 014h,007h,019h,00dh,015h,000h,000h,000h,000h,000h,041h,038h,090h,099h,0fdh,056h	; 938a  ..........A8...V
	defb 071h,057h,000h,000h,000h,000h,000h,000h,039h,038h,038h,090h,099h,0ffh	; 939a  qW......988...

; ----------------------------------------------------------------------
; DATOS m0_ad: Mensaje AD: (Vendemos / Compramos) Cuchillo 5 / 4 GP; garrote
;   30 / 25; tirachinas 60 / 50; hacha de piedra 125 / 100; cerbatana 350 /
;   280; espada de bronce 200 / 160; lanza 250 / 200
;   0x93a8..0x9463  (187 bytes)
DATA_m0_ad:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,028h,018h,000h,000h	; 93a8  ............(...
	defb 000h,000h,006h,002h,018h,0fdh,058h,045h,05fh,000h,000h,000h,000h,000h,000h,000h	; 93b8  ......XE_.......
	defb 000h,000h,03dh,090h,099h,000h,000h,000h,000h,03ch,090h,099h,0fdh,00ah,02eh,01eh	; 93c8  ..=......<......
	defb 0fbh,003h,000h,000h,000h,000h,000h,000h,000h,03bh,038h,090h,099h,000h,000h,000h	; 93d8  ..........8.....
	defb 03ah,03dh,090h,099h,0fdh,05dh,0fch,054h,071h,04dh,000h,000h,000h,000h,000h,000h	; 93e8  :=...].TqM......
	defb 000h,03eh,038h,090h,099h,000h,000h,000h,03dh,038h,090h,099h,0fdh,002h,00ch,019h	; 93f8  .>8.....=8......
	defb 005h,019h,000h,000h,000h,000h,000h,039h,03ah,03dh,090h,099h,000h,000h,039h,038h	; 9408  .......9:=....98
	defb 038h,090h,099h,0fdh,01ch,007h,024h,000h,000h,000h,000h,000h,000h,000h,03bh,03dh	; 9418  8.....$........=
	defb 038h,090h,099h,000h,000h,03ah,040h,038h,090h,099h,0fdh,00eh,002h,014h,0fbh,003h	; 9428  8....:@8........
	defb 019h,012h,029h,007h,0fbh,000h,000h,03ah,038h,038h,090h,099h,000h,000h,039h,03eh	; 9438  ..)....:88....9>
	defb 038h,090h,099h,0fdh,024h,028h,000h,000h,000h,000h,000h,000h,000h,000h,03ah,03dh	; 9448  8...$(........:=
	defb 038h,090h,099h,000h,000h,03ah,038h,038h,090h,099h,0ffh	; 9458  8....:88...

; ----------------------------------------------------------------------
; DATOS m0_ae: Mensaje AE: Cuchillo 5 GP / Garrote 30 / Tirachinas 60 / Hacha
;   de piedra 125 / Cerbatana 350 / Espada de bronce 200 / Lanza 250
;   0x9463..0x94d7  (116 bytes)
DATA_m0_ae:
	defb 058h,045h,05fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh,090h,099h,0fdh	; 9463  XE_.........=...
	defb 00ah,02eh,01eh,0fbh,003h,000h,000h,000h,000h,000h,000h,000h,03bh,038h,090h,099h	; 9473  .............8..
	defb 0fdh,05dh,0fch,054h,071h,04dh,000h,000h,000h,000h,000h,000h,000h,03eh,038h,090h	; 9483  .].TqM.......>8.
	defb 099h,0fdh,002h,00ch,019h,005h,019h,000h,000h,000h,000h,000h,039h,03ah,03dh,090h	; 9493  ............9:=.
	defb 099h,0fdh,01ch,007h,024h,000h,000h,000h,000h,000h,000h,000h,03bh,03dh,038h,090h	; 94a3  ....$........=8.
	defb 099h,0fdh,00eh,002h,014h,0fbh,003h,019h,012h,029h,007h,0fbh,000h,000h,03ah,038h	; 94b3  .........)....:8
	defb 038h,090h,099h,0fdh,024h,028h,000h,000h,000h,000h,000h,000h,000h,000h,03ah,03dh	; 94c3  8...$(........:=
	defb 038h,090h,099h,0ffh	; 94d3

; ----------------------------------------------------------------------
; DATOS m0_af: Mensaje AF: (Vendemos / Compramos) Hacha 400 / 320 GP; arco
;   1050 / 840; espada de acero 800 / 640; Ghostbuster 1200 / 960; hacha de
;   guerrero 2700 / 2160; arco de plata 6550 / 5240; …
;   0x94d7..0x9594  (189 bytes)
DATA_m0_af:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,028h,018h,000h,000h	; 94d7  ............(...
	defb 000h,000h,006h,002h,018h,0fdh,01fh,00bh,006h,028h,000h,000h,000h,000h,000h,000h	; 94e7  .........(......
	defb 03ch,038h,038h,090h,099h,000h,000h,03bh,03ah,038h,090h,099h,0fdh,025h,020h,024h	; 94f7  <88.....:8...% $
	defb 000h,000h,000h,000h,000h,000h,039h,038h,03dh,038h,090h,099h,000h,000h,040h,03ch	; 9507  ......98=8....@<
	defb 038h,090h,099h,0fdh,01ah,006h,0fbh,018h,019h,012h,029h,007h,0fbh,000h,000h,000h	; 9517  8.........).....
	defb 040h,038h,038h,090h,099h,000h,000h,03eh,03ch,038h,090h,099h,0fdh,04dh,0fbh,07bh	; 9527  @88....><8...M.{
	defb 050h,057h,05dh,0fbh,050h,053h,07bh,000h,039h,03ah,038h,038h,090h,099h,000h,000h	; 9537  PW].PS{.9:88....
	defb 041h,03eh,038h,090h,099h,0fdh,00eh,02eh,00ch,019h,005h,019h,000h,000h,000h,03ah	; 9547  A>8............:
	defb 03fh,038h,038h,090h,099h,000h,03ah,039h,03eh,038h,090h,099h,0fdh,007h,0fbh,02eh	; 9557  ?88...:9>8......
	defb 019h,025h,020h,000h,000h,000h,000h,03eh,03dh,03dh,038h,090h,099h,000h,03dh,03ah	; 9567  .% ....>==8...=:
	defb 03ch,038h,090h,099h,0fdh,010h,002h,026h,003h,019h,012h,029h,007h,0fbh,000h,03ch	; 9577  <8.....&...)...<
	defb 03dh,03dh,038h,090h,099h,000h,03bh,03eh,03ch,038h,090h,099h,0ffh	; 9587  ==8....><8...

; ----------------------------------------------------------------------
; DATOS m0_b0: Mensaje B0: Hacha 400 GP / Arco 1050 / Espada de acero 800 /
;   Ghostbuster 1200 / Hacha de guerrero 2700 / Arco de plata 6550 / Espada
;   del sol 4550
;   0x9594..0x960a  (118 bytes)
DATA_m0_b0:
	defb 01fh,00bh,006h,028h,000h,000h,000h,000h,000h,000h,03ch,038h,038h,090h,099h,0fdh	; 9594  ...(......<88...
	defb 025h,020h,024h,000h,000h,000h,000h,000h,000h,039h,038h,03dh,038h,090h,099h,0fdh	; 95a4  % $......98=8...
	defb 01ah,006h,0fbh,018h,019h,012h,029h,007h,0fbh,000h,000h,000h,040h,038h,038h,090h	; 95b4  ......).....@88.
	defb 099h,0fdh,04dh,0fbh,07bh,050h,057h,05dh,0fbh,050h,053h,07bh,000h,039h,03ah,038h	; 95c4  ..M.{PW].PS{.9:8
	defb 038h,090h,099h,0fdh,00eh,02eh,00ch,019h,005h,019h,000h,000h,000h,03ah,03fh,038h	; 95d4  8............:?8
	defb 038h,090h,099h,0fdh,007h,0fbh,02eh,019h,025h,020h,000h,000h,000h,000h,03eh,03dh	; 95e4  8.......% ....>=
	defb 03dh,038h,090h,099h,0fdh,010h,002h,026h,003h,019h,012h,029h,007h,0fbh,000h,03ch	; 95f4  =8.....&...)...<
	defb 03dh,03dh,038h,090h,099h,0ffh	; 9604

; ----------------------------------------------------------------------
; DATOS m0_b1: Mensaje B1: Cada una, 1 GP: 10 / 50 / 100
;   0x960a..0x9629  (31 bytes)
DATA_m0_b1:
	defb 01bh,014h,012h,039h,090h,099h,013h,0fbh,00dh,0fdh,000h,000h,000h,039h,038h,00ah	; 960a  ...9.........98.
	defb 0fdh,000h,000h,000h,03dh,038h,00ah,0fdh,000h,000h,039h,038h,038h,00ah,0ffh	; 961a  ....=8....988..

; ----------------------------------------------------------------------
; DATOS m0_b2: Mensaje B2: Esto es la oficina de empleo. ¿Qué clase de persona
;   busca?
;   0x9629..0x9648  (31 bytes)
DATA_m0_b2:
	defb 00ah,00ah,01ah,00ch,032h,008h,001h,02eh,013h,0fbh,00dh,0fdh,014h,0fbh,02eh,015h	; 9629  ....2...........
	defb 01bh,014h,02dh,0fdh,005h,019h,00fh,0fbh,020h,013h,0fbh,00dh,006h,07dh,0ffh	; 9639  ..-..... ....}.

; ----------------------------------------------------------------------
; DATOS m0_b3: Mensaje B3: Cada atributo, de 5 a 25 y 50 en total: fuerza 00 /
;   destreza 00 / magia 00 / fe 00
;   0x9648..0x9693  (75 bytes)
DATA_m0_b3:
	defb 019h,003h,028h,032h,008h,01ah,00fh,02ah,00fh,0fbh,02ah,0fdh,03dh,002h,00ch,0fbh	; 9648  ..(2...*..*.=...
	defb 032h,003h,03ah,03dh,01fh,013h,0fbh,0fdh,00ah,0fbh,003h,009h,002h,03dh,038h,013h	; 9658  2.:=.........=8.
	defb 0fbh,00dh,0fdh,000h,000h,012h,026h,00bh,000h,000h,038h,038h,0fdh,000h,000h,007h	; 9668  ......&...88....
	defb 026h,003h,00bh,000h,038h,038h,0fdh,000h,000h,01fh,01eh,003h,000h,000h,038h,038h	; 9678  &...88........88
	defb 0fdh,000h,000h,01eh,003h,028h,007h,000h,038h,038h,0ffh	; 9688  .....(..88.

; ----------------------------------------------------------------------
; DATOS m0_b4: Mensaje B4: Nombre: {nombre}
;   0x9693..0x9699  (6 bytes)
DATA_m0_b4:
	defb 015h,01fh,004h,000h,0f3h,0ffh	; 9693

; ----------------------------------------------------------------------
; DATOS m0_b5: Mensaje B5: Guerrero / Hermana / Mago / Ladrón / Caballero /
;   Bandolero / Poeta / Bruja / Monje / Científico / Explorador
;   0x9699..0x96e0  (71 bytes)
DATA_m0_b5:
	defb 000h,00eh,02eh,00ch,0fdh,000h,04fh,050h,053h,07bh,0fdh,000h,01fh,00ch,0fbh,031h	; 9699  ......OPS{.....1
	defb 012h,00ch,0fdh,000h,014h,003h,00fh,0fbh,008h,0fdh,000h,007h,00ch,0fdh,000h,00bh	; 96a9  ................
	defb 02eh,00fh,0fbh,008h,0fdh,000h,00ch,00ch,0fbh,02eh,0fdh,000h,01fh,00ch,0fbh,032h	; 96b9  ...............2
	defb 0fdh,000h,00fh,003h,028h,032h,0fdh,000h,006h,006h,0fbh,008h,00ch,030h,0fdh,000h	; 96c9  ....(2.......0..
	defb 06dh,071h,04fh,0fbh,073h,07bh,0ffh	; 96d9

; ----------------------------------------------------------------------
; DATOS m0_b6: Mensaje B6: Humano / Elfo / Hombre bestia / Enano / Demonio
;   0x96e0..0x96fe  (30 bytes)
DATA_m0_b6:
	defb 000h,01bh,014h,0fdh,000h,026h,003h,00eh,002h,0fdh,000h,009h,023h,019h,00fh,0fbh	; 96e0  .....&......#...
	defb 008h,0fdh,000h,00ah,01bh,0fbh,014h,0fdh,000h,01fh,00fh,0fbh,008h,0ffh	; 96f0  ..............

; ----------------------------------------------------------------------
; DATOS m0_b7: Mensaje B7: Es un secreto, pero os contaré algo: ¿habéis oído
;   hablar de Ambrosia?
;   0x96fe..0x9732  (52 bytes)
DATA_m0_b7:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 96fe  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,044h,071h,05fh,0fbh	; 970e  -........&..Dq_.
	defb 06eh,04fh,044h,019h,00ah,014h,02dh,0fdh,007h,002h,010h,00ah,014h,006h,0fbh,001h	; 971e  nOD...-.........
	defb 029h,006h,002h,0ffh	; 972e

; ----------------------------------------------------------------------
; DATOS m0_b8: Mensaje B8: Es un secreto, pero os contaré algo: Dawn es un
;   pueblo envuelto en misterio y magia.
;   0x9732..0x9764  (50 bytes)
DATA_m0_b8:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 9732  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,057h,0fbh,07bh,071h	; 9742  -........&..W.{q
	defb 01ah,015h,00fh,0fbh,014h,01fh,01eh,003h,016h,0fdh,012h,012h,01fh,02ah,010h,01fh	; 9752  .............*..
	defb 011h,0ffh	; 9762

; ----------------------------------------------------------------------
; DATOS m0_b9: Mensaje B9: Es un secreto, pero os contaré algo: resolved el
;   misterio de las dos lunas.
;   0x9764..0x9791  (45 bytes)
DATA_m0_b9:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 9764  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,03ah,012h,019h,012h	; 9774  -........&..:...
	defb 007h,019h,015h,00fh,0fbh,02dh,0fdh,014h,002h,013h,020h,015h,0ffh	; 9784  .....-.... ..

; ----------------------------------------------------------------------
; DATOS m0_ba: Mensaje BA: Es un secreto, pero os contaré algo: preguntad por
;   la serpiente en Fawn.
;   0x9791..0x97c2  (49 bytes)
DATA_m0_ba:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 9791  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,05fh,07ah,07bh,071h	; 97a1  -........&.._z{q
	defb 013h,0fbh,01dh,01bh,0fbh,019h,00ah,014h,02dh,0fdh,007h,007h,010h,0fbh,00ch,015h	; 97b1  ........-.......
	defb 0ffh	; 97c1

; ----------------------------------------------------------------------
; DATOS m0_bb: Mensaje BB: Es un secreto, pero os contaré algo: dicen que
;   nadie ha vuelto del otro lado del remolino.
;   0x97c2..0x97fb  (57 bytes)
DATA_m0_bb:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 97c2  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,003h,00dh,0fbh,019h	; 97d2  -........&......
	defb 00bh,007h,006h,027h,006h,004h,02fh,013h,0fdh,007h,010h,023h,019h,01ah,000h,002h	; 97e2  ...'../....#....
	defb 015h,002h,0fdh,027h,00ch,002h,00eh,0fbh,0ffh	; 97f2  ...'.....

; ----------------------------------------------------------------------
; DATOS m0_bc: Mensaje BC: Es un secreto, pero os contaré algo: buscad una
;   isla.
;   0x97fb..0x9822  (39 bytes)
DATA_m0_bc:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 97fb  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,00ch,01fh,02dh,00bh	; 980b  -........&....-.
	defb 006h,0fbh,00ch,013h,020h,015h,0ffh	; 981b

; ----------------------------------------------------------------------
; DATOS m0_bd: Mensaje BD: Es un secreto, pero os contaré algo: Dakini le
;   quita la vida al enemigo.
;   0x9822..0x9856  (52 bytes)
DATA_m0_bd:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 9822  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,053h,0fbh,04ah,059h	; 9832  -........&..S.JY
	defb 01ah,000h,013h,007h,019h,0fdh,010h,002h,028h,032h,008h,02dh,000h,003h,01ah,0fbh	; 9842  ........(2.-....
	defb 002h,00bh,029h,0ffh	; 9852

; ----------------------------------------------------------------------
; DATOS m0_be: Mensaje BE: Es un secreto, pero os contaré algo: ahora estoy
;   viciado al Ultima IV del ordenador.
;   0x9856..0x988f  (57 bytes)
DATA_m0_be:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 9856  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,002h,01fh,000h,005h	; 9866  -........&......
	defb 02ah,01ah,000h,05dh,0fch,052h,04dh,071h,019h,0fdh,046h,06ch,056h,077h,062h,03ch	; 9876  *..].RMq..FlVwb<
	defb 016h,0fdh,008h,029h,02fh,013h,002h,029h,0ffh	; 9886  ...)/..).

; ----------------------------------------------------------------------
; DATOS m0_bf: Mensaje BF: Es un secreto, pero os contaré algo: buscad al Rey
;   del Tiempo. Él os dirá el orden correcto.
;   0x988f..0x98d0  (65 bytes)
DATA_m0_bf:
	defb 00ah,02ah,01ah,05eh,063h,055h,010h,0fbh,009h,014h,0fbh,0fdh,002h,002h,00ah,014h	; 988f  .*.^cU..........
	defb 02dh,0fdh,005h,00ch,004h,013h,001h,009h,0fbh,026h,003h,0fdh,014h,007h,019h,005h	; 989f  -........&......
	defb 003h,02dh,000h,00bh,006h,0fbh,00ch,010h,0fbh,00eh,0fdh,010h,010h,0fbh,00ch,007h	; 98af  .-..............
	defb 000h,00ch,0fbh,031h,02eh,00ch,0fbh,032h,02dh,0fdh,007h,007h,010h,0fbh,00eh,029h	; 98bf  ...1...2-......)
	defb 0ffh	; 98cf

; ----------------------------------------------------------------------
; DATOS m0_c0: Mensaje C0: Las tablillas están en los templos.
;   0x98d0..0x98e0  (16 bytes)
DATA_m0_c0:
	defb 00eh,007h,01ah,0fbh,02eh,01ah,0fdh,00ch,02eh,013h,0fbh,02eh,016h,001h,029h,0ffh	; 98d0  ..............).

; ----------------------------------------------------------------------
; DATOS m0_c1: Mensaje C1: Las marcas están en las mazmorras.
;   0x98e0..0x98f0  (16 bytes)
DATA_m0_c1:
	defb 00ch,029h,00ch,01ah,0fdh,053h,0fbh,071h,04fh,0fbh,075h,071h,016h,001h,029h,0ffh	; 98e0  .)...S.qO.uq..).

; ----------------------------------------------------------------------
; DATOS m0_c2: Mensaje C2: Las marcas son cuatro: la fuerza, el fuego, la
;   serpiente y el rey.
;   0x98f0..0x9908  (24 bytes)
DATA_m0_c2:
	defb 00ch,029h,00ch,01ah,000h,011h,006h,027h,000h,01bh,0fdh,01dh,01bh,0fbh,000h,005h	; 98f0  .).....'........
	defb 003h,019h,03ch,012h,00ch,0fbh,030h,0ffh	; 9900  ..<...0.

; ----------------------------------------------------------------------
; DATOS m0_c3: Mensaje C3: Preguntad por las marcas en Devil Guard.
;   0x9908..0x9925  (29 bytes)
DATA_m0_c3:
	defb 056h,0fbh,05eh,0fbh,06ch,049h,0fbh,07bh,057h,0fbh,013h,0fbh,000h,00ch,029h,00ch	; 9908  V.^.lI.{W.....).
	defb 019h,0fdh,01ah,015h,00ch,02dh,000h,007h,007h,015h,00bh,02ah,0ffh	; 9918  .....-.....*.

; ----------------------------------------------------------------------
; DATOS m0_c4: Mensaje C4: En los cuatro templos conseguiréis muchas cosas.
;   0x9925..0x9943  (30 bytes)
DATA_m0_c4:
	defb 03ch,012h,019h,00ch,02eh,013h,0fbh,02eh,013h,0fbh,0fdh,002h,02bh,002h,02bh,015h	; 9925  <...........+.+.
	defb 023h,019h,02dh,0fdh,013h,016h,002h,02ah,029h,019h,00ch,0fbh,030h,0ffh	; 9935  #.-....*)...0.

; ----------------------------------------------------------------------
; DATOS m0_c5: Mensaje C5: Las marcas y las tablillas son importantísimas.
;   0x9943..0x995a  (23 bytes)
DATA_m0_c5:
	defb 00ch,029h,00ch,014h,00eh,007h,01ah,0fbh,02eh,01ah,0fdh,014h,013h,023h,010h,0fbh	; 9943  .)...........#..
	defb 002h,00ch,0fbh,015h,023h,019h,0ffh	; 9953

; ----------------------------------------------------------------------
; DATOS m0_c6: Mensaje C6: Namusokia es un conjuro terrible.
;   0x995a..0x996d  (19 bytes)
DATA_m0_c6:
	defb 058h,064h,052h,04ah,044h,01ah,0fdh,005h,00fh,02bh,00ch,002h,000h,00ch,0fbh,031h	; 995a  XdRJD....+.....1
	defb 023h,02eh,0ffh	; 996a

; ----------------------------------------------------------------------
; DATOS m0_c7: Mensaje C7: Las tablillas son cuatro: el sol, la luna, la
;   muerte y el amor.
;   0x996d..0x9984  (23 bytes)
DATA_m0_c7:
	defb 00eh,007h,01ah,0fbh,02eh,01ah,000h,010h,002h,026h,003h,0fdh,012h,007h,000h,00ch	; 996d  .........&......
	defb 000h,001h,002h,019h,03ch,012h,0ffh	; 997d

; ----------------------------------------------------------------------
; DATOS m0_c8: Mensaje C8: Preguntad por las tablillas en Montor.
;   0x9984..0x999c  (24 bytes)
DATA_m0_c8:
	defb 066h,071h,053h,07bh,013h,0fbh,00eh,007h,01ah,0fbh,02eh,019h,0fdh,01ah,015h,00ch	; 9984  fqS{............
	defb 02dh,007h,008h,006h,0fbh,026h,002h,0ffh	; 9994  -....&..

; ----------------------------------------------------------------------
; DATOS m0_c9: Mensaje C9: ¡La marca de la serpiente está en una sola cueva!
;   0x999c..0x99b4  (24 bytes)
DATA_m0_c9:
	defb 01dh,01bh,0fbh,019h,00ch,029h,00ch,01ah,0fdh,010h,010h,0fbh,01bh,014h,012h,019h	; 999c  .....)..........
	defb 014h,0fbh,003h,008h,012h,016h,07ch,0ffh	; 99ac  ......|.

; ----------------------------------------------------------------------
; DATOS m0_ca: Mensaje CA: {nombre}, me alegro de verte de vuelta. Este viaje
;   habrá sido duro, pero todavía no tienes bastante experiencia. Sal otra
;   vez, gánala y vuelve a verme.
;   0x99b4..0x9a29  (117 bytes)
DATA_m0_ca:
	defb 0f3h,026h,0fdh,026h,008h,00fh,0fbh,000h,023h,014h,0fbh,02fh,013h,007h,010h,0fdh	; 99b4  .&.&....#../....
	defb 0fdh,00ah,02eh,006h,002h,019h,000h,010h,01bh,0fbh,01ah,0fdh,012h,027h,002h,010h	; 99c4  .............'..
	defb 01bh,0fbh,010h,0fbh,02fh,010h,013h,0fbh,001h,02bh,003h,0fdh,0fdh,010h,0fbh,006h	; 99d4  ..../....+......
	defb 0fbh,000h,00fh,015h,010h,019h,009h,002h,009h,02eh,01ah,0fdh,01fh,010h,0fbh,000h	; 99e4  ................
	defb 00ch,0fbh,031h,003h,01ch,0fbh,02eh,014h,01ah,0fdh,002h,004h,017h,0fdh,01ch,010h	; 99f4  ..1.............
	defb 010h,01bh,0fbh,000h,010h,01bh,0fbh,016h,013h,0fbh,013h,0fdh,00bh,027h,016h,000h	; 9a04  .............'..
	defb 009h,002h,009h,02eh,02dh,012h,020h,0fdh,026h,016h,000h,001h,002h,016h,008h,029h	; 9a14  ....-. .&......)
	defb 006h,0fbh,026h,002h,0ffh	; 9a24

; ----------------------------------------------------------------------
; DATOS m0_cb: Mensaje CB: {nombre}, me alegro de verte de vuelta. Este viaje
;   habrá sido duro. Lo has hecho de maravilla, y como premio te haré más
;   fuerte. Tómalo.
;   0x9a29..0x9a93  (106 bytes)
DATA_m0_cb:
	defb 0f3h,026h,0fdh,026h,008h,00fh,0fbh,000h,023h,014h,0fbh,02fh,013h,007h,010h,0fdh	; 9a29  .&.&....#../....
	defb 0fdh,00ah,02eh,006h,002h,019h,000h,010h,01bh,0fbh,01ah,0fdh,012h,027h,002h,010h	; 9a39  .............'..
	defb 01bh,0fbh,010h,0fbh,02fh,010h,013h,0fbh,001h,02bh,003h,0fdh,0fdh,00fh,015h,010h	; 9a49  ..../....+......
	defb 019h,000h,01ah,010h,027h,007h,01ah,0fdh,020h,00ah,0fbh,014h,013h,0fbh,001h,02fh	; 9a59  ....'... ....../
	defb 010h,00fh,0fbh,0fdh,0fdh,01eh,003h,01bh,0fbh,014h,00ch,013h,000h,00fh,015h,010h	; 9a69  ................
	defb 02dh,0fdh,012h,026h,008h,00ch,013h,000h,012h,006h,02ch,00fh,003h,0fdh,00ah,02ah	; 9a79  -..&......,....*
	defb 02dh,000h,003h,009h,029h,006h,0fbh,026h,002h,0ffh	; 9a89  -...)..&..

; ----------------------------------------------------------------------
; DATOS m0_cc: Mensaje CC: {nombre}, me alegro de verte de vuelta. Este viaje
;   habrá sido duro. Ya eres lo bastante fuerte: a partir de ahora, confía en
;   tu propia fuerza y lucha hasta el final.
;   0x9a93..0x9afb  (104 bytes)
DATA_m0_cc:
	defb 0f3h,026h,0fdh,026h,008h,00fh,0fbh,000h,023h,014h,0fbh,02fh,013h,007h,010h,0fdh	; 9a93  .&.&....#../....
	defb 0fdh,00ah,02eh,006h,002h,019h,000h,010h,01bh,0fbh,01ah,0fdh,012h,027h,002h,010h	; 9aa3  .............'..
	defb 01bh,0fbh,010h,0fbh,02fh,010h,013h,0fbh,001h,02bh,003h,0fdh,0fdh,00fh,015h,010h	; 9ab3  ..../....+......
	defb 01ah,000h,00ch,0fbh,031h,003h,01ch,0fbh,02eh,016h,0fdh,012h,026h,008h,015h,02fh	; 9ac3  ....1.......&../
	defb 013h,002h,029h,0fdh,0fdh,00ah,019h,00bh,007h,01ah,000h,00ch,0fbh,01ch,0fbh,02eh	; 9ad3  ..).............
	defb 019h,0fdh,011h,006h,027h,02dh,000h,00ch,02eh,00ch,0fbh,013h,0fdh,010h,010h,006h	; 9ae3  ....'-..........
	defb 002h,017h,008h,006h,0fbh,026h,002h,0ffh	; 9af3  .....&..

; ----------------------------------------------------------------------
; DATOS m0_cd: Mensaje CD: Una voz ha sonado de no se sabe dónde: «{nombre},
;   bienvenido. En respuesta a tu oración, te concedo el cuerno de plata.
;   Hazlo sonar cuando la serpiente te cierre el paso…
;   0x9afb..0x9b58  (93 bytes)
DATA_m0_cd:
	defb 014h,0fbh,00ah,006h,027h,014h,023h,015h,008h,0fdh,00ah,004h,006h,0fbh,000h,01bh	; 9afb  ....'.#.........
	defb 01bh,0fbh,002h,010h,0fdh,0f3h,026h,000h,026h,008h,007h,010h,015h,0fdh,00fh,015h	; 9b0b  ......&.&.......
	defb 010h,019h,000h,002h,019h,028h,016h,00ah,010h,004h,0fdh,007h,0fbh,02eh,019h,012h	; 9b1b  .....(..........
	defb 019h,01ch,0fbh,004h,02dh,0fdh,00bh,00dh,0fbh,009h,026h,003h,0fdh,00fh,015h,010h	; 9b2b  ....-.....&.....
	defb 019h,01fh,004h,016h,000h,01dh,01bh,0fbh,006h,0fbh,0fdh,010h,011h,01ch,00bh,006h	; 9b3b  ................
	defb 0fbh,02fh,010h,014h,007h,0fdh,01ch,008h,006h,0fbh,026h,002h,0ffh	; 9b4b  ./........&..

; ----------------------------------------------------------------------
; DATOS m0_d0: Mensaje D0: {nombre}, me alegro de verte de vuelta. Este viaje
;   habrá sido duro. Lo has hecho de maravilla, pero para hacerte más fuerte
;   hace falta la marca del rey. Cuando la tengas…
;   0x9b58..0x9bee  (150 bytes)
DATA_m0_d0:
	defb 0f3h,026h,0fdh,026h,008h,00fh,0fbh,000h,023h,014h,0fbh,02fh,013h,007h,010h,0fdh	; 9b58  .&.&....#../....
	defb 0fdh,00ah,02eh,006h,002h,019h,000h,010h,01bh,0fbh,01ah,0fdh,012h,027h,002h,010h	; 9b68  .............'..
	defb 01bh,0fbh,010h,0fbh,02fh,010h,013h,0fbh,001h,02bh,003h,0fdh,0fdh,00fh,015h,010h	; 9b78  ..../....+......
	defb 019h,000h,01ah,010h,027h,007h,01ah,0fdh,020h,00ah,0fbh,014h,013h,0fbh,001h,02fh	; 9b88  ....'... ....../
	defb 010h,00fh,0fbh,0fdh,0fdh,00ch,006h,00ch,000h,00ah,02ah,002h,00ch,0fbh,032h,003h	; 9b98  ..........*...2.
	defb 0fdh,00fh,015h,010h,02dh,000h,012h,026h,008h,00dh,029h,016h,01ah,0fdh,005h,003h	; 9ba8  ....-..&..).....
	defb 019h,00ch,029h,00ch,006h,0fbh,000h,01bh,012h,026h,003h,0fdh,015h,019h,00ch,0fbh	; 9bb8  ..)......&......
	defb 030h,000h,005h,003h,019h,00ch,029h,00ch,02dh,0fdh,013h,016h,002h,02ah,010h,027h	; 9bc8  0.....).-....*.'
	defb 000h,01ch,010h,010h,01bh,0fbh,0fdh,026h,016h,000h,001h,002h,016h,008h,029h,019h	; 9bd8  .......&......).
	defb 00ch,0fbh,030h,00fh,0fbh,0ffh	; 9be8

; ----------------------------------------------------------------------
; DATOS m0_d1: Mensaje D1: ¡Cuatro valientes! Bienvenidos. En el confín de
;   esta tierra, el terrible demonio Exodus está a punto de despertar. Si
;   despierta, las tinieblas se adueñarán de este país …
;   0x9bee..0x9cbc  (206 bytes)
DATA_m0_d1:
	defb 03ch,016h,02eh,019h,000h,025h,003h,00ch,030h,010h,011h,026h,0fdh,026h,008h,00fh	; 9bee  <....%..0..&.&..
	defb 0fbh,000h,01fh,002h,027h,02ah,010h,0fdh,0fdh,002h,01fh,000h,00ah,019h,011h,019h	; 9bfe  ....'*..........
	defb 01ah,013h,013h,0fbh,0fdh,005h,00fh,02bh,00ch,002h,000h,001h,008h,01fh,0fdh,047h	; 9c0e  .......+.......G
	defb 04bh,052h,053h,0fbh,050h,006h,0fbh,0fdh,022h,00bh,0fbh,022h,026h,003h,014h,00ch	; 9c1e  KRS.P...".."&...
	defb 013h,002h,029h,0fdh,023h,00ch,023h,000h,047h,04bh,052h,053h,0fbh,050h,006h,0fbh	; 9c2e  ..).#.#.GKRS.P..
	defb 0fdh,022h,00bh,0fbh,022h,010h,015h,027h,0fdh,00ah,019h,000h,01dh,002h,02ch,015h	; 9c3e  .".."..'......,.
	defb 000h,008h,016h,02dh,0fdh,024h,020h,006h,0fbh,000h,00ch,01ah,002h,00dh,029h,010h	; 9c4e  ...-.$ .......).
	defb 0fbh,02bh,003h,0fdh,025h,003h,00ch,030h,010h,011h,026h,0fdh,047h,04bh,052h,053h	; 9c5e  .+..%..0..&.GKRS
	defb 0fbh,050h,006h,0fbh,000h,006h,02eh,00eh,0fbh,02eh,016h,0fdh,022h,00bh,0fbh,022h	; 9c6e  .P..........".."
	defb 029h,01fh,004h,016h,0fdh,047h,04bh,052h,053h,0fbh,050h,02dh,000h,01ch,003h,00ch	; 9c7e  )....GKRS.P-....
	defb 0fbh,00ah,022h,0fdh,00ah,019h,000h,008h,016h,019h,000h,01dh,002h,02ch,02dh,0fdh	; 9c8e  .."..........,-.
	defb 01fh,023h,02fh,013h,008h,02ah,0fdh,00bh,001h,000h,010h,01bh,042h,019h,000h,00ch	; 9c9e  .#/..*......B...
	defb 010h,008h,02dh,0fdh,014h,014h,019h,004h,029h,006h,0fbh,026h,002h,0ffh	; 9cae  ..-.....)..&..

; ----------------------------------------------------------------------
; DATOS m0_d2: Mensaje D2: ¡Valientes! Verdaderos valientes, habéis cumplido
;   una misión muy dura, y gracias a vosotros se ha salvado la paz. En nombre
;   de toda la gente de este país os doy las grac…
;   0x9cbc..0x9d75  (185 bytes)
DATA_m0_d2:
	defb 025h,003h,00ch,030h,010h,011h,026h,0fdh,0fdh,0fdh,01fh,00ah,014h,019h,000h,025h	; 9cbc  %..0..&........%
	defb 003h,00ch,030h,010h,011h,026h,0fdh,026h,008h,00fh,0fbh,000h,012h,027h,002h,000h	; 9ccc  ..0..&.&.....'..
	defb 024h,008h,022h,02dh,0fdh,01ah,010h,00ch,013h,008h,02ah,010h,0fdh,005h,01fh,004h	; 9cdc  $."-......*.....
	defb 010h,011h,019h,000h,01ah,010h,027h,007h,013h,0fbh,0fdh,01dh,002h,02ch,01ah,000h	; 9cec  ......'......,..
	defb 01fh,023h,027h,02ah,010h,0fdh,0fdh,00ah,019h,000h,008h,016h,019h,000h,023h,019h	; 9cfc  .#'*..........#.
	defb 016h,0fdh,015h,028h,006h,02ch,028h,000h,00ah,00ah,02bh,006h,027h,0fdh,02ah,002h	; 9d0c  ...(.,(...+.'.*.
	defb 02dh,000h,002h,003h,00fh,0fbh,0fdh,025h,003h,00ch,030h,010h,011h,026h,0fdh,0fdh	; 9d1c  -......%..0..&..
	defb 0fdh,00fh,02ah,00fh,0fbh,02ah,019h,000h,01ch,029h,00bh,014h,016h,0fdh,010h,011h	; 9d2c  ..*..*...)......
	defb 023h,014h,0fbh,028h,0fdh,007h,031h,003h,00fh,008h,02dh,000h,014h,029h,006h,0fbh	; 9d3c  #..(..1...-..)..
	defb 026h,002h,0fdh,00fh,00ch,013h,000h,00ah,019h,000h,010h,01bh,0fbh,019h,0fdh,009h	; 9d4c  &...............
	defb 002h,009h,02eh,02dh,000h,02ch,00dh,02ah,00dh,0fbh,0fdh,00dh,00ah,024h,006h,016h	; 9d5c  ...-.,.*.....$..
	defb 000h,008h,027h,00dh,006h,0fbh,026h,002h,0ffh	; 9d6c  ..'...&..

; ----------------------------------------------------------------------
; DATOS m0_d3: Mensaje D3: Usáis el imán de corazones y volvéis al castillo de
;   Lord British.
;   0x9d75..0x9d9b  (38 bytes)
DATA_m0_d3:
	defb 05dh,07bh,057h,019h,00ch,0fbh,00ch,030h,008h,02dh,0fdh,012h,006h,02fh,013h,0fdh	; 9d75  ]{W....0.-.../..
	defb 0fdh,05fh,0fbh,06bh,056h,077h,072h,04fh,074h,00ch,0fbh,032h,003h,016h,0fdh,023h	; 9d85  ._.kVwrOt..2...#
	defb 014h,0fbh,028h,01fh,00dh,0ffh	; 9d95

; ----------------------------------------------------------------------
; DATOS m0_d4: Mensaje D4: {nombre} ha abierto el cofre. ¡Dentro estaba el
;   pico de plata!
;   0x9d9b..0x9dc4  (41 bytes)
DATA_m0_d4:
	defb 0f3h,006h,0fbh,0fdh,010h,006h,027h,01ah,0fbh,00ah,02dh,000h,001h,009h,029h,014h	; 9d9b  ......'...-...).
	defb 0fdh,0fdh,00fh,00ah,016h,01ah,0fdh,007h,0fbh,02eh,019h,012h,029h,01ah,00ch,006h	; 9dab  ............)...
	defb 0fbh,0fdh,01ah,002h,02fh,013h,002h,010h,0ffh	; 9dbb  ..../....

; ----------------------------------------------------------------------
; DATOS m0_d5: Mensaje D5: {nombre} ha abierto el cofre. ¡Dentro estaba el
;   pico de oro!
;   0x9dc4..0x9def  (43 bytes)
DATA_m0_d5:
	defb 0f3h,006h,0fbh,0fdh,010h,006h,027h,01ah,0fbh,00ah,02dh,000h,001h,009h,029h,014h	; 9dc4  ......'...-...).
	defb 0fdh,0fdh,00fh,00ah,016h,01ah,0fdh,005h,003h,00ah,0fbh,02eh,019h,012h,029h,01ah	; 9dd4  ..............).
	defb 00ch,006h,0fbh,0fdh,01ah,002h,02fh,013h,002h,010h,0ffh	; 9de4  ....../....

; ----------------------------------------------------------------------
; DATOS m0_d6: Mensaje D6: Se lo compro por {cosa} GP. ¿Le parece bien?
;   0x9def..0x9e06  (23 bytes)
DATA_m0_d6:
	defb 0f5h,090h,099h,013h,0fbh,0fdh,006h,002h,014h,028h,01fh,00dh,006h,0fbh,0fdh,002h	; 9def  .........(......
	defb 002h,013h,0fbh,00dh,006h,07dh,0ffh	; 9dff

; ----------------------------------------------------------------------
; DATOS m0_d7: Mensaje D7: A {nombre} le han robado algo.
;   0x9e06..0x9e14  (14 bytes)
DATA_m0_d7:
	defb 0f3h,01ah,0fdh,015h,016h,006h,02dh,000h,017h,00dh,01fh,02ah,010h,0ffh	; 9e06  ......-....*..

; ----------------------------------------------------------------------
; DATOS m0_d8: Mensaje D8: Empate: otra vez.
;   0x9e14..0x9e1c  (8 bytes)
DATA_m0_d8:
	defb 001h,002h,00ah,013h,0fbh,00ch,032h,0ffh	; 9e14  ......2.

; ----------------------------------------------------------------------
; DATOS m0_d9: Mensaje D9: {nombre} se ha acatarrado.
;   0x9e1c..0x9e2c  (16 bytes)
DATA_m0_d9:
	defb 0f3h,01ah,0fdh,006h,00eh,0fbh,02dh,000h,01bh,002h,013h,00ch,01fh,02fh,010h,0ffh	; 9e1c  ......-....../..

; ----------------------------------------------------------------------
; DATOS m0_da: Mensaje DA: El grupo ha sido aniquilado.
;   0x9e2c..0x9e3f  (19 bytes)
DATA_m0_da:
	defb 05dh,0fch,07bh,056h,077h,07bh,006h,0fbh,0fdh,00eh,0fbh,02eh,022h,012h,00ch,01fh	; 9e2c  ].{Vw{......"...
	defb 00ch,010h,0ffh	; 9e3c

; ----------------------------------------------------------------------
; DATOS m0_db: Mensaje DB: {nombre} ha ganado {cosa} EXP.
;   0x9e3f..0x9e4b  (12 bytes)
DATA_m0_db:
	defb 0f3h,01ah,0fdh,0f5h,08eh,0a1h,099h,02dh,0fdh,004h,010h,0ffh	; 9e3f  .......-....

; ----------------------------------------------------------------------
; DATOS m0_dd: Mensaje DD: ¿Cuánto? 10 GP / 100 GP / 1000 GP
;   0x9e4b..0x9e68  (29 bytes)
DATA_m0_dd:
	defb 002h,008h,027h,07dh,0fdh,000h,000h,000h,039h,038h,090h,099h,0fdh,000h,000h,039h	; 9e4b  ..'}....98.....9
	defb 038h,038h,090h,099h,0fdh,000h,039h,038h,038h,038h,090h,099h,0ffh	; 9e5b  88....9888...

; ----------------------------------------------------------------------
; DATOS m0_de: Mensaje DE: Le ha dado {cosa} GP.
;   0x9e68..0x9e74  (12 bytes)
DATA_m0_de:
	defb 0f5h,090h,099h,02dh,0fdh,02ch,010h,00ch,01fh,00ch,010h,0ffh	; 9e68  ...-.,......

; ----------------------------------------------------------------------
; DATOS m0_df: Mensaje DF: Hablar / Magia / Luchar / Estado / Objeto / Dar /
;   Coger / Escalera
;   0x9e74..0x9e99  (37 bytes)
DATA_m0_df:
	defb 01ah,015h,00dh,0fdh,01fh,01eh,003h,0fdh,010h,010h,006h,003h,0fdh,050h,056h,07bh	; 9e74  .............PV{
	defb 053h,050h,0fdh,014h,0fbh,003h,008h,0fbh,0fdh,02ch,010h,00dh,0fdh,014h,029h,0fdh	; 9e84  SP.......,....).
	defb 01ah,00ch,00ah,0fbh,0ffh	; 9e94

; ----------------------------------------------------------------------
; DATOS m0_e0: Mensaje E0: Comida / Oro / Caballo / Orden / (nada) / Rezar
;   0x9e99..0x9eb4  (27 bytes)
DATA_m0_e0:
	defb 00ch,032h,008h,028h,032h,003h,0fdh,04dh,0fbh,07bh,06ch,057h,0fbh,0fdh,003h,01fh	; 9e99  .2.(2..M.{lW....
	defb 0fdh,010h,002h,02ah,012h,0fdh,0fdh,002h,019h,029h,0ffh	; 9ea9  ...*.....).

; ----------------------------------------------------------------------
; DATOS m0_e1: Mensaje E1: ORO / {cosa}
;   0x9eb4..0x9ebb  (7 bytes)
DATA_m0_e1:
	defb 090h,098h,095h,08dh,0fdh,0f5h,0ffh	; 9eb4

; ----------------------------------------------------------------------
; DATOS m0_e2: Mensaje E2: Ha quedado encerrado en lo más hondo de la tierra.
;   0x9ebb..0x9ece  (19 bytes)
DATA_m0_e2:
	defb 011h,011h,031h,003h,000h,01ch,006h,008h,0fdh,01ch,003h,00ch,0fbh,00ah,022h,027h	; 9ebb  ..1..........."'
	defb 02ah,010h,0ffh	; 9ecb

; ----------------------------------------------------------------------
; DATOS m0_e3: Mensaje E3: De repente, el castillo de Exodus ha empezado a
;   derrumbarse.
;   0x9ece..0x9eeb  (29 bytes)
DATA_m0_e3:
	defb 014h,012h,00eh,0fbh,02eh,0fdh,047h,04bh,052h,053h,0fbh,050h,00ch,0fbh,032h,003h	; 9ece  ......GKRS.P..2.
	defb 006h,0fbh,0fdh,008h,00dh,0fbh,02ah,01ah,00ch,0fbh,022h,010h,0ffh	; 9ede  ......*..."..

; ----------------------------------------------------------------------
; DATOS m0_e4: Mensaje E4: Ha sonado una voz: «Salid del castillo con el
;   ankh».
;   0x9eeb..0x9f0e  (35 bytes)
DATA_m0_e4:
	defb 00ah,004h,006h,0fbh,000h,01bh,01bh,0fbh,002h,010h,0fdh,044h,071h,04bh,014h,014h	; 9eeb  ...........DqK..
	defb 023h,016h,0fdh,00ch,0fbh,032h,003h,006h,0fbh,002h,01dh,000h,013h,0fbh,029h,019h	; 9efb  #....2........).
	defb 010h,0fbh,0ffh	; 9f0b

; ----------------------------------------------------------------------
; DATOS m0_e5: Mensaje E5: Qué oscuro está todo. ¿Qué ha pasado? ¿Dónde estoy?
;   0x9f0e..0x9f30  (34 bytes)
DATA_m0_e5:
	defb 01fh,02fh,008h,027h,010h,0fbh,0fdh,002h,02fh,010h,002h,014h,0fbh,003h,00ch,010h	; 9f0e  ./.'..../.......
	defb 019h,010h,0fbh,02bh,003h,0fdh,00ah,00ah,01ah,000h,014h,0fbh,00ah,015h,02eh,010h	; 9f1e  ...+............
	defb 0fbh,0ffh	; 9f2e

; ----------------------------------------------------------------------
; DATOS sobra_texto_1: Restos de textos: ninguna tabla apunta aqui
;   0x9f30..0xa000  (208 bytes)
DATA_sobra_texto_1:
	defb 019h,010h,0fbh,02bh,003h,0fdh,00ah,00ah,01ah,000h,014h,0fbh,00ah,015h,02eh,010h	; 9f30  ...+............
	defb 0fbh,0ffh,010h,0fbh,0ffh,006h,008h,0fdh,01ch,003h,00ch,0fbh,00ah,022h,027h,02ah	; 9f40  ............."'*
	defb 010h,0ffh,014h,012h,00eh,0fbh,02eh,0fdh,047h,04bh,052h,053h,0fbh,050h,00ch,0fbh	; 9f50  ........GKRS.P..
	defb 032h,003h,006h,0fbh,0fdh,008h,00dh,0fbh,02ah,01ah,00ch,0fbh,022h,010h,0ffh,00ah	; 9f60  2.......*..."...
	defb 004h,006h,0fbh,000h,01bh,01bh,0fbh,002h,010h,0fdh,044h,071h,04bh,014h,014h,023h	; 9f70  ..........DqK..#
	defb 016h,0fdh,00ch,0fbh,032h,003h,006h,0fbh,002h,01dh,000h,013h,0fbh,029h,019h,010h	; 9f80  ....2........)..
	defb 0fbh,0ffh,01fh,02fh,008h,027h,010h,0fbh,0fdh,002h,02fh,010h,002h,014h,0fbh,003h	; 9f90  .../.'..../.....
	defb 00ch,010h,019h,010h,0fbh,02bh,003h,0fdh,00ah,00ah,01ah,000h,014h,0fbh,00ah,015h	; 9fa0  .....+..........
	defb 02eh,010h,0fbh,0ffh,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 9fb0  ....333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 9fc0  3333333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 9fd0  3333333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 9fe0  3333333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 9ff0  3333333333333333
