; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 0C
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS t_varios: Las ocho primeras, vistas, campos, plano y retrato; de A010
;   en adelante, el letrero de cada piso de cada calabozo
;   0xa000..0xa080  (128 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0C, en 0xA000: vistas fijas, letreros de los calabozos, un retrato, el plano de Sosaria y los campos de batalla =====
; ----------------------------------------------------------------------
DATA_t_varios:
	defb 080h,0a0h	; a000
	defb 040h,0a1h	; a002
	defb 040h,0a2h	; a004
	defb 02eh,0b9h	; a006
	defb 041h,0abh	; a008
	defb 024h,0a7h	; a00a
	defb 024h,0a8h	; a00c
	defb 000h,000h	; a00e
	defb 001h,0a5h	; a010
	defb 012h,0a5h	; a012
	defb 022h,0a5h	; a014
	defb 033h,0a5h	; a016
	defb 046h,0a5h	; a018
	defb 057h,0a5h	; a01a
	defb 066h,0a5h	; a01c
	defb 07ch,0a5h	; a01e
	defb 01dh,0a6h	; a020
	defb 02eh,0a6h	; a022
	defb 043h,0a6h	; a024
	defb 056h,0a6h	; a026
	defb 065h,0a6h	; a028
	defb 076h,0a6h	; a02a
	defb 08ch,0a6h	; a02c
	defb 09bh,0a6h	; a02e
	defb 0e1h,0a3h	; a030
	defb 0f5h,0a3h	; a032
	defb 006h,0a4h	; a034
	defb 015h,0a4h	; a036
	defb 023h,0a4h	; a038
	defb 034h,0a4h	; a03a
	defb 046h,0a4h	; a03c
	defb 05fh,0a4h	; a03e
	defb 040h,0a3h	; a040
	defb 04fh,0a3h	; a042
	defb 05eh,0a3h	; a044
	defb 07ah,0a3h	; a046
	defb 08dh,0a3h	; a048
	defb 0a6h,0a3h	; a04a
	defb 0bbh,0a3h	; a04c
	defb 0cfh,0a3h	; a04e
	defb 08ah,0a5h	; a050
	defb 0a5h,0a5h	; a052
	defb 0b8h,0a5h	; a054
	defb 0c8h,0a5h	; a056
	defb 0ddh,0a5h	; a058
	defb 0eah,0a5h	; a05a
	defb 0fch,0a5h	; a05c
	defb 00ah,0a6h	; a05e
	defb 0aah,0a6h	; a060
	defb 0b9h,0a6h	; a062
	defb 0c8h,0a6h	; a064
	defb 0dbh,0a6h	; a066
	defb 0dch,0a6h	; a068
	defb 0ebh,0a6h	; a06a
	defb 0fah,0a6h	; a06c
	defb 013h,0a7h	; a06e
	defb 06fh,0a4h	; a070
	defb 080h,0a4h	; a072
	defb 092h,0a4h	; a074
	defb 0a1h,0a4h	; a076
	defb 0b6h,0a4h	; a078
	defb 0c6h,0a4h	; a07a
	defb 0d9h,0a4h	; a07c
	defb 0eeh,0a4h	; a07e

; ----------------------------------------------------------------------
; DATOS escena_salida_casillas: La escena de salida: 16 x 12 casillas
;   0xa080..0xa140  (192 bytes)
DATA_escena_salida_casillas:
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; a080  ................
	defb 00bh,00bh,00bh,00eh,00bh,00bh,00bh,009h,00ah,00bh,00bh,00bh,00eh,00bh,00bh,00bh	; a090  ................
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ch,00dh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; a0a0  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,010h,012h,012h,011h,00fh,00fh,00fh,00fh,00fh,00fh	; a0b0  ................
	defb 00fh,00fh,00fh,00fh,00fh,010h,012h,012h,012h,012h,011h,00fh,00fh,00fh,00fh,00fh	; a0c0  ................
	defb 00fh,00fh,00fh,00fh,010h,012h,012h,012h,012h,012h,012h,011h,00fh,00fh,00fh,00fh	; a0d0  ................
	defb 00fh,00fh,00fh,010h,012h,012h,000h,001h,002h,012h,012h,012h,011h,00fh,00fh,00fh	; a0e0  ................
	defb 00fh,00fh,010h,012h,012h,012h,003h,004h,005h,013h,012h,012h,012h,011h,00fh,00fh	; a0f0  ................
	defb 00fh,010h,012h,012h,012h,012h,006h,007h,008h,014h,012h,012h,012h,012h,011h,00fh	; a100  ................
	defb 010h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,011h	; a110  ................
	defb 012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h	; a120  ................
	defb 012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h	; a130  ................

; ----------------------------------------------------------------------
; DATOS vista_marca: La vista de una marca: 16 x 16 letras
;   0xa140..0xa240  (256 bytes)
DATA_vista_marca:
	defb 049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah	; a140  IJIJIJIJIJIJIJIJ
	defb 047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h	; a150  GHGHGHGHGHGHGHGH
	defb 049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah	; a160  IJIJIJIJIJIJIJIJ
	defb 047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h	; a170  GHGHGHGHGHGHGHGH
	defb 049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah	; a180  IJIJIJIJIJIJIJIJ
	defb 047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h	; a190  GHGHGHGHGHGHGHGH
	defb 049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah	; a1a0  IJIJIJIJIJIJIJIJ
	defb 047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h	; a1b0  GHGHGHGHGHGHGHGH
	defb 049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah	; a1c0  IJIJIJIJIJIJIJIJ
	defb 047h,048h,047h,048h,047h,048h,02ch,02dh,02fh,030h,047h,048h,047h,048h,047h,048h	; a1d0  GHGHGH,-/0GHGHGH
	defb 049h,04ah,049h,04ah,049h,04ah,02eh,04ah,049h,031h,049h,04ah,049h,04ah,049h,04ah	; a1e0  IJIJIJ.JI1IJIJIJ
	defb 047h,048h,047h,048h,047h,048h,041h,048h,047h,044h,047h,048h,047h,048h,047h,048h	; a1f0  GHGHGHAHGDGHGHGH
	defb 049h,04ah,049h,04ah,049h,04ah,042h,043h,045h,046h,049h,04ah,049h,04ah,049h,04ah	; a200  IJIJIJBCEFIJIJIJ
	defb 047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h	; a210  GHGHGHGHGHGHGHGH
	defb 049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah,049h,04ah	; a220  IJIJIJIJIJIJIJIJ
	defb 047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h,047h,048h	; a230  GHGHGHGHGHGHGHGH

; ----------------------------------------------------------------------
; DATOS vista_fuente: La de una fuente
;   0xa240..0xa340  (256 bytes)
DATA_vista_fuente:
	defb 024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h	; a240  $$$$$$$$$$$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h	; a250  $$$$$$$$$$$$$$$$
	defb 024h,024h,024h,024h,024h,024h,024h,025h,024h,025h,028h,029h,024h,024h,024h,024h	; a260  $$$$$$$%$%()$$$$
	defb 024h,024h,024h,024h,024h,024h,026h,027h,026h,027h,02ah,02bh,024h,024h,024h,024h	; a270  $$$$$$&'&'*+$$$$
	defb 024h,024h,024h,025h,028h,029h,020h,021h,053h,054h,020h,021h,028h,029h,024h,024h	; a280  $$$%() !ST !()$$
	defb 024h,024h,026h,027h,02ah,02bh,022h,023h,060h,061h,022h,023h,02ah,02bh,024h,024h	; a290  $$&'*+"#`a"#*+$$
	defb 024h,025h,020h,021h,020h,021h,020h,021h,066h,067h,020h,021h,020h,021h,028h,029h	; a2a0  $% ! ! !fg ! !()
	defb 026h,027h,022h,023h,022h,023h,022h,023h,068h,069h,022h,023h,022h,023h,02ah,02bh	; a2b0  &'"#"#"#hi"#"#*+
	defb 020h,021h,047h,048h,043h,044h,04bh,04ch,06eh,06fh,030h,031h,034h,040h,020h,021h	; a2c0   !GHCDKLno014@ !
	defb 022h,023h,049h,04ah,045h,046h,04dh,04eh,070h,071h,032h,033h,041h,042h,022h,023h	; a2d0  "#IJEFMNpq23AB"#
	defb 02ch,02dh,020h,021h,04fh,050h,020h,021h,020h,021h,020h,021h,020h,021h,020h,02dh	; a2e0  ,- !OP ! ! ! ! -
	defb 02eh,02fh,02eh,023h,051h,052h,022h,023h,022h,023h,022h,023h,022h,023h,02eh,02fh	; a2f0  ./.#QR"#"#"#"#./
	defb 02ch,02dh,02ch,02dh,062h,063h,020h,021h,020h,021h,020h,021h,02ch,02dh,02ch,02dh	; a300  ,-,-bc ! ! !,-,-
	defb 02eh,02fh,02eh,02fh,064h,065h,02eh,023h,022h,023h,022h,02fh,02eh,02fh,02eh,02fh	; a310  ././de.#"#"/././
	defb 02ch,02dh,02ch,02dh,06ah,06bh,02ch,02dh,02ch,02dh,02ch,02dh,02ch,02dh,02ch,02dh	; a320  ,-,-jk,-,-,-,-,-
	defb 02eh,02fh,02eh,02fh,06ch,06dh,02eh,02fh,02eh,02fh,02eh,02fh,02eh,02fh,02eh,02fh	; a330  ././lm./././././

; ----------------------------------------------------------------------
; DATOS letrero_4_1: Calabozo 4, piso 1. Pone: «Cueva de la muerte».
;   0xa340..0xa34f  (15 bytes)
DATA_letrero_4_1:
	defb 00ch,019h,014h,0fbh,003h,008h,012h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a340  .............).

; ----------------------------------------------------------------------
; DATOS letrero_4_2: Calabozo 4, piso 2. Pone: «Camino secreto».
;   0xa34f..0xa35e  (15 bytes)
DATA_letrero_4_2:
	defb 01bh,020h,012h,019h,000h,020h,011h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a34f  . ... .......).

; ----------------------------------------------------------------------
; DATOS letrero_4_3: Calabozo 4, piso 3. Pone: «Lo que se ve no siempre es
;   verdad».
;   0xa35e..0xa37a  (28 bytes)
DATA_letrero_4_3:
	defb 020h,004h,029h,00ah,014h,000h,006h,015h,027h,00dh,0fbh,00ch,023h,0fdh,00ch,02eh	; a35e   .).....'...#...
	defb 015h,027h,00dh,0fbh,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a36e  .'........).

; ----------------------------------------------------------------------
; DATOS letrero_4_4: Calabozo 4, piso 4. Pone: «No desfallezcáis».
;   0xa37a..0xa38d  (19 bytes)
DATA_letrero_4_4:
	defb 008h,00ch,0fbh,009h,029h,013h,0fbh,015h,002h,00fh,0fbh,0fdh,014h,006h,002h,013h	; a37a  ....)...........
	defb 001h,029h,0ffh	; a38a

; ----------------------------------------------------------------------
; DATOS letrero_4_5: Calabozo 4, piso 5. Pone: «Cuidado con los gremlins».
;   0xa38d..0xa3a6  (25 bytes)
DATA_letrero_4_5:
	defb 04bh,0fbh,06dh,064h,06bh,071h,016h,0fdh,007h,02dh,012h,009h,029h,006h,0fbh,026h	; a38d  K.mdkq...-..)..&
	defb 002h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a39d  .......).

; ----------------------------------------------------------------------
; DATOS letrero_4_6: Calabozo 4, piso 6. Pone: «Cuidado con las trampas».
;   0xa3a6..0xa3bb  (21 bytes)
DATA_letrero_4_6:
	defb 02ch,015h,016h,000h,007h,02dh,012h,009h,029h,006h,0fbh,026h,002h,0fdh,014h,006h	; a3a6  ,....-..)..&....
	defb 002h,013h,001h,029h,0ffh	; a3b6

; ----------------------------------------------------------------------
; DATOS letrero_4_7: Calabozo 4, piso 7. Pone: «Camino de oro y trampas».
;   0xa3bb..0xa3cf  (20 bytes)
DATA_letrero_4_7:
	defb 005h,003h,00ah,0fbh,02eh,014h,000h,02ch,015h,019h,020h,011h,0fdh,014h,006h,002h	; a3bb  .......,.. .....
	defb 013h,001h,029h,0ffh	; a3cb

; ----------------------------------------------------------------------
; DATOS letrero_4_8: Calabozo 4, piso 8. Pone: «Trampas hacia el oro».
;   0xa3cf..0xa3e1  (18 bytes)
DATA_letrero_4_8:
	defb 005h,003h,00ah,0fbh,02eh,01dh,019h,000h,02ch,015h,0fdh,014h,006h,002h,013h,001h	; a3cf  ........,.......
	defb 029h,0ffh	; a3df

; ----------------------------------------------------------------------
; DATOS letrero_3_1: Calabozo 3, piso 1. Pone: «Cueva de oro».
;   0xa3e1..0xa3f5  (20 bytes)
DATA_letrero_3_1:
	defb 005h,003h,00ah,0fbh,02eh,019h,000h,014h,0fbh,003h,008h,012h,0fdh,014h,006h,002h	; a3e1  ................
	defb 013h,001h,029h,0ffh	; a3f1

; ----------------------------------------------------------------------
; DATOS letrero_3_2: Calabozo 3, piso 2. Pone: «¡Volved atrás!».
;   0xa3f5..0xa406  (17 bytes)
DATA_letrero_3_2:
	defb 023h,014h,0fbh,029h,006h,0fbh,026h,002h,07ch,0fdh,014h,006h,002h,013h,001h,029h	; a3f5  #..)..&.|......)
	defb 0ffh	; a405

; ----------------------------------------------------------------------
; DATOS letrero_3_3: Calabozo 3, piso 3. Pone: «Aquí no está».
;   0xa406..0xa415  (15 bytes)
DATA_letrero_3_3:
	defb 00ah,00ah,016h,01ah,000h,015h,002h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a406  .............).

; ----------------------------------------------------------------------
; DATOS letrero_3_4: Calabozo 3, piso 4. Pone: «Cuatro salas».
;   0xa415..0xa423  (14 bytes)
DATA_letrero_3_4:
	defb 03ch,012h,019h,01bh,02bh,01fh,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a415  <...+.......).

; ----------------------------------------------------------------------
; DATOS letrero_3_5: Calabozo 3, piso 5. Pone: «La muerte os espera».
;   0xa423..0xa434  (17 bytes)
DATA_letrero_3_5:
	defb 00ch,006h,0fbh,000h,01fh,02fh,013h,002h,029h,0fdh,014h,006h,002h,013h,001h,029h	; a423  ...../..)......)
	defb 0ffh	; a433

; ----------------------------------------------------------------------
; DATOS letrero_3_6: Calabozo 3, piso 6. Pone: «Mirad bien el mapa».
;   0xa434..0xa446  (18 bytes)
DATA_letrero_3_6:
	defb 011h,00dh,0fbh,02dh,000h,010h,00ch,006h,022h,026h,0fdh,014h,006h,002h,013h,001h	; a434  ...-...."&......
	defb 029h,0ffh	; a444

; ----------------------------------------------------------------------
; DATOS letrero_3_7: Calabozo 3, piso 7. Pone: «Cuidado con los gremlins».
;   0xa446..0xa45f  (25 bytes)
DATA_letrero_3_7:
	defb 04bh,0fbh,06dh,064h,06bh,071h,016h,0fdh,007h,02dh,012h,009h,029h,006h,0fbh,026h	; a446  K.mdkq...-..)..&
	defb 002h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a456  .......).

; ----------------------------------------------------------------------
; DATOS letrero_3_8: Calabozo 3, piso 8. Pone: «Volved atrás».
;   0xa45f..0xa46f  (16 bytes)
DATA_letrero_3_8:
	defb 023h,014h,0fbh,029h,006h,0fbh,026h,002h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a45f  #..)..&.......).

; ----------------------------------------------------------------------
; DATOS letrero_7_1: Calabozo 7, piso 1. Pone: «El tiempo espera».
;   0xa46f..0xa480  (17 bytes)
DATA_letrero_7_1:
	defb 014h,007h,01ah,000h,01fh,02fh,013h,002h,029h,0fdh,014h,006h,002h,013h,001h,029h	; a46f  ...../..)......)
	defb 0ffh	; a47f

; ----------------------------------------------------------------------
; DATOS letrero_7_2: Calabozo 7, piso 2. Pone: «Gremlins y tesoros».
;   0xa480..0xa492  (18 bytes)
DATA_letrero_7_2:
	defb 04bh,0fbh,06dh,064h,06bh,071h,014h,010h,006h,027h,0fdh,014h,006h,002h,013h,001h	; a480  K.mdkq...'......
	defb 029h,0ffh	; a490

; ----------------------------------------------------------------------
; DATOS letrero_7_3: Calabozo 7, piso 3. Pone: «¡Montañas de tesoros!».
;   0xa492..0xa4a1  (15 bytes)
DATA_letrero_7_3:
	defb 010h,006h,027h,019h,024h,01fh,07ch,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a492  ..'.$.|......).

; ----------------------------------------------------------------------
; DATOS letrero_7_4: Calabozo 7, piso 4. Pone: «Escalera hacia el oro».
;   0xa4a1..0xa4b6  (21 bytes)
DATA_letrero_7_4:
	defb 005h,003h,00ah,0fbh,02eh,01dh,019h,000h,006h,002h,010h,0fbh,02eh,0fdh,014h,006h	; a4a1  ................
	defb 002h,013h,001h,029h,0ffh	; a4b1

; ----------------------------------------------------------------------
; DATOS letrero_7_5: Calabozo 7, piso 5. Pone: «El tiempo es oro».
;   0xa4b6..0xa4c6  (16 bytes)
DATA_letrero_7_5:
	defb 014h,007h,01ah,000h,006h,018h,015h,028h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a4b6  .......(......).

; ----------------------------------------------------------------------
; DATOS letrero_7_6: Calabozo 7, piso 6. Pone: «No os dejéis engañar».
;   0xa4c6..0xa4d9  (19 bytes)
DATA_letrero_7_6:
	defb 01fh,024h,006h,00ch,02dh,000h,020h,024h,01ch,0fbh,02ah,0fdh,014h,006h,002h,013h	; a4c6  .$..-. $..*.....
	defb 001h,029h,0ffh	; a4d6

; ----------------------------------------------------------------------
; DATOS letrero_7_7: Calabozo 7, piso 7. Pone: «Cuidado con las trampas».
;   0xa4d9..0xa4ee  (21 bytes)
DATA_letrero_7_7:
	defb 02ch,015h,016h,000h,007h,02dh,012h,009h,029h,006h,0fbh,026h,002h,0fdh,014h,006h	; a4d9  ,....-..)..&....
	defb 002h,013h,001h,029h,0ffh	; a4e9

; ----------------------------------------------------------------------
; DATOS letrero_7_8: Calabozo 7, piso 8. Pone: «El tiempo está a tu lado».
;   0xa4ee..0xa501  (19 bytes)
DATA_letrero_7_8:
	defb 014h,007h,01ah,000h,001h,015h,010h,019h,026h,00ah,016h,0fdh,014h,006h,002h,013h	; a4ee  ........&.......
	defb 001h,029h,0ffh	; a4fe

; ----------------------------------------------------------------------
; DATOS letrero_1_1: Calabozo 1, piso 1. Pone: «Llamas ardientes».
;   0xa501..0xa512  (17 bytes)
DATA_letrero_1_1:
	defb 023h,004h,00bh,006h,029h,000h,01eh,019h,003h,0fdh,014h,006h,002h,013h,001h,029h	; a501  #...)..........)
	defb 0ffh	; a511

; ----------------------------------------------------------------------
; DATOS letrero_1_2: Calabozo 1, piso 2. Pone: «Puertas peligrosas».
;   0xa512..0xa522  (16 bytes)
DATA_letrero_1_2:
	defb 007h,009h,02eh,015h,014h,01bh,0fbh,027h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a512  .......'......).

; ----------------------------------------------------------------------
; DATOS letrero_1_3: Calabozo 1, piso 3. Pone: «Laberinto enredado».
;   0xa522..0xa533  (17 bytes)
DATA_letrero_1_3:
	defb 002h,028h,008h,02eh,010h,0fbh,022h,002h,02bh,0fdh,014h,006h,002h,013h,001h,029h	; a522  .(....".+......)
	defb 0ffh	; a532

; ----------------------------------------------------------------------
; DATOS letrero_1_4: Calabozo 1, piso 4. Pone: «Andad como el viento».
;   0xa533..0xa546  (19 bytes)
DATA_letrero_1_4:
	defb 006h,00eh,0fbh,019h,026h,003h,016h,000h,001h,029h,009h,0fdh,014h,006h,002h,013h	; a533  ....&....)......
	defb 001h,029h,0ffh	; a543

; ----------------------------------------------------------------------
; DATOS letrero_1_5: Calabozo 1, piso 5. Pone: «Pueblo de los gremlins».
;   0xa546..0xa557  (17 bytes)
DATA_letrero_1_5:
	defb 04bh,0fbh,06dh,064h,06bh,071h,019h,01fh,011h,0fdh,014h,006h,002h,013h,001h,029h	; a546  K.mdkq.........)
	defb 0ffh	; a556

; ----------------------------------------------------------------------
; DATOS letrero_1_6: Calabozo 1, piso 6. Pone: «Morada del demonio».
;   0xa557..0xa566  (15 bytes)
DATA_letrero_1_6:
	defb 001h,008h,01fh,019h,00dh,020h,006h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a557  ..... .......).

; ----------------------------------------------------------------------
; DATOS letrero_1_7: Calabozo 1, piso 7. Pone: «¡Es una trampa! Volved atrás».
;   0xa566..0xa57c  (22 bytes)
DATA_letrero_1_7:
	defb 02ch,015h,010h,0fbh,07ch,0fdh,023h,014h,0fbh,029h,006h,0fbh,026h,002h,0fdh,014h	; a566  ,...|.#..)..&...
	defb 006h,002h,013h,001h,029h,0ffh	; a576

; ----------------------------------------------------------------------
; DATOS letrero_1_8: Calabozo 1, piso 8. Pone: «Sala de las llamas».
;   0xa57c..0xa58a  (14 bytes)
DATA_letrero_1_8:
	defb 01eh,019h,005h,019h,01dh,024h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a57c  .....$......).

; ----------------------------------------------------------------------
; DATOS letrero_5_1: Calabozo 5, piso 1. Pone: «Necios, os estaba esperando».
;   0xa58a..0xa5a5  (27 bytes)
DATA_letrero_5_1:
	defb 005h,02bh,006h,023h,019h,010h,011h,026h,0fdh,01fh,011h,02ch,01bh,0fbh,013h,002h	; a58a  .+.#...&...,....
	defb 010h,00fh,0fbh,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a59a  .........).

; ----------------------------------------------------------------------
; DATOS letrero_5_2: Calabozo 5, piso 2. Pone: «Esquina misteriosa».
;   0xa5a5..0xa5b8  (19 bytes)
DATA_letrero_5_2:
	defb 015h,00fh,0fbh,019h,01fh,006h,0fbh,028h,006h,014h,0fbh,0fdh,014h,006h,002h,013h	; a5a5  .......(........
	defb 001h,029h,0ffh	; a5b5

; ----------------------------------------------------------------------
; DATOS letrero_5_3: Calabozo 5, piso 3. Pone: «Tesoros y trampas».
;   0xa5b8..0xa5c8  (16 bytes)
DATA_letrero_5_3:
	defb 00bh,0fbh,002h,01eh,003h,014h,02ch,015h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a5b8  ......,.......).

; ----------------------------------------------------------------------
; DATOS letrero_5_4: Calabozo 5, piso 4. Pone: «Cuidado con la oscuridad».
;   0xa5c8..0xa5dd  (21 bytes)
DATA_letrero_5_4:
	defb 024h,020h,016h,000h,007h,02dh,012h,009h,029h,006h,0fbh,026h,002h,0fdh,014h,006h	; a5c8  $ ...-..)..&....
	defb 002h,013h,001h,029h,0ffh	; a5d8

; ----------------------------------------------------------------------
; DATOS letrero_5_5: Calabozo 5, piso 5. Pone: «¡¡Peligro!!».
;   0xa5dd..0xa5ea  (13 bytes)
DATA_letrero_5_5:
	defb 007h,009h,02eh,07ch,07ch,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a5dd  ...||......).

; ----------------------------------------------------------------------
; DATOS letrero_5_6: Calabozo 5, piso 6. Pone: «Mirad bien el mapa».
;   0xa5ea..0xa5fc  (18 bytes)
DATA_letrero_5_6:
	defb 011h,00dh,0fbh,02dh,000h,010h,00ch,006h,022h,026h,0fdh,014h,006h,002h,013h,001h	; a5ea  ...-...."&......
	defb 029h,0ffh	; a5fa

; ----------------------------------------------------------------------
; DATOS letrero_5_7: Calabozo 5, piso 7. Pone: «Muy cerca».
;   0xa5fc..0xa60a  (14 bytes)
DATA_letrero_5_7:
	defb 00dh,008h,0fbh,00fh,00ah,016h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a5fc  ............).

; ----------------------------------------------------------------------
; DATOS letrero_5_8: Calabozo 5, piso 8. Pone: «El secreto está en la
;   oscuridad».
;   0xa60a..0xa61d  (19 bytes)
DATA_letrero_5_8:
	defb 01bh,020h,012h,01ah,000h,024h,020h,019h,015h,006h,016h,0fdh,014h,006h,002h,013h	; a60a  . ...$ .........
	defb 001h,029h,0ffh	; a61a

; ----------------------------------------------------------------------
; DATOS letrero_2_1: Calabozo 2, piso 1. Pone: «Cueva de la locura».
;   0xa61d..0xa62e  (17 bytes)
DATA_letrero_2_1:
	defb 008h,029h,02fh,010h,014h,0fbh,003h,008h,012h,0fdh,014h,006h,002h,013h,001h,029h	; a61d  .)/............)
	defb 0ffh	; a62d

; ----------------------------------------------------------------------
; DATOS letrero_2_2: Calabozo 2, piso 2. Pone: «Encrucijada del terror».
;   0xa62e..0xa643  (21 bytes)
DATA_letrero_2_2:
	defb 007h,032h,003h,01ch,019h,000h,00ch,0fbh,031h,003h,00ch,0fbh,02bh,0fdh,014h,006h	; a62e  .2......1...+...
	defb 002h,013h,001h,029h,0ffh	; a63e

; ----------------------------------------------------------------------
; DATOS letrero_2_3: Calabozo 2, piso 3. Pone: «No os dejéis engañar».
;   0xa643..0xa656  (19 bytes)
DATA_letrero_2_3:
	defb 01fh,024h,006h,00ch,02dh,000h,020h,024h,01ch,0fbh,02ah,0fdh,014h,006h,002h,013h	; a643  .$..-. $..*.....
	defb 001h,029h,0ffh	; a653

; ----------------------------------------------------------------------
; DATOS letrero_2_4: Calabozo 2, piso 4. Pone: «Camino cortado».
;   0xa656..0xa665  (15 bytes)
DATA_letrero_2_4:
	defb 014h,007h,0fbh,02ah,010h,020h,011h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a656  ...*. .......).

; ----------------------------------------------------------------------
; DATOS letrero_2_5: Calabozo 2, piso 5. Pone: «Cueva de la locura».
;   0xa665..0xa676  (17 bytes)
DATA_letrero_2_5:
	defb 008h,029h,02fh,010h,014h,0fbh,003h,008h,012h,0fdh,014h,006h,002h,013h,001h,029h	; a665  .)/............)
	defb 0ffh	; a675

; ----------------------------------------------------------------------
; DATOS letrero_2_6: Calabozo 2, piso 6. Pone: «Gremlins, trampas y tesoros».
;   0xa676..0xa68c  (22 bytes)
DATA_letrero_2_6:
	defb 04bh,0fbh,06dh,064h,06bh,071h,014h,0fdh,02ch,015h,014h,010h,006h,027h,0fdh,014h	; a676  K.mdkq..,....'..
	defb 006h,002h,013h,001h,029h,0ffh	; a686

; ----------------------------------------------------------------------
; DATOS letrero_2_7: Calabozo 2, piso 7. Pone: «Sala de las tinieblas».
;   0xa68c..0xa69b  (15 bytes)
DATA_letrero_2_7:
	defb 008h,027h,024h,020h,019h,01dh,024h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a68c  .'$ ..$......).

; ----------------------------------------------------------------------
; DATOS letrero_2_8: Calabozo 2, piso 8. Pone: «Sala reseca».
;   0xa69b..0xa6aa  (15 bytes)
DATA_letrero_2_8:
	defb 006h,02ch,002h,010h,01bh,02bh,01fh,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a69b  .,...+.......).

; ----------------------------------------------------------------------
; DATOS letrero_6_1: Calabozo 6, piso 1. Pone: «Haced lo que se os ha
;   enseñado».
;   0xa6aa..0xa6b9  (15 bytes)
DATA_letrero_6_1:
	defb 005h,00ch,004h,019h,01fh,01fh,016h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a6aa  .............).

; ----------------------------------------------------------------------
; DATOS letrero_6_2: Calabozo 6, piso 2. Pone: «Rezad en el castillo».
;   0xa6b9..0xa6c8  (15 bytes)
DATA_letrero_6_2:
	defb 00ch,02bh,013h,0fbh,002h,019h,02ah,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a6b9  .+....*......).

; ----------------------------------------------------------------------
; DATOS letrero_6_3: Calabozo 6, piso 3. Pone: «Rezad en el templo».
;   0xa6c8..0xa6db  (19 bytes)
DATA_letrero_6_3:
	defb 00ch,02eh,013h,0fbh,02eh,013h,0fbh,000h,002h,019h,02ah,0fdh,014h,006h,002h,013h	; a6c8  ..........*.....
	defb 001h,029h,0ffh	; a6d8

; ----------------------------------------------------------------------
; DATOS letrero_6_4: Calabozo 6, piso 4. (vacío)
;   0xa6db..0xa6dc  (1 bytes)
DATA_letrero_6_4:
	defb 0ffh	; a6db

; ----------------------------------------------------------------------
; DATOS letrero_6_5: Calabozo 6, piso 5. Pone: «¡No bebáis!».
;   0xa6dc..0xa6eb  (15 bytes)
DATA_letrero_6_5:
	defb 019h,021h,013h,0fbh,015h,002h,07ch,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a6dc  .!....|......).

; ----------------------------------------------------------------------
; DATOS letrero_6_6: Calabozo 6, piso 6. Pone: «¡No bebáis!».
;   0xa6eb..0xa6fa  (15 bytes)
DATA_letrero_6_6:
	defb 019h,021h,013h,0fbh,015h,002h,07ch,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a6eb  .!....|......).

; ----------------------------------------------------------------------
; DATOS letrero_6_7: Calabozo 6, piso 7. Pone: «Cuidado con los gremlins».
;   0xa6fa..0xa713  (25 bytes)
DATA_letrero_6_7:
	defb 04bh,0fbh,06dh,064h,06bh,071h,016h,0fdh,007h,02dh,012h,009h,029h,006h,0fbh,026h	; a6fa  K.mdkq...-..)..&
	defb 002h,0fdh,014h,006h,002h,013h,001h,029h,0ffh	; a70a  .......).

; ----------------------------------------------------------------------
; DATOS letrero_6_8: Calabozo 6, piso 8. Pone: «Oscuridad y oro».
;   0xa713..0xa724  (17 bytes)
DATA_letrero_6_8:
	defb 024h,020h,014h,000h,005h,003h,00ah,0fbh,02eh,0fdh,014h,006h,002h,013h,001h,029h	; a713  $ .............)
	defb 0ffh	; a723

; ----------------------------------------------------------------------
; DATOS vista_tiempo: La vista del Rey del Tiempo
;   0xa724..0xa824  (256 bytes)
DATA_vista_tiempo:
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a724  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a734  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a744  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a754  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a764  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a774  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a784  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,020h,021h,024h,025h,028h,029h,029h,029h,029h,029h,029h	; a794  ))))) !$%())))))
	defb 029h,029h,029h,029h,029h,022h,023h,026h,027h,02ah,02bh,029h,029h,029h,029h,029h	; a7a4  )))))"#&'*+)))))
	defb 029h,029h,029h,029h,029h,02ch,02dh,030h,031h,034h,040h,029h,029h,029h,029h,029h	; a7b4  ))))),-014@)))))
	defb 029h,029h,029h,029h,029h,02eh,02fh,032h,033h,041h,042h,029h,029h,029h,029h,029h	; a7c4  )))))./23AB)))))
	defb 029h,029h,029h,029h,029h,043h,044h,047h,048h,04bh,04ch,029h,029h,029h,029h,029h	; a7d4  )))))CDGHKL)))))
	defb 029h,029h,029h,029h,029h,045h,046h,049h,04ah,04dh,04eh,029h,029h,029h,029h,029h	; a7e4  )))))EFIJMN)))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a7f4  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a804  ))))))))))))))))
	defb 029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h	; a814  ))))))))))))))))

; ----------------------------------------------------------------------
; DATOS retrato_bruja: Retrato: bruja, 48 x 48, en rachas
;   0xa824..0xab41  (797 bytes)
DATA_retrato_bruja:
	defb 086h,011h,081h,055h,001h,051h,082h,011h,003h,012h,022h,022h,087h,011h,083h,055h	; a824  ...U.Q....""...U
	defb 001h,051h,081h,011h,081h,022h,085h,011h,001h,015h,084h,055h,080h,011h,001h,012h	; a834  .Q...".....U....
	defb 081h,022h,001h,021h,084h,011h,082h,055h,00ch,0a5h,055h,055h,051h,011h,011h,022h	; a844  .".!...U..UUQ.."
	defb 022h,011h,011h,022h,022h,083h,011h,001h,015h,081h,055h,002h,05ah,0aah,080h,055h	; a854  ".."".....U.Z..U
	defb 008h,011h,011h,022h,021h,011h,011h,012h,022h,083h,011h,001h,015h,086h,055h,008h	; a864  ..."!...".....U.
	defb 011h,011h,022h,021h,011h,011h,012h,022h,083h,011h,081h,055h,080h,0aah,00bh,0a5h	; a874  .."!..."...U....
	defb 055h,055h,051h,011h,022h,021h,011h,011h,012h,022h,083h,011h,080h,055h,001h,05ah	; a884  UUQ."!..."...U.Z
	defb 081h,0aah,00ah,055h,055h,051h,011h,022h,021h,011h,011h,012h,022h,083h,011h,087h	; a894  ...UUQ."!..."...
	defb 055h,008h,051h,011h,012h,021h,011h,011h,022h,021h,083h,011h,00bh,055h,055h,0aah	; a8a4  U.Q..!.."!...UU.
	defb 0a6h,06ah,0aah,066h,0aah,0a5h,055h,051h,081h,011h,003h,012h,022h,021h,083h,011h	; a8b4  .j.f..UQ...."!..
	defb 00bh,055h,055h,0aah,0a6h,06ah,0aah,066h,0aah,0a5h,055h,051h,081h,011h,002h,012h	; a8c4  .UU..j.f..UQ....
	defb 022h,084h,011h,00bh,055h,055h,0aah,0a6h,06ah,0aah,066h,0aah,0a5h,055h,051h,081h	; a8d4  "...UU..j.f..UQ.
	defb 011h,002h,022h,021h,084h,011h,002h,055h,055h,083h,0aah,003h,0a5h,055h,051h,081h	; a8e4  .."!...UU....UQ.
	defb 011h,002h,022h,021h,084h,011h,003h,055h,055h,05ah,082h,0aah,003h,055h,055h,051h	; a8f4  .."!...UUZ...UUQ
	defb 081h,011h,002h,022h,021h,084h,011h,080h,055h,081h,0aah,004h,0a5h,055h,055h,051h	; a904  ..."!...U....UUQ
	defb 081h,011h,002h,022h,021h,084h,011h,080h,055h,081h,0aah,004h,0a5h,055h,055h,051h	; a914  ..."!...U....UUQ
	defb 081h,011h,002h,022h,021h,084h,011h,080h,055h,001h,05ah,080h,0aah,080h,055h,001h	; a924  ..."!...U.Z...U.
	defb 051h,081h,011h,002h,022h,021h,084h,011h,081h,055h,003h,0aah,0aah,0a5h,080h,055h	; a934  Q..."!...U.....U
	defb 001h,051h,081h,011h,002h,022h,021h,084h,011h,080h,055h,008h,0f2h,05ah,0aah,052h	; a944  .Q..."!...U..Z.R
	defb 0f5h,055h,055h,051h,081h,011h,002h,022h,021h,084h,011h,00bh,055h,055h,0ffh,0f2h	; a954  .UUQ..."!...UU..
	defb 0a5h,055h,0a2h,0ffh,0f5h,055h,051h,081h,011h,002h,022h,021h,084h,011h,007h,05fh	; a964  .U...UQ..."!..._
	defb 0ffh,0ffh,0f2h,0aah,0aah,0a2h,080h,0ffh,001h,051h,081h,011h,002h,022h,021h,084h	; a974  .........Q..."!.
	defb 011h,081h,0ffh,003h,02ah,0aah,02fh,080h,0ffh,001h,0f1h,081h,011h,002h,022h,021h	; a984  ....*./......."!
	defb 083h,011h,001h,01fh,081h,0ffh,002h,0f2h,022h,082h,0ffh,001h,0f1h,080h,011h,002h	; a994  ........".......
	defb 022h,021h,083h,011h,001h,01fh,081h,0ffh,002h,0f1h,0f1h,083h,0ffh,080h,011h,002h	; a9a4  "!..............
	defb 022h,021h,083h,011h,082h,0ffh,002h,0f1h,0f1h,083h,0ffh,005h,0f1h,011h,011h,022h	; a9b4  "!............."
	defb 021h,082h,011h,001h,01fh,083h,0ffh,001h,01fh,083h,0ffh,005h,0f1h,011h,011h,022h	; a9c4  !.............."
	defb 021h,082h,011h,001h,01fh,082h,0ffh,003h,011h,011h,01fh,083h,0ffh,004h,011h,011h	; a9d4  !...............
	defb 022h,021h,082h,011h,001h,01fh,083h,0ffh,001h,01fh,084h,0ffh,080h,011h,001h,021h	; a9e4  "!.............!
	defb 082h,011h,084h,0ffh,001h,01fh,084h,0ffh,003h,0f1h,011h,0aah,083h,011h,080h,0ffh	; a9f4  ................
	defb 001h,0f1h,083h,0ffh,001h,0f1h,081h,0ffh,004h,0f1h,01ah,0aah,0aah,082h,011h,080h	; aa04  ................
	defb 0ffh,001h,0f1h,083h,0ffh,001h,0f1h,081h,0ffh,004h,01ah,0aah,0a2h,0aah,081h,011h	; aa14  ................
	defb 001h,01fh,080h,0ffh,001h,0f1h,083h,022h,009h,051h,01fh,0ffh,0ffh,0f1h,0aah,0aah	; aa24  .......".Q......
	defb 0a2h,0aah,081h,011h,001h,01fh,080h,0ffh,001h,0f1h,083h,055h,009h,051h,01fh,0ffh	; aa34  ...........U.Q..
	defb 0ffh,0f1h,0aah,0aah,0a2h,0a1h,081h,011h,001h,01fh,080h,0ffh,001h,011h,083h,0ffh	; aa44  ................
	defb 009h,0f1h,011h,0ffh,0ffh,0f1h,066h,011h,022h,021h,081h,011h,081h,0ffh,001h,01fh	; aa54  ......f."!......
	defb 084h,0ffh,008h,011h,01fh,0ffh,0f1h,066h,0f1h,022h,021h,081h,011h,080h,0ffh,002h	; aa64  .......f."!.....
	defb 0f1h,01fh,084h,0ffh,008h,011h,011h,0ffh,0f1h,06fh,011h,022h,021h,083h,011h,003h	; aa74  .........o."!...
	defb 0ffh,0f1h,01fh,084h,0ffh,008h,011h,011h,0ffh,0ffh,01fh,011h,022h,021h,081h,011h	; aa84  ............"!..
	defb 005h,0aah,0aah,01fh,0f1h,01fh,084h,0ffh,008h,0f1h,011h,01fh,0ffh,0f1h,011h,022h	; aa94  ..............."
	defb 021h,081h,011h,005h,0aah,0aah,0a1h,011h,01fh,080h,011h,081h,0ffh,007h,0f1h,011h	; aaa4  !...............
	defb 011h,0ffh,011h,011h,022h,082h,011h,005h,0aah,0aah,0a1h,011h,011h,080h,055h,080h	; aab4  ....".........U.
	defb 011h,008h,01fh,0f1h,011h,011h,01fh,011h,011h,022h,082h,011h,002h,01ah,0aah,080h	; aac4  ........."......
	defb 011h,080h,055h,005h,015h,055h,055h,051h,01fh,082h,011h,001h,022h,082h,011h,001h	; aad4  ..U..UUQ...."...
	defb 01ah,081h,011h,080h,055h,004h,015h,055h,055h,051h,083h,011h,001h,022h,087h,011h	; aae4  ....U..UUQ..."..
	defb 080h,055h,004h,015h,055h,055h,051h,083h,011h,001h,022h,087h,011h,080h,055h,001h	; aaf4  .U..UUQ..."...U.
	defb 015h,080h,055h,083h,011h,001h,022h,087h,011h,080h,055h,001h,011h,080h,055h,083h	; ab04  ..U..."...U...U.
	defb 011h,001h,022h,087h,011h,080h,055h,001h,011h,080h,055h,083h,011h,001h,022h,087h	; ab14  .."...U...U...".
	defb 011h,080h,055h,005h,011h,015h,055h,055h,051h,082h,011h,001h,022h,087h,011h,080h	; ab24  ..U...UUQ..."...
	defb 055h,005h,011h,015h,055h,055h,051h,082h,011h,003h,022h,011h,011h	; ab34  U...UUQ..."..

; ----------------------------------------------------------------------
; DATOS plano_sosaria: El plano de Sosaria que se ve con la gema: 128 x 128 a
;   16 colores, en rachas
;   0xab41..0xb92e  (3565 bytes)
DATA_plano_sosaria:
	defb 002h,062h,062h,0b7h,011h,081h,062h,002h,026h,026h,0b7h,011h,081h,026h,081h,062h	; ab41  .bb...b.&&...&.b
	defb 081h,011h,082h,062h,0adh,011h,080h,062h,081h,026h,081h,011h,082h,026h,0adh,011h	; ab51  ...b...b.&...&..
	defb 080h,026h,083h,062h,080h,011h,082h,062h,08ah,011h,080h,062h,001h,0ffh,09dh,011h	; ab61  .&.b...b...b....
	defb 001h,062h,083h,026h,080h,011h,082h,026h,08ah,011h,080h,026h,001h,0ffh,09dh,011h	; ab71  .b.&...&...&....
	defb 002h,026h,011h,083h,062h,081h,011h,081h,062h,08eh,011h,002h,062h,062h,09ch,011h	; ab81  .&..b...b...bb..
	defb 083h,026h,081h,011h,081h,026h,08eh,011h,002h,026h,026h,09bh,011h,08bh,062h,088h	; ab91  .&...&...&&...b.
	defb 011h,080h,062h,002h,011h,062h,087h,011h,005h,062h,062h,066h,022h,022h,090h,011h	; aba1  ..b..b...bbf""..
	defb 08bh,026h,088h,011h,080h,026h,002h,011h,026h,087h,011h,005h,026h,026h,011h,022h	; abb1  .&...&..&...&&."
	defb 022h,090h,011h,085h,062h,005h,066h,066h,062h,022h,022h,080h,066h,090h,011h,004h	; abc1  "...b.ffb"".f...
	defb 066h,062h,062h,011h,080h,062h,002h,066h,011h,080h,022h,085h,011h,081h,022h,082h	; abd1  fbb..b.f.."...".
	defb 011h,085h,026h,005h,066h,066h,026h,022h,022h,080h,066h,090h,011h,004h,066h,026h	; abe1  ..&.ff&"".f...f&
	defb 026h,011h,080h,026h,002h,011h,066h,080h,022h,085h,011h,081h,022h,082h,011h,006h	; abf1  &..&..f."..."...
	defb 062h,062h,011h,011h,062h,062h,081h,066h,002h,022h,022h,084h,066h,001h,062h,087h	; ac01  bb..bb.f."".f.b.
	defb 011h,084h,066h,003h,062h,011h,011h,080h,062h,005h,011h,066h,011h,022h,022h,083h	; ac11  ..f.b...b..f."".
	defb 011h,006h,022h,022h,0ffh,011h,022h,022h,081h,011h,006h,026h,026h,011h,011h,026h	; ac21  ..""..""...&&..&
	defb 026h,081h,066h,002h,022h,022h,084h,066h,001h,026h,087h,011h,084h,066h,003h,026h	; ac31  &.f."".f.&...f.&
	defb 011h,011h,080h,026h,005h,066h,011h,066h,022h,022h,083h,011h,006h,022h,022h,0ffh	; ac41  ...&.f.f""..."".
	defb 011h,022h,022h,081h,011h,002h,062h,062h,080h,011h,082h,066h,001h,022h,085h,066h	; ac51  .""...bb...f.".f
	defb 003h,062h,062h,011h,083h,062h,087h,066h,00ah,062h,062h,066h,062h,062h,011h,022h	; ac61  .bb..b.f.bbfbb."
	defb 011h,0ffh,022h,083h,011h,006h,022h,011h,066h,011h,011h,022h,081h,011h,002h,026h	; ac71  .."...".f.."...&
	defb 026h,080h,011h,082h,066h,001h,022h,085h,066h,003h,026h,026h,011h,083h,026h,087h	; ac81  &...f.".f.&&..&.
	defb 066h,00ah,026h,026h,066h,026h,026h,066h,022h,066h,0ffh,022h,083h,011h,006h,022h	; ac91  f.&&f&&f"f."..."
	defb 011h,066h,011h,011h,022h,082h,011h,004h,062h,062h,011h,011h,081h,066h,002h,022h	; aca1  .f.."...bb...f."
	defb 022h,085h,066h,001h,062h,080h,011h,081h,062h,08ch,066h,002h,062h,062h,081h,022h	; acb1  ".f.b...b.f.bb."
	defb 083h,011h,006h,022h,011h,066h,066h,011h,022h,082h,011h,004h,026h,026h,011h,011h	; acc1  ...".ff."...&&..
	defb 081h,066h,002h,022h,022h,085h,066h,001h,026h,080h,011h,081h,026h,08ch,066h,002h	; acd1  .f."".f.&...&.f.
	defb 026h,026h,081h,022h,083h,011h,006h,022h,011h,066h,066h,011h,022h,083h,011h,003h	; ace1  &&."...".ff."...
	defb 062h,011h,011h,082h,022h,083h,066h,005h,011h,066h,062h,011h,011h,082h,062h,08eh	; acf1  b...".f..fb...b.
	defb 066h,080h,062h,001h,022h,084h,011h,006h,022h,011h,011h,066h,011h,022h,083h,011h	; ad01  f.b."..."..f."..
	defb 003h,026h,011h,011h,082h,022h,083h,066h,005h,011h,066h,026h,011h,011h,082h,026h	; ad11  .&...".f..f&...&
	defb 08eh,066h,080h,026h,001h,022h,084h,011h,006h,022h,011h,011h,066h,011h,022h,086h	; ad21  .f.&."..."..f.".
	defb 011h,002h,062h,062h,085h,066h,082h,011h,082h,062h,091h,066h,002h,062h,062h,084h	; ad31  ..bb.f...b.f.bb.
	defb 011h,006h,022h,022h,062h,062h,022h,022h,086h,011h,002h,026h,026h,085h,066h,082h	; ad41  ..""bb""...&&.f.
	defb 011h,082h,026h,091h,066h,002h,026h,026h,084h,011h,006h,022h,022h,026h,026h,022h	; ad51  ..&.f.&&...""&&"
	defb 022h,086h,011h,001h,062h,087h,066h,005h,062h,011h,062h,011h,011h,080h,062h,093h	; ad61  "...b.f.b.b...b.
	defb 066h,001h,062h,085h,011h,004h,022h,066h,011h,022h,087h,011h,001h,026h,087h,066h	; ad71  f.b..."f."...&.f
	defb 005h,026h,011h,026h,011h,011h,080h,026h,093h,066h,001h,026h,085h,011h,004h,022h	; ad81  .&.&...&.f.&..."
	defb 011h,066h,022h,087h,011h,083h,066h,005h,011h,011h,062h,066h,066h,081h,062h,003h	; ad91  .f"...f...bff.b.
	defb 011h,062h,062h,086h,066h,082h,062h,086h,066h,086h,011h,004h,022h,066h,011h,022h	; ada1  .bb.f.b.f..."f."
	defb 087h,011h,083h,066h,005h,011h,011h,026h,066h,066h,081h,026h,003h,011h,026h,026h	; adb1  ...f...&ff.&..&&
	defb 086h,066h,082h,026h,086h,066h,086h,011h,004h,022h,011h,066h,022h,087h,011h,002h	; adc1  .f.&.f...".f"...
	defb 066h,0ffh,080h,066h,004h,062h,011h,062h,062h,082h,066h,081h,062h,085h,066h,002h	; add1  f..f.b.bb.f.b.f.
	defb 062h,062h,080h,022h,002h,062h,062h,085h,066h,086h,011h,004h,022h,066h,011h,022h	; ade1  bb.".bb.f..."f."
	defb 087h,011h,002h,066h,0ffh,080h,066h,004h,026h,011h,026h,026h,082h,066h,081h,026h	; adf1  ...f..f.&.&&.f.&
	defb 085h,066h,002h,026h,026h,080h,022h,002h,026h,026h,085h,066h,086h,011h,004h,022h	; ae01  .f.&&.".&&.f..."
	defb 011h,066h,022h,088h,011h,080h,066h,003h,062h,062h,011h,080h,062h,08ch,066h,009h	; ae11  .f"...f.bb..b.f.
	defb 062h,062h,022h,022h,066h,022h,022h,062h,062h,084h,066h,086h,011h,005h,022h,066h	; ae21  bb""f""bb.f..."f
	defb 011h,022h,022h,087h,011h,080h,066h,003h,026h,026h,011h,080h,026h,08ch,066h,009h	; ae31  .""...f.&&..&.f.
	defb 026h,026h,022h,022h,011h,022h,022h,026h,026h,084h,066h,086h,011h,005h,022h,011h	; ae41  &&"".""&&.f...".
	defb 066h,022h,022h,08fh,011h,08ch,066h,00ah,062h,062h,022h,022h,011h,066h,011h,022h	; ae51  f""...f.bb"".f."
	defb 022h,062h,083h,066h,086h,011h,006h,022h,022h,066h,011h,066h,022h,08fh,011h,08ch	; ae61  "b.f...""f.f"...
	defb 066h,00ah,026h,026h,022h,022h,066h,011h,066h,022h,022h,026h,083h,066h,086h,011h	; ae71  f.&&""f.f""&.f..
	defb 006h,022h,022h,011h,066h,011h,022h,08ah,011h,081h,062h,081h,011h,089h,066h,00ah	; ae81  ."".f."...b...f.
	defb 062h,062h,011h,066h,011h,0ffh,011h,066h,022h,062h,083h,066h,086h,011h,006h,022h	; ae91  bb.f...f"b.f..."
	defb 011h,066h,011h,066h,022h,08ah,011h,081h,026h,081h,011h,089h,066h,00ah,026h,026h	; aea1  .f.f"...&...f.&&
	defb 066h,011h,066h,0ffh,066h,011h,022h,026h,083h,066h,086h,011h,006h,022h,066h,011h	; aeb1  f.f.f."&.f..."f.
	defb 066h,011h,022h,087h,011h,002h,062h,062h,081h,011h,002h,062h,062h,08ch,066h,00ah	; aec1  f."...bb...bb.f.
	defb 062h,062h,022h,022h,011h,066h,011h,022h,022h,062h,083h,066h,082h,011h,00ah,062h	; aed1  bb"".f.""b.f...b
	defb 062h,011h,062h,062h,011h,066h,011h,066h,022h,087h,011h,002h,026h,026h,081h,011h	; aee1  b.bb.f.f"...&&..
	defb 002h,026h,026h,08ch,066h,00ah,026h,026h,022h,022h,066h,011h,066h,022h,022h,026h	; aef1  .&&.f.&&""f.f""&
	defb 083h,066h,082h,011h,00ah,026h,026h,011h,026h,026h,066h,011h,066h,011h,022h,086h	; af01  .f...&&.&&f.f.".
	defb 011h,082h,062h,003h,011h,062h,062h,08eh,066h,009h,062h,062h,022h,022h,066h,022h	; af11  ..b..bb.f.bb""f"
	defb 022h,062h,062h,083h,066h,001h,0ffh,084h,011h,007h,066h,062h,062h,066h,011h,022h	; af21  "bb.f.....fbbf."
	defb 022h,086h,011h,082h,026h,003h,011h,026h,026h,08eh,066h,009h,026h,026h,022h,022h	; af31  "...&..&&.f.&&""
	defb 011h,022h,022h,026h,026h,083h,066h,001h,0ffh,084h,011h,007h,066h,026h,026h,011h	; af41  .""&&.f.....f&&.
	defb 066h,022h,022h,086h,011h,007h,062h,062h,066h,066h,062h,011h,062h,090h,066h,002h	; af51  f""...bbffb.b.f.
	defb 062h,062h,080h,022h,002h,062h,062h,085h,066h,001h,0ffh,081h,011h,081h,066h,004h	; af61  bb.".bb.f.....f.
	defb 062h,062h,011h,022h,087h,011h,007h,026h,026h,066h,066h,026h,011h,026h,090h,066h	; af71  bb."...&&ff&.&.f
	defb 002h,026h,026h,080h,022h,002h,026h,026h,085h,066h,001h,0ffh,081h,011h,081h,066h	; af81  .&&.".&&.f.....f
	defb 004h,026h,026h,066h,022h,087h,011h,001h,062h,080h,066h,080h,062h,091h,066h,082h	; af91  .&&f"...b.f.b.f.
	defb 062h,090h,066h,003h,062h,062h,022h,087h,011h,001h,026h,080h,066h,080h,026h,091h	; afa1  b.f.bb"...&.f.&.
	defb 066h,082h,026h,090h,066h,003h,026h,026h,022h,087h,011h,002h,062h,062h,0afh,066h	; afb1  f.&.f.&&"...bb.f
	defb 002h,062h,062h,087h,011h,002h,026h,026h,0afh,066h,002h,026h,026h,088h,011h,002h	; afc1  .bb...&&.f.&&...
	defb 062h,062h,0a5h,066h,002h,062h,062h,085h,066h,001h,062h,088h,011h,002h,026h,026h	; afd1  bb.f.bb.f.b...&&
	defb 0a5h,066h,002h,026h,026h,085h,066h,001h,026h,088h,011h,002h,022h,062h,085h,066h	; afe1  .f.&&.f.&..."b.f
	defb 085h,062h,096h,066h,002h,062h,062h,084h,066h,089h,011h,002h,022h,026h,085h,066h	; aff1  .b.f.bb.f..."&.f
	defb 085h,026h,096h,066h,002h,026h,026h,084h,066h,089h,011h,004h,022h,022h,062h,062h	; b001  .&.f.&&.f...""bb
	defb 080h,066h,08ch,062h,09bh,066h,089h,011h,004h,022h,022h,026h,026h,080h,066h,08ch	; b011  .f.b.f...""&&.f.
	defb 026h,09bh,066h,08ah,011h,005h,022h,022h,062h,062h,066h,081h,062h,082h,022h,086h	; b021  &.f...""bbf.b.".
	defb 062h,094h,066h,001h,011h,081h,066h,08ah,011h,005h,022h,022h,026h,026h,066h,081h	; b031  b.f...f...""&&f.
	defb 026h,082h,022h,086h,026h,094h,066h,001h,011h,081h,066h,08ah,011h,003h,066h,022h	; b041  &.".&.f...f...f"
	defb 022h,081h,062h,081h,022h,002h,066h,011h,080h,022h,087h,062h,091h,066h,005h,011h	; b051  ".b.".f..".b.f..
	defb 011h,066h,062h,062h,08ah,011h,003h,066h,022h,022h,081h,026h,081h,022h,002h,011h	; b061  .fbb...f"".&."..
	defb 066h,080h,022h,087h,026h,091h,066h,005h,011h,011h,066h,026h,026h,08ah,011h,004h	; b071  f.".&.f...f&&...
	defb 066h,066h,022h,022h,080h,062h,008h,022h,066h,022h,011h,066h,011h,066h,066h,080h	; b081  ff"".b."f".f.ff.
	defb 022h,086h,062h,08eh,066h,006h,011h,066h,066h,011h,066h,062h,08bh,011h,004h,066h	; b091  ".b.f..ff.fb...f
	defb 066h,022h,022h,080h,026h,005h,022h,066h,022h,066h,011h,080h,066h,080h,022h,086h	; b0a1  f"".&."f"f..f.".
	defb 026h,08eh,066h,006h,011h,066h,066h,011h,066h,026h,08bh,011h,004h,066h,066h,0ffh	; b0b1  &.f..ff.f&...ff.
	defb 022h,080h,062h,004h,022h,066h,022h,011h,082h,066h,001h,062h,080h,022h,085h,062h	; b0c1  ".b."f"..f.b.".b
	defb 082h,066h,002h,062h,062h,083h,066h,003h,062h,062h,066h,091h,011h,004h,066h,066h	; b0d1  .f.bb.f.bbf...ff
	defb 0ffh,022h,080h,026h,005h,022h,066h,022h,066h,011h,081h,066h,001h,026h,080h,022h	; b0e1  .".&."f"f..f.&."
	defb 085h,026h,082h,066h,002h,026h,026h,083h,066h,003h,026h,026h,066h,090h,011h,080h	; b0f1  .&.f.&&.f.&&f...
	defb 066h,009h,022h,022h,066h,066h,062h,022h,01fh,022h,011h,083h,066h,002h,062h,062h	; b101  f.""ffb"."..f.bb
	defb 080h,022h,084h,062h,080h,066h,080h,062h,083h,066h,009h,062h,062h,066h,066h,011h	; b111  .".b.f.b.f.bbff.
	defb 066h,066h,011h,011h,080h,022h,087h,011h,080h,066h,008h,022h,022h,066h,066h,026h	; b121  ff..."...f.""ff&
	defb 022h,0f1h,022h,084h,066h,001h,026h,081h,022h,084h,026h,080h,066h,080h,026h,083h	; b131  ".".f.&.".&.f.&.
	defb 066h,009h,026h,026h,066h,066h,011h,066h,066h,011h,011h,080h,022h,087h,011h,004h	; b141  f.&&ff.ff..."...
	defb 066h,062h,022h,022h,080h,066h,001h,062h,080h,022h,084h,066h,004h,062h,062h,066h	; b151  fb"".f.b.".f.bbf
	defb 011h,082h,022h,081h,062h,001h,066h,080h,062h,083h,066h,002h,062h,062h,080h,066h	; b161  ..".b.f.b.f.bb.f
	defb 009h,011h,066h,011h,011h,022h,022h,0ffh,022h,022h,086h,011h,004h,066h,026h,022h	; b171  ..f.."".""...f&"
	defb 022h,080h,066h,001h,026h,080h,022h,084h,066h,004h,026h,026h,011h,066h,082h,022h	; b181  ".f.&.".f.&&.f."
	defb 081h,026h,001h,066h,080h,026h,083h,066h,002h,026h,026h,080h,066h,009h,011h,066h	; b191  .&.f.&.f.&&.f..f
	defb 011h,011h,022h,022h,0ffh,022h,022h,086h,011h,003h,062h,062h,022h,082h,066h,005h	; b1a1  .."".""...bb".f.
	defb 062h,022h,022h,066h,0ffh,080h,011h,00bh,066h,066h,062h,062h,066h,011h,066h,011h	; b1b1  b""f....ffbbf.f.
	defb 066h,066h,022h,084h,062h,083h,066h,002h,062h,062h,083h,066h,007h,011h,066h,0ffh	; b1c1  ff".b.f.bb.f..f.
	defb 022h,066h,022h,022h,086h,011h,003h,026h,026h,022h,082h,066h,005h,026h,022h,022h	; b1d1  "f""...&&".f.&""
	defb 066h,0ffh,080h,011h,00bh,066h,066h,026h,026h,011h,066h,011h,066h,011h,066h,022h	; b1e1  f....ff&&.f.f.f"
	defb 084h,026h,083h,066h,002h,026h,026h,083h,066h,007h,011h,066h,0ffh,022h,066h,022h	; b1f1  .&.f.&&.f..f."f"
	defb 022h,085h,011h,004h,062h,062h,022h,022h,082h,066h,003h,062h,062h,022h,083h,011h	; b201  "...bb"".f.bb"..
	defb 080h,062h,004h,066h,011h,066h,011h,080h,022h,082h,062h,084h,066h,00ch,062h,062h	; b211  .b.f.f..".b.f.bb
	defb 022h,022h,01fh,022h,022h,062h,011h,011h,066h,066h,080h,022h,086h,011h,004h,026h	; b221  "".""b..ff."...&
	defb 026h,022h,022h,082h,066h,003h,026h,026h,022h,083h,011h,080h,026h,004h,011h,066h	; b231  &"".f.&&"...&..f
	defb 011h,066h,080h,022h,082h,026h,084h,066h,00ch,026h,026h,022h,022h,0f1h,022h,022h	; b241  .f.".&.f.&&"".""
	defb 026h,011h,011h,066h,066h,080h,022h,086h,011h,002h,062h,062h,085h,066h,003h,062h	; b251  &..ff."...bb.f.b
	defb 022h,022h,083h,011h,003h,062h,062h,066h,081h,022h,082h,062h,085h,066h,004h,062h	; b261  ""...bbf.".b.f.b
	defb 062h,022h,022h,080h,01fh,004h,022h,022h,011h,011h,081h,066h,087h,011h,002h,026h	; b271  b""...""...f...&
	defb 026h,085h,066h,003h,026h,022h,022h,083h,011h,003h,026h,026h,011h,081h,022h,082h	; b281  &.f.&""...&&..".
	defb 026h,085h,066h,004h,026h,026h,022h,022h,080h,0f1h,004h,022h,022h,011h,011h,081h	; b291  &.f.&&""...""...
	defb 066h,087h,011h,001h,062h,087h,066h,001h,062h,080h,022h,081h,011h,001h,062h,080h	; b2a1  f...b.f.b."...b.
	defb 022h,084h,062h,086h,066h,00bh,062h,062h,022h,022h,01fh,0ffh,01fh,022h,022h,011h	; b2b1  ".b.f.bb""..."".
	defb 011h,080h,062h,088h,011h,001h,026h,087h,066h,001h,026h,080h,022h,081h,011h,001h	; b2c1  ..b...&.f.&."...
	defb 026h,080h,022h,084h,026h,086h,066h,00bh,026h,026h,022h,022h,0f1h,0ffh,0f1h,022h	; b2d1  &.".&.f.&&""..."
	defb 022h,011h,011h,080h,026h,089h,011h,089h,066h,005h,062h,022h,022h,011h,011h,080h	; b2e1  "...&...f.b""...
	defb 022h,002h,066h,066h,082h,062h,087h,066h,081h,062h,005h,022h,01fh,066h,01fh,022h	; b2f1  ".ff.b.f.b.".f."
	defb 080h,011h,003h,062h,062h,066h,089h,011h,089h,066h,005h,026h,022h,022h,011h,011h	; b301  ...bbf...f.&""..
	defb 080h,022h,002h,066h,066h,082h,026h,087h,066h,081h,026h,005h,022h,0f1h,066h,0f1h	; b311  .".ff.&.f.&.".f.
	defb 022h,080h,011h,003h,026h,026h,066h,089h,011h,08bh,066h,081h,022h,081h,066h,081h	; b321  "...&&f...f.".f.
	defb 062h,087h,066h,082h,062h,005h,022h,066h,066h,022h,022h,081h,011h,003h,062h,062h	; b331  b.f.b."ff""...bb
	defb 066h,088h,011h,08bh,066h,081h,022h,081h,066h,081h,026h,087h,066h,082h,026h,005h	; b341  f...f.".f.&.f.&.
	defb 022h,011h,066h,022h,022h,081h,011h,003h,026h,026h,066h,088h,011h,081h,062h,090h	; b351  ".f""...&&f...b.
	defb 066h,002h,062h,062h,088h,066h,082h,062h,00ch,011h,066h,022h,022h,011h,011h,062h	; b361  f.bb.f.b..f""..b
	defb 062h,011h,066h,062h,066h,088h,011h,081h,026h,090h,066h,002h,026h,026h,088h,066h	; b371  b.fbf...&.f.&&.f
	defb 082h,026h,00ch,066h,011h,022h,022h,011h,011h,026h,026h,011h,066h,026h,066h,089h	; b381  .&.f.""..&&.f&f.
	defb 011h,083h,062h,08bh,066h,084h,062h,085h,066h,002h,011h,011h,080h,062h,003h,011h	; b391  ..b.f.b.f....b..
	defb 022h,022h,080h,011h,006h,062h,011h,011h,062h,062h,066h,089h,011h,083h,026h,08bh	; b3a1  ""...b..bbf...&.
	defb 066h,084h,026h,085h,066h,002h,011h,011h,080h,026h,003h,066h,022h,022h,080h,011h	; b3b1  f.&.f....&.f""..
	defb 006h,026h,011h,011h,026h,026h,066h,089h,011h,085h,062h,087h,066h,087h,062h,085h	; b3c1  .&..&&f...b.f.b.
	defb 066h,002h,011h,062h,084h,011h,004h,062h,062h,011h,011h,080h,062h,089h,011h,085h	; b3d1  f..b...bb...b...
	defb 026h,087h,066h,087h,026h,085h,066h,002h,011h,026h,084h,011h,004h,026h,026h,011h	; b3e1  &.f.&.f..&...&&.
	defb 011h,080h,026h,08ah,011h,086h,062h,084h,066h,081h,062h,001h,011h,086h,062h,081h	; b3f1  ..&...b.f.b...b.
	defb 066h,081h,011h,081h,066h,002h,011h,011h,080h,062h,004h,011h,011h,062h,062h,08ah	; b401  f...f....b...bb.
	defb 011h,086h,026h,084h,066h,081h,026h,001h,011h,086h,026h,081h,066h,081h,011h,081h	; b411  ..&.f.&...&.f...
	defb 066h,002h,011h,011h,080h,026h,004h,011h,011h,026h,026h,089h,011h,089h,062h,080h	; b421  f....&...&&...b.
	defb 066h,083h,062h,005h,011h,011h,062h,062h,011h,083h,062h,006h,066h,066h,011h,011h	; b431  f.b...bb..b.ff..
	defb 066h,011h,083h,066h,004h,011h,011h,062h,062h,08dh,011h,089h,026h,080h,066h,083h	; b441  f..f...bb...&.f.
	defb 026h,005h,011h,011h,026h,026h,011h,083h,026h,006h,066h,066h,011h,011h,066h,011h	; b451  &...&&..&.ff..f.
	defb 083h,066h,004h,011h,011h,026h,026h,08dh,011h,087h,062h,082h,011h,084h,062h,004h	; b461  .f...&&...b...b.
	defb 011h,062h,062h,011h,084h,062h,088h,066h,082h,011h,002h,062h,062h,08ah,011h,087h	; b471  .bb..b.f...bb...
	defb 026h,082h,011h,084h,026h,004h,011h,026h,026h,011h,084h,026h,088h,066h,082h,011h	; b481  &...&..&&..&.f..
	defb 002h,026h,026h,089h,011h,084h,062h,089h,011h,081h,062h,004h,011h,062h,011h,011h	; b491  .&&...b...b..b..
	defb 085h,062h,087h,066h,081h,011h,002h,062h,062h,080h,022h,087h,011h,084h,026h,089h	; b4a1  .b.f...bb."...&.
	defb 011h,081h,026h,004h,011h,026h,011h,011h,085h,026h,087h,066h,081h,011h,002h,026h	; b4b1  ..&..&...&.f...&
	defb 026h,080h,022h,087h,011h,002h,062h,0ffh,080h,062h,085h,011h,002h,062h,062h,082h	; b4c1  &."...b..b...bb.
	defb 011h,002h,062h,062h,081h,011h,088h,062h,086h,066h,003h,011h,011h,066h,080h,062h	; b4d1  ..bb...b.f...f.b
	defb 002h,0ffh,022h,087h,011h,002h,026h,0ffh,080h,026h,085h,011h,002h,026h,026h,082h	; b4e1  .."...&..&...&&.
	defb 011h,002h,026h,026h,081h,011h,088h,026h,086h,066h,003h,011h,011h,066h,080h,026h	; b4f1  ..&&...&.f...f.&
	defb 002h,0ffh,022h,088h,011h,002h,062h,062h,091h,011h,002h,062h,062h,080h,011h,088h	; b501  .."...bb...bb...
	defb 062h,084h,066h,004h,011h,011h,066h,066h,080h,062h,001h,022h,088h,011h,002h,026h	; b511  b.f...ff.b."...&
	defb 026h,091h,011h,002h,026h,026h,080h,011h,088h,026h,084h,066h,004h,011h,011h,066h	; b521  &...&&...&.f...f
	defb 066h,080h,026h,001h,022h,09dh,011h,086h,062h,005h,011h,066h,011h,066h,011h,081h	; b531  f.&."...b..f.f..
	defb 062h,083h,066h,080h,011h,080h,066h,002h,062h,062h,09dh,011h,086h,026h,005h,066h	; b541  b.f...f.bb...&.f
	defb 011h,066h,011h,066h,081h,026h,083h,066h,080h,011h,080h,066h,002h,026h,026h,09dh	; b551  .f.f.&.f...f.&&.
	defb 011h,083h,062h,00ah,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,081h,062h	; b561  ..b.f.f.f.f.f..b
	defb 083h,066h,005h,011h,011h,066h,066h,062h,09eh,011h,083h,026h,00ah,011h,066h,011h	; b571  .f...ffb...&..f.
	defb 066h,011h,066h,011h,066h,011h,066h,081h,026h,083h,066h,005h,011h,011h,066h,066h	; b581  f.f.f.f.&.f...ff
	defb 026h,09eh,011h,080h,062h,00eh,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h	; b591  &...b..f.f.f.f.f
	defb 011h,066h,011h,066h,081h,062h,083h,066h,0a2h,011h,080h,026h,00eh,066h,011h,066h	; b5a1  .f.f.b.f...&.f.f
	defb 011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,081h,026h,083h,066h,0a1h	; b5b1  .f.f.f.f.f..&.f.
	defb 011h,012h,062h,062h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h	; b5c1  ..bb.f.f.f.f.f.f
	defb 011h,066h,011h,066h,082h,062h,085h,066h,09eh,011h,012h,026h,026h,066h,011h,066h	; b5d1  .f.f.b.f...&&f.f
	defb 011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,082h,026h,085h	; b5e1  .f.f.f.f.f.f..&.
	defb 066h,09fh,011h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h	; b5f1  f...f.f.f.f.f.f.
	defb 066h,011h,066h,011h,066h,083h,062h,085h,066h,09dh,011h,012h,066h,011h,066h,011h	; b601  f.f.f.b.f...f.f.
	defb 066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,083h,026h	; b611  f.f.f.f.f.f.f..&
	defb 085h,066h,08ah,011h,082h,022h,08ah,011h,012h,066h,011h,066h,011h,066h,011h,066h	; b621  .f..."...f.f.f.f
	defb 011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,081h,062h,001h,011h,080h	; b631  .f.f.f.f.f..b...
	defb 062h,084h,066h,08ah,011h,082h,022h,08bh,011h,011h,066h,011h,066h,011h,066h,011h	; b641  b.f..."...f.f.f.
	defb 066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,081h,026h,001h,011h,080h	; b651  f.f.f.f.f.f.&...
	defb 026h,084h,066h,08ah,011h,001h,022h,080h,01fh,001h,022h,08ah,011h,011h,066h,011h	; b661  &.f..."..."...f.
	defb 066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,082h	; b671  f.f.f.f.f.f.f.f.
	defb 062h,001h,011h,081h,062h,084h,066h,089h,011h,001h,022h,080h,0f1h,001h,022h,089h	; b681  b...b.f..."...".
	defb 011h,012h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h	; b691  ..f.f.f.f.f.f.f.
	defb 066h,011h,066h,011h,082h,026h,001h,011h,081h,026h,084h,066h,088h,011h,007h,022h	; b6a1  f.f..&...&.f..."
	defb 022h,01fh,0ffh,01fh,022h,022h,084h,011h,016h,022h,022h,011h,066h,011h,066h,011h	; b6b1  "...""..."".f.f.
	defb 066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,082h	; b6c1  f.f.f.f.f.f.f.f.
	defb 062h,003h,011h,062h,011h,081h,062h,083h,066h,087h,011h,007h,022h,022h,0f1h,0ffh	; b6d1  b..b..b.f...""..
	defb 0f1h,022h,022h,084h,011h,017h,022h,022h,066h,011h,066h,011h,066h,011h,066h,011h	; b6e1  .""...""f.f.f.f.
	defb 066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,022h,081h,026h,003h	; b6f1  f.f.f.f.f.f.".&.
	defb 011h,026h,011h,081h,026h,083h,066h,087h,011h,002h,022h,066h,080h,011h,002h,066h	; b701  .&..&.f..."f...f
	defb 022h,082h,011h,080h,022h,014h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h	; b711  "...".f.f.f.f.f.
	defb 066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,080h,062h,006h,011h,011h,062h	; b721  f.f.f.f.f..b...b
	defb 011h,062h,011h,082h,062h,002h,011h,011h,080h,066h,087h,011h,002h,022h,066h,080h	; b731  .b..b....f..."f.
	defb 011h,002h,066h,022h,082h,011h,080h,022h,014h,011h,066h,011h,066h,011h,066h,011h	; b741  ..f"..."..f.f.f.
	defb 066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,080h,026h,006h	; b751  f.f.f.f.f.f.f.&.
	defb 011h,011h,026h,011h,026h,011h,082h,026h,002h,011h,011h,080h,066h,087h,011h,007h	; b761  ..&.&..&....f...
	defb 022h,066h,066h,011h,066h,066h,022h,081h,011h,017h,022h,022h,062h,062h,066h,011h	; b771  "ff.ff"...""bbf.
	defb 066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h	; b781  f.f.f.f.f.f.f.f.
	defb 066h,082h,062h,082h,011h,081h,062h,080h,011h,080h,066h,087h,011h,007h,022h,066h	; b791  f.b...b...f..."f
	defb 066h,011h,066h,066h,022h,081h,011h,017h,022h,022h,026h,026h,011h,066h,011h,066h	; b7a1  f.ff"...""&&.f.f
	defb 011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,011h,082h	; b7b1  .f.f.f.f.f.f.f..
	defb 026h,082h,011h,081h,026h,080h,011h,080h,066h,087h,011h,080h,022h,001h,011h,080h	; b7c1  &...&...f..."...
	defb 022h,081h,011h,001h,022h,081h,062h,012h,011h,066h,022h,022h,011h,066h,011h,066h	; b7d1  "...".b..f"".f.f
	defb 011h,066h,011h,066h,011h,066h,011h,066h,011h,066h,082h,062h,003h,066h,066h,011h	; b7e1  .f.f.f.f.f.b.ff.
	defb 080h,066h,080h,062h,081h,011h,002h,066h,066h,087h,011h,080h,022h,001h,011h,080h	; b7f1  .f.b...ff..."...
	defb 022h,081h,011h,001h,022h,081h,026h,009h,066h,011h,022h,022h,066h,011h,066h,011h	; b801  "...".&.f.""f.f.
	defb 066h,080h,011h,006h,066h,011h,066h,011h,066h,011h,082h,026h,003h,066h,066h,011h	; b811  f...f.f.f..&.ff.
	defb 080h,066h,080h,026h,081h,011h,002h,066h,066h,088h,011h,005h,022h,022h,011h,022h	; b821  .f.&...ff...""."
	defb 022h,082h,011h,004h,022h,0ffh,066h,066h,081h,022h,081h,011h,005h,066h,011h,066h	; b831  "...".ff."...f.f
	defb 011h,011h,080h,022h,003h,066h,011h,066h,081h,062h,080h,066h,001h,011h,081h,066h	; b841  ...".f.f.b.f...f
	defb 080h,062h,004h,011h,011h,066h,066h,089h,011h,005h,022h,022h,011h,022h,022h,082h	; b851  .b...ff...""."".
	defb 011h,004h,022h,0ffh,066h,066h,081h,022h,080h,011h,003h,066h,011h,066h,080h,011h	; b861  ..".ff."...f.f..
	defb 080h,022h,003h,011h,066h,011h,081h,026h,080h,066h,001h,011h,081h,066h,080h,026h	; b871  ."..f..&.f...f.&
	defb 004h,011h,011h,066h,066h,08ah,011h,003h,022h,0ffh,022h,083h,011h,081h,022h,001h	; b881  ...ff..."."...".
	defb 021h,084h,011h,001h,066h,080h,011h,007h,022h,022h,066h,022h,022h,011h,066h,080h	; b891  !...f...""f"".f.
	defb 062h,080h,066h,003h,0ffh,011h,0ffh,081h,066h,080h,062h,082h,011h,001h,062h,087h	; b8a1  b.f.....f.b...b.
	defb 011h,003h,022h,0ffh,022h,083h,011h,081h,022h,001h,021h,085h,011h,00ah,066h,011h	; b8b1  .."."...".!...f.
	defb 011h,022h,022h,066h,022h,022h,066h,011h,080h,026h,080h,066h,003h,0ffh,011h,0ffh	; b8c1  .""f""f..&.f....
	defb 081h,066h,080h,026h,082h,011h,001h,026h,087h,011h,003h,022h,0ffh,022h,094h,011h	; b8d1  .f.&...&..."."..
	defb 081h,066h,082h,011h,080h,066h,080h,011h,081h,066h,082h,062h,004h,011h,011h,062h	; b8e1  .f...f...f.b...b
	defb 062h,087h,011h,003h,022h,0ffh,022h,094h,011h,080h,066h,002h,011h,066h,081h,011h	; b8f1  b..."."...f..f..
	defb 080h,066h,080h,011h,081h,066h,082h,026h,004h,011h,011h,026h,026h,0b3h,011h,087h	; b901  .f...f.&...&&...
	defb 062h,0b3h,011h,087h,026h,0b5h,011h,084h,062h,0b6h,011h,084h,026h,0b8h,011h,083h	; b911  b...&...b...&...
	defb 062h,0b7h,011h,083h,026h,0b9h,011h,082h,062h,0b8h,011h,082h,026h	; b921  b...&...b...&

; ----------------------------------------------------------------------
; DATOS campo_0: Campo de batalla 0 (hierba contra hierba): 9 x 12 casillas
;   0xb92e..0xb99a  (108 bytes)
DATA_campo_0:
	defb 001h,001h,000h,000h,000h,000h,000h,001h,001h	; b92e  .........
	defb 001h,000h,000h,000h,000h,000h,000h,000h,001h	; b937  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h	; b940  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; b949  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h	; b952  .........
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h	; b95b  .........
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h	; b964  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h	; b96d  .........
	defb 001h,000h,000h,000h,000h,000h,000h,000h,001h	; b976  .........
	defb 001h,001h,000h,000h,000h,000h,000h,000h,000h	; b97f  .........
	defb 001h,001h,000h,000h,000h,000h,000h,000h,001h	; b988  .........
	defb 001h,000h,000h,000h,000h,000h,000h,000h,001h	; b991  .........

; ----------------------------------------------------------------------
; DATOS campo_1: Campo de batalla 1 (el monte): 9 x 12 casillas
;   0xb99a..0xba06  (108 bytes)
DATA_campo_1:
	defb 001h,001h,001h,000h,001h,000h,000h,001h,001h	; b99a  .........
	defb 001h,001h,001h,000h,001h,000h,001h,001h,001h	; b9a3  .........
	defb 001h,001h,001h,000h,000h,001h,001h,001h,001h	; b9ac  .........
	defb 001h,001h,000h,000h,000h,001h,001h,001h,001h	; b9b5  .........
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h	; b9be  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9c7  .........
	defb 000h,001h,001h,000h,000h,000h,000h,000h,000h	; b9d0  .........
	defb 000h,001h,001h,000h,000h,000h,001h,001h,000h	; b9d9  .........
	defb 001h,001h,001h,000h,000h,001h,001h,001h,001h	; b9e2  .........
	defb 001h,001h,001h,000h,000h,000h,001h,001h,001h	; b9eb  .........
	defb 000h,001h,000h,000h,000h,000h,000h,001h,001h	; b9f4  .........
	defb 000h,001h,000h,001h,001h,000h,000h,001h,001h	; b9fd  .........

; ----------------------------------------------------------------------
; DATOS campo_2: Campo de batalla 2 (el bosque): 9 x 12 casillas
;   0xba06..0xba72  (108 bytes)
DATA_campo_2:
	defb 042h,042h,042h,000h,000h,042h,042h,042h,042h	; ba06  BBB..BBBB
	defb 042h,042h,000h,000h,000h,000h,042h,042h,042h	; ba0f  BB....BBB
	defb 042h,000h,000h,042h,042h,000h,042h,042h,042h	; ba18  B..BB.BBB
	defb 042h,000h,000h,042h,042h,000h,000h,042h,000h	; ba21  B..BB..B.
	defb 042h,042h,000h,000h,042h,042h,000h,000h,000h	; ba2a  BB..BB...
	defb 042h,042h,000h,000h,042h,042h,000h,000h,000h	; ba33  BB..BB...
	defb 042h,000h,000h,000h,042h,042h,000h,000h,000h	; ba3c  B...BB...
	defb 000h,000h,042h,000h,000h,042h,000h,042h,042h	; ba45  ..B..B.BB
	defb 000h,000h,042h,042h,000h,000h,042h,042h,042h	; ba4e  ..BB..BBB
	defb 000h,000h,042h,042h,000h,000h,042h,042h,042h	; ba57  ..BB..BBB
	defb 000h,042h,042h,042h,000h,042h,042h,042h,042h	; ba60  .BBB.BBBB
	defb 000h,042h,042h,042h,000h,042h,042h,042h,042h	; ba69  .BBB.BBBB

; ----------------------------------------------------------------------
; DATOS campo_3: Campo de batalla 3 (el suelo de los castillos): 9 x 12
;   casillas
;   0xba72..0xbade  (108 bytes)
DATA_campo_3:
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; ba72  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; ba7b  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; ba84  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; ba8d  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; ba96  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; ba9f  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; baa8  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; bab1  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; baba  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; bac3  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; bacc  .........
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h	; bad5  .........

; ----------------------------------------------------------------------
; DATOS campo_4: Campo de batalla 4 (los calabozos y lo demas): 9 x 12
;   casillas
;   0xbade..0xbb4a  (108 bytes)
DATA_campo_4:
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bade  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bae7  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; baf0  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; baf9  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bb02  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bb0b  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bb14  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bb1d  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bb26  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bb2f  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bb38  .........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h	; bb41  .........

; ----------------------------------------------------------------------
; DATOS campo_5: Campo de batalla 5 (en tierra, contra los del mar): 9 x 12
;   casillas
;   0xbb4a..0xbbb6  (108 bytes)
DATA_campo_5:
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bb4a  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bb53  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bb5c  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bb65  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bb6e  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bb77  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bb80  .........
	defb 0a8h,0a8h,001h,001h,001h,001h,001h,0a8h,0a8h	; bb89  .........
	defb 0a8h,001h,001h,001h,001h,001h,001h,001h,0a8h	; bb92  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bb9b  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bba4  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bbad  .........

; ----------------------------------------------------------------------
; DATOS campo_6: Campo de batalla 6 (en barco, contra los del mar): 9 x 12
;   casillas
;   0xbbb6..0xbc22  (108 bytes)
DATA_campo_6:
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bbb6  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bbbf  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bbc8  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bbd1  .........
	defb 0a8h,0e1h,011h,0e1h,011h,0e1h,0e1h,0a8h,0a8h	; bbda  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bbe3  .........
	defb 0e1h,0e1h,011h,011h,011h,011h,011h,0e1h,0e1h	; bbec  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bbf5  .........
	defb 0a8h,0e1h,011h,0e1h,011h,0e1h,0e1h,0a8h,0a8h	; bbfe  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bc07  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bc10  .........
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bc19  .........

; ----------------------------------------------------------------------
; DATOS campo_7: Campo de batalla 7 (en tierra, contra piratas): 9 x 12
;   casillas
;   0xbc22..0xbc8e  (108 bytes)
DATA_campo_7:
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bc22  .........
	defb 0a8h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0a8h,0a8h	; bc2b  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bc34  .........
	defb 0e1h,0e1h,011h,011h,011h,011h,011h,0e1h,0e1h	; bc3d  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bc46  .........
	defb 0a8h,0e1h,011h,0e1h,011h,0e1h,0e1h,0a8h,0a8h	; bc4f  .........
	defb 0a8h,0a8h,011h,0a8h,011h,0a8h,0a8h,0a8h,0a8h	; bc58  .........
	defb 0a8h,0a8h,001h,001h,001h,001h,001h,0a8h,0a8h	; bc61  .........
	defb 0a8h,001h,001h,001h,001h,001h,001h,001h,0a8h	; bc6a  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc73  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc7c  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc85  .........

; ----------------------------------------------------------------------
; DATOS campo_8: Campo de batalla 8 (en barco, contra los de tierra): 9 x 12
;   casillas
;   0xbc8e..0xbcfa  (108 bytes)
DATA_campo_8:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc8e  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc97  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bca0  .........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; bca9  .........
	defb 0a8h,001h,001h,001h,001h,001h,001h,001h,0a8h	; bcb2  .........
	defb 0a8h,0a8h,001h,001h,001h,001h,001h,0a8h,0a8h	; bcbb  .........
	defb 0a8h,0a8h,011h,0a8h,011h,0a8h,0a8h,0a8h,0a8h	; bcc4  .........
	defb 0a8h,0e1h,011h,0e1h,011h,0e1h,0e1h,0a8h,0a8h	; bccd  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bcd6  .........
	defb 0e1h,0e1h,011h,011h,011h,011h,011h,0e1h,0e1h	; bcdf  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bce8  .........
	defb 0a8h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0a8h,0a8h	; bcf1  .........

; ----------------------------------------------------------------------
; DATOS campo_9: Campo de batalla 9 (en barco, contra piratas): 9 x 12
;   casillas
;   0xbcfa..0xbd66  (108 bytes)
DATA_campo_9:
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h	; bcfa  .........
	defb 0a8h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0a8h,0a8h	; bd03  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bd0c  .........
	defb 0e1h,0e1h,011h,011h,011h,011h,011h,0e1h,0e1h	; bd15  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bd1e  .........
	defb 0a8h,0e1h,011h,0e1h,011h,0e1h,0e1h,0a8h,0a8h	; bd27  .........
	defb 0a8h,0a8h,011h,0a8h,011h,0a8h,0a8h,0a8h,0a8h	; bd30  .........
	defb 0a8h,0e1h,011h,0e1h,011h,0e1h,0e1h,0a8h,0a8h	; bd39  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bd42  .........
	defb 0e1h,0e1h,011h,011h,011h,011h,011h,0e1h,0e1h	; bd4b  .........
	defb 0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h	; bd54  .........
	defb 0a8h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0a8h,0a8h	; bd5d  .........

; ----------------------------------------------------------------------
; DATOS sobras_c: Restos: un trozo de los textos del banco 0E en otra version.
;   No lo lee nadie
;   0xbd66..0xc000  (666 bytes)
DATA_sobras_c:
	defb 0e1h,0e1h,0a8h,0e1h,011h,011h,011h,011h,0e1h,0e1h,0a8h,0a8h,0e1h,0e1h,0e1h,0e1h	; bd66  ................
	defb 0e1h,0e1h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,012h,006h,02fh,013h,0fdh,0fdh	; bd76  ............/...
	defb 05fh,0fbh,06bh,056h,077h,072h,04fh,074h,00ch,0fbh,032h,003h,016h,0fdh,023h,014h	; bd86  _.kVwrOt..2...#.
	defb 0fbh,028h,01fh,00dh,0ffh,0f3h,006h,0fbh,0fdh,010h,006h,027h,01ah,0fbh,00ah,02dh	; bd96  .(.........'...-
	defb 000h,001h,009h,029h,014h,0fdh,0fdh,00fh,00ah,016h,01ah,0fdh,007h,0fbh,02eh,019h	; bda6  ...)............
	defb 012h,029h,01ah,00ch,006h,0fbh,0fdh,01ah,002h,02fh,013h,002h,010h,0ffh,0f3h,006h	; bdb6  .)......./......
	defb 0fbh,0fdh,010h,006h,027h,01ah,0fbh,00ah,02dh,000h,001h,009h,029h,014h,0fdh,0fdh	; bdc6  ....'...-...)...
	defb 00fh,00ah,016h,01ah,0fdh,005h,003h,00ah,0fbh,02eh,019h,012h,029h,01ah,00ch,006h	; bdd6  ............)...
	defb 0fbh,0fdh,01ah,002h,02fh,013h,002h,010h,0ffh,0f5h,090h,099h,013h,0fbh,0fdh,006h	; bde6  ..../...........
	defb 002h,014h,028h,01fh,00dh,006h,0fbh,0fdh,002h,002h,013h,0fbh,00dh,006h,07dh,0ffh	; bdf6  ..(...........}.
	defb 0f3h,01ah,0fdh,015h,016h,006h,02dh,000h,017h,00dh,01fh,02ah,010h,0ffh,001h,002h	; be06  ......-....*....
	defb 00ah,013h,0fbh,00ch,032h,0ffh,0f3h,01ah,0fdh,006h,00eh,0fbh,02dh,000h,01bh,002h	; be16  ....2.......-...
	defb 013h,00ch,01fh,02fh,010h,0ffh,05dh,0fch,07bh,056h,077h,07bh,006h,0fbh,0fdh,00eh	; be26  .../..].{Vw{....
	defb 0fbh,02eh,022h,012h,00ch,01fh,00ch,010h,0ffh,0f3h,01ah,0fdh,0f5h,08eh,0a1h,099h	; be36  ..".............
	defb 02dh,0fdh,004h,010h,0ffh,002h,008h,027h,07dh,0fdh,000h,000h,000h,039h,038h,090h	; be46  -......'}....98.
	defb 099h,0fdh,000h,000h,039h,038h,038h,090h,099h,0fdh,000h,039h,038h,038h,038h,090h	; be56  ....988....9888.
	defb 099h,0ffh,0f5h,090h,099h,02dh,0fdh,02ch,010h,00ch,01fh,00ch,010h,0ffh,01ah,015h	; be66  .....-.,........
	defb 00dh,0fdh,01fh,01eh,003h,0fdh,010h,010h,006h,003h,0fdh,050h,056h,07bh,053h,050h	; be76  ...........PV{SP
	defb 0fdh,014h,0fbh,003h,008h,0fbh,0fdh,02ch,010h,00dh,0fdh,014h,029h,0fdh,01ah,00ch	; be86  .......,....)...
	defb 00ah,0fbh,0ffh,00ch,032h,008h,028h,032h,003h,0fdh,04dh,0fbh,07bh,06ch,057h,0fbh	; be96  ....2.(2..M.{lW.
	defb 0fdh,003h,01fh,0fdh,010h,002h,02ah,012h,0fdh,0fdh,002h,019h,029h,0ffh,090h,098h	; bea6  ......*.....)...
	defb 095h,08dh,0fdh,0f5h,0ffh,011h,011h,031h,003h,000h,01ch,006h,008h,0fdh,01ch,003h	; beb6  .......1........
	defb 00ch,0fbh,00ah,022h,027h,02ah,010h,0ffh,014h,012h,00eh,0fbh,02eh,0fdh,047h,04bh	; bec6  ..."'*........GK
	defb 052h,053h,0fbh,050h,00ch,0fbh,032h,003h,006h,0fbh,0fdh,008h,00dh,0fbh,02ah,01ah	; bed6  RS.P..2.......*.
	defb 00ch,0fbh,022h,010h,0ffh,00ah,004h,006h,0fbh,000h,01bh,01bh,0fbh,002h,010h,0fdh	; bee6  ..".............
	defb 044h,071h,04bh,014h,014h,023h,016h,0fdh,00ch,0fbh,032h,003h,006h,0fbh,002h,01dh	; bef6  DqK..#....2.....
	defb 000h,013h,0fbh,029h,019h,010h,0fbh,0ffh,01fh,02fh,008h,027h,010h,0fbh,0fdh,002h	; bf06  ...)...../.'....
	defb 02fh,010h,002h,014h,0fbh,003h,00ch,010h,019h,010h,0fbh,02bh,003h,0fdh,00ah,00ah	; bf16  /..........+....
	defb 01ah,000h,014h,0fbh,00ah,015h,02eh,010h,0fbh,0ffh,019h,010h,0fbh,02bh,003h,0fdh	; bf26  .............+..
	defb 00ah,00ah,01ah,000h,014h,0fbh,00ah,015h,02eh,010h,0fbh,0ffh,010h,0fbh,0ffh,006h	; bf36  ................
	defb 008h,0fdh,01ch,003h,00ch,0fbh,00ah,022h,027h,02ah,010h,0ffh,014h,012h,00eh,0fbh	; bf46  ......."'*......
	defb 02eh,0fdh,047h,04bh,052h,053h,0fbh,050h,00ch,0fbh,032h,003h,006h,0fbh,0fdh,008h	; bf56  ..GKRS.P..2.....
	defb 00dh,0fbh,02ah,01ah,00ch,0fbh,022h,010h,0ffh,00ah,004h,006h,0fbh,000h,01bh,01bh	; bf66  ..*...".........
	defb 0fbh,002h,010h,0fdh,044h,071h,04bh,014h,014h,023h,016h,0fdh,00ch,0fbh,032h,003h	; bf76  ....DqK..#....2.
	defb 006h,0fbh,002h,01dh,000h,013h,0fbh,029h,019h,010h,0fbh,0ffh,01fh,02fh,008h,027h	; bf86  .......)...../.'
	defb 010h,0fbh,0fdh,002h,02fh,010h,002h,014h,0fbh,003h,00ch,010h,019h,010h,0fbh,02bh	; bf96  ..../..........+
	defb 003h,0fdh,00ah,00ah,01ah,000h,014h,0fbh,00ah,015h,02eh,010h,0fbh,0ffh,033h,033h	; bfa6  ..............33
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; bfb6  3333333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; bfc6  3333333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; bfd6  3333333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; bfe6  3333333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; bff6  3333333333
