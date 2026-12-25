; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 03
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ======================================================================
; CODIGO 0xa000..0xa092  (146 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 3: el que hay puesto en 0xA000 mientras se anda por el mundo. El bucle del juego y el desplazamiento =====
; ----------------------------------------------------------------------
dib_puerta_der_3:		; Puerta a la derecha, a tres casillas
	ld a,06ah		;a000
	ld (0e71fh),a		;a002   ; 0xE71F la vista: fila 5, columna 10
	ld a,06bh		;a005
	ld (0e72eh),a		;a007   ; 0xE72E la vista: fila 6, columna 9
	ld a,092h		;a00a
	ld (0e72fh),a		;a00c   ; 0xE72F la vista: fila 6, columna 10
	ld a,071h		;a00f
	ld (0e73eh),a		;a011   ; 0xE73E la vista: fila 7, columna 9
	ld a,089h		;a014
	ld (0e73fh),a		;a016   ; 0xE73F la vista: fila 7, columna 10
	ld a,072h		;a019
	ld (0e74eh),a		;a01b   ; 0xE74E la vista: fila 8, columna 9
	ld a,088h		;a01e
	ld (0e74fh),a		;a020   ; 0xE74F la vista: fila 8, columna 10
	ld a,083h		;a023
	ld (0e75eh),a		;a025   ; 0xE75E la vista: fila 9, columna 9
	ld a,089h		;a028
	ld (0e75fh),a		;a02a   ; 0xE75F la vista: fila 9, columna 10
	ld a,08ch		;a02d
	ld (0e76fh),a		;a02f   ; 0xE76F la vista: fila 10, columna 10
	ret			;a032
dib_fondo_izq_3:		; Lo ultimo que se ve al fondo por la izquierda
	ld a,0c7h		;a033
	ld (0e72ah),a		;a035   ; 0xE72A la vista: fila 6, columna 5
	ld a,070h		;a038
	ld (0e73ah),a		;a03a   ; 0xE73A la vista: fila 7, columna 5
	ld a,06eh		;a03d
	ld (0e74ah),a		;a03f   ; 0xE74A la vista: fila 8, columna 5
	ld a,0c9h		;a042
	ld (0e75ah),a		;a044   ; 0xE75A la vista: fila 9, columna 5
	ret			;a047
dib_fondo_der_3:		; Y por la derecha
	ld a,0cah		;a048
	ld (0e72fh),a		;a04a   ; 0xE72F la vista: fila 6, columna 10
	ld a,073h		;a04d
	ld (0e73fh),a		;a04f   ; 0xE73F la vista: fila 7, columna 10
	ld a,071h		;a052
	ld (0e74fh),a		;a054   ; 0xE74F la vista: fila 8, columna 10
	ld a,0cch		;a057
	ld (0e75fh),a		;a059   ; 0xE75F la vista: fila 9, columna 10
	ret			;a05c
dib_pared_encima:		; Se esta dentro de una pared: todo tapado
	ld c,089h		;a05d
	ld de,00010h		;a05f
	ld hl,0e6c5h		;a062   ; 0xE6C5 las casillas que se ven
	call 044c8h		;a065   ; borra_ram: DE bytes desde HL con C
	ld e,00fh		;a068
	ld hl,0e6d5h		;a06a   ; 0xE6D5 la vista: fila 1, columna 0
dib_pared_encima_fila:		; Una fila
	ld a,089h		;a06d
	ld (hl),a			;a06f
	ld bc,0000fh		;a070
	add hl,bc			;a073
	ld a,089h		;a074
	ld (hl),a			;a076
	inc hl			;a077
	dec e			;a078
	jp nz,dib_pared_encima_fila		;a079   ; dib_pared_encima_fila: Una fila
	ret			;a07c
dib_cofre:		; El cofre, en el suelo
	ld a,0a7h		;a07d
	ld (0e7ach),a		;a07f   ; 0xE7AC la vista: fila 14, columna 7
	ld a,0a8h		;a082
	ld (0e7adh),a		;a084   ; 0xE7AD la vista: fila 14, columna 8
	ld a,0a9h		;a087
	ld (0e7bch),a		;a089   ; 0xE7BC la vista: fila 15, columna 7
	ld a,0aah		;a08c
	ld (0e7bdh),a		;a08e   ; 0xE7BD la vista: fila 15, columna 8
	ret			;a091

; ----------------------------------------------------------------------
; DATOS t_escalera: Las letras de una escalera: cuatro filas de cuatro
;   0xa092..0xa0a2  (16 bytes)
DATA_t_escalera:
	defb 093h,094h,094h,0a0h,093h,021h,021h,0a0h,0a1h,0a2h,0a4h,0a5h,0a3h,02eh,02dh,0a6h	; a092  .....!!.......-.

; ======================================================================
; CODIGO 0xa0a2..0xa238  (406 bytes)
; ======================================================================


dib_sube_0:		; La escalera que sube, en esta casilla (A = 1, con pared detras)
	ld bc,00004h		;a0a2
	ld de,0e6cbh		;a0a5   ; 0xE6CB la vista: fila 0, columna 6
	ld hl,0a092h		;a0a8
	push af			;a0ab
	call 044aeh		;a0ac   ; copia: LDIR
	ld bc,00004h		;a0af   ; la boca, en el techo
	ld de,0e6dbh		;a0b2   ; 0xE6DB la vista: fila 1, columna 6
	ld hl,0a096h		;a0b5
	call 044aeh		;a0b8   ; copia: LDIR
	pop af			;a0bb
	or a			;a0bc
	jp z,dib_sube_0_larga		;a0bd   ; dib_sube_0_larga: Mas escalones
	ld bc,00004h		;a0c0   ; los escalones
	ld de,0e6ebh		;a0c3   ; 0xE6EB la vista: fila 2, columna 6
	ld hl,0a09ah		;a0c6
	call 044aeh		;a0c9   ; copia: LDIR
	ld bc,00004h		;a0cc
	ld de,0e6fbh		;a0cf   ; 0xE6FB la vista: fila 3, columna 6
	ld hl,0a09eh		;a0d2
	call 044aeh		;a0d5   ; copia: LDIR
	ld bc,00004h		;a0d8
	ld de,0e70bh		;a0db   ; 0xE70B la vista: fila 4, columna 6
	ld hl,0a09ah		;a0de
	call 044aeh		;a0e1   ; copia: LDIR
	ld bc,00004h		;a0e4
	ld de,0e71bh		;a0e7   ; 0xE71B la vista: fila 5, columna 6
	ld hl,0a09eh		;a0ea
	call 044aeh		;a0ed   ; copia: LDIR
	ret			;a0f0
dib_sube_0_larga:		; Mas escalones
	ld bc,00004h		;a0f1
	ld de,0e6ebh		;a0f4   ; 0xE6EB la vista: fila 2, columna 6
	ld hl,0a092h		;a0f7
	call 044aeh		;a0fa   ; copia: LDIR
	ld bc,00004h		;a0fd
	ld de,0e6fbh		;a100   ; 0xE6FB la vista: fila 3, columna 6
	ld hl,0a096h		;a103
	call 044aeh		;a106   ; copia: LDIR
	ld bc,00004h		;a109
	ld de,0e70bh		;a10c   ; 0xE70B la vista: fila 4, columna 6
	ld hl,0a092h		;a10f
	call 044aeh		;a112   ; copia: LDIR
	ld bc,00004h		;a115
	ld de,0e71bh		;a118   ; 0xE71B la vista: fila 5, columna 6
	ld hl,0a096h		;a11b
	call 044aeh		;a11e   ; copia: LDIR
	ret			;a121
dib_baja_0:		; La que baja, en esta casilla
	ld bc,00004h		;a122
	ld de,0e7abh		;a125   ; 0xE7AB la vista: fila 14, columna 6
	ld hl,0a092h		;a128
	push af			;a12b
	call 044aeh		;a12c   ; copia: LDIR
	ld bc,00004h		;a12f   ; la boca, en el suelo
	ld de,0e7bbh		;a132   ; 0xE7BB la vista: fila 15, columna 6
	ld hl,0a096h		;a135
	call 044aeh		;a138   ; copia: LDIR
	pop af			;a13b
	or a			;a13c
	jp z,dib_baja_0_larga		;a13d   ; dib_baja_0_larga: Mas escalones
	ld bc,00004h		;a140
	ld de,0e76bh		;a143   ; 0xE76B la vista: fila 10, columna 6
	ld hl,0a09ah		;a146
	call 044aeh		;a149   ; copia: LDIR
	ld bc,00004h		;a14c
	ld de,0e77bh		;a14f   ; 0xE77B la vista: fila 11, columna 6
	ld hl,0a09eh		;a152
	call 044aeh		;a155   ; copia: LDIR
	ld bc,00004h		;a158
	ld de,0e78bh		;a15b   ; 0xE78B la vista: fila 12, columna 6
	ld hl,0a09ah		;a15e
	call 044aeh		;a161   ; copia: LDIR
	ld bc,00004h		;a164
	ld de,0e79bh		;a167   ; 0xE79B la vista: fila 13, columna 6
	ld hl,0a09eh		;a16a
	call 044aeh		;a16d   ; copia: LDIR
	ret			;a170
dib_baja_0_larga:		; Mas escalones
	ld bc,00004h		;a171
	ld de,0e76bh		;a174   ; 0xE76B la vista: fila 10, columna 6
	ld hl,0a092h		;a177
	call 044aeh		;a17a   ; copia: LDIR
	ld bc,00004h		;a17d
	ld de,0e77bh		;a180   ; 0xE77B la vista: fila 11, columna 6
	ld hl,0a096h		;a183
	call 044aeh		;a186   ; copia: LDIR
	ld bc,00004h		;a189
	ld de,0e78bh		;a18c   ; 0xE78B la vista: fila 12, columna 6
	ld hl,0a092h		;a18f
	call 044aeh		;a192   ; copia: LDIR
	ld bc,00004h		;a195
	ld de,0e79bh		;a198   ; 0xE79B la vista: fila 13, columna 6
	ld hl,0a096h		;a19b
	call 044aeh		;a19e   ; copia: LDIR
	ret			;a1a1
dib_sube_1:		; La que sube, a una casilla
	push af			;a1a2
	ld a,0abh		;a1a3
	ld (0e70ch),a		;a1a5   ; 0xE70C la vista: fila 4, columna 7
	ld a,0ach		;a1a8
	ld (0e70dh),a		;a1aa   ; 0xE70D la vista: fila 4, columna 8
	pop af			;a1ad
	or a			;a1ae
	jp z,dib_sube_1_larga		;a1af   ; dib_sube_1_larga: Mas escalones
	ld a,0adh		;a1b2
	ld (0e71ch),a		;a1b4   ; 0xE71C la vista: fila 5, columna 7
	ld a,0aeh		;a1b7
	ld (0e71dh),a		;a1b9   ; 0xE71D la vista: fila 5, columna 8
	ld a,0afh		;a1bc
	ld (0e72ch),a		;a1be   ; 0xE72C la vista: fila 6, columna 7
	ld a,0b0h		;a1c1
	ld (0e72dh),a		;a1c3   ; 0xE72D la vista: fila 6, columna 8
	ret			;a1c6
dib_sube_1_larga:		; Mas escalones
	ld a,0e0h		;a1c7
	ld (0e71ch),a		;a1c9   ; 0xE71C la vista: fila 5, columna 7
	ld a,0e1h		;a1cc
	ld (0e71dh),a		;a1ce   ; 0xE71D la vista: fila 5, columna 8
	ld a,0abh		;a1d1
	ld (0e72ch),a		;a1d3   ; 0xE72C la vista: fila 6, columna 7
	ld a,0ach		;a1d6
	ld (0e72dh),a		;a1d8   ; 0xE72D la vista: fila 6, columna 8
	ret			;a1db
dib_baja_1:		; La que baja, a una casilla
	push af			;a1dc
	ld a,0abh		;a1dd
	ld (0e77ch),a		;a1df   ; 0xE77C la vista: fila 11, columna 7
	ld a,0ach		;a1e2
	ld (0e77dh),a		;a1e4   ; 0xE77D la vista: fila 11, columna 8
	pop af			;a1e7
	or a			;a1e8
	jp z,dib_baja_1_larga		;a1e9   ; dib_baja_1_larga: Mas escalones
	ld a,0adh		;a1ec
	ld (0e76ch),a		;a1ee   ; 0xE76C la vista: fila 10, columna 7
	ld a,0aeh		;a1f1
	ld (0e76dh),a		;a1f3   ; 0xE76D la vista: fila 10, columna 8
	ld a,0afh		;a1f6
	ld (0e75ch),a		;a1f8   ; 0xE75C la vista: fila 9, columna 7
	ld a,0b0h		;a1fb
	ld (0e75dh),a		;a1fd   ; 0xE75D la vista: fila 9, columna 8
	ret			;a200
dib_baja_1_larga:		; Mas escalones
	ld a,0abh		;a201
	ld (0e75ch),a		;a203   ; 0xE75C la vista: fila 9, columna 7
	ld a,0ach		;a206
	ld (0e75dh),a		;a208   ; 0xE75D la vista: fila 9, columna 8
	ld a,0e0h		;a20b
	ld (0e76ch),a		;a20d   ; 0xE76C la vista: fila 10, columna 7
	ld a,0e1h		;a210
	ld (0e76dh),a		;a212   ; 0xE76D la vista: fila 10, columna 8
	ret			;a215
dib_sube_2:		; La que sube, a dos casillas
	ld a,0b1h		;a216
	ld (0e73ch),a		;a218   ; 0xE73C la vista: fila 7, columna 7
	ld (0e72ch),a		;a21b   ; 0xE72C la vista: fila 6, columna 7
	ld a,0b2h		;a21e
	ld (0e73dh),a		;a220   ; 0xE73D la vista: fila 7, columna 8
	ld (0e72dh),a		;a223   ; 0xE72D la vista: fila 6, columna 8
	ret			;a226
dib_baja_2:		; La que baja, a dos casillas
	ld a,0b1h		;a227
	ld (0e75ch),a		;a229   ; 0xE75C la vista: fila 9, columna 7
	ld (0e74ch),a		;a22c   ; 0xE74C la vista: fila 8, columna 7
	ld a,0b2h		;a22f
	ld (0e75dh),a		;a231   ; 0xE75D la vista: fila 9, columna 8
	ld (0e74dh),a		;a234   ; 0xE74D la vista: fila 8, columna 8
	ret			;a237

; ----------------------------------------------------------------------
; DATOS t_que_es: Que hay en cada marca y en cada fuente, por el orden en que
;   salen en el calabozo
;   0xa238..0xa295  (93 bytes)
DATA_t_que_es:
	defb 000h,000h,000h,000h,001h,000h,001h,001h,000h,002h,001h,002h,000h,001h,000h,003h	; a238  ................
	defb 001h,002h,000h,003h,003h,001h,003h,000h,000h,001h,003h,003h,001h,000h,003h,001h	; a248  ................
	defb 003h,001h,001h,000h,000h,000h,001h,001h,000h,002h,000h,001h,003h,000h,002h,001h	; a258  ................
	defb 000h,000h,000h,001h,002h,003h,001h,000h,001h,002h,001h,003h,000h,002h,003h,001h	; a268  ................
	defb 003h,003h,002h,001h,003h,000h,002h,001h,003h,002h,002h,003h,002h,002h,002h,002h	; a278  ................
	defb 002h,002h,002h,002h,001h,000h,001h,000h,000h,002h,003h,001h,002h	; a288  .............

; ----------------------------------------------------------------------
; DATOS t_marcas_de: La lista de marcas de cada calabozo
;   0xa295..0xa2a3  (14 bytes)
DATA_t_marcas_de:
	defb 041h,0a2h	; a295
	defb 044h,0a2h	; a297
	defb 03ah,0a2h	; a299
	defb 038h,0a2h	; a29b
	defb 043h,0a2h	; a29d
	defb 047h,0a2h	; a29f
	defb 03eh,0a2h	; a2a1

; ----------------------------------------------------------------------
; DATOS t_fuentes_de: La lista de fuentes de cada calabozo
;   0xa2a3..0xa2b1  (14 bytes)
DATA_t_fuentes_de:
	defb 063h,0a2h	; a2a3
	defb 076h,0a2h	; a2a5
	defb 052h,0a2h	; a2a7
	defb 049h,0a2h	; a2a9
	defb 06eh,0a2h	; a2ab
	defb 07fh,0a2h	; a2ad
	defb 05ch,0a2h	; a2af

; ======================================================================
; CODIGO 0xa2b1..0xa6c8  (1047 bytes)
; ======================================================================


que_marca:		; Cual de las cuatro marcas es esta
	ld a,006h		;a2b1
	call cuenta_iguales		;a2b3   ; 6: las marcas
	ld e,a			;a2b6
	ld d,000h		;a2b7
	ld a,(0e113h)		;a2b9   ; 0xE113 lugar
	sub 014h		;a2bc   ; el calabozo, desde el 14h
	ld l,a			;a2be
	ld h,000h		;a2bf   ; el indice, en 16 bits
	add hl,hl			;a2c1   ; x2: dos bytes por entrada
	ld bc,0a295h		;a2c2
	add hl,bc			;a2c5
	ld a,(hl)			;a2c6   ; la palabra a la que apunta
	inc hl			;a2c7
	ld h,(hl)			;a2c8
	ld l,a			;a2c9   ; en HL
	add hl,de			;a2ca
	ld a,(hl)			;a2cb
	ret			;a2cc
que_fuente:		; Cual de las cuatro fuentes es esta
	ld a,007h		;a2cd
	call cuenta_iguales		;a2cf   ; 7: las fuentes
	ld e,a			;a2d2
	ld d,000h		;a2d3
	ld a,(0e113h)		;a2d5   ; 0xE113 lugar
	sub 014h		;a2d8
	ld l,a			;a2da
	ld h,000h		;a2db   ; el indice, en 16 bits
	add hl,hl			;a2dd   ; x2: dos bytes por entrada
	ld bc,0a2a3h		;a2de
	add hl,bc			;a2e1
	ld a,(hl)			;a2e2   ; la palabra a la que apunta
	inc hl			;a2e3
	ld h,(hl)			;a2e4
	ld l,a			;a2e5   ; en HL
	add hl,de			;a2e6
	ld a,(hl)			;a2e7
	ret			;a2e8
cuenta_iguales:		; Cuantas casillas iguales a A hay antes de la que se pisa
	ld (0ed6bh),a		;a2e9   ; 0xED6B la casilla que se cuenta
	ld a,(0e7e6h)		;a2ec   ; 0xE7E6 Y en el calabozo
	ld c,a			;a2ef
	ld b,000h		;a2f0   ; en 16 bits
	ld hl,0e7e3h		;a2f2   ; 0xE7E3 piso del calabozo
	ld l,(hl)			;a2f5
	ld h,000h		;a2f6   ; el indice, en 16 bits
	add hl,hl			;a2f8   ; x2
	add hl,hl			;a2f9   ; x4
	add hl,hl			;a2fa   ; x8
	add hl,hl			;a2fb   ; x16
	add hl,bc			;a2fc
	add hl,hl			;a2fd   ; x2
	add hl,hl			;a2fe   ; x4
	add hl,hl			;a2ff   ; x8
	add hl,hl			;a300   ; x16
	ld a,(0e7e5h)		;a301   ; 0xE7E5 X en el calabozo
	ld c,a			;a304   ; la direccion de la que se pisa
	ld b,000h		;a305   ; en 16 bits
	add hl,bc			;a307
	ld bc,0c100h		;a308   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;a30b   ; el que toca
	ex de,hl			;a30c
	xor a			;a30d
	ld (0ed6ch),a		;a30e   ; 0xED6C la cuenta
	ld hl,0c100h		;a311   ; 0xC100 el mapa: 64 x 64, por columnas
cuenta_iguales_otra:		; Otra
	push de			;a314
	ld a,(0ed6bh)		;a315   ; 0xED6B la casilla que se cuenta
	ld e,a			;a318
	call 044c1h		;a319   ; la siguiente igual
	pop de			;a31c
	ld a,e			;a31d   ; compara dos parejas
	sub l			;a31e
	ld a,d			;a31f
	sbc a,h			;a320   ; acarreo: la primera es menor
	jp c,cuenta_iguales_fin		;a321   ; cuenta_iguales_fin: Tantas
	ld a,(0ed6ch)		;a324   ; si ya ha pasado de la que se pisa
	inc a			;a327
	ld (0ed6ch),a		;a328   ; 0xED6C la cuenta
	jp cuenta_iguales_otra		;a32b   ; cuenta_iguales_otra: Otra
cuenta_iguales_fin:		; Tantas
	ld a,(0ed6ch)		;a32e   ; 0xED6C la cuenta
	ret			;a331
juego:		; Entra desde el arranque
	call 0471fh		;a332   ; prepara_juego: La musica, los relojes y el PSG
principio:		; La portada y la partida
	ld bc,00000h		;a335
	ld e,008h		;a338   ; b1B:A4BE, carga de los dibujos fijos
	ld a,01bh		;a33a
	call 044d5h		;a33c   ; llama_banco: Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le
	ld bc,00000h		;a33f
	ld e,000h		;a342
	ld a,019h		;a344   ; b19:A004, portada y menu de personajes
	call 044d5h		;a346   ; llama_banco: Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le
	ld a,003h		;a349
	ld (0e2b6h),a		;a34b   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;a34e
	ld a,00dh		;a351   ; musica 13: silencio
	ld (0c000h),a		;a353   ; 0xC000 musica que se pide
	xor a			;a356
	ld (0e271h),a		;a357   ; 0xE271 fase de la primera luna
	ld (0e270h),a		;a35a   ; 0xE270 fase de la segunda luna
	ld (0e26fh),a		;a35d   ; nada pendiente
	ld (0e26dh),a		;a360   ; 0xE26D acaba de salir de un sitio
	ld a,001h		;a363
	ld (0e26ah),a		;a365   ; 0xE26A puntos por cuadro (2 elevado a esto)
entra_sitio:		; Entra en el sitio donde este el grupo
	call prepara_sitio		;a368   ; prepara_sitio: Trae el mapa y las letras del sitio
	ld a,(0e114h)		;a36b   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;a36e   ; compara con 3
	jp nz,entra_mapa		;a370   ; entra_mapa: Un mapa
	call 090e2h		;a373   ; b02 calabozo: El bucle de un calabozo
	jp sale_sitio		;a376   ; sale_sitio: Por que ha salido de ahi
entra_mapa:		; Un mapa
	call mapa_bucle		;a379   ; mapa_bucle: El bucle de un mapa
sale_sitio:		; Por que ha salido de ahi
	push af			;a37c
	ld a,00dh		;a37d   ; musica 13: silencio
	ld (0c000h),a		;a37f   ; 0xC000 musica que se pide
	pop af			;a382
	cp 0ffh		;a383   ; FFh: ha vencido a Exodus
	jp nz,sale_muertos		;a385   ; sale_muertos: 7
	call huida		;a388   ; huida: El castillo de Exodus se hunde
sale_muertos:		; 7: han muerto todos
	cp 007h		;a38b   ; compara con 7
	jp nz,sale_apaga		;a38d   ; sale_apaga: Apaga los colores
	ld bc,00000h		;a390
	ld e,006h		;a393
	ld a,01bh		;a395   ; b1B:A2C3, la voz que los devuelve al castillo
	call 044d5h		;a397   ; llama_banco: Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le
	jp entra_sitio		;a39a   ; entra_sitio: Entra en el sitio donde este el grupo
sale_apaga:		; Apaga los colores
	push af			;a39d
	call 0501ah		;a39e   ; pagina_0: La de jugar
	xor a			;a3a1
	call 07af7h		;a3a2   ; b01 enciende: Los colores, poco a poco
	pop af			;a3a5
	cp 0ffh		;a3a6   ; FFh: a la portada
	jp z,principio		;a3a8   ; principio: La portada y la partida
	cp 003h		;a3ab
	jp nz,sale_banco		;a3ad   ; 3: una puerta de la luna
	call viaja_luna		;a3b0   ; viaja_luna: Lleva al grupo a donde dice la primera luna
	jp entra_sitio		;a3b3   ; entra_sitio: Entra en el sitio donde este el grupo
sale_banco:		; 1, 2, 4 y 5: las rutinas 0, 1, 3 y 4 del banco 1B
	cp 006h		;a3b6
	jp nc,entra_sitio		;a3b8   ; entra_sitio: Entra en el sitio donde este el grupo
	dec a			;a3bb
	ld e,a			;a3bc
	ld bc,00000h		;a3bd
	ld a,01bh		;a3c0
	call 044d5h		;a3c2   ; llama_banco: Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le
	jp entra_sitio		;a3c5   ; entra_sitio: Entra en el sitio donde este el grupo
prepara_sitio:		; Trae el mapa y las letras del sitio
	xor a			;a3c8
	ld (0e934h),a		;a3c9   ; 0xE934 ha muerto o resucitado alguien
	ld (0e938h),a		;a3cc   ; 0xE938 se esta en una pelea
	ld (0e7ech),a		;a3cf   ; 0xE7EC pasos que queda de luz
	ld (0e272h),a		;a3d2   ; 0xE272 pasos que quedan con el tiempo parado
	ld (0e7e3h),a		;a3d5   ; 0xE7E3 piso del calabozo
	ld (0e9b6h),a		;a3d8   ; 0xE9B6 van en barco
	ld (0e936h),a		;a3db   ; 0xE936 los que se cargan persiguen al grupo
	call 05370h		;a3de   ; esconde los sprites
	ld a,(0e114h)		;a3e1   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	call 05fa6h		;a3e4   ; pon_letras: Pone el juego de letras del sitio A, si no estaba
	ld a,(0e113h)		;a3e7   ; 0xE113 lugar
	call 062d9h		;a3ea   ; b01 trae_mapa: Trae el mapa del lugar A a C100, y una copia a D100
	call ordena_muertos		;a3ed   ; ordena_muertos: Los muertos van al final de la fila
	ret			;a3f0
mapa_bucle:		; El bucle de un mapa: el mundo, Ambrosia, pueblos y castillos
	ld a,(0e114h)		;a3f1   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	or a			;a3f4   ; es cero?
	jp nz,mapa_gente		;a3f5   ; mapa_gente: En los demas, su gente
	xor a			;a3f8   ; en el mundo, los monstruos se siembran al azar
	call 08e56h		;a3f9   ; b02 siembra: Reparte monstruos por el mapa
	jp mapa_barco		;a3fc   ; mapa_barco: Si se llega por el agua, en barco
mapa_gente:		; En los demas, su gente
	ld a,(0e113h)		;a3ff   ; 0xE113 lugar
	call 04917h		;a402   ; carga_gente: Trae a la RAM la gente del lugar A
mapa_barco:		; Si se llega por el agua, en barco
	call 07750h		;a405   ; b01 casilla_grupo: La casilla en que se esta
	and 03fh		;a408   ; los seis bits bajos: de 0 a 63
	cp 028h		;a40a
	jp c,mapa_barco_no		;a40c   ; mapa_barco_no: Por tierra
	ld a,001h		;a40f
	jp mapa_puerta		;a411   ; mapa_puerta: Si se llega por una puerta cerrada, abierta
mapa_barco_no:		; Por tierra
	xor a			;a414
mapa_puerta:		; Si se llega por una puerta cerrada, abierta
	ld (0e9b6h),a		;a415   ; 0xE9B6 van en barco
	call 07750h		;a418   ; b01 casilla_grupo: La casilla en que se esta
	cp 0c8h		;a41b   ; compara con 200
	jp nz,mapa_paso		;a41d   ; mapa_paso: Cuantos cuadros dura un paso
	ld a,(0e10eh)		;a420   ; 0xE10E Y
	ld c,a			;a423
	ld b,000h		;a424   ; en 16 bits
	ld hl,0e10dh		;a426   ; 0xE10D X
	ld l,(hl)			;a429
	ld h,000h		;a42a   ; el indice, en 16 bits
	add hl,hl			;a42c   ; x2
	add hl,hl			;a42d   ; x4
	add hl,hl			;a42e   ; x8
	add hl,hl			;a42f   ; x16
	add hl,hl			;a430   ; x32
	add hl,hl			;a431   ; x64
	add hl,bc			;a432   ; 64 por columna: la casilla
	ld bc,0c100h		;a433   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;a436   ; el que toca
	ld (hl),011h		;a437
mapa_paso:		; Cuantos cuadros dura un paso: a caballo, dos; a pie, tres
	ld a,(0e11ah)		;a439   ; 0xE11A van a caballo
	or a			;a43c   ; la casilla 48h: una puerta
	jp z,mapa_paso_3		;a43d   ; mapa_paso_3: Tres
	ld a,(0e9b6h)		;a440   ; 0xE9B6 van en barco
	or a			;a443   ; es cero?
	jp nz,mapa_paso_3		;a444   ; mapa_paso_3: Tres
	ld hl,00002h		;a447
	jp mapa_empieza		;a44a   ; mapa_empieza: Lo pinta
mapa_paso_3:		; Tres
	ld hl,00003h		;a44d
mapa_empieza:		; Lo pinta
	ld a,l			;a450
	ld (0e9b8h),a		;a451   ; 0xE9B8 cuadros por paso
	call 07c92h		;a454   ; b01 coloca_grupo: Pone a los cuatro en el sitio del grupo, y cuenta los vivos
	call 04801h		;a457   ; colores_grupo: Los colores de los cuatro del grupo
	ld a,(0e114h)		;a45a   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 002h		;a45d   ; compara con 2
	jp nc,mapa_pinta		;a45f   ; mapa_pinta: A la pantalla
	call pon_remolino		;a462   ; el remolino, en el mundo y en Ambrosia
mapa_pinta:		; A la pantalla
	ld a,002h		;a465
	call 05a46h		;a467   ; vuelve_mapa: Vuelve a pintar el sitio donde se esta
	xor a			;a46a   ; se enciende
	ld (0e269h),a		;a46b   ; 0xE269 turnos sin moverse
	ld (0e26ch),a		;a46e   ; 0xE26C rumbo del paso que se da
	ld (0e266h),a		;a471   ; 0xE266 rumbo del mando
	ld (0e26bh),a		;a474   ; 0xE26B se atraviesa todo
	ld (0e267h),a		;a477   ; 0xE267 a cero, y no lo lee nadie
	ld (0e9b7h),a		;a47a   ; 0xE9B7 hay un barco en la casilla de delante
	ld hl,00000h		;a47d
	ld (0e876h),hl		;a480   ; 0xE876 con quien se hablo antes
	call 08939h		;a483   ; b02 vacia_vista: Deja libres las fichas de los que se ven
	call 089b3h		;a486   ; b02 carga_vista: Los que entran en lo que se ve, a una ficha libre
	ld a,(0e113h)		;a489   ; 0xE113 lugar
	call 062a9h		;a48c   ; b01 musica_de: La musica del lugar A
	ld (0c000h),a		;a48f   ; 0xC000 musica que se pide
	call 04dc8h		;a492   ; la musica
	call 07d3fh		;a495   ; b01 pinta_grupo: Los cuatro en la pantalla
mapa_vuelta:		; Una vuelta: un cuadro del juego
	xor a			;a498
	ld (0e265h),a		;a499   ; 0xE265 corre arriba o abajo (1 o 2)
	ld (0e264h),a		;a49c   ; 0xE264 corre a los lados (1 o 2)
	ld hl,(0e22fh)		;a49f   ; justo en una casilla?
	ld a,l			;a4a2
	and 00fh		;a4a3
	jp nz,mapa_entre		;a4a5   ; mapa_entre: Entre dos casillas
	ld hl,(0e231h)		;a4a8   ; 0xE231 Y del grupo, en puntos
	ld a,l			;a4ab
	and 00fh		;a4ac
	jp nz,mapa_entre		;a4ae   ; mapa_entre: Entre dos casillas
	ld a,001h		;a4b1
	jp mapa_en_casilla		;a4b3   ; mapa_en_casilla: En una casilla
mapa_entre:		; Entre dos casillas
	xor a			;a4b6
mapa_en_casilla:		; En una casilla
	or a			;a4b7
	jp z,mapa_sigue_paso		;a4b8   ; mapa_sigue_paso: Sigue el paso a medias
	ld hl,(0e22fh)		;a4bb   ; 0xE22F X del grupo, en puntos
	ld b,004h		;a4be
	call 065e8h		;a4c0   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;a4c3
	ld (0e10dh),a		;a4c4   ; 0xE10D X
	ld hl,(0e231h)		;a4c7   ; 0xE231 Y del grupo, en puntos
	ld b,004h		;a4ca
	push af			;a4cc
	call 065e8h		;a4cd   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;a4d0
	ld (0e10eh),a		;a4d1   ; 0xE10E Y
	ld e,a			;a4d4
	pop af			;a4d5
	call que_casilla		;a4d6   ; que_casilla: Lo que pasa al llegar a una casilla
	or a			;a4d9   ; a que da la casilla
	ret nz			;a4da
	xor a			;a4db
	ld (0e9b7h),a		;a4dc   ; 0xE9B7 hay un barco en la casilla de delante
	call 08b19h		;a4df   ; b02 mueve_gente: Mueve a los que se ven
	or a			;a4e2   ; se mueve la gente
	jp nz,mapa_pelea		;a4e3   ; mapa_pelea: Han chocado con alguien
	call vigila_altar		;a4e6   ; vigila_altar: Delante de los altares de Exodus se pelea a cada paso
	or a			;a4e9   ; el ultimo altar esta vigilado
	jp z,mapa_lunas		;a4ea   ; mapa_lunas: Las lunas, un turno de cada cuatro
mapa_pelea:		; Han chocado con alguien
	call 083adh		;a4ed   ; b02 pelea: La pelea, y la vuelta al mapa
	or a			;a4f0   ; que ha dicho?
	ret nz			;a4f1
	ld a,00ah		;a4f2
	ld (0e269h),a		;a4f4   ; 0xE269 turnos sin moverse
mapa_lunas:		; Las lunas, un turno de cada cuatro
	ld a,(0e269h)		;a4f7   ; 0xE269 turnos sin moverse
	or a			;a4fa   ; es cero?
	jp nz,mapa_muertos		;a4fb   ; mapa_muertos: Los muertos, al final de la fila
	ld a,(0e114h)		;a4fe   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	or a			;a501   ; es cero?
	jp nz,mapa_turno		;a502   ; mapa_turno: Pasa un turno
	ld a,(0e268h)		;a505   ; 0xE268 cuenta de turnos
	and 003h		;a508
	jp nz,mapa_turno		;a50a   ; mapa_turno: Pasa un turno
	call mueve_lunas_fase		;a50d   ; mueve_lunas_fase: Pasa a la fase siguiente
mapa_turno:		; Pasa un turno
	call 0855fh		;a510   ; b02 pasa_turno: Un turno
	ld hl,0e268h		;a513   ; 0xE268 cuenta de turnos
	inc (hl)			;a516
mapa_muertos:		; Los muertos, al final de la fila
	ld a,(0e934h)		;a517   ; 0xE934 ha muerto o resucitado alguien
	or a			;a51a   ; es cero?
	jp z,mapa_quedan		;a51b   ; mapa_quedan: Si queda alguno
	call ordena_muertos		;a51e   ; ordena_muertos: Los muertos van al final de la fila
mapa_quedan:		; Si queda alguno
	ld a,(0e933h)		;a521   ; 0xE933 cuantos quedan vivos
	or a			;a524   ; es cero?
	jp nz,mapa_remolino		;a525   ; mapa_remolino: El remolino se mueve
	ld a,007h		;a528
	ret			;a52a
mapa_remolino:		; El remolino se mueve
	ld a,(0e114h)		;a52b   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 002h		;a52e   ; compara con 2
	jp nc,mapa_espera		;a530   ; mapa_espera: Espera una orden o un rumbo
	call mueve_remolino		;a533   ; mueve_remolino: Un paso cada cuatro turnos, si hay agua
mapa_espera:		; Espera una orden o un rumbo
	xor a			;a536
	ld (0e26ch),a		;a537   ; 0xE26C rumbo del paso que se da
	call espera_orden		;a53a   ; espera_orden: Espera a que se toque algo. Quieto no pasan turnos ni se come, pero la
	or a			;a53d   ; que ha dicho?
	ret nz			;a53e
	call 08145h		;a53f   ; b02 boton: El primer boton
	or a			;a542   ; que ha dicho?
	jp z,mapa_mando		;a543   ; mapa_mando: El mando
	call 08321h		;a546   ; el menu
	or a			;a549   ; que ha dicho?
	jp z,mapa_mando		;a54a   ; mapa_mando: El mando
	ret			;a54d
mapa_mando:		; El mando
	call 08175h		;a54e   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	ld (0e266h),a		;a551   ; 0xE266 rumbo del mando
	or a			;a554
	jp z,mapa_fila		;a555   ; mapa_fila: Los de detras, por donde iba el de delante
	ld a,(0e266h)		;a558   ; 0xE266 rumbo del mando
	ld (0e234h),a		;a55b   ; 0xE234 rumbo
	call da_paso		;a55e   ; intenta el paso
	cp 002h		;a561   ; compara con 2
	jp nz,mapa_fila		;a563   ; mapa_fila: Los de detras, por donde iba el de delante
	ld a,001h		;a566   ; 1: se sale del mapa
	ret			;a568
mapa_sigue_paso:		; Sigue el paso a medias
	ld a,(0e266h)		;a569   ; 0xE266 rumbo del mando
	call sigue_paso		;a56c   ; sigue_paso: Los puntos que faltan del paso A
mapa_fila:		; Los de detras, por donde iba el de delante
	ld a,(0e26ch)		;a56f   ; 0xE26C rumbo del paso que se da
	or a			;a572   ; es cero?
	jp z,mapa_mueve		;a573   ; mapa_mueve: Mueve la pantalla y pinta
	call mueve_fila		;a576   ; mueve_fila: Los otros tres van por donde ha ido el de delante
mapa_mueve:		; Mueve la pantalla y pinta
	call 04dc8h		;a579   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	call mueve_pantalla		;a57c   ; mueve_pantalla: Corre la pantalla con el grupo
	call 07d3fh		;a57f   ; b01 pinta_grupo: Los cuatro en la pantalla
	call 08ba9h		;a582   ; b02 pinta_gente: Los que se ven, en la pantalla
	jp mapa_vuelta		;a585   ; mapa_vuelta: Una vuelta
vigila_altar:		; Delante de los altares de Exodus se pelea a cada paso
	ld a,(0e113h)		;a588   ; 0xE113 lugar
	or a			;a58b   ; es cero?
	jp nz,vigila_altar_no		;a58c   ; vigila_altar_no: No es ahi
	ld a,(0e10dh)		;a58f   ; 0xE10D X
	sub 01eh		;a592   ; las cuatro columnas del centro
	cp 004h		;a594
	jp nc,vigila_altar_no		;a596   ; vigila_altar_no: No es ahi
	ld a,(0e10eh)		;a599   ; 0xE10E Y
	sub 00ch		;a59c   ; las filas 12 y 13
	cp 002h		;a59e
	jp nc,vigila_altar_no		;a5a0   ; vigila_altar_no: No es ahi
	ld a,01eh		;a5a3   ; 1Eh: el suelo
	ld (0e93bh),a		;a5a5   ; 0xE93B contra quien es la pelea
	ld a,001h		;a5a8   ; devuelve 1
	ret			;a5aa
vigila_altar_no:		; No es ahi
	xor a			;a5ab   ; devuelve 0
	ret			;a5ac
da_paso:		; Un paso hacia A: 0 si se puede, 1 si no, 2 si se sale del mapa
	push af			;a5ad
	push bc			;a5ae
	ld c,a			;a5af
	ld hl,00003h		;a5b0   ; un sitio de la pila
	add hl,sp			;a5b3
	ld (hl),c			;a5b4   ; lo guarda ahi
	ld a,(0e9b6h)		;a5b5   ; 0xE9B6 van en barco
	or a			;a5b8   ; es cero?
	jp z,da_paso_pie		;a5b9   ; da_paso_pie: A pie
	ld a,c			;a5bc
	call paso_barco		;a5bd   ; paso_barco: Un paso en barco
	jp da_paso_hecho		;a5c0   ; da_paso_hecho: Lo que ha salido
da_paso_pie:		; A pie
	ld a,(0e26bh)		;a5c3   ; 0xE26B se atraviesa todo
	or a			;a5c6   ; es cero?
	jp nz,da_paso_pie_libre		;a5c7   ; da_paso_pie_libre: Se atraviesa todo
	ld a,001h		;a5ca
	jp da_paso_pie_ya		;a5cc   ; da_paso_pie_ya: Prueba
da_paso_pie_libre:		; Se atraviesa todo: E26B no lo pone nadie a uno
	xor a			;a5cf
da_paso_pie_ya:		; Prueba
	ld e,a			;a5d0
	ld a,c			;a5d1
	call paso_pie		;a5d2   ; paso_pie: Un paso a pie
da_paso_hecho:		; Lo que ha salido
	or a			;a5d5   ; que ha dicho?
	jp nz,da_paso_no		;a5d6   ; da_paso_no: No se puede
	ld a,(0e272h)		;a5d9   ; 0xE272 pasos que quedan con el tiempo parado
	or a			;a5dc   ; es cero?
	jp nz,da_paso_bosque		;a5dd   ; da_paso_bosque: Se mueve
	call 089b3h		;a5e0   ; b02 carga_vista: Los que entran en lo que se ve, a una ficha libre
da_paso_bosque:		; Se mueve
	ld hl,00003h		;a5e3   ; un sitio de la pila
	add hl,sp			;a5e6
	ld a,(hl)			;a5e7   ; lo que hay guardado ahi
	ld (0e26ch),a		;a5e8   ; 0xE26C rumbo del paso que se da
	call apunta_rumbo		;a5eb   ; apunta_rumbo: Guarda los rumbos de los tres ultimos pasos
	ld a,(0e7edh)		;a5ee   ; 0xE7ED casilla que se pisa
	dec a			;a5f1
	cp 002h		;a5f2
	jp nc,da_paso_si		;a5f4   ; casillas 1 y 2: el monte bajo
	ld a,002h		;a5f7   ; sonido 2: pisa el monte
	ld (0c001h),a		;a5f9   ; 0xC001 sonido que se pide
da_paso_si:		; Hecho
	xor a			;a5fc
	jp da_paso_fin		;a5fd   ; da_paso_fin: Suelta la pila
da_paso_no:		; No se puede
	push af			;a600
	dec a			;a601   ; era 1?
	jp nz,da_paso_no_fin		;a602   ; da_paso_no_fin: Ya
	ld a,001h		;a605   ; sonido 1: choca
	ld (0c001h),a		;a607   ; 0xC001 sonido que se pide
	ld a,009h		;a60a   ; nueve pasos de espera, mientras se siga empujando
	ld hl,00002h		;a60c   ; un sitio de la pila
	add hl,sp			;a60f
	ld (hl),a			;a610   ; lo guarda ahi
da_paso_no_espera:		; Mientras tanto se sigue moviendo todo
	call 08175h		;a611   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	ld hl,00005h		;a614   ; un sitio de la pila
	add hl,sp			;a617
	ld e,(hl)			;a618
	cp e			;a619
	jp nz,da_paso_no_fin		;a61a   ; da_paso_no_fin: Ya
	ld hl,00002h		;a61d   ; un sitio de la pila
	add hl,sp			;a620
	ld a,(hl)			;a621   ; lo que hay guardado ahi
	dec a			;a622
	ld hl,00002h		;a623   ; un sitio de la pila
	add hl,sp			;a626
	ld (hl),a			;a627   ; lo guarda ahi
	or a			;a628
	jp z,da_paso_no_fin		;a629   ; da_paso_no_fin: Ya
	call 07d3fh		;a62c   ; b01 pinta_grupo: Los cuatro en la pantalla
	call 04dc8h		;a62f   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	call 08ba9h		;a632   ; b02 pinta_gente: Los que se ven, en la pantalla
	call 04765h		;a635   ; espera_paso: Espera a que pasen los cuadros de un paso
	call 05e9dh		;a638   ; mueve_letras: Cada 30 cuadros cambia el dibujo de las letras que se mueven
	jp da_paso_no_espera		;a63b   ; da_paso_no_espera: Mientras tanto se sigue moviendo todo
da_paso_no_fin:		; Ya
	pop af			;a63e
da_paso_fin:		; Suelta la pila
	pop bc			;a63f
	pop bc			;a640
	ret			;a641
espera_orden:		; Espera a que se toque algo. Quieto no pasan turnos ni se come, pero la gente se mueve; a las veinte esperas sale la ventana de estado
	push bc			;a642
	xor a			;a643
	ld hl,00001h		;a644   ; un sitio de la pila
	add hl,sp			;a647
	ld (hl),a			;a648   ; lo guarda ahi
	ld hl,00000h		;a649   ; un sitio de la pila
	add hl,sp			;a64c
	ld (hl),a			;a64d   ; lo guarda ahi
espera_orden_mira:		; Mando y botones
	call 08175h		;a64e   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	or a			;a651   ; que ha dicho?
	jp nz,espera_orden_ya		;a652   ; espera_orden_ya: Se ha tocado algo
	call 08145h		;a655   ; b02 boton: El primer boton
	or a			;a658   ; que ha dicho?
	jp nz,espera_orden_ya		;a659   ; espera_orden_ya: Se ha tocado algo
	call 08149h		;a65c   ; b02 boton_estado: El segundo boton, solo al apretarlo
	or a			;a65f   ; que ha dicho?
	jp nz,espera_orden_ya		;a660   ; espera_orden_ya: Se ha tocado algo
	ld hl,00001h		;a663   ; un sitio de la pila
	add hl,sp			;a666
	ld a,(hl)			;a667   ; lo que hay guardado ahi
	or a			;a668   ; es cero?
	jp nz,espera_orden_sigue		;a669   ; espera_orden_sigue: El agua y el fuego se mueven
	call 07d3fh		;a66c   ; b01 pinta_grupo: Los cuatro en la pantalla
	call 04dc8h		;a66f   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	call 08ba9h		;a672   ; b02 pinta_gente: Los que se ven, en la pantalla
	ld a,(0e269h)		;a675   ; 0xE269 turnos sin moverse
	inc a			;a678
	ld (0e269h),a		;a679   ; diez esperas: vuelve, y los demas se mueven aunque el grupo no
	cp 00ah		;a67c
	jp nz,espera_orden_ventana		;a67e   ; espera_orden_ventana: Con veinte
	xor a			;a681
	jp espera_orden_sale		;a682   ; espera_orden_sale: Fuera
espera_orden_ventana:		; Con veinte
	ld a,(0e269h)		;a685   ; 0xE269 turnos sin moverse
	cp 014h		;a688   ; compara con 20
	jp c,espera_orden_sigue		;a68a   ; espera_orden_sigue: El agua y el fuego se mueven
	ld a,001h		;a68d
	ld hl,00001h		;a68f   ; un sitio de la pila
	add hl,sp			;a692
	ld (hl),a			;a693   ; lo guarda ahi
	call 0519eh		;a694   ; ventana_grupo: Abre
espera_orden_sigue:		; El agua y el fuego se mueven
	call 04765h		;a697   ; espera_paso: Espera a que pasen los cuadros de un paso
	call 05e9dh		;a69a   ; mueve_letras: Cada 30 cuadros cambia el dibujo de las letras que se mueven
	ld bc,00000h		;a69d
	ld e,001h		;a6a0
	ld a,019h		;a6a2
	call 044d5h		;a6a4   ; llama_banco: Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le
	ld hl,00000h		;a6a7   ; un sitio de la pila
	add hl,sp			;a6aa
	ld (hl),a			;a6ab   ; lo guarda ahi
	or a			;a6ac
	jp z,espera_orden_mira		;a6ad   ; espera_orden_mira: Mando y botones
espera_orden_ya:		; Se ha tocado algo
	ld hl,00001h		;a6b0   ; un sitio de la pila
	add hl,sp			;a6b3
	ld a,(hl)			;a6b4   ; lo que hay guardado ahi
	or a			;a6b5   ; es cero?
	jp z,espera_orden_fin		;a6b6   ; espera_orden_fin: Cuenta nueva
	xor a			;a6b9
	call 0519eh		;a6ba   ; ventana_grupo: Abre
espera_orden_fin:		; Cuenta nueva
	xor a			;a6bd
	ld (0e269h),a		;a6be   ; 0xE269 turnos sin moverse
	ld hl,00000h		;a6c1   ; un sitio de la pila
	add hl,sp			;a6c4
	ld a,(hl)			;a6c5   ; lo que hay guardado ahi
espera_orden_sale:		; Fuera
	pop bc			;a6c6
	ret			;a6c7

; ----------------------------------------------------------------------
; DATOS t_clase_puerta: A que clase de sitio lleva cada casilla de entrada
;   (13h a 19h)
;   0xa6c8..0xa6cf  (7 bytes)
DATA_t_clase_puerta:
	defb 002h,003h,000h,000h,000h,004h,005h	; a6c8

; ======================================================================
; CODIGO 0xa6cf..0xa7d8  (265 bytes)
; ======================================================================


que_casilla:		; Lo que pasa al llegar a una casilla
	ld c,e			;a6cf
	ld b,000h		;a6d0   ; en 16 bits
	ld l,a			;a6d2
	ld h,000h		;a6d3   ; el indice, en 16 bits
	add hl,hl			;a6d5   ; x2
	add hl,hl			;a6d6   ; x4
	add hl,hl			;a6d7   ; x8
	add hl,hl			;a6d8   ; x16
	add hl,hl			;a6d9   ; x32
	add hl,hl			;a6da   ; x64
	add hl,bc			;a6db   ; 64 por columna: la casilla
	ld bc,0c100h		;a6dc   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;a6df   ; el que toca
	ld a,(hl)			;a6e0
	and 03fh		;a6e1   ; los seis bits bajos: de 0 a 63
	ld e,a			;a6e3
	ld a,e			;a6e4
	ld (0e7edh),a		;a6e5   ; las casillas 13h a 19h son entradas
	sub 013h		;a6e8
	cp 007h		;a6ea
	jp nc,que_casilla_luna		;a6ec   ; que_casilla_luna: 24h
	ld a,e			;a6ef
	sub 013h		;a6f0
	ld l,a			;a6f2
	ld h,000h		;a6f3   ; el indice, en 16 bits
	ld bc,0a6c8h		;a6f5
	add hl,bc			;a6f8
	ld a,(hl)			;a6f9
	ld (0e26eh),a		;a6fa   ; 0xE26E clase del sitio al que se entra
	ld a,(0e26dh)		;a6fd   ; 0xE26D acaba de salir de un sitio
	or a			;a700   ; es cero?
	jp z,que_casilla_entra		;a701   ; que_casilla_entra: Entra
	ld hl,00000h		;a704
	jp que_casilla_ya		;a707   ; que_casilla_ya: 0 si acaba de salir de ahi
que_casilla_entra:		; Entra
	ld hl,00002h		;a70a
que_casilla_ya:		; 0 si acaba de salir de ahi
	ld a,l			;a70d
	ret			;a70e
que_casilla_luna:		; 24h: una puerta de la luna
	ld a,e			;a70f
	cp 024h		;a710
	jp nz,que_casilla_remolino		;a712   ; que_casilla_remolino: 23h
	call puerta_luna		;a715   ; puerta_luna: La puerta de la luna
	ret			;a718
que_casilla_remolino:		; 23h: el remolino
	ld a,e			;a719
	cp 023h		;a71a
	jp nz,que_casilla_barco		;a71c   ; que_casilla_barco: Ha subido a un barco?
	call remolino		;a71f   ; remolino: Se los traga el remolino
	ret			;a722
que_casilla_barco:		; Ha subido a un barco?
	ld a,(0e9b7h)		;a723   ; 0xE9B7 hay un barco en la casilla de delante
	or a			;a726   ; es cero?
	jp z,que_casilla_nada		;a727   ; que_casilla_nada: Nada
	ld a,(0e10eh)		;a72a   ; 0xE10E Y
	ld e,a			;a72d
	ld a,(0e10dh)		;a72e   ; 0xE10D X
	call 088fbh		;a731   ; b02 busca_en: La ficha de quien esta en X = A, Y = E
	push hl			;a734
	inc hl			;a735
	ld a,(hl)			;a736
	pop hl			;a737
	cp 005h		;a738
	jp nz,que_casilla_nada		;a73a   ; que_casilla_nada: Nada
	call sube_barco		;a73d   ; sube_barco: Sube al barco
que_casilla_nada:		; Nada
	xor a			;a740
	ld (0e26dh),a		;a741   ; 0xE26D acaba de salir de un sitio
	ret			;a744
puerta_luna:		; La puerta de la luna: 3
	ld a,00eh		;a745   ; sonido 14: puerta de la luna
	ld (0c001h),a		;a747   ; 0xC001 sonido que se pide
	ld a,001h		;a74a
	call 087dah		;a74c   ; b02 destello: La pantalla se pone blanca A veces
	ld a,003h		;a74f
	ret			;a751
sube_barco:		; Sube al barco
	call 08e47h		;a752   ; el barco deja de ser uno mas
	ld a,001h		;a755
	ld (0e9b6h),a		;a757   ; 0xE9B6 van en barco
	ld a,003h		;a75a
	ld (0e9b8h),a		;a75c   ; 0xE9B8 cuadros por paso
	call 07c92h		;a75f   ; b01 coloca_grupo: Pone a los cuatro en el sitio del grupo, y cuenta los vivos
	ld a,001h		;a762
	call 07d7ch		;a764   ; b01 esconde_del_grupo: El A, fuera de la pantalla
	ld a,002h		;a767   ; los otros tres no se ven
	call 07d7ch		;a769   ; b01 esconde_del_grupo: El A, fuera de la pantalla
	ld a,003h		;a76c
	call 07d7ch		;a76e   ; b01 esconde_del_grupo: El A, fuera de la pantalla
	ld a,(0e113h)		;a771   ; 0xE113 lugar
	call 062a9h		;a774   ; b01 musica_de: La musica del lugar A
	ld (0c000h),a		;a777   ; 0xC000 musica que se pide
	ret			;a77a
baja_barco:		; Baja del barco
	push af			;a77b
	xor a			;a77c
	ld (0e9b6h),a		;a77d   ; 0xE9B6 van en barco
	ld hl,0e11ah		;a780   ; 0xE11A van a caballo
	ld a,003h		;a783
	sub (hl)			;a785
	ld (0e9b8h),a		;a786   ; 0xE9B8 cuadros por paso
	ld a,(0e10dh)		;a789   ; 0xE10D X
	ld (0e87ch),a		;a78c   ; se queda donde esta
	ld a,(0e10eh)		;a78f   ; 0xE10E Y
	ld (0e87dh),a		;a792   ; 0xE87D Y del barco
	ld a,(0e114h)		;a795   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 002h		;a798   ; compara con 2
	jp nc,baja_barco_pon		;a79a   ; baja_barco_pon: El barco, a la vista
	call 089a6h		;a79d   ; b02 guarda_barco: Donde se queda
baja_barco_pon:		; El barco, a la vista
	call 08a2fh		;a7a0   ; b02 mete_barco: Mete el barco, echando a otro si hace falta
	call 04801h		;a7a3   ; colores_grupo: Los colores de los cuatro del grupo
	call 07c92h		;a7a6   ; los cuatro, en fila otra vez
	pop af			;a7a9
	ld (0e24ch),a		;a7aa   ; 0xE24C rumbo del cuarto
	ld (0e244h),a		;a7ad   ; 0xE244 rumbo del tercero
	ld (0e23ch),a		;a7b0   ; 0xE23C rumbo del segundo
	ld (0e234h),a		;a7b3   ; 0xE234 rumbo
	ld a,(0e113h)		;a7b6   ; 0xE113 lugar
	call 062a9h		;a7b9   ; b01 musica_de: La musica del lugar A
	ld (0c000h),a		;a7bc   ; 0xC000 musica que se pide
	ret			;a7bf
apunta_rumbo:		; Guarda los rumbos de los tres ultimos pasos
	push af			;a7c0
	ld a,(0e259h)		;a7c1   ; 0xE259 rumbo de antes de ese
	ld (0e25ah),a		;a7c4   ; 0xE25A el mas viejo
	ld a,(0e258h)		;a7c7   ; 0xE258 rumbo de antes
	ld (0e259h),a		;a7ca   ; 0xE259 rumbo de antes de ese
	ld a,(0e257h)		;a7cd   ; 0xE257 los tres ultimos rumbos: por ellos va la fila
	ld (0e258h),a		;a7d0   ; 0xE258 rumbo de antes
	pop af			;a7d3
	ld (0e257h),a		;a7d4   ; 0xE257 los tres ultimos rumbos: por ellos va la fila
	ret			;a7d7

; ----------------------------------------------------------------------
; DATOS t_dx_punto: Un punto en X por rumbo, en palabras
;   0xa7d8..0xa7ea  (18 bytes)
DATA_t_dx_punto:
	defb 000h,000h	; a7d8
	defb 000h,000h	; a7da
	defb 000h,000h	; a7dc
	defb 001h,000h	; a7de
	defb 000h,000h	; a7e0
	defb 000h,000h	; a7e2
	defb 000h,000h	; a7e4
	defb 0ffh,0ffh	; a7e6
	defb 000h,000h	; a7e8

; ----------------------------------------------------------------------
; DATOS t_dy_punto: Y en Y
;   0xa7ea..0xa7fc  (18 bytes)
DATA_t_dy_punto:
	defb 000h,000h	; a7ea
	defb 0ffh,0ffh	; a7ec
	defb 000h,000h	; a7ee
	defb 000h,000h	; a7f0
	defb 000h,000h	; a7f2
	defb 001h,000h	; a7f4
	defb 000h,000h	; a7f6
	defb 000h,000h	; a7f8
	defb 000h,000h	; a7fa

; ----------------------------------------------------------------------
; DATOS t_dx_casilla: Una casilla en X por rumbo
;   0xa7fc..0xa805  (9 bytes)
DATA_t_dx_casilla:
	defb 000h,000h,000h,001h,000h,000h,000h,0ffh,000h	; a7fc  .........

; ----------------------------------------------------------------------
; DATOS t_dy_casilla: Y en Y
;   0xa805..0xa80e  (9 bytes)
DATA_t_dy_casilla:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h	; a805  .........

; ----------------------------------------------------------------------
; DATOS t_corre: Hacia donde corre la pantalla por rumbo
;   0xa80e..0xa817  (9 bytes)
DATA_t_corre:
	defb 000h,002h,000h,001h,000h,001h,000h,002h,000h	; a80e  .........

; ======================================================================
; CODIGO 0xa817..0xb26c  (2645 bytes)
; ======================================================================


paso_barco:		; Un paso en barco
	push af			;a817
	push bc			;a818
	ld hl,00003h		;a819   ; un sitio de la pila
	add hl,sp			;a81c
	ld (hl),a			;a81d   ; lo guarda ahi
	ld l,a			;a81e
	ld h,000h		;a81f   ; el indice, en 16 bits
	ld bc,0a7fch		;a821
	add hl,bc			;a824
	ld e,(hl)			;a825
	inc e			;a826   ; es cero?
	dec e			;a827
	jp z,paso_barco_y		;a828   ; paso_barco_y: Arriba o abajo
	ld a,(0e10dh)		;a82b   ; 0xE10D X
	add a,e			;a82e
	ld hl,00000h		;a82f   ; un sitio de la pila
	add hl,sp			;a832
	ld (hl),a			;a833   ; lo guarda ahi
	cp 040h		;a834   ; se sale por el borde
	jp c,paso_barco_mira		;a836   ; paso_barco_mira: Que hay ahi
	ld a,(0e25bh)		;a839   ; 0xE25B el mapa da la vuelta
	or a			;a83c   ; es cero?
	jp z,paso_barco_fuera		;a83d   ; paso_barco_fuera: Fuera del mapa
	ld hl,00000h		;a840   ; un sitio de la pila
	add hl,sp			;a843
	ld a,(hl)			;a844   ; lo que hay guardado ahi
	and 03fh		;a845   ; los seis bits bajos: de 0 a 63
	ld hl,00000h		;a847   ; un sitio de la pila
	add hl,sp			;a84a
	ld (hl),a			;a84b   ; lo guarda ahi
	jp paso_barco_mira		;a84c   ; paso_barco_mira: Que hay ahi
paso_barco_fuera:		; Fuera del mapa
	ld a,002h		;a84f
	jp paso_barco_fin		;a851   ; paso_barco_fin: Suelta la pila
paso_barco_mira:		; Que hay ahi
	push af			;a854
	ld a,(0e10eh)		;a855   ; 0xE10E Y
	ld e,a			;a858
	pop af			;a859
	call 088fbh		;a85a   ; b02 busca_en: La ficha de quien esta en X = A, Y = E
	ld a,l			;a85d
	or h			;a85e
	jp z,paso_barco_suelo		;a85f   ; paso_barco_suelo: El suelo
	ld a,001h		;a862   ; hay otro barco o un monstruo
	jp paso_barco_fin		;a864   ; paso_barco_fin: Suelta la pila
paso_barco_suelo:		; El suelo
	ld a,(0e10eh)		;a867   ; 0xE10E Y
	ld e,a			;a86a
	ld hl,00000h		;a86b   ; un sitio de la pila
	add hl,sp			;a86e
	ld a,(hl)			;a86f   ; lo que hay guardado ahi
	call agua_o_tierra		;a870   ; agua_o_tierra: Para el barco
	cp 001h		;a873   ; compara con 1
	jp nz,paso_barco_tierra		;a875   ; tierra que no se puede pisar
	ld a,001h		;a878
	jp paso_barco_fin		;a87a   ; paso_barco_fin: Suelta la pila
paso_barco_tierra:		; Tierra
	cp 002h		;a87d
	jp nz,paso_barco_mueve		;a87f   ; paso_barco_mueve: Se mueve
	ld hl,00003h		;a882   ; desembarca
	add hl,sp			;a885
	ld a,(hl)			;a886   ; lo que hay guardado ahi
	call baja_barco		;a887   ; baja_barco: Baja del barco
paso_barco_mueve:		; Se mueve
	ld hl,00003h		;a88a   ; un sitio de la pila
	add hl,sp			;a88d
	ld a,(hl)			;a88e   ; lo que hay guardado ahi
	ld l,a			;a88f
	ld h,000h		;a890   ; el indice, en 16 bits
	add hl,hl			;a892   ; x2: dos bytes por entrada
	ld bc,0a7d8h		;a893
	add hl,bc			;a896
	push af			;a897
	ld a,(hl)			;a898   ; la palabra a la que apunta
	inc hl			;a899
	ld h,(hl)			;a89a
	ld l,a			;a89b   ; en HL
	ld a,(0e26ah)		;a89c   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;a89f
	call 065f7h		;a8a0   ; b01 por_2n_16: HL por 2 elevado a B
	ex de,hl			;a8a3
	ld hl,(0e22fh)		;a8a4   ; 0xE22F X del grupo, en puntos
	add hl,de			;a8a7
	ld a,h			;a8a8
	and 003h		;a8a9
	ld h,a			;a8ab
	ld (0e22fh),hl		;a8ac   ; 0xE22F X del grupo, en puntos
	pop af			;a8af
	ld l,a			;a8b0
	ld h,000h		;a8b1   ; el indice, en 16 bits
	ld bc,0a80eh		;a8b3
	add hl,bc			;a8b6
	ld a,(hl)			;a8b7
	ld (0e264h),a		;a8b8   ; 0xE264 corre a los lados (1 o 2)
	xor a			;a8bb
	jp paso_barco_fin		;a8bc   ; paso_barco_fin: Suelta la pila
paso_barco_y:		; Arriba o abajo
	ld l,a			;a8bf
	ld h,000h		;a8c0   ; el indice, en 16 bits
	ld bc,0a805h		;a8c2
	add hl,bc			;a8c5
	ld e,(hl)			;a8c6
	inc e			;a8c7   ; es cero?
	dec e			;a8c8
	jp z,paso_barco_nada		;a8c9   ; paso_barco_nada: No se ha pedido nada
	ld a,(0e10eh)		;a8cc   ; 0xE10E Y
	add a,e			;a8cf
	ld e,a			;a8d0
	ld a,e			;a8d1
	cp 040h		;a8d2
	jp c,paso_barco_mira_y		;a8d4   ; paso_barco_mira_y: Que hay
	ld a,(0e25bh)		;a8d7   ; 0xE25B el mapa da la vuelta
	or a			;a8da   ; es cero?
	jp z,paso_barco_fuera_y		;a8db   ; paso_barco_fuera_y: Fuera
	ld a,e			;a8de
	and 03fh		;a8df   ; los seis bits bajos: de 0 a 63
	ld e,a			;a8e1
	jp paso_barco_mira_y		;a8e2   ; paso_barco_mira_y: Que hay
paso_barco_fuera_y:		; Fuera
	ld a,002h		;a8e5
	jp paso_barco_fin		;a8e7   ; paso_barco_fin: Suelta la pila
paso_barco_mira_y:		; Que hay
	ld a,(0e10dh)		;a8ea   ; 0xE10D X
	push de			;a8ed
	call 088fbh		;a8ee   ; b02 busca_en: La ficha de quien esta en X = A, Y = E
	pop de			;a8f1
	ld a,l			;a8f2
	or h			;a8f3
	jp z,paso_barco_suelo_y		;a8f4   ; paso_barco_suelo_y: El suelo
	ld a,001h		;a8f7
	jp paso_barco_fin		;a8f9   ; paso_barco_fin: Suelta la pila
paso_barco_suelo_y:		; El suelo
	ld a,(0e10dh)		;a8fc   ; 0xE10D X
	call agua_o_tierra		;a8ff   ; agua_o_tierra: Para el barco
	cp 001h		;a902   ; compara con 1
	jp nz,paso_barco_tierra_y		;a904   ; paso_barco_tierra_y: Tierra
	ld a,001h		;a907
	jp paso_barco_fin		;a909   ; paso_barco_fin: Suelta la pila
paso_barco_tierra_y:		; Tierra
	cp 002h		;a90c
	jp nz,paso_barco_mueve_y		;a90e   ; paso_barco_mueve_y: Se mueve
	ld hl,00003h		;a911   ; un sitio de la pila
	add hl,sp			;a914
	ld a,(hl)			;a915   ; lo que hay guardado ahi
	call baja_barco		;a916   ; baja_barco: Baja del barco
paso_barco_mueve_y:		; Se mueve
	ld hl,00003h		;a919   ; un sitio de la pila
	add hl,sp			;a91c
	ld a,(hl)			;a91d   ; lo que hay guardado ahi
	ld l,a			;a91e
	ld h,000h		;a91f   ; el indice, en 16 bits
	add hl,hl			;a921   ; x2: dos bytes por entrada
	ld bc,0a7eah		;a922
	add hl,bc			;a925
	push af			;a926
	ld a,(hl)			;a927   ; la palabra a la que apunta
	inc hl			;a928
	ld h,(hl)			;a929
	ld l,a			;a92a   ; en HL
	ld a,(0e26ah)		;a92b   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;a92e
	call 065f7h		;a92f   ; b01 por_2n_16: HL por 2 elevado a B
	ex de,hl			;a932
	ld hl,(0e231h)		;a933   ; 0xE231 Y del grupo, en puntos
	add hl,de			;a936
	ld a,h			;a937
	and 003h		;a938
	ld h,a			;a93a
	ld (0e231h),hl		;a93b   ; 0xE231 Y del grupo, en puntos
	pop af			;a93e
	ld l,a			;a93f
	ld h,000h		;a940   ; el indice, en 16 bits
	ld bc,0a80eh		;a942
	add hl,bc			;a945
	ld a,(hl)			;a946
	ld (0e265h),a		;a947   ; 0xE265 corre arriba o abajo (1 o 2)
	xor a			;a94a
	jp paso_barco_fin		;a94b   ; paso_barco_fin: Suelta la pila
paso_barco_nada:		; No se ha pedido nada: 3
	ld a,003h		;a94e
paso_barco_fin:		; Suelta la pila
	pop bc			;a950
	pop bc			;a951
	ret			;a952
paso_pie:		; Un paso a pie: E = 1, mirando si se puede
	push af			;a953
	push de			;a954
	push bc			;a955
	ld hl,00002h		;a956   ; un sitio de la pila
	add hl,sp			;a959
	ld (hl),e			;a95a   ; lo guarda ahi
	ld hl,00005h		;a95b   ; un sitio de la pila
	add hl,sp			;a95e
	ld (hl),a			;a95f   ; lo guarda ahi
	ld l,a			;a960
	ld h,000h		;a961   ; el indice, en 16 bits
	ld bc,0a7fch		;a963
	add hl,bc			;a966
	ld e,(hl)			;a967
	inc e			;a968   ; es cero?
	dec e			;a969
	jp z,paso_pie_y		;a96a   ; paso_pie_y: Arriba o abajo
	ld a,(0e10dh)		;a96d   ; 0xE10D X
	add a,e			;a970
	ld hl,00000h		;a971   ; un sitio de la pila
	add hl,sp			;a974
	ld (hl),a			;a975   ; lo guarda ahi
	cp 040h		;a976
	jp c,paso_pie_mira		;a978   ; paso_pie_mira: Que hay ahi
	ld a,(0e25bh)		;a97b   ; 0xE25B el mapa da la vuelta
	or a			;a97e   ; es cero?
	jp z,paso_pie_fuera		;a97f   ; paso_pie_fuera: Fuera del mapa
	ld hl,00000h		;a982   ; un sitio de la pila
	add hl,sp			;a985
	ld a,(hl)			;a986   ; lo que hay guardado ahi
	and 03fh		;a987   ; los seis bits bajos: de 0 a 63
	ld hl,00000h		;a989   ; un sitio de la pila
	add hl,sp			;a98c
	ld (hl),a			;a98d   ; lo guarda ahi
	jp paso_pie_mira		;a98e   ; paso_pie_mira: Que hay ahi
paso_pie_fuera:		; Fuera del mapa
	ld a,002h		;a991
	jp paso_pie_fin		;a993   ; paso_pie_fin: Suelta la pila
paso_pie_mira:		; Que hay ahi
	ld hl,00002h		;a996   ; un sitio de la pila
	add hl,sp			;a999
	ld a,(hl)			;a99a   ; lo que hay guardado ahi
	or a			;a99b   ; es cero?
	jp z,paso_pie_mueve		;a99c   ; paso_pie_mueve: Se mueve
	ld a,(0e10eh)		;a99f   ; 0xE10E Y
	ld e,a			;a9a2
	ld hl,00000h		;a9a3   ; un sitio de la pila
	add hl,sp			;a9a6
	ld a,(hl)			;a9a7   ; lo que hay guardado ahi
	call 088fbh		;a9a8   ; b02 busca_en: La ficha de quien esta en X = A, Y = E
	ld a,l			;a9ab
	or h			;a9ac
	jp z,paso_pie_suelo		;a9ad   ; paso_pie_suelo: El suelo
	inc hl			;a9b0
	ld a,(hl)			;a9b1
	cp 005h		;a9b2   ; 5: un barco, se puede subir
	jp z,paso_pie_barco		;a9b4   ; paso_pie_barco: Un barco
	ld a,001h		;a9b7
	jp paso_pie_fin		;a9b9   ; paso_pie_fin: Suelta la pila
paso_pie_barco:		; Un barco
	ld a,001h		;a9bc
	ld (0e9b7h),a		;a9be   ; 0xE9B7 hay un barco en la casilla de delante
	jp paso_pie_mueve		;a9c1   ; paso_pie_mueve: Se mueve
paso_pie_suelo:		; El suelo
	ld a,(0e10eh)		;a9c4   ; 0xE10E Y
	ld e,a			;a9c7
	ld hl,00000h		;a9c8   ; un sitio de la pila
	add hl,sp			;a9cb
	ld a,(hl)			;a9cc   ; lo que hay guardado ahi
	call no_se_pisa		;a9cd   ; no_se_pisa: El bit 7 de la casilla X = A, Y = E
	or a			;a9d0   ; bit 7 de la casilla: no se pisa
	jp z,paso_pie_mueve		;a9d1   ; paso_pie_mueve: Se mueve
	ld a,001h		;a9d4
	jp paso_pie_fin		;a9d6   ; paso_pie_fin: Suelta la pila
paso_pie_mueve:		; Se mueve
	ld hl,00005h		;a9d9   ; un sitio de la pila
	add hl,sp			;a9dc
	ld a,(hl)			;a9dd   ; lo que hay guardado ahi
	ld l,a			;a9de
	ld h,000h		;a9df   ; el indice, en 16 bits
	add hl,hl			;a9e1   ; x2: dos bytes por entrada
	ld bc,0a7d8h		;a9e2
	add hl,bc			;a9e5
	push af			;a9e6
	ld a,(hl)			;a9e7   ; la palabra a la que apunta
	inc hl			;a9e8
	ld h,(hl)			;a9e9
	ld l,a			;a9ea   ; en HL
	ld a,(0e26ah)		;a9eb   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;a9ee
	call 065f7h		;a9ef   ; b01 por_2n_16: HL por 2 elevado a B
	ex de,hl			;a9f2
	ld hl,(0e22fh)		;a9f3   ; 0xE22F X del grupo, en puntos
	add hl,de			;a9f6
	ld a,h			;a9f7
	and 003h		;a9f8
	ld h,a			;a9fa
	ld (0e22fh),hl		;a9fb   ; 0xE22F X del grupo, en puntos
	pop af			;a9fe
	ld l,a			;a9ff
	ld h,000h		;aa00   ; el indice, en 16 bits
	ld bc,0a80eh		;aa02
	add hl,bc			;aa05
	ld a,(hl)			;aa06
	ld (0e264h),a		;aa07   ; 0xE264 corre a los lados (1 o 2)
	xor a			;aa0a
	jp paso_pie_fin		;aa0b   ; paso_pie_fin: Suelta la pila
paso_pie_y:		; Arriba o abajo
	ld l,a			;aa0e
	ld h,000h		;aa0f   ; el indice, en 16 bits
	ld bc,0a805h		;aa11
	add hl,bc			;aa14
	ld e,(hl)			;aa15
	inc e			;aa16   ; es cero?
	dec e			;aa17
	jp z,paso_pie_nada		;aa18   ; paso_pie_nada: No se ha pedido nada
	ld a,(0e10eh)		;aa1b   ; 0xE10E Y
	add a,e			;aa1e
	ld e,a			;aa1f
	ld hl,00001h		;aa20   ; un sitio de la pila
	add hl,sp			;aa23
	ld (hl),e			;aa24   ; lo guarda ahi
	ld a,e			;aa25
	cp 040h		;aa26
	jp c,paso_pie_mira_y		;aa28   ; paso_pie_mira_y: Que hay
	ld a,(0e25bh)		;aa2b   ; 0xE25B el mapa da la vuelta
	or a			;aa2e   ; es cero?
	jp z,paso_pie_fuera_y		;aa2f   ; paso_pie_fuera_y: Fuera
	ld a,e			;aa32
	and 03fh		;aa33   ; los seis bits bajos: de 0 a 63
	ld e,a			;aa35
	ld hl,00001h		;aa36   ; un sitio de la pila
	add hl,sp			;aa39
	ld (hl),e			;aa3a   ; lo guarda ahi
	jp paso_pie_mira_y		;aa3b   ; paso_pie_mira_y: Que hay
paso_pie_fuera_y:		; Fuera
	ld a,002h		;aa3e
	jp paso_pie_fin		;aa40   ; paso_pie_fin: Suelta la pila
paso_pie_mira_y:		; Que hay
	ld hl,00002h		;aa43   ; un sitio de la pila
	add hl,sp			;aa46
	ld a,(hl)			;aa47   ; lo que hay guardado ahi
	or a			;aa48   ; es cero?
	jp z,paso_pie_mueve_y		;aa49   ; paso_pie_mueve_y: Se mueve
	ld a,(0e10dh)		;aa4c   ; 0xE10D X
	call 088fbh		;aa4f   ; b02 busca_en: La ficha de quien esta en X = A, Y = E
	ld a,l			;aa52
	or h			;aa53
	jp z,paso_pie_suelo_y		;aa54   ; paso_pie_suelo_y: El suelo
	inc hl			;aa57
	ld a,(hl)			;aa58
	cp 005h		;aa59
	jp z,paso_pie_barco_y		;aa5b   ; paso_pie_barco_y: Un barco
	ld a,001h		;aa5e
	jp paso_pie_fin		;aa60   ; paso_pie_fin: Suelta la pila
paso_pie_barco_y:		; Un barco
	ld a,001h		;aa63
	ld (0e9b7h),a		;aa65   ; 0xE9B7 hay un barco en la casilla de delante
	jp paso_pie_mueve_y		;aa68   ; paso_pie_mueve_y: Se mueve
paso_pie_suelo_y:		; El suelo
	ld hl,00001h		;aa6b   ; un sitio de la pila
	add hl,sp			;aa6e
	ld a,(hl)			;aa6f   ; lo que hay guardado ahi
	ld e,a			;aa70
	ld a,(0e10dh)		;aa71   ; 0xE10D X
	call no_se_pisa		;aa74   ; no_se_pisa: El bit 7 de la casilla X = A, Y = E
	or a			;aa77   ; que ha dicho?
	jp z,paso_pie_mueve_y		;aa78   ; paso_pie_mueve_y: Se mueve
	ld a,001h		;aa7b
	jp paso_pie_fin		;aa7d   ; paso_pie_fin: Suelta la pila
paso_pie_mueve_y:		; Se mueve
	ld hl,00005h		;aa80   ; un sitio de la pila
	add hl,sp			;aa83
	ld a,(hl)			;aa84   ; lo que hay guardado ahi
	ld l,a			;aa85
	ld h,000h		;aa86   ; el indice, en 16 bits
	add hl,hl			;aa88   ; x2: dos bytes por entrada
	ld bc,0a7eah		;aa89
	add hl,bc			;aa8c
	push af			;aa8d
	ld a,(hl)			;aa8e   ; la palabra a la que apunta
	inc hl			;aa8f
	ld h,(hl)			;aa90
	ld l,a			;aa91   ; en HL
	ld a,(0e26ah)		;aa92   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;aa95
	call 065f7h		;aa96   ; b01 por_2n_16: HL por 2 elevado a B
	ex de,hl			;aa99
	ld hl,(0e231h)		;aa9a   ; 0xE231 Y del grupo, en puntos
	add hl,de			;aa9d
	ld a,h			;aa9e
	and 003h		;aa9f
	ld h,a			;aaa1
	ld (0e231h),hl		;aaa2   ; 0xE231 Y del grupo, en puntos
	pop af			;aaa5
	ld l,a			;aaa6
	ld h,000h		;aaa7   ; el indice, en 16 bits
	ld bc,0a80eh		;aaa9
	add hl,bc			;aaac
	ld a,(hl)			;aaad
	ld (0e265h),a		;aaae   ; 0xE265 corre arriba o abajo (1 o 2)
	xor a			;aab1
	jp paso_pie_fin		;aab2   ; paso_pie_fin: Suelta la pila
paso_pie_nada:		; No se ha pedido nada
	ld a,003h		;aab5
paso_pie_fin:		; Suelta la pila
	pop bc			;aab7
	pop bc			;aab8
	pop bc			;aab9
	ret			;aaba
no_se_pisa:		; El bit 7 de la casilla X = A, Y = E
	push af			;aabb
	ld a,e			;aabc
	and 03fh		;aabd   ; los seis bits bajos: de 0 a 63
	ld c,a			;aabf
	ld b,000h		;aac0   ; en 16 bits
	pop af			;aac2
	and 03fh		;aac3   ; los seis bits bajos: de 0 a 63
	ld l,a			;aac5
	ld h,000h		;aac6   ; el indice, en 16 bits
	add hl,hl			;aac8   ; x2
	add hl,hl			;aac9   ; x4
	add hl,hl			;aaca   ; x8
	add hl,hl			;aacb   ; x16
	add hl,hl			;aacc   ; x32
	add hl,hl			;aacd   ; x64
	add hl,bc			;aace   ; 64 por columna: la casilla
	ld bc,0c100h		;aacf   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;aad2   ; el que toca
	ld a,(hl)			;aad3
	and 080h		;aad4
	ret			;aad6
agua_o_tierra:		; Para el barco: 0 agua, 1 no se puede, 2 se desembarca
	push af			;aad7
	ld a,e			;aad8
	and 03fh		;aad9   ; los seis bits bajos: de 0 a 63
	ld c,a			;aadb
	ld b,000h		;aadc   ; en 16 bits
	pop af			;aade
	and 03fh		;aadf   ; los seis bits bajos: de 0 a 63
	ld l,a			;aae1
	ld h,000h		;aae2   ; el indice, en 16 bits
	add hl,hl			;aae4   ; x2
	add hl,hl			;aae5   ; x4
	add hl,hl			;aae6   ; x8
	add hl,hl			;aae7   ; x16
	add hl,hl			;aae8   ; x32
	add hl,hl			;aae9   ; x64
	add hl,bc			;aaea   ; 64 por columna: la casilla
	ld bc,0c100h		;aaeb   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;aaee   ; el que toca
	ld e,(hl)			;aaef
	ld a,e			;aaf0
	and 03fh		;aaf1   ; los seis bits bajos: de 0 a 63
	cp 023h		;aaf3   ; de 23h en adelante, agua
	jp c,agua_tierra		;aaf5   ; agua_tierra: Tierra
	xor a			;aaf8   ; devuelve 0
	ret			;aaf9
agua_tierra:		; Tierra
	ld a,e			;aafa
	and 080h		;aafb
	jp z,agua_playa		;aafd   ; agua_playa: Se puede pisar
	ld hl,00001h		;ab00
	jp agua_fin		;ab03   ; agua_fin: Lo devuelve
agua_playa:		; Se puede pisar
	ld hl,00002h		;ab06
agua_fin:		; Lo devuelve
	ld a,l			;ab09
	ret			;ab0a
sigue_paso:		; Los puntos que faltan del paso A
	ld l,a			;ab0b
	ld h,000h		;ab0c   ; el indice, en 16 bits
	add hl,hl			;ab0e   ; x2: dos bytes por entrada
	ld bc,0a7d8h		;ab0f
	add hl,bc			;ab12
	push af			;ab13
	ld a,(hl)			;ab14   ; la palabra a la que apunta
	inc hl			;ab15
	ld h,(hl)			;ab16
	ld l,a			;ab17   ; en HL
	ld a,(0e26ah)		;ab18   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;ab1b
	call 065f7h		;ab1c   ; b01 por_2n_16: HL por 2 elevado a B
	ex de,hl			;ab1f
	pop bc			;ab20
	ld c,b			;ab21
	ld a,e			;ab22
	or d			;ab23
	jp z,sigue_paso_y		;ab24   ; sigue_paso_y: Arriba o abajo
	ld hl,(0e22fh)		;ab27   ; el mapa mide 1.024 puntos
	add hl,de			;ab2a
	ld a,h			;ab2b
	and 003h		;ab2c
	ld h,a			;ab2e
	ld (0e22fh),hl		;ab2f   ; 0xE22F X del grupo, en puntos
	ld l,c			;ab32
	ld h,000h		;ab33   ; el indice, en 16 bits
	ld bc,0a80eh		;ab35
	add hl,bc			;ab38
	ld a,(hl)			;ab39
	ld (0e264h),a		;ab3a   ; 0xE264 corre a los lados (1 o 2)
	ld a,001h		;ab3d   ; devuelve 1
	ret			;ab3f
sigue_paso_y:		; Arriba o abajo
	ld l,c			;ab40
	ld h,000h		;ab41   ; el indice, en 16 bits
	add hl,hl			;ab43   ; x2: dos bytes por entrada
	push bc			;ab44
	ld bc,0a7eah		;ab45
	add hl,bc			;ab48
	ld a,(hl)			;ab49   ; la palabra a la que apunta
	inc hl			;ab4a
	ld h,(hl)			;ab4b
	ld l,a			;ab4c   ; en HL
	ld a,(0e26ah)		;ab4d   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;ab50
	call 065f7h		;ab51   ; b01 por_2n_16: HL por 2 elevado a B
	ex de,hl			;ab54
	pop bc			;ab55
	ld a,e			;ab56
	or d			;ab57
	jp z,sigue_paso_nada		;ab58   ; sigue_paso_nada: Quieto
	ld hl,(0e231h)		;ab5b   ; 0xE231 Y del grupo, en puntos
	add hl,de			;ab5e
	ld a,h			;ab5f
	and 003h		;ab60
	ld h,a			;ab62
	ld (0e231h),hl		;ab63   ; 0xE231 Y del grupo, en puntos
	ld l,c			;ab66
	ld h,000h		;ab67   ; el indice, en 16 bits
	ld bc,0a80eh		;ab69
	add hl,bc			;ab6c
	ld a,(hl)			;ab6d
	ld (0e265h),a		;ab6e   ; 0xE265 corre arriba o abajo (1 o 2)
	ld a,001h		;ab71   ; devuelve 1
	ret			;ab73
sigue_paso_nada:		; Quieto
	ld a,001h		;ab74   ; devuelve 1
	ret			;ab76
mueve_fila:		; Los otros tres van por donde ha ido el de delante; en barco, todos juntos
	push bc			;ab77
	push bc			;ab78
	ld a,(0e9b6h)		;ab79   ; 0xE9B6 van en barco
	or a			;ab7c   ; es cero?
	jp z,mueve_fila_pie		;ab7d   ; mueve_fila_pie: A pie
	ld bc,0e22eh		;ab80   ; 0xE22E el grupo en el mapa: cuatro fichas de ocho bytes
mueve_fila_barco:		; En barco
	ld hl,00008h		;ab83
	add hl,bc			;ab86
	ld c,l			;ab87   ; BC = HL
	ld b,h			;ab88
	ld a,(bc)			;ab89
	or a			;ab8a
	jp z,mueve_fila_fin		;ab8b   ; mueve_fila_fin: Ya
	ld hl,(0e22fh)		;ab8e   ; 0xE22F X del grupo, en puntos
	ex de,hl			;ab91
	ld hl,00001h		;ab92
	add hl,bc			;ab95
	ld (hl),e			;ab96   ; guarda DE
	inc hl			;ab97
	ld (hl),d			;ab98
	ld hl,(0e231h)		;ab99   ; 0xE231 Y del grupo, en puntos
	ex de,hl			;ab9c
	ld hl,00003h		;ab9d
	add hl,bc			;aba0
	ld (hl),e			;aba1   ; guarda DE
	inc hl			;aba2
	ld (hl),d			;aba3
	jp mueve_fila_barco		;aba4   ; mueve_fila_barco: En barco
mueve_fila_pie:		; A pie
	ld de,0e22eh		;aba7   ; 0xE22E el grupo en el mapa: cuatro fichas de ocho bytes
	ld bc,0e257h		;abaa   ; 0xE257 los tres ultimos rumbos: por ellos va la fila
mueve_fila_uno:		; Uno: con el rumbo que llevaba el anterior
	ld hl,00008h		;abad
	add hl,de			;abb0
	ld a,(hl)			;abb1
	or a			;abb2   ; es cero?
	jp z,mueve_fila_fin		;abb3   ; mueve_fila_fin: Ya
	push hl			;abb6
	inc hl			;abb7
	ld e,(hl)			;abb8   ; la palabra, en DE
	inc hl			;abb9
	ld d,(hl)			;abba
	inc bc			;abbb
	ld a,(bc)			;abbc
	pop hl			;abbd
	push de			;abbe
	call 06697h		;abbf   ; b01 local_4_pon: Otra
	pop de			;abc2
	push bc			;abc3
	ld bc,00006h		;abc4
	add hl,bc			;abc7
	ld (hl),a			;abc8
	ld l,a			;abc9
	ld h,000h		;abca   ; el indice, en 16 bits
	add hl,hl			;abcc   ; x2: dos bytes por entrada
	ld bc,0a7d8h		;abcd
	add hl,bc			;abd0
	push hl			;abd1
	ld hl,00006h		;abd2   ; un sitio de la pila
	add hl,sp			;abd5
	ld (hl),a			;abd6   ; lo guarda ahi
	pop hl			;abd7
	ld a,(hl)			;abd8   ; la palabra a la que apunta
	inc hl			;abd9
	ld h,(hl)			;abda
	ld l,a			;abdb   ; en HL
	ld a,(0e26ah)		;abdc   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;abdf
	call 065f7h		;abe0   ; b01 por_2n_16: HL por 2 elevado a B
	add hl,de			;abe3
	ld c,l			;abe4
	ld a,h			;abe5
	and 003h		;abe6
	ld b,a			;abe8
	ld hl,00002h		;abe9   ; un sitio de la pila
	add hl,sp			;abec
	ld e,(hl)			;abed   ; la palabra, en DE
	inc hl			;abee
	ld d,(hl)			;abef
	ld hl,00001h		;abf0
	add hl,de			;abf3
	ld (hl),c			;abf4   ; guarda BC
	inc hl			;abf5
	ld (hl),b			;abf6
	ld hl,00003h		;abf7
	add hl,de			;abfa
	push de			;abfb
	ld e,(hl)			;abfc   ; la palabra, en DE
	inc hl			;abfd
	ld d,(hl)			;abfe
	ld hl,00006h		;abff   ; un sitio de la pila
	add hl,sp			;ac02
	ld a,(hl)			;ac03   ; lo que hay guardado ahi
	ld l,a			;ac04
	ld h,000h		;ac05   ; el indice, en 16 bits
	add hl,hl			;ac07   ; x2: dos bytes por entrada
	ld bc,0a7eah		;ac08
	add hl,bc			;ac0b
	ld a,(hl)			;ac0c   ; la palabra a la que apunta
	inc hl			;ac0d
	ld h,(hl)			;ac0e
	ld l,a			;ac0f   ; en HL
	ld a,(0e26ah)		;ac10   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;ac13
	call 065f7h		;ac14   ; b01 por_2n_16: HL por 2 elevado a B
	add hl,de			;ac17
	ld c,l			;ac18
	ld a,h			;ac19
	and 003h		;ac1a
	ld b,a			;ac1c
	pop de			;ac1d
	ld hl,00003h		;ac1e
	add hl,de			;ac21
	ld (hl),c			;ac22   ; guarda BC
	inc hl			;ac23
	ld (hl),b			;ac24
	pop bc			;ac25
	jp mueve_fila_uno		;ac26   ; mueve_fila_uno: Uno
mueve_fila_fin:		; Ya
	pop bc			;ac29
	pop bc			;ac2a
	ret			;ac2b
casillas_a_la_vista:		; Trae las 16 x 12 casillas que se ven, y tapa las que quedan detras de algo
	push bc			;ac2c
	push bc			;ac2d
	ld hl,(0e25ch)		;ac2e   ; 0xE25C X de lo que se ve, en puntos
	ld b,004h		;ac31
	call 065e8h		;ac33   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;ac36
	ld (0e260h),a		;ac37   ; 0xE260 columna del mapa que se ve la primera
	dec a			;ac3a
	ld e,a			;ac3b
	ld hl,00000h		;ac3c   ; un sitio de la pila
	add hl,sp			;ac3f
	ld (hl),e			;ac40   ; lo guarda ahi
	ld hl,(0e25eh)		;ac41   ; 0xE25E Y de lo que se ve, en puntos
	ld b,004h		;ac44   ; la esquina de arriba
	call 065e8h		;ac46   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;ac49
	ld (0e261h),a		;ac4a   ; 0xE261 fila del mapa que se ve la primera
	ld hl,00001h		;ac4d   ; un sitio de la pila
	add hl,sp			;ac50
	ld (hl),a			;ac51   ; lo guarda ahi
	ld a,0c0h		;ac52
	ld hl,00002h		;ac54   ; 192
	add hl,sp			;ac57
	ld (hl),a			;ac58   ; lo guarda ahi
	ld hl,0e6c4h		;ac59
a_la_vista_otra:		; Una
	push hl			;ac5c
	ld hl,00002h		;ac5d   ; un sitio de la pila
	add hl,sp			;ac60
	ld e,(hl)			;ac61
	pop hl			;ac62
	inc e			;ac63
	push hl			;ac64
	ld hl,00002h		;ac65   ; un sitio de la pila
	add hl,sp			;ac68
	ld (hl),e			;ac69   ; lo guarda ahi
	pop hl			;ac6a
	ld a,e			;ac6b
	push hl			;ac6c
	ld hl,00003h		;ac6d   ; un sitio de la pila
	add hl,sp			;ac70
	ld e,(hl)			;ac71
	pop hl			;ac72
	or e			;ac73
	and 0c0h		;ac74   ; bits 7 y 6: si se pasa de 63
	push de			;ac76
	push hl			;ac77
	or a			;ac78
	jp nz,a_la_vista_fuera		;ac79   ; a_la_vista_fuera: Fuera del mapa
	ld c,e			;ac7c
	ld b,000h		;ac7d   ; en 16 bits
	ld hl,00004h		;ac7f   ; un sitio de la pila
	add hl,sp			;ac82
	ld e,(hl)			;ac83
	ld l,e			;ac84
	ld h,000h		;ac85   ; el indice, en 16 bits
	add hl,hl			;ac87   ; x2
	add hl,hl			;ac88   ; x4
	add hl,hl			;ac89   ; x8
	add hl,hl			;ac8a   ; x16
	add hl,hl			;ac8b   ; x32
	add hl,hl			;ac8c   ; x64
	add hl,bc			;ac8d   ; 64 por columna: la casilla
	ld bc,0c100h		;ac8e   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;ac91   ; el que toca
	ld a,(hl)			;ac92
	jp a_la_vista_pon		;ac93   ; a_la_vista_pon: La apunta
a_la_vista_fuera:		; Fuera del mapa
	ld a,(0e25bh)		;ac96   ; 0xE25B el mapa da la vuelta
	or a			;ac99   ; es cero?
	jp z,a_la_vista_nada		;ac9a   ; a_la_vista_nada: Negro
	ld a,e			;ac9d
	and 03fh		;ac9e   ; los seis bits bajos: de 0 a 63
	ld c,a			;aca0
	ld b,000h		;aca1   ; en 16 bits
	ld hl,00004h		;aca3   ; un sitio de la pila
	add hl,sp			;aca6
	ld e,(hl)			;aca7
	ld a,e			;aca8
	and 03fh		;aca9   ; los seis bits bajos: de 0 a 63
	ld l,a			;acab
	ld h,000h		;acac   ; el indice, en 16 bits
	add hl,hl			;acae   ; x2
	add hl,hl			;acaf   ; x4
	add hl,hl			;acb0   ; x8
	add hl,hl			;acb1   ; x16
	add hl,hl			;acb2   ; x32
	add hl,hl			;acb3   ; x64
	add hl,bc			;acb4   ; 64 por columna: la casilla
	ld bc,0c100h		;acb5   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;acb8   ; el que toca
	ld a,(hl)			;acb9
	jp a_la_vista_pon		;acba   ; a_la_vista_pon: La apunta
a_la_vista_nada:		; Negro
	xor a			;acbd
a_la_vista_pon:		; La apunta
	pop hl			;acbe
	inc hl			;acbf
	ld (hl),a			;acc0
	push hl			;acc1
	ld hl,00006h		;acc2   ; un sitio de la pila
	add hl,sp			;acc5
	ld a,(hl)			;acc6   ; lo que hay guardado ahi
	pop hl			;acc7
	dec a			;acc8
	push hl			;acc9
	ld hl,00006h		;acca   ; un sitio de la pila
	add hl,sp			;accd
	ld (hl),a			;acce   ; lo guarda ahi
	pop hl			;accf
	and 00fh		;acd0
	pop de			;acd2
	or a			;acd3
	jp nz,a_la_vista_otra		;acd4   ; a_la_vista_otra: Una
	push hl			;acd7
	ld hl,00004h		;acd8   ; un sitio de la pila
	add hl,sp			;acdb
	ld a,(hl)			;acdc   ; lo que hay guardado ahi
	pop hl			;acdd
	or a			;acde
	jp z,a_la_vista_fin		;acdf   ; a_la_vista_fin: Ahora, lo que no se ve
	push de			;ace2
	push hl			;ace3
	ld hl,00004h		;ace4   ; un sitio de la pila
	add hl,sp			;ace7
	ld e,(hl)			;ace8
	pop hl			;ace9
	ld a,e			;acea
	sub 010h		;aceb
	ld e,a			;aced
	push hl			;acee
	ld hl,00004h		;acef   ; un sitio de la pila
	add hl,sp			;acf2
	ld (hl),e			;acf3   ; lo guarda ahi
	pop hl			;acf4
	pop de			;acf5
	inc e			;acf6
	push hl			;acf7
	ld hl,00003h		;acf8   ; un sitio de la pila
	add hl,sp			;acfb
	ld (hl),e			;acfc   ; lo guarda ahi
	pop hl			;acfd
	jp a_la_vista_otra		;acfe   ; a_la_vista_otra: Una
a_la_vista_fin:		; Ahora, lo que no se ve
	call tapa_vista		;ad01   ; tapa_vista: Tapa
	pop bc			;ad04
	pop bc			;ad05
	ret			;ad06
casillas_a_letras:		; De casillas a los nombres de la pantalla: cuatro letras seguidas por casilla
	push bc			;ad07
	ld bc,0e6c4h		;ad08
	ld hl,00000h		;ad0b   ; un sitio de la pila
	add hl,sp			;ad0e
	ld (hl),c			;ad0f   ; lo guarda ahi
	inc hl			;ad10
	ld (hl),b			;ad11
	ld de,0e2c5h		;ad12   ; 0xE2C5 los nombres de la pantalla, preparados
	ld a,0c0h		;ad15
	ld c,a			;ad17
a_letras_otra:		; Una
	push bc			;ad18
	ld hl,00002h		;ad19   ; un sitio de la pila
	add hl,sp			;ad1c
	ld c,(hl)			;ad1d   ; la palabra, en BC
	inc hl			;ad1e
	ld b,(hl)			;ad1f
	inc bc			;ad20
	ld hl,00002h		;ad21   ; un sitio de la pila
	add hl,sp			;ad24
	ld (hl),c			;ad25   ; lo guarda ahi
	inc hl			;ad26
	ld (hl),b			;ad27
	ld a,(bc)			;ad28
	and 03fh		;ad29   ; los seis bits bajos: de 0 a 63
	add a,a			;ad2b   ; x2
	add a,a			;ad2c   ; x4
	ld (de),a			;ad2d
	inc a			;ad2e
	ld hl,00001h		;ad2f
	add hl,de			;ad32
	ld (hl),a			;ad33
	inc a			;ad34
	ld hl,00020h		;ad35
	add hl,de			;ad38
	ld (hl),a			;ad39
	inc a			;ad3a
	ld hl,00021h		;ad3b
	add hl,de			;ad3e
	ld (hl),a			;ad3f
	pop bc			;ad40
	dec c			;ad41
	ld a,c			;ad42
	and 00fh		;ad43
	jp z,a_letras_fila		;ad45   ; a_letras_fila: Fin de fila
	inc de			;ad48
	inc de			;ad49
	jp a_letras_otra		;ad4a   ; a_letras_otra: Una
a_letras_fila:		; Fin de fila
	inc c			;ad4d   ; es cero?
	dec c			;ad4e
	jp z,a_letras_fin		;ad4f   ; a_letras_fin: Ya
	ld hl,00022h		;ad52
	add hl,de			;ad55
	ex de,hl			;ad56
	jp a_letras_otra		;ad57   ; a_letras_otra: Una
a_letras_fin:		; Ya
	pop bc			;ad5a
	ret			;ad5b
mueve_pantalla:		; Corre la pantalla con el grupo
	call corre_x		;ad5c   ; corre_x: A los lados
	or a			;ad5f   ; que ha dicho?
	jp z,mueve_pantalla_y		;ad60   ; mueve_pantalla_y: Arriba o abajo
	ld hl,(0e25ch)		;ad63   ; 0xE25C X de lo que se ve, en puntos
	push af			;ad66
	ld a,l			;ad67
	and 00fh		;ad68   ; una columna nueva
	ld e,a			;ad6a
	pop af			;ad6b
	call 059cch		;ad6c   ; prepara_pantalla: Prepara los nombres de la pantalla siguiente
	ret			;ad6f
mueve_pantalla_y:		; Arriba o abajo
	push af			;ad70
	call corre_y		;ad71   ; corre_y: Arriba y abajo
	pop de			;ad74
	ld e,d			;ad75
	or e			;ad76
	jp z,mueve_pantalla_ajusta		;ad77   ; mueve_pantalla_ajusta: Solo los puntos sueltos
	ld hl,(0e25eh)		;ad7a   ; 0xE25E Y de lo que se ve, en puntos
	push af			;ad7d
	ld a,l			;ad7e
	and 00fh		;ad7f
	ld e,a			;ad81
	pop af			;ad82
	call 059cch		;ad83   ; prepara_pantalla: Prepara los nombres de la pantalla siguiente
	ret			;ad86
mueve_pantalla_ajusta:		; Solo los puntos sueltos
	call 05e9dh		;ad87   ; mueve_letras: Cada 30 cuadros cambia el dibujo de las letras que se mueven
	call 04765h		;ad8a   ; espera_paso: Espera a que pasen los cuadros de un paso
	call 04fc3h		;ad8d   ; ajusta_pantalla: Corre la imagen los puntos sueltos del desplazamiento, con R#18 y R#23
	ld a,(0e114h)		;ad90   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	or a			;ad93   ; es cero?
	ret nz			;ad94
	ld a,(0e264h)		;ad95   ; 0xE264 corre a los lados (1 o 2)
	or a			;ad98   ; es cero?
	jp nz,mueve_pantalla_lunas		;ad99   ; mueve_pantalla_lunas: Las lunas no se mueven del sitio
	ld a,(0e265h)		;ad9c   ; 0xE265 corre arriba o abajo (1 o 2)
	or a			;ad9f   ; es cero?
	ret z			;ada0
mueve_pantalla_lunas:		; Las lunas no se mueven del sitio
	call 05b13h		;ada1   ; mueve_lunas: Las lunas, a su sitio
	ret			;ada4
corre_x:		; A los lados: 1 o 2 si hace falta otra columna
	ld a,(0e264h)		;ada5   ; 0xE264 corre a los lados (1 o 2)
	or a			;ada8   ; es cero?
	jp nz,corre_x_si		;ada9   ; corre_x_si: Se mueve
	xor a			;adac   ; devuelve 0
	ret			;adad
corre_x_si:		; Se mueve
	ld a,(0e264h)		;adae   ; 0xE264 corre a los lados (1 o 2)
	dec a			;adb1   ; era 1?
	jp nz,corre_x_izq		;adb2   ; corre_x_izq: A la izquierda
	ld hl,(0e22fh)		;adb5   ; 0xE22F X del grupo, en puntos
	ex de,hl			;adb8
	ld hl,(0e25ch)		;adb9   ; 0xE25C X de lo que se ve, en puntos
	ld a,e			;adbc   ; resta de dos parejas
	sub l			;adbd
	ld e,a			;adbe   ; la parte baja
	ld a,d			;adbf
	sbc a,h			;adc0   ; la alta, con lo que se lleve
	ld d,a			;adc1   ; a la derecha
	ld a,e			;adc2
	cp 078h		;adc3
	jp c,corre_x_punto		;adc5   ; corre_x_punto: Unos puntos
	ld hl,(0e25ch)		;adc8   ; 0xE25C X de lo que se ve, en puntos
	ld bc,00008h		;adcb
	add hl,bc			;adce
	ld (0e25ch),hl		;adcf   ; 0xE25C X de lo que se ve, en puntos
	ld a,002h		;add2
	ret			;add4
corre_x_punto:		; Unos puntos
	ld a,(0e26ah)		;add5   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;add8
	ld hl,00001h		;add9
	call 065f7h		;addc   ; b01 por_2n_16: HL por 2 elevado a B
	ld a,(0e262h)		;addf   ; 0xE262 puntos sueltos a los lados
	add a,l			;ade2
	ld (0e262h),a		;ade3   ; 0xE262 puntos sueltos a los lados
	xor a			;ade6   ; devuelve 0
	ret			;ade7
corre_x_izq:		; A la izquierda
	ld hl,(0e22fh)		;ade8   ; 0xE22F X del grupo, en puntos
	ex de,hl			;adeb
	ld hl,(0e25ch)		;adec   ; 0xE25C X de lo que se ve, en puntos
	ld a,e			;adef   ; resta de dos parejas
	sub l			;adf0
	ld e,a			;adf1   ; la parte baja
	ld a,d			;adf2
	sbc a,h			;adf3   ; la alta, con lo que se lleve
	ld d,a			;adf4
	ld a,e			;adf5
	cp 069h		;adf6
	jp nc,corre_x_izq_punto		;adf8   ; corre_x_izq_punto: Unos puntos
	ld hl,(0e25ch)		;adfb   ; 0xE25C X de lo que se ve, en puntos
	ld bc,0fff8h		;adfe
	add hl,bc			;ae01
	ld (0e25ch),hl		;ae02   ; 0xE25C X de lo que se ve, en puntos
	ld a,001h		;ae05   ; devuelve 1
	ret			;ae07
corre_x_izq_punto:		; Unos puntos
	ld a,(0e26ah)		;ae08   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;ae0b
	ld hl,00001h		;ae0c
	call 065f7h		;ae0f   ; b01 por_2n_16: HL por 2 elevado a B
	ld a,(0e262h)		;ae12   ; 0xE262 puntos sueltos a los lados
	sub l			;ae15
	ld (0e262h),a		;ae16   ; 0xE262 puntos sueltos a los lados
	xor a			;ae19   ; devuelve 0
	ret			;ae1a
columna_nueva:		; Rellena la columna que entra, por la derecha o por la izquierda (A)
	push af			;ae1b
	push bc			;ae1c
	push bc			;ae1d
	push bc			;ae1e
	ld hl,(0e25ch)		;ae1f   ; 0xE25C X de lo que se ve, en puntos
	push af			;ae22
	ex de,hl			;ae23
	ld l,e			;ae24   ; HL = DE
	ld h,d			;ae25
	ld b,004h		;ae26
	call 065e8h		;ae28   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld c,l			;ae2b
	ld hl,00004h		;ae2c   ; un sitio de la pila
	add hl,sp			;ae2f
	ld (hl),c			;ae30   ; lo guarda ahi
	pop af			;ae31
	or a			;ae32
	jp z,columna_izq		;ae33   ; columna_izq: Por la izquierda
	ld hl,0e2c4h		;ae36   ; 0xE2C4 tiembla la tierra
	push de			;ae39
	call 0667fh		;ae3a   ; b01 local_8_pon: Otra
	pop de			;ae3d
	ld a,e			;ae3e
	and 008h		;ae3f
	jp nz,columna_media		;ae41   ; columna_media: Media casilla
	ld a,001h		;ae44
	jp columna_media_ya		;ae46   ; columna_media_ya: La guarda
columna_media:		; Media casilla
	xor a			;ae49
columna_media_ya:		; La guarda
	ld e,a			;ae4a
	ld hl,00007h		;ae4b   ; un sitio de la pila
	add hl,sp			;ae4e
	ld (hl),e			;ae4f   ; lo guarda ahi
	ld a,010h		;ae50
	sub e			;ae52
	add a,c			;ae53
	ld hl,00002h		;ae54   ; un sitio de la pila
	add hl,sp			;ae57
	ld (hl),a			;ae58   ; lo guarda ahi
	ld hl,0e6c4h		;ae59
	push de			;ae5c
	call 06697h		;ae5d   ; b01 local_4_pon: Otra
	pop de			;ae60
	jp columna_baja		;ae61   ; columna_baja: De arriba abajo
columna_izq:		; Por la izquierda
	ld hl,0e2a5h		;ae64
	push de			;ae67
	call 0667fh		;ae68   ; b01 local_8_pon: Otra
	pop de			;ae6b
	ld a,e			;ae6c
	rrca			;ae6d   ; entre 2
	rrca			;ae6e   ; entre 4
	rrca			;ae6f   ; entre 8
	and 01fh		;ae70
	and 001h		;ae72
	ld hl,00007h		;ae74   ; un sitio de la pila
	add hl,sp			;ae77
	ld (hl),a			;ae78   ; lo guarda ahi
	ld hl,0e6b5h		;ae79
	push de			;ae7c
	call 06697h		;ae7d   ; b01 local_4_pon: Otra
	pop de			;ae80
columna_baja:		; De arriba abajo
	ld e,00ch		;ae81
	ld hl,(0e25eh)		;ae83   ; 0xE25E Y de lo que se ve, en puntos
	ld b,004h		;ae86
	call 065e8h		;ae88   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld c,l			;ae8b
	ld hl,00003h		;ae8c   ; un sitio de la pila
	add hl,sp			;ae8f
	ld (hl),c			;ae90   ; lo guarda ahi
	ld hl,(0e25eh)		;ae91   ; 0xE25E Y de lo que se ve, en puntos
	ld a,l			;ae94
	and 008h		;ae95
	jp nz,columna_partida		;ae97   ; columna_partida: Empieza a media casilla
columna_entera:		; Una casilla, dos letras
	push de			;ae9a
	push bc			;ae9b
	push de			;ae9c
	call 066bch		;ae9d   ; b01 local_8_lee: Otra
	pop de			;aea0
	ld bc,00010h		;aea1
	add hl,bc			;aea4
	push de			;aea5
	call 0667fh		;aea6   ; b01 local_8_pon: Otra
	pop de			;aea9
	ld a,(hl)			;aeaa
	and 040h		;aeab
	pop bc			;aead
	push bc			;aeae
	or a			;aeaf   ; 40h: no se ve lo de detras
	jp z,columna_ve		;aeb0   ; columna_ve: Se ve
	ld a,022h		;aeb3
	jp columna_pon		;aeb5   ; columna_pon: Las dos letras
columna_ve:		; Se ve
	ld e,c			;aeb8
	ld hl,00006h		;aeb9   ; un sitio de la pila
	add hl,sp			;aebc
	ld a,(hl)			;aebd   ; lo que hay guardado ahi
	call casilla_6		;aebe   ; casilla_6: Los seis bits bajos de la casilla X = A, Y = E
columna_pon:		; Las dos letras
	add a,a			;aec1   ; x2
	add a,a			;aec2   ; x4
	ld hl,0000bh		;aec3   ; un sitio de la pila
	add hl,sp			;aec6
	ld e,(hl)			;aec7
	add a,e			;aec8
	push de			;aec9
	call 066e0h		;aeca   ; b01 local_lee: La misma, con el sitio detras de la llamada
	inc c			;aecd
	nop			;aece
	pop de			;aecf
	ld bc,00020h		;aed0
	add hl,bc			;aed3
	ld (hl),a			;aed4
	inc a			;aed5
	inc a			;aed6
	ld bc,00020h		;aed7
	add hl,bc			;aeda
	push de			;aedb
	call 066a3h		;aedc   ; b01 local_pon: La misma, con el sitio en los dos bytes que siguen a la llamada
	inc c			;aedf
	nop			;aee0
	pop de			;aee1
	ld (hl),a			;aee2
	pop bc			;aee3
	inc c			;aee4
	pop de			;aee5
	dec e			;aee6
	jp z,columna_fin		;aee7   ; columna_fin: Suelta la pila
	jp columna_entera		;aeea   ; columna_entera: Una casilla, dos letras
columna_partida:		; Empieza a media casilla
	push de			;aeed
	ld hl,00005h		;aeee   ; un sitio de la pila
	add hl,sp			;aef1
	ld a,(hl)			;aef2   ; lo que hay guardado ahi
	inc a			;aef3
	ld hl,00005h		;aef4   ; un sitio de la pila
	add hl,sp			;aef7
	ld (hl),a			;aef8   ; lo guarda ahi
	dec a			;aef9
	ld e,a			;aefa
	ld hl,00004h		;aefb   ; un sitio de la pila
	add hl,sp			;aefe
	ld a,(hl)			;aeff   ; lo que hay guardado ahi
	call casilla_6		;af00   ; casilla_6: Los seis bits bajos de la casilla X = A, Y = E
	add a,a			;af03   ; x2
	add a,a			;af04   ; x4
	ld hl,00009h		;af05   ; un sitio de la pila
	add hl,sp			;af08
	ld e,(hl)			;af09
	add a,e			;af0a
	ld c,a			;af0b
	pop de			;af0c
	ld a,e			;af0d
	cp 00ch		;af0e
	jp z,columna_partida_pon		;af10   ; columna_partida_pon: La otra mitad
	push bc			;af13
	ld a,c			;af14
	push de			;af15
	call 066b0h		;af16   ; b01 local_10_lee: Trae a HL una variable de la pila
	pop de			;af19
	ld bc,00020h		;af1a
	add hl,bc			;af1d
	push de			;af1e
	call 06673h		;af1f   ; b01 local_10_pon: Guarda HL en una variable de la pila. Biblioteca de C
	pop de			;af22
	ld (hl),a			;af23
	pop bc			;af24
	inc e			;af25   ; es cero?
	dec e			;af26
	jp z,columna_fin		;af27   ; columna_fin: Suelta la pila
columna_partida_pon:		; La otra mitad
	ld a,c			;af2a
	inc a			;af2b
	inc a			;af2c
	push de			;af2d
	call 066bch		;af2e   ; b01 local_8_lee: Otra
	pop de			;af31
	ld bc,00020h		;af32
	add hl,bc			;af35
	push de			;af36
	call 0667fh		;af37   ; b01 local_8_pon: Otra
	pop de			;af3a
	ld (hl),a			;af3b
	dec e			;af3c
	jp columna_partida		;af3d   ; columna_partida: Empieza a media casilla
columna_fin:		; Suelta la pila
	pop bc			;af40   ; suelta lo que se le ha pasado por la pila
	pop bc			;af41
	pop bc			;af42
	pop bc			;af43
	ret			;af44
corre_y:		; Arriba y abajo: 20h o 40h si hace falta otra fila
	ld a,(0e265h)		;af45   ; 0xE265 corre arriba o abajo (1 o 2)
	or a			;af48   ; es cero?
	jp nz,corre_y_si		;af49   ; corre_y_si: Se mueve
	xor a			;af4c   ; devuelve 0
	ret			;af4d
corre_y_si:		; Se mueve
	ld a,(0e265h)		;af4e   ; 0xE265 corre arriba o abajo (1 o 2)
	dec a			;af51   ; era 1?
	jp nz,corre_y_arriba		;af52   ; corre_y_arriba: Hacia arriba
	ld hl,(0e231h)		;af55   ; 0xE231 Y del grupo, en puntos
	ex de,hl			;af58
	ld hl,(0e25eh)		;af59   ; 0xE25E Y de lo que se ve, en puntos
	ld a,e			;af5c   ; resta de dos parejas
	sub l			;af5d
	ld e,a			;af5e   ; la parte baja
	ld a,d			;af5f
	sbc a,h			;af60   ; la alta, con lo que se lleve
	ld d,a			;af61
	ld a,e			;af62
	cp 058h		;af63
	jp c,corre_y_punto		;af65   ; corre_y_punto: Unos puntos
	ld hl,00008h		;af68
	call fila_nueva		;af6b   ; fila_nueva: Rellena la fila que entra, por abajo o por arriba
	ld a,040h		;af6e
	ret			;af70
corre_y_punto:		; Unos puntos
	ld a,(0e26ah)		;af71   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;af74
	ld hl,00001h		;af75
	call 065f7h		;af78   ; b01 por_2n_16: HL por 2 elevado a B
	ld a,(0e263h)		;af7b   ; 0xE263 puntos sueltos arriba y abajo
	add a,l			;af7e
	ld (0e263h),a		;af7f   ; 0xE263 puntos sueltos arriba y abajo
	xor a			;af82   ; devuelve 0
	ret			;af83
corre_y_arriba:		; Hacia arriba
	ld hl,(0e231h)		;af84   ; 0xE231 Y del grupo, en puntos
	ex de,hl			;af87
	ld hl,(0e25eh)		;af88   ; 0xE25E Y de lo que se ve, en puntos
	ld a,e			;af8b   ; resta de dos parejas
	sub l			;af8c
	ld e,a			;af8d   ; la parte baja
	ld a,d			;af8e
	sbc a,h			;af8f   ; la alta, con lo que se lleve
	ld d,a			;af90
	ld a,e			;af91
	cp 049h		;af92
	jp nc,corre_y_arriba_punto		;af94   ; corre_y_arriba_punto: Unos puntos
	ld hl,0fff8h		;af97
	call fila_nueva		;af9a   ; fila_nueva: Rellena la fila que entra, por abajo o por arriba
	ld a,020h		;af9d
	ret			;af9f
corre_y_arriba_punto:		; Unos puntos
	ld a,(0e26ah)		;afa0   ; 0xE26A puntos por cuadro (2 elevado a esto)
	ld b,a			;afa3
	ld hl,00001h		;afa4
	call 065f7h		;afa7   ; b01 por_2n_16: HL por 2 elevado a B
	ld a,(0e263h)		;afaa   ; 0xE263 puntos sueltos arriba y abajo
	sub l			;afad
	ld (0e263h),a		;afae   ; 0xE263 puntos sueltos arriba y abajo
	xor a			;afb1   ; devuelve 0
	ret			;afb2
fila_nueva:		; Rellena la fila que entra, por abajo o por arriba
	push bc			;afb3
	push bc			;afb4
	push bc			;afb5
	push bc			;afb6
	push bc			;afb7
	ex de,hl			;afb8
	ld hl,(0e231h)		;afb9   ; 0xE231 Y del grupo, en puntos
	ld bc,0ffb7h		;afbc
	add hl,bc			;afbf
	ld a,l			;afc0
	and 0f8h		;afc1
	ld l,a			;afc3
	ld (0e25eh),hl		;afc4   ; 0xE25E Y de lo que se ve, en puntos
	push de			;afc7
	call 066a3h		;afc8   ; b01 local_pon: La misma, con el sitio en los dos bytes que siguen a la llamada
	dec bc			;afcb
	nop			;afcc
	pop de			;afcd
	ld a,l			;afce
	and 00fh		;afcf
	jp z,fila_fin		;afd1   ; fila_fin: Suelta la pila
	ld a,e			;afd4
	and 080h		;afd5
	jp nz,fila_arriba		;afd7   ; fila_arriba: Por arriba
	ld bc,000b8h		;afda
	add hl,bc			;afdd
	push de			;afde
	call 066a3h		;afdf   ; b01 local_pon: La misma, con el sitio en los dos bytes que siguen a la llamada
	dec bc			;afe2
	nop			;afe3
	pop de			;afe4
	ld hl,0e5a4h		;afe5
	push de			;afe8
	call 06679h		;afe9   ; b01 local_9_pon: Otra
	pop de			;afec
	ld hl,0e774h		;afed   ; 0xE774 la vista: fila 10, columna 15
	push de			;aff0
	call 06697h		;aff1   ; b01 local_4_pon: Otra
	pop de			;aff4
	jp fila_empieza		;aff5   ; fila_empieza: Dieciseis casillas
fila_arriba:		; Por arriba
	ld hl,0e2c4h		;aff8   ; 0xE2C4 tiembla la tierra
	push de			;affb
	call 06679h		;affc   ; b01 local_9_pon: Otra
	pop de			;afff
	ld hl,0e6c4h		;b000
	push de			;b003
	call 06697h		;b004   ; b01 local_4_pon: Otra
	pop de			;b007
fila_empieza:		; Dieciseis casillas
	push de			;b008
	call 066e0h		;b009   ; b01 local_lee: La misma, con el sitio detras de la llamada
	dec bc			;b00c
	nop			;b00d
	pop de			;b00e
	ld a,l			;b00f
	and 008h		;b010
	rrca			;b012
	rrca			;b013
	and 03fh		;b014   ; los seis bits bajos: de 0 a 63
	push hl			;b016
	ld hl,00006h		;b017   ; un sitio de la pila
	add hl,sp			;b01a
	ld (hl),a			;b01b   ; lo guarda ahi
	pop hl			;b01c
	ld b,004h		;b01d
	call 065e8h		;b01f   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;b022
	ld hl,00003h		;b023   ; un sitio de la pila
	add hl,sp			;b026
	ld (hl),a			;b027   ; lo guarda ahi
	ld hl,(0e25ch)		;b028   ; 0xE25C X de lo que se ve, en puntos
	ld b,004h		;b02b
	call 065e8h		;b02d   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld c,l			;b030
	ld hl,00002h		;b031   ; un sitio de la pila
	add hl,sp			;b034
	ld (hl),c			;b035   ; lo guarda ahi
	ld e,010h		;b036
	ld hl,(0e25ch)		;b038   ; 0xE25C X de lo que se ve, en puntos
	ld a,l			;b03b
	and 008h		;b03c
	jp nz,fila_partida		;b03e   ; fila_partida: Empieza a media casilla
fila_entera:		; Una casilla
	push de			;b041
	push de			;b042
	call 066c8h		;b043   ; b01 local_6_lee: Otra
	pop de			;b046
	inc hl			;b047
	push de			;b048
	call 0668bh		;b049   ; b01 local_6_pon: Otra
	pop de			;b04c
	ld a,(hl)			;b04d
	and 040h		;b04e
	push bc			;b050
	or a			;b051
	jp z,fila_ve		;b052   ; fila_ve: Se ve
	ld a,022h		;b055
	jp fila_pon		;b057   ; fila_pon: Las dos letras
fila_ve:		; Se ve
	ld hl,00007h		;b05a   ; un sitio de la pila
	add hl,sp			;b05d
	ld a,(hl)			;b05e   ; lo que hay guardado ahi
	ld e,a			;b05f
	ld a,c			;b060
	call casilla_6		;b061   ; casilla_6: Los seis bits bajos de la casilla X = A, Y = E
fila_pon:		; Las dos letras
	add a,a			;b064   ; x2
	add a,a			;b065   ; x4
	ld hl,00008h		;b066   ; un sitio de la pila
	add hl,sp			;b069
	ld e,(hl)			;b06a
	add a,e			;b06b
	push de			;b06c
	call 066e0h		;b06d   ; b01 local_lee: La misma, con el sitio detras de la llamada
	dec c			;b070
	nop			;b071
	pop de			;b072
	inc hl			;b073
	ld (hl),a			;b074
	inc a			;b075
	inc hl			;b076
	push de			;b077
	call 066a3h		;b078   ; b01 local_pon: La misma, con el sitio en los dos bytes que siguen a la llamada
	dec c			;b07b
	nop			;b07c
	pop de			;b07d
	ld (hl),a			;b07e
	pop bc			;b07f
	inc c			;b080
	pop de			;b081
	dec e			;b082
	jp z,fila_fin		;b083   ; fila_fin: Suelta la pila
	jp fila_entera		;b086   ; fila_entera: Una casilla
fila_partida:		; Empieza a media casilla
	push de			;b089
	ld hl,00005h		;b08a   ; un sitio de la pila
	add hl,sp			;b08d
	ld a,(hl)			;b08e   ; lo que hay guardado ahi
	ld e,a			;b08f
	ld hl,00004h		;b090   ; un sitio de la pila
	add hl,sp			;b093
	ld a,(hl)			;b094   ; lo que hay guardado ahi
	inc a			;b095
	ld hl,00004h		;b096   ; un sitio de la pila
	add hl,sp			;b099
	ld (hl),a			;b09a   ; lo guarda ahi
	dec a			;b09b
	call casilla_6		;b09c   ; casilla_6: Los seis bits bajos de la casilla X = A, Y = E
	add a,a			;b09f   ; x2
	add a,a			;b0a0   ; x4
	ld hl,00006h		;b0a1   ; un sitio de la pila
	add hl,sp			;b0a4
	ld e,(hl)			;b0a5
	add a,e			;b0a6
	ld c,a			;b0a7
	pop de			;b0a8
	ld a,e			;b0a9
	cp 010h		;b0aa
	jp nc,fila_partida_pon		;b0ac   ; fila_partida_pon: La otra mitad
	ld a,c			;b0af
	push de			;b0b0
	call 066b6h		;b0b1   ; b01 local_9_lee: Otra
	pop de			;b0b4
	inc hl			;b0b5
	push de			;b0b6
	call 06679h		;b0b7   ; b01 local_9_pon: Otra
	pop de			;b0ba
	ld (hl),a			;b0bb
	inc e			;b0bc   ; es cero?
	dec e			;b0bd
	jp z,fila_fin		;b0be   ; fila_fin: Suelta la pila
fila_partida_pon:		; La otra mitad
	ld a,c			;b0c1
	inc a			;b0c2
	push de			;b0c3
	call 066b6h		;b0c4   ; b01 local_9_lee: Otra
	pop de			;b0c7
	inc hl			;b0c8
	push de			;b0c9
	call 06679h		;b0ca   ; b01 local_9_pon: Otra
	pop de			;b0cd
	ld (hl),a			;b0ce
	dec e			;b0cf
	jp fila_partida		;b0d0   ; fila_partida: Empieza a media casilla
fila_fin:		; Suelta la pila
	pop bc			;b0d3   ; suelta lo que se le ha pasado por la pila
	pop bc			;b0d4
	pop bc			;b0d5
	pop bc			;b0d6
	pop bc			;b0d7
	ret			;b0d8
casilla_6:		; Los seis bits bajos de la casilla X = A, Y = E
	ld c,e			;b0d9
	ld e,a			;b0da
	ld a,e			;b0db
	or c			;b0dc
	and 0c0h		;b0dd   ; bits 7 y 6: si se pasa de 63
	jp nz,casilla_6_fuera		;b0df   ; casilla_6_fuera: Fuera del mapa
	ld b,000h		;b0e2
	ld l,e			;b0e4
	ld h,000h		;b0e5   ; el indice, en 16 bits
	add hl,hl			;b0e7   ; x2
	add hl,hl			;b0e8   ; x4
	add hl,hl			;b0e9   ; x8
	add hl,hl			;b0ea   ; x16
	add hl,hl			;b0eb   ; x32
	add hl,hl			;b0ec   ; x64
	add hl,bc			;b0ed   ; 64 por columna: la casilla
	ld bc,0c100h		;b0ee   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;b0f1   ; el que toca
	ld a,(hl)			;b0f2
	and 03fh		;b0f3   ; los seis bits bajos: de 0 a 63
	ret			;b0f5
casilla_6_fuera:		; Fuera del mapa
	ld a,(0e25bh)		;b0f6   ; 0xE25B el mapa da la vuelta
	or a			;b0f9   ; es cero?
	jp nz,casilla_6_vuelta		;b0fa   ; casilla_6_vuelta: Da la vuelta
	xor a			;b0fd   ; devuelve 0
	ret			;b0fe
casilla_6_vuelta:		; Da la vuelta
	ld a,c			;b0ff
	and 03fh		;b100   ; los seis bits bajos: de 0 a 63
	ld c,a			;b102
	ld b,000h		;b103   ; en 16 bits
	ld a,e			;b105
	and 03fh		;b106   ; los seis bits bajos: de 0 a 63
	ld l,a			;b108
	ld h,000h		;b109   ; el indice, en 16 bits
	add hl,hl			;b10b   ; x2
	add hl,hl			;b10c   ; x4
	add hl,hl			;b10d   ; x8
	add hl,hl			;b10e   ; x16
	add hl,hl			;b10f   ; x32
	add hl,hl			;b110   ; x64
	add hl,bc			;b111   ; 64 por columna: la casilla
	ld bc,0c100h		;b112   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;b115   ; el que toca
	ld a,(hl)			;b116
	and 03fh		;b117   ; los seis bits bajos: de 0 a 63
	ret			;b119
ordena_muertos:		; Los muertos van al final de la fila
	push bc			;b11a
	ld a,003h		;b11b
	ld hl,00001h		;b11d   ; un sitio de la pila
	add hl,sp			;b120
	ld (hl),a			;b121   ; lo guarda ahi
ordena_otra:		; Tres pasadas
	ld hl,00001h		;b122   ; un sitio de la pila
	add hl,sp			;b125
	ld a,(hl)			;b126   ; lo que hay guardado ahi
	dec a			;b127
	ld hl,00001h		;b128   ; un sitio de la pila
	add hl,sp			;b12b
	ld (hl),a			;b12c   ; lo guarda ahi
	inc a			;b12d   ; era FFh?
	jp z,ordena_fin		;b12e   ; ordena_fin: Los vuelve a colocar y a pintar
	ld e,003h		;b131
	ld hl,0e12ah		;b133   ; 0xE12A personaje 1
ordena_uno:		; Uno
	inc e			;b136   ; es cero?
	dec e			;b137
	jp z,ordena_otra		;b138   ; ordena_otra: Tres pasadas
	push hl			;b13b
	ld bc,0000ch		;b13c
	add hl,bc			;b13f
	ld a,(hl)			;b140
	pop hl			;b141
	push hl			;b142
	push de			;b143
	cp 003h		;b144
	jp c,ordena_sigue		;b146   ; ordena_sigue: Vivo
	call cambia_con_vivo		;b149   ; cambia_con_vivo: Cambia a HL por el ultimo vivo que tenga detras
ordena_sigue:		; Vivo
	pop de			;b14c
	dec e			;b14d
	ld hl,00002h		;b14e   ; un sitio de la pila
	add hl,sp			;b151
	ld (hl),e			;b152   ; lo guarda ahi
	pop de			;b153
	ld hl,00041h		;b154
	add hl,de			;b157
	push hl			;b158
	ld hl,00002h		;b159   ; un sitio de la pila
	add hl,sp			;b15c
	ld e,(hl)			;b15d
	pop hl			;b15e
	jp ordena_uno		;b15f   ; ordena_uno: Uno
ordena_fin:		; Los vuelve a colocar y a pintar
	call 07c92h		;b162   ; b01 coloca_grupo: Pone a los cuatro en el sitio del grupo, y cuenta los vivos
	call 04801h		;b165   ; colores_grupo: Los colores de los cuatro del grupo
	xor a			;b168
	call 07d7ch		;b169   ; b01 esconde_del_grupo: El A, fuera de la pantalla
	ld a,001h		;b16c
	call 07d7ch		;b16e   ; b01 esconde_del_grupo: El A, fuera de la pantalla
	ld a,002h		;b171
	call 07d7ch		;b173   ; b01 esconde_del_grupo: El A, fuera de la pantalla
	ld a,003h		;b176
	call 07d7ch		;b178   ; b01 esconde_del_grupo: El A, fuera de la pantalla
	call 04dc8h		;b17b   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	xor a			;b17e
	ld (0e934h),a		;b17f   ; 0xE934 ha muerto o resucitado alguien
	pop bc			;b182
	ret			;b183
cambia_con_vivo:		; Cambia a HL por el ultimo vivo que tenga detras
	push hl			;b184
	push de			;b185
	ld hl,0ffbah		;b186   ; hace sitio en la pila
	add hl,sp			;b189
	ld sp,hl			;b18a
	ld c,e			;b18b
	call 066e0h		;b18c   ; b01 local_lee: La misma, con el sitio detras de la llamada
	ld c,d			;b18f
	nop			;b190
	call 066a3h		;b191   ; b01 local_pon: La misma, con el sitio en los dos bytes que siguen a la llamada
	ld c,d			;b194
	nop			;b195
	ld de,0e22eh		;b196   ; 0xE22E el grupo en el mapa: cuatro fichas de ocho bytes
cambia_busca:		; Busca al vivo
	inc c			;b199   ; es cero?
	dec c			;b19a
	jp z,cambia_fin		;b19b   ; cambia_fin: Suelta la pila
	ld hl,0ffbfh		;b19e
	add hl,de			;b1a1
	ex de,hl			;b1a2
	ld hl,0000ch		;b1a3
	add hl,de			;b1a6
	ld a,(hl)			;b1a7
	cp 003h		;b1a8
	jp nc,cambia_busca_otro		;b1aa   ; cambia_busca_otro: Otro
	push de			;b1ad
	call 066e0h		;b1ae   ; b01 local_lee: La misma, con el sitio detras de la llamada
	ld c,h			;b1b1
	nop			;b1b2
	push bc			;b1b3
	push hl			;b1b4
	ld hl,00006h		;b1b5   ; un sitio de la pila
	add hl,sp			;b1b8
	ex de,hl			;b1b9
	ld bc,00041h		;b1ba
	pop hl			;b1bd   ; guarda una de las dos fichas en la pila
	push de			;b1be
	call 066a3h		;b1bf   ; b01 local_pon: La misma, con el sitio en los dos bytes que siguen a la llamada
	ld d,b			;b1c2
	nop			;b1c3
	pop de			;b1c4
	call 044aeh		;b1c5   ; copia: LDIR
	pop bc			;b1c8
	ld l,c			;b1c9
	ld h,000h		;b1ca   ; el indice, en 16 bits
	push hl			;b1cc
	ld hl,0004ah		;b1cd   ; un sitio de la pila
	add hl,sp			;b1d0
	ld (hl),c			;b1d1   ; lo guarda ahi
	pop hl			;b1d2
	ld c,l			;b1d3
	ld b,h			;b1d4
	add hl,hl			;b1d5   ; x2
	add hl,hl			;b1d6   ; x4
	add hl,hl			;b1d7   ; x8
	add hl,hl			;b1d8   ; x16
	add hl,hl			;b1d9   ; x32
	add hl,hl			;b1da   ; x64
	add hl,bc			;b1db   ; x65: la ficha de un personaje
	ld c,l			;b1dc   ; BC = HL
	ld b,h			;b1dd
	ld hl,0004ah		;b1de   ; un sitio de la pila
	add hl,sp			;b1e1
	ld e,(hl)			;b1e2   ; la palabra, en DE
	inc hl			;b1e3
	ld d,(hl)			;b1e4
	ld hl,00041h		;b1e5
	add hl,de			;b1e8
	push hl			;b1e9
	ld hl,0004ch		;b1ea   ; un sitio de la pila
	add hl,sp			;b1ed
	ld (hl),e			;b1ee   ; lo guarda ahi
	inc hl			;b1ef
	ld (hl),d			;b1f0
	pop hl			;b1f1
	call 044aeh		;b1f2   ; la otra, en su sitio
	pop de			;b1f5
	ld bc,00041h		;b1f6
	ld hl,00000h		;b1f9   ; un sitio de la pila
	add hl,sp			;b1fc
	push de			;b1fd
	call 044aeh		;b1fe   ; copia: LDIR
	ld hl,0e12ah		;b201   ; y la guardada
	push hl			;b204
	ld hl,0004ch		;b205   ; un sitio de la pila
	add hl,sp			;b208
	ld e,(hl)			;b209   ; la palabra, en DE
	inc hl			;b20a
	ld d,(hl)			;b20b
	pop hl			;b20c
	ld a,e			;b20d   ; resta de dos parejas
	sub l			;b20e
	ld l,a			;b20f   ; la parte baja
	ld a,d			;b210
	sbc a,h			;b211   ; la alta, con lo que se lleve
	ld h,a			;b212
	ld de,00041h		;b213
	call 06612h		;b216   ; b01 divide_signo: HL = HL / DE, con signo
	ld bc,0e107h		;b219   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;b21c   ; el que toca
	ld a,(hl)			;b21d
	call 066a3h		;b21e   ; b01 local_pon: La misma, con el sitio en los dos bytes que siguen a la llamada
	ld b,l			;b221
	nop			;b222
	ld hl,0e12ah		;b223   ; 0xE12A personaje 1
	pop de			;b226
	push af			;b227
	ld a,e			;b228   ; resta de dos parejas
	sub l			;b229
	ld l,a			;b22a   ; la parte baja
	ld a,d			;b22b
	sbc a,h			;b22c   ; la alta, con lo que se lleve
	ld h,a			;b22d
	ld de,00041h		;b22e
	call 06612h		;b231   ; b01 divide_signo: HL = HL / DE, con signo
	ld bc,0e107h		;b234   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;b237   ; el que toca
	push hl			;b238
	ld hl,0004ah		;b239   ; un sitio de la pila
	add hl,sp			;b23c
	ld c,(hl)			;b23d
	pop hl			;b23e
	ld b,000h		;b23f
	push hl			;b241
	ld hl,00045h		;b242   ; un sitio de la pila
	add hl,sp			;b245
	ld e,(hl)			;b246   ; la palabra, en DE
	inc hl			;b247
	ld d,(hl)			;b248
	pop hl			;b249
	push de			;b24a
	call 066a3h		;b24b   ; b01 local_pon: La misma, con el sitio en los dos bytes que siguen a la llamada
	ld c,c			;b24e
	nop			;b24f
	pop de			;b250
	ld hl,00001h		;b251
	add hl,de			;b254
	call 044aeh		;b255   ; copia: LDIR
	pop af			;b258
	call 066e0h		;b259   ; b01 local_lee: La misma, con el sitio detras de la llamada
	ld b,l			;b25c   ; y el numero de personaje
	nop			;b25d
	ld (hl),a			;b25e
	jp cambia_fin		;b25f   ; cambia_fin: Suelta la pila
cambia_busca_otro:		; Otro
	dec c			;b262
	jp cambia_busca		;b263   ; cambia_busca: Busca al vivo
cambia_fin:		; Suelta la pila
	ld hl,0004ah		;b266   ; un sitio de la pila
	add hl,sp			;b269
	ld sp,hl			;b26a
	ret			;b26b

; ----------------------------------------------------------------------
; DATOS t_lunas: Los dibujos de las ocho fases de la luna, ocho bytes cada una
;   0xb26c..0xb2ac  (64 bytes)
DATA_t_lunas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b26c  ........
	defb 010h,060h,0c0h,0c0h,0c0h,0c0h,060h,010h	; b274  .`....`.
	defb 010h,070h,0f0h,0f0h,0f0h,0f0h,070h,010h	; b27c  .p....p.
	defb 010h,078h,0f8h,0f8h,0f8h,0f8h,078h,010h	; b284  .x....x.
	defb 03ch,07eh,0ffh,0ffh,0ffh,0ffh,07eh,03ch	; b28c  <~....~<
	defb 008h,01eh,01fh,01fh,01fh,01fh,01eh,008h	; b294  ........
	defb 008h,00eh,00fh,00fh,00fh,00fh,00eh,008h	; b29c  ........
	defb 008h,006h,003h,003h,003h,003h,006h,008h	; b2a4  ........

; ======================================================================
; CODIGO 0xb2ac..0xb359  (173 bytes)
; ======================================================================


mueve_lunas_fase:		; Pasa a la fase siguiente: la primera luna cada vez y la segunda cada tres
	push bc			;b2ac
	ld e,00eh		;b2ad
	ld a,001h		;b2af
	call 0419ah		;b2b1   ; vdp_registro: A al registro E del VDP
	ld a,(0e271h)		;b2b4   ; 0xE271 fase de la primera luna
	inc a			;b2b7
	and 007h		;b2b8
	ld (0e271h),a		;b2ba   ; 0xE271 fase de la primera luna
	ld hl,00000h		;b2bd   ; un sitio de la pila
	add hl,sp			;b2c0
	ld (hl),a			;b2c1   ; lo guarda ahi
	add a,a			;b2c2   ; x2
	add a,a			;b2c3   ; x4
	add a,a			;b2c4   ; x8
	ld c,a			;b2c5
	ld b,000h		;b2c6   ; en 16 bits
	ld hl,0b26ch		;b2c8   ; su dibujo, en el sprite
	add hl,bc			;b2cb
	ld de,03d10h		;b2cc
	ld c,008h		;b2cf
	push hl			;b2d1
	call 04392h		;b2d2   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;b2d5
	ld de,03510h		;b2d6
	ld c,008h		;b2d9
	call 04392h		;b2db   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;b2de
	xor a			;b2e0
	call 0419ah		;b2e1   ; vdp_registro: A al registro E del VDP
	ld a,(0e26fh)		;b2e4   ; 0xE26F cuenta de la segunda luna
	inc a			;b2e7
	ld (0e26fh),a		;b2e8   ; 0xE26F cuenta de la segunda luna
	cp 003h		;b2eb   ; cada tres
	jp c,fase_dawn		;b2ed   ; fase_dawn: Con las dos en la fase 0 sale el pueblo de Dawn
	ld a,(0e270h)		;b2f0   ; 0xE270 fase de la segunda luna
	ld e,a			;b2f3   ; cierra la puerta de la fase de antes
	xor a			;b2f4
	call pon_puerta_luna		;b2f5   ; pon_puerta_luna: Abre
	xor a			;b2f8
	ld (0e26fh),a		;b2f9   ; 0xE26F cuenta de la segunda luna
	ld e,00eh		;b2fc
	ld a,001h		;b2fe
	call 0419ah		;b300   ; vdp_registro: A al registro E del VDP
	ld a,(0e270h)		;b303   ; 0xE270 fase de la segunda luna
	inc a			;b306
	and 007h		;b307
	ld (0e270h),a		;b309   ; 0xE270 fase de la segunda luna
	add a,a			;b30c   ; x2
	add a,a			;b30d   ; x4
	add a,a			;b30e   ; x8
	ld c,a			;b30f
	ld b,000h		;b310   ; en 16 bits
	ld hl,0b26ch		;b312
	add hl,bc			;b315
	ld de,03cd0h		;b316
	ld c,008h		;b319
	push hl			;b31b
	call 04392h		;b31c   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;b31f
	ld de,034d0h		;b320
	ld c,008h		;b323
	call 04392h		;b325   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;b328
	xor a			;b32a
	call 0419ah		;b32b   ; vdp_registro: A al registro E del VDP
	ld a,(0e270h)		;b32e   ; 0xE270 fase de la segunda luna
	ld e,a			;b331
	ld a,001h		;b332   ; y abre la de ahora
	call pon_puerta_luna		;b334   ; pon_puerta_luna: Abre
fase_dawn:		; Con las dos en la fase 0 sale el pueblo de Dawn
	ld a,(0e270h)		;b337   ; 0xE270 fase de la segunda luna
	or a			;b33a   ; es cero?
	jp nz,fase_fin		;b33b   ; fase_fin: Ya
	ld hl,00000h		;b33e   ; un sitio de la pila
	add hl,sp			;b341
	ld a,(hl)			;b342   ; lo que hay guardado ahi
	or a			;b343   ; es cero?
	jp nz,fase_dawn_quita		;b344   ; fase_dawn_quita: Y al pasar a la 1 se va
	ld a,001h		;b347
	call pon_dawn		;b349   ; pon_dawn: Pone
	jp fase_fin		;b34c   ; fase_fin: Ya
fase_dawn_quita:		; Y al pasar a la 1 se va
	dec a			;b34f   ; era 1?
	jp nz,fase_fin		;b350   ; fase_fin: Ya
	xor a			;b353
	call pon_dawn		;b354   ; pon_dawn: Pone
fase_fin:		; Ya
	pop bc			;b357
	ret			;b358

; ----------------------------------------------------------------------
; DATOS t_puertas_luna: Donde se abre la puerta de cada fase (X, Y)
;   0xb359..0xb369  (16 bytes)
DATA_t_puertas_luna:
	defb 008h,008h	; b359
	defb 039h,02eh	; b35b
	defb 00fh,01bh	; b35d
	defb 024h,03ah	; b35f
	defb 00fh,01dh	; b361
	defb 00ch,037h	; b363
	defb 01fh,01fh	; b365
	defb 03ah,01fh	; b367

; ======================================================================
; CODIGO 0xb369..0xb47d  (276 bytes)
; ======================================================================


pon_puerta_luna:		; Abre (A = 1) o cierra la puerta de la fase E
	push bc			;b369
	push bc			;b36a
	ld l,e			;b36b
	ld h,000h		;b36c   ; el indice, en 16 bits
	add hl,hl			;b36e   ; x2: dos bytes por entrada
	ld bc,0b359h		;b36f
	add hl,bc			;b372
	push af			;b373
	ld a,(hl)			;b374
	push de			;b375
	call 0668bh		;b376   ; b01 local_6_pon: Otra
	pop de			;b379
	ld hl,00004h		;b37a   ; un sitio de la pila
	add hl,sp			;b37d
	ld (hl),a			;b37e   ; lo guarda ahi
	pop af			;b37f
	or a			;b380
	jp z,pon_puerta_quita		;b381   ; pon_puerta_quita: Hierba
	ld hl,00024h		;b384
	jp pon_puerta_ya		;b387   ; 24h: la casilla de la puerta
pon_puerta_quita:		; Hierba
	ld hl,00000h		;b38a
pon_puerta_ya:		; En el mapa
	ld c,l			;b38d
	push de			;b38e
	call 066d4h		;b38f   ; b01 local_4_lee: Otra
	pop de			;b392
	inc hl			;b393
	ld e,(hl)			;b394
	ld hl,00002h		;b395   ; un sitio de la pila
	add hl,sp			;b398
	ld a,(hl)			;b399   ; lo que hay guardado ahi
	call 076dch		;b39a   ; b01 pon_mapa: Pone C en el mapa, y en la pantalla si se ve
	pop bc			;b39d
	pop bc			;b39e
	ret			;b39f
viaja_luna:		; Lleva al grupo a donde dice la primera luna
	ld hl,0e271h		;b3a0   ; 0xE271 fase de la primera luna
	ld l,(hl)			;b3a3
	ld h,000h		;b3a4   ; el indice, en 16 bits
	add hl,hl			;b3a6   ; x2: dos bytes por entrada
	ld bc,0b359h		;b3a7
	add hl,bc			;b3aa
	ld a,(hl)			;b3ab
	ld (0e10dh),a		;b3ac   ; 0xE10D X
	inc hl			;b3af
	ld a,(hl)			;b3b0
	ld (0e10eh),a		;b3b1   ; 0xE10E Y
	ret			;b3b4
pon_dawn:		; Pone (A = 1) o quita el pueblo de Dawn, en X = 37, Y = 53
	or a			;b3b5
	jp z,pon_dawn_quita		;b3b6   ; pon_dawn_quita: 42h
	ld hl,00018h		;b3b9
	jp pon_dawn_ya		;b3bc   ; 18h: un pueblo
pon_dawn_quita:		; 42h: el bosque
	ld hl,00042h		;b3bf
pon_dawn_ya:		; En el mapa
	ld c,l			;b3c2
	ld e,035h		;b3c3
	ld a,025h		;b3c5
	call 076dch		;b3c7   ; b01 pon_mapa: Pone C en el mapa, y en la pantalla si se ve
	ret			;b3ca
remolino:		; Se los traga el remolino
	ld a,00dh		;b3cb   ; musica 13: silencio
	ld (0c000h),a		;b3cd   ; 0xC000 musica que se pide
	xor a			;b3d0
remolino_gira:		; 40 veces
	cp 028h		;b3d1
	jp nc,remolino_hundido		;b3d3   ; remolino_hundido: Se hunde
	push af			;b3d6
	call 041a8h		;b3d7   ; azar: Un byte al azar
	and 003h		;b3da
	add a,a			;b3dc
	inc a			;b3dd   ; el barco da vueltas
	ld (0e234h),a		;b3de   ; 0xE234 rumbo
	call 04dc8h		;b3e1   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	ld a,003h		;b3e4
	call 07bbdh		;b3e6   ; b01 espera_cuadros: Espera A cuadros
	pop af			;b3e9
	inc a			;b3ea
	jp remolino_gira		;b3eb   ; remolino_gira: 40 veces
remolino_hundido:		; Se hunde
	xor a			;b3ee
	call 07ba8h		;b3ef   ; b01 pon_colores: De golpe
	call 053c7h		;b3f2   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	ld c,088h		;b3f5
	ld de,00300h		;b3f7
	ld hl,01800h		;b3fa
	call 040d4h		;b3fd   ; llena_vram: DE bytes de la VRAM desde HL con C
	call 05025h		;b400   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld a,001h		;b403
	call 07ba8h		;b405   ; b01 pon_colores: De golpe
	ld c,05ah		;b408
	ld e,0eeh		;b40a   ; EEh: el barco se ha hundido
	xor a			;b40c
	call 057b1h		;b40d   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	ld a,(0e114h)		;b410   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	or a			;b413   ; es cero?
	jp nz,remolino_fin		;b414   ; remolino_fin: 1
	ld c,05ah		;b417
	ld e,0efh		;b419   ; y si era en el mundo, despiertan en una playa
	xor a			;b41b
	call 057b1h		;b41c   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	ld c,05ah		;b41f
	ld e,0f0h		;b421   ; mensaje F0: Al volver en ti, estabas tirado en una costa desconocida.
	xor a			;b423
	call 057b1h		;b424   ; mensaje_y_espera: El mensaje E, y espera C cuadros
remolino_fin:		; 1: cambia de mundo
	xor a			;b427
	call 07af7h		;b428   ; b01 enciende: Los colores, poco a poco
	ld a,001h		;b42b   ; devuelve 1
	ret			;b42d
pon_remolino:		; El remolino, en su sitio: fijo en Ambrosia y al azar en el mundo
	ld a,(0e114h)		;b42e   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	dec a			;b431   ; era 1?
	jp nz,pon_remolino_azar		;b432   ; pon_remolino_azar: Al azar
	ld a,020h		;b435
	ld (0e9bah),a		;b437   ; en Ambrosia, en X = 32, Y = 57
	ld a,039h		;b43a
	ld (0e9bbh),a		;b43c   ; 0xE9BB Y del remolino
	jp pon_remolino_ya		;b43f   ; pon_remolino_ya: En el mapa
pon_remolino_azar:		; Al azar
	ld a,03fh		;b442
	call 0878fh		;b444   ; b02 dado: Un numero al azar de 0 a A
	ld (0e9bbh),a		;b447   ; 0xE9BB Y del remolino
	ld e,a			;b44a
	push de			;b44b
	ld a,03fh		;b44c
	call 0878fh		;b44e   ; b02 dado: Un numero al azar de 0 a A
	ld (0e9bah),a		;b451   ; 0xE9BA X del remolino
	pop de			;b454
	call 0769fh		;b455   ; tiene que ser agua
	and 03fh		;b458   ; los seis bits bajos: de 0 a 63
	cp 028h		;b45a
	jp c,pon_remolino_azar		;b45c   ; pon_remolino_azar: Al azar
pon_remolino_ya:		; En el mapa: 23h, y no se pisa
	xor a			;b45f
	ld (0e9bch),a		;b460   ; 0xE9BC cuenta del remolino
	ld a,(0e9bbh)		;b463   ; 0xE9BB Y del remolino
	ld c,a			;b466
	ld b,000h		;b467   ; en 16 bits
	ld hl,0e9bah		;b469   ; 0xE9BA X del remolino
	ld l,(hl)			;b46c
	ld h,000h		;b46d   ; el indice, en 16 bits
	add hl,hl			;b46f   ; x2
	add hl,hl			;b470   ; x4
	add hl,hl			;b471   ; x8
	add hl,hl			;b472   ; x16
	add hl,hl			;b473   ; x32
	add hl,hl			;b474   ; x64
	add hl,bc			;b475   ; 64 por columna: la casilla
	ld bc,0c100h		;b476   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;b479   ; el que toca
	ld (hl),0a3h		;b47a
	ret			;b47c

; ----------------------------------------------------------------------
; DATOS t_remolino: 0, 1, -1 y 0: lo que se mueve
;   0xb47d..0xb481  (4 bytes)
DATA_t_remolino:
	defb 000h,001h,0ffh,000h	; b47d

; ======================================================================
; CODIGO 0xb481..0xb93c  (1211 bytes)
; ======================================================================


mueve_remolino:		; Un paso cada cuatro turnos, si hay agua
	push bc			;b481
	ld a,(0e272h)		;b482   ; 0xE272 pasos que quedan con el tiempo parado
	or a			;b485   ; es cero?
	jp nz,mueve_remolino_fin		;b486   ; mueve_remolino_fin: Suelta la pila
	ld a,(0e9bch)		;b489   ; 0xE9BC cuenta del remolino
	inc a			;b48c
	ld (0e9bch),a		;b48d   ; el tiempo esta parado
	cp 004h		;b490
	jp c,mueve_remolino_fin		;b492   ; mueve_remolino_fin: Suelta la pila
	xor a			;b495
	ld (0e9bch),a		;b496   ; 0xE9BC cuenta del remolino
	call 041a8h		;b499   ; azar: Un byte al azar
	and 003h		;b49c
	ld l,a			;b49e
	ld h,000h		;b49f   ; el indice, en 16 bits
	ld bc,0b47dh		;b4a1
	add hl,bc			;b4a4
	ld a,(hl)			;b4a5
	push af			;b4a6
	call 041a8h		;b4a7   ; azar: Un byte al azar
	and 003h		;b4aa
	ld l,a			;b4ac
	ld h,000h		;b4ad   ; el indice, en 16 bits
	ld bc,0b47dh		;b4af
	add hl,bc			;b4b2
	ld e,(hl)			;b4b3
	pop bc			;b4b4
	ld c,b			;b4b5
	inc c			;b4b6   ; es cero?
	dec c			;b4b7
	jp nz,mueve_remolino_mira		;b4b8   ; mueve_remolino_mira: Que hay ahi
	inc e			;b4bb   ; es cero?
	dec e			;b4bc
	jp z,mueve_remolino_fin		;b4bd   ; mueve_remolino_fin: Suelta la pila
mueve_remolino_mira:		; Que hay ahi
	ld a,(0e9bbh)		;b4c0   ; 0xE9BB Y del remolino
	add a,e			;b4c3
	ld e,a			;b4c4
	ld a,(0e9bah)		;b4c5   ; 0xE9BA X del remolino
	add a,c			;b4c8
	ld hl,00000h		;b4c9   ; un sitio de la pila
	add hl,sp			;b4cc
	ld (hl),a			;b4cd   ; lo guarda ahi
	push de			;b4ce
	call 0769fh		;b4cf   ; b01 casilla: Que hay en la casilla X = A, Y = E del mapa
	and 03fh		;b4d2   ; los seis bits bajos: de 0 a 63
	pop de			;b4d4
	cp 028h		;b4d5   ; si no es agua, se queda
	jp c,mueve_remolino_fin		;b4d7   ; mueve_remolino_fin: Suelta la pila
	push de			;b4da
	ld a,(0e9bbh)		;b4db   ; 0xE9BB Y del remolino
	ld c,a			;b4de
	ld b,000h		;b4df   ; en 16 bits
	ld a,(0e9bah)		;b4e1   ; 0xE9BA X del remolino
	add a,040h		;b4e4
	ld l,a			;b4e6
	ld h,000h		;b4e7   ; el indice, en 16 bits
	add hl,hl			;b4e9   ; x2
	add hl,hl			;b4ea   ; x4
	add hl,hl			;b4eb   ; x8
	add hl,hl			;b4ec   ; x16
	add hl,hl			;b4ed   ; x32
	add hl,hl			;b4ee   ; x64
	add hl,bc			;b4ef   ; 64 por columna: la casilla
	ld bc,0c100h		;b4f0   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;b4f3   ; el que toca
	ld c,(hl)			;b4f4
	ld a,(0e9bbh)		;b4f5   ; 0xE9BB Y del remolino
	ld e,a			;b4f8
	ld a,(0e9bah)		;b4f9   ; 0xE9BA X del remolino
	call 076dch		;b4fc   ; deja lo que habia
	pop de			;b4ff
	ld a,e			;b500
	and 03fh		;b501   ; los seis bits bajos: de 0 a 63
	ld (0e9bbh),a		;b503   ; 0xE9BB Y del remolino
	ld e,a			;b506
	ld hl,00000h		;b507   ; un sitio de la pila
	add hl,sp			;b50a
	ld a,(hl)			;b50b   ; lo que hay guardado ahi
	and 03fh		;b50c   ; los seis bits bajos: de 0 a 63
	ld (0e9bah),a		;b50e   ; 0xE9BA X del remolino
	ld c,0a3h		;b511
	call 076dch		;b513   ; b01 pon_mapa: Pone C en el mapa, y en la pantalla si se ve
mueve_remolino_fin:		; Suelta la pila
	pop bc			;b516
	ret			;b517
huida:		; El castillo de Exodus se hunde: hay 60 segundos para salir
	push bc			;b518
	ld a,001h		;b519
	ld (0e2c4h),a		;b51b   ; 0xE2C4 tiembla la tierra
	xor a			;b51e
	ld (0e9b9h),a		;b51f   ; 0xE9B9 cuadros del terremoto
	ld hl,00000h		;b522   ; tiembla
	add hl,sp			;b525
	ld (hl),a			;b526   ; lo guarda ahi
huida_vuelta:		; Una vuelta
	xor a			;b527
	ld (0e265h),a		;b528   ; 0xE265 corre arriba o abajo (1 o 2)
	ld (0e264h),a		;b52b   ; 0xE264 corre a los lados (1 o 2)
	ld hl,(0e22fh)		;b52e   ; 0xE22F X del grupo, en puntos
	ld a,l			;b531
	and 00fh		;b532
	jp nz,huida_sigue		;b534   ; huida_sigue: Sigue el paso
	ld hl,(0e231h)		;b537   ; 0xE231 Y del grupo, en puntos
	ld a,l			;b53a
	and 00fh		;b53b
	jp nz,huida_sigue		;b53d   ; huida_sigue: Sigue el paso
	ld hl,(0e22fh)		;b540   ; 0xE22F X del grupo, en puntos
	ld b,004h		;b543
	call 065e8h		;b545   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;b548
	ld (0e10dh),a		;b549   ; 0xE10D X
	ld hl,(0e231h)		;b54c   ; 0xE231 Y del grupo, en puntos
	ld b,004h		;b54f
	call 065e8h		;b551   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;b554
	ld (0e10eh),a		;b555   ; 0xE10E Y
	xor a			;b558
	ld (0e26ch),a		;b559   ; 0xE26C rumbo del paso que se da
	ld a,006h		;b55c
	call hunde		;b55e   ; seis casillas se vuelven agua en cada paso
	call 08175h		;b561   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	ld (0e266h),a		;b564   ; 0xE266 rumbo del mando
	or a			;b567
	jp z,huida_fila		;b568   ; huida_fila: La fila
	ld a,(0e266h)		;b56b   ; 0xE266 rumbo del mando
	ld (0e234h),a		;b56e   ; 0xE234 rumbo
	call da_paso		;b571   ; da_paso: Un paso hacia A
	cp 002h		;b574   ; compara con 2
	jp nz,huida_fila		;b576   ; huida_fila: La fila
	ld bc,00000h		;b579
	ld e,007h		;b57c
	ld a,01bh		;b57e   ; sale por la puerta: b1B:A033, los creditos
	call 044d5h		;b580   ; llama_banco: Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le
	jp huida_fila		;b583   ; huida_fila: La fila
huida_sigue:		; Sigue el paso
	ld a,(0e266h)		;b586   ; 0xE266 rumbo del mando
	call sigue_paso		;b589   ; sigue_paso: Los puntos que faltan del paso A
huida_fila:		; La fila
	ld a,(0e26ch)		;b58c   ; 0xE26C rumbo del paso que se da
	or a			;b58f   ; es cero?
	jp z,huida_mueve		;b590   ; huida_mueve: Mueve y pinta
	call mueve_fila		;b593   ; mueve_fila: Los otros tres van por donde ha ido el de delante
huida_mueve:		; Mueve y pinta
	call 04dc8h		;b596   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	call mueve_pantalla		;b599   ; mueve_pantalla: Corre la pantalla con el grupo
	call 07d3fh		;b59c   ; b01 pinta_grupo: Los cuatro en la pantalla
	ld a,(0e268h)		;b59f   ; 0xE268 cuenta de turnos
	inc a			;b5a2
	ld (0e268h),a		;b5a3   ; 0xE268 cuenta de turnos
	and 007h		;b5a6
	jp nz,huida_reloj		;b5a8   ; huida_reloj: Cada 60 cuadros, un segundo
	ld a,013h		;b5ab   ; sonido 19: terremoto
	ld (0c001h),a		;b5ad   ; 0xC001 sonido que se pide
huida_reloj:		; Cada 60 cuadros, un segundo
	ld a,(0e9b9h)		;b5b0   ; 0xE9B9 cuadros del terremoto
	cp 03ch		;b5b3   ; compara con 60
	jp c,huida_vuelta		;b5b5   ; huida_vuelta: Una vuelta
	ld hl,00000h		;b5b8   ; un sitio de la pila
	add hl,sp			;b5bb
	ld a,(hl)			;b5bc   ; lo que hay guardado ahi
	inc a			;b5bd
	ld hl,00000h		;b5be   ; un sitio de la pila
	add hl,sp			;b5c1
	ld (hl),a			;b5c2   ; lo guarda ahi
	cp 03ch		;b5c3   ; 60 segundos: no lo cuenta nadie
	jp c,huida_reloj_mas		;b5c5   ; huida_reloj_mas: Otro segundo
	xor a			;b5c8
	ld (0e2c4h),a		;b5c9   ; 0xE2C4 tiembla la tierra
	ld a,007h		;b5cc
	jp huida_fin		;b5ce   ; huida_fin: 7
huida_reloj_mas:		; Otro segundo
	xor a			;b5d1
	ld (0e9b9h),a		;b5d2   ; 0xE9B9 cuadros del terremoto
	jp huida_vuelta		;b5d5   ; huida_vuelta: Una vuelta
huida_fin:		; 7: han muerto
	pop bc			;b5d8
	ret			;b5d9
hunde:		; A casillas al azar se vuelven agua
	push bc			;b5da
hunde_otra:		; Una
	push af			;b5db
hunde_tira:		; Busca
	call 041a8h		;b5dc   ; azar: Un byte al azar
	and 03fh		;b5df   ; los seis bits bajos: de 0 a 63
	ld e,a			;b5e1
	ld d,000h		;b5e2
	push af			;b5e4
	push de			;b5e5
	call 041a8h		;b5e6   ; azar: Un byte al azar
	and 03fh		;b5e9   ; los seis bits bajos: de 0 a 63
	ld hl,00006h		;b5eb   ; un sitio de la pila
	add hl,sp			;b5ee
	ld (hl),a			;b5ef   ; lo guarda ahi
	add a,040h		;b5f0
	ld l,a			;b5f2
	ld h,000h		;b5f3   ; el indice, en 16 bits
	add hl,hl			;b5f5   ; x2
	add hl,hl			;b5f6   ; x4
	add hl,hl			;b5f7   ; x8
	add hl,hl			;b5f8   ; x16
	add hl,hl			;b5f9   ; x32
	add hl,hl			;b5fa   ; x64
	pop de			;b5fb
	add hl,de			;b5fc
	ld bc,0c100h		;b5fd   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;b600   ; el que toca
	pop de			;b601
	ld e,d			;b602
	ld a,(hl)			;b603
	or a			;b604   ; la casilla 0 no: ya no es castillo
	jp nz,hunde_tira		;b605   ; hunde_tira: Busca
	ld hl,00002h		;b608   ; un sitio de la pila
	add hl,sp			;b60b
	ld a,(hl)			;b60c   ; lo que hay guardado ahi
	push de			;b60d
	call hay_alguien		;b60e   ; hay_alguien: Si hay alguno del grupo en X = A, Y = E
	pop de			;b611
	or a			;b612
	jp nz,hunde_tira		;b613   ; hunde_tira: Busca
	ld hl,00002h		;b616   ; un sitio de la pila
	add hl,sp			;b619
	ld a,(hl)			;b61a   ; lo que hay guardado ahi
	ld c,0c3h		;b61b
	call 076dch		;b61d   ; b01 pon_mapa: Pone C en el mapa, y en la pantalla si se ve
	pop af			;b620
	dec a			;b621   ; era 1?
	jp nz,hunde_otra		;b622   ; hunde_otra: Una
	pop bc			;b625
	ret			;b626
hay_alguien:		; Si hay alguno del grupo en X = A, Y = E
	push af			;b627
	push de			;b628
	ld hl,00003h		;b629   ; un sitio de la pila
	add hl,sp			;b62c
	ld (hl),a			;b62d   ; lo guarda ahi
	ld hl,00000h		;b62e   ; un sitio de la pila
	add hl,sp			;b631
	ld (hl),e			;b632   ; lo guarda ahi
	ld de,0e226h		;b633   ; 0xE226 una ficha antes de la primera del grupo
hay_alguien_otro:		; Uno
	ld hl,00008h		;b636
	add hl,de			;b639
	ex de,hl			;b63a
	ld a,(de)			;b63b
	or a			;b63c   ; es cero?
	jp z,hay_alguien_no		;b63d   ; hay_alguien_no: Ninguno
	ld hl,00001h		;b640
	add hl,de			;b643
	ld a,(hl)			;b644   ; la palabra a la que apunta
	inc hl			;b645
	ld h,(hl)			;b646
	ld l,a			;b647   ; en HL
	ld b,004h		;b648
	call 065e8h		;b64a   ; b01 parte_2n_16: HL entre 2 elevado a B
	push hl			;b64d
	ld hl,00005h		;b64e   ; un sitio de la pila
	add hl,sp			;b651
	ld a,(hl)			;b652   ; lo que hay guardado ahi
	pop hl			;b653
	ld c,a			;b654
	ld b,000h		;b655   ; en 16 bits
	ld a,l			;b657
	cp c			;b658
	jp nz,hay_alguien_y		;b659   ; hay_alguien_y: La fila
	ld a,h			;b65c
	cp b			;b65d
hay_alguien_y:		; La fila
	jp nz,hay_alguien_otro		;b65e   ; hay_alguien_otro: Uno
	ld hl,00003h		;b661
	add hl,de			;b664
	ld a,(hl)			;b665   ; la palabra a la que apunta
	inc hl			;b666
	ld h,(hl)			;b667
	ld l,a			;b668   ; en HL
	ld b,004h		;b669
	call 065e8h		;b66b   ; b01 parte_2n_16: HL entre 2 elevado a B
	push hl			;b66e
	ld hl,00002h		;b66f   ; un sitio de la pila
	add hl,sp			;b672
	ld a,(hl)			;b673   ; lo que hay guardado ahi
	pop hl			;b674
	ld c,a			;b675
	ld b,000h		;b676   ; en 16 bits
	ld a,l			;b678
	cp c			;b679
	jp nz,hay_alguien_no_y		;b67a   ; hay_alguien_no_y: No
	ld a,h			;b67d
	cp b			;b67e
hay_alguien_no_y:		; No
	jp nz,hay_alguien_otro		;b67f   ; hay_alguien_otro: Uno
	ld a,001h		;b682
	jp hay_alguien_fin		;b684   ; hay_alguien_fin: Suelta la pila
hay_alguien_no:		; Ninguno
	xor a			;b687
hay_alguien_fin:		; Suelta la pila
	pop bc			;b688
	pop bc			;b689
	ret			;b68a
tapa_vista:		; Tapa (62h) lo que queda detras de una casilla que no deja ver, en ocho direcciones desde el grupo
	ld e,007h		;b68b
	ld hl,0e71ch		;b68d   ; en la misma fila, a la derecha
	call tapa_derecha_de		;b690   ; tapa_derecha_de: Desde la primera que tape, todo lo que quede a la derecha
	ld e,a			;b693
	inc e			;b694   ; es cero?
	dec e			;b695
	jp z,tapa_izquierda		;b696   ; tapa_izquierda: La izquierda
	ld a,007h		;b699
	sub e			;b69b
	ld c,a			;b69c
	ld b,000h		;b69d   ; en 16 bits
	ld hl,0e70ch		;b69f   ; 0xE70C la vista: fila 4, columna 7
	add hl,bc			;b6a2
	push de			;b6a3
	call tapa_derecha_de		;b6a4   ; tapa_derecha_de: Desde la primera que tape, todo lo que quede a la derecha
	pop de			;b6a7
	ld a,007h		;b6a8
	sub e			;b6aa
	ld c,a			;b6ab
	ld b,000h		;b6ac   ; en 16 bits
	ld hl,0e72ch		;b6ae   ; 0xE72C la vista: fila 6, columna 7
	add hl,bc			;b6b1
	call tapa_derecha_de		;b6b2   ; tapa_derecha_de: Desde la primera que tape, todo lo que quede a la derecha
tapa_izquierda:		; La izquierda
	ld e,006h		;b6b5
	ld hl,0e71ch		;b6b7   ; y a la izquierda
	call tapa_izquierda_de		;b6ba   ; tapa_izquierda_de: Lo mismo a la izquierda
	ld e,a			;b6bd
	inc e			;b6be   ; es cero?
	dec e			;b6bf
	jp z,tapa_arriba_abajo		;b6c0   ; tapa_arriba_abajo: Arriba y abajo
	ld a,006h		;b6c3
	sub e			;b6c5
	ld c,a			;b6c6
	ld b,000h		;b6c7   ; en 16 bits
	ld hl,0e70ch		;b6c9   ; 0xE70C la vista: fila 4, columna 7
	ld a,l			;b6cc   ; resta de dos parejas
	sub c			;b6cd
	ld l,a			;b6ce   ; la parte baja
	ld a,h			;b6cf
	sbc a,b			;b6d0   ; la alta, con lo que se lleve
	ld h,a			;b6d1
	push de			;b6d2
	call tapa_izquierda_de		;b6d3   ; tapa_izquierda_de: Lo mismo a la izquierda
	pop de			;b6d6
	ld a,006h		;b6d7
	sub e			;b6d9
	ld c,a			;b6da
	ld b,000h		;b6db   ; en 16 bits
	ld hl,0e72ch		;b6dd   ; 0xE72C la vista: fila 6, columna 7
	ld a,l			;b6e0   ; resta de dos parejas
	sub c			;b6e1
	ld l,a			;b6e2   ; la parte baja
	ld a,h			;b6e3
	sbc a,b			;b6e4   ; la alta, con lo que se lleve
	ld h,a			;b6e5
	call tapa_izquierda_de		;b6e6   ; tapa_izquierda_de: Lo mismo a la izquierda
tapa_arriba_abajo:		; Arriba y abajo
	ld c,005h		;b6e9
	ld de,00010h		;b6eb   ; hacia abajo
	ld hl,0e71ch		;b6ee   ; 0xE71C la vista: fila 5, columna 7
	call tapa_recto		;b6f1   ; tapa_recto: Hacia arriba o abajo, con las dos columnas de al lado
	ld c,004h		;b6f4
	ld de,0fff0h		;b6f6   ; y arriba
	ld hl,0e71ch		;b6f9   ; 0xE71C la vista: fila 5, columna 7
	call tapa_recto		;b6fc   ; tapa_recto: Hacia arriba o abajo, con las dos columnas de al lado
	ld c,005h		;b6ff
	ld de,00011h		;b701   ; en diagonal, desde el centro
	ld hl,0e71ch		;b704   ; 0xE71C la vista: fila 5, columna 7
	call tapa_diagonal		;b707   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,005h		;b70a
	ld de,0000fh		;b70c
	ld hl,0e71ch		;b70f   ; 0xE71C la vista: fila 5, columna 7
	call tapa_diagonal		;b712   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,004h		;b715
	ld de,0fff1h		;b717
	ld hl,0e71ch		;b71a   ; 0xE71C la vista: fila 5, columna 7
	call tapa_diagonal		;b71d   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,004h		;b720
	ld de,0ffefh		;b722
	ld hl,0e71ch		;b725   ; 0xE71C la vista: fila 5, columna 7
	call tapa_diagonal		;b728   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,004h		;b72b
	ld de,0000fh		;b72d
	ld hl,0e72ch		;b730   ; 0xE72C la vista: fila 6, columna 7
	call tapa_diagonal		;b733   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,004h		;b736
	ld de,00011h		;b738
	ld hl,0e72ch		;b73b   ; 0xE72C la vista: fila 6, columna 7
	call tapa_diagonal		;b73e   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,003h		;b741
	ld de,0000fh		;b743
	ld hl,0e73ch		;b746   ; 0xE73C la vista: fila 7, columna 7
	call tapa_diagonal		;b749   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,003h		;b74c
	ld de,00011h		;b74e
	ld hl,0e73ch		;b751   ; 0xE73C la vista: fila 7, columna 7
	call tapa_diagonal		;b754   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,002h		;b757
	ld de,0000fh		;b759
	ld hl,0e74ch		;b75c   ; 0xE74C la vista: fila 8, columna 7
	call tapa_diagonal		;b75f   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,002h		;b762
	ld de,00011h		;b764
	ld hl,0e74ch		;b767   ; 0xE74C la vista: fila 8, columna 7
	call tapa_diagonal		;b76a   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,001h		;b76d
	ld de,0000fh		;b76f
	ld hl,0e75ch		;b772   ; 0xE75C la vista: fila 9, columna 7
	call tapa_diagonal		;b775   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,001h		;b778
	ld de,00011h		;b77a
	ld hl,0e75ch		;b77d   ; 0xE75C la vista: fila 9, columna 7
	call tapa_diagonal		;b780   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,003h		;b783
	ld de,0ffefh		;b785
	ld hl,0e70ch		;b788   ; 0xE70C la vista: fila 4, columna 7
	call tapa_diagonal		;b78b   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,003h		;b78e
	ld de,0fff1h		;b790
	ld hl,0e70ch		;b793   ; 0xE70C la vista: fila 4, columna 7
	call tapa_diagonal		;b796   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,002h		;b799
	ld de,0ffefh		;b79b
	ld hl,0e6fch		;b79e   ; 0xE6FC la vista: fila 3, columna 7
	call tapa_diagonal		;b7a1   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,002h		;b7a4
	ld de,0fff1h		;b7a6
	ld hl,0e6fch		;b7a9   ; 0xE6FC la vista: fila 3, columna 7
	call tapa_diagonal		;b7ac   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,001h		;b7af
	ld de,0ffefh		;b7b1
	ld hl,0e6ech		;b7b4   ; 0xE6EC la vista: fila 2, columna 7
	call tapa_diagonal		;b7b7   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,001h		;b7ba
	ld de,0fff1h		;b7bc
	ld hl,0e6ech		;b7bf   ; 0xE6EC la vista: fila 2, columna 7
	call tapa_diagonal		;b7c2   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,005h		;b7c5
	ld de,0000fh		;b7c7
	ld hl,0e71bh		;b7ca   ; 0xE71B la vista: fila 5, columna 6
	call tapa_diagonal		;b7cd   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,005h		;b7d0
	ld de,0ffefh		;b7d2
	ld hl,0e71bh		;b7d5   ; 0xE71B la vista: fila 5, columna 6
	call tapa_diagonal		;b7d8   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,004h		;b7db
	ld de,0000fh		;b7dd
	ld hl,0e71ah		;b7e0   ; 0xE71A la vista: fila 5, columna 5
	call tapa_diagonal		;b7e3   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,004h		;b7e6
	ld de,0ffefh		;b7e8
	ld hl,0e71ah		;b7eb   ; 0xE71A la vista: fila 5, columna 5
	call tapa_diagonal		;b7ee   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,003h		;b7f1
	ld de,0000fh		;b7f3
	ld hl,0e719h		;b7f6   ; 0xE719 la vista: fila 5, columna 4
	call tapa_diagonal		;b7f9   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,003h		;b7fc
	ld de,0ffefh		;b7fe
	ld hl,0e719h		;b801   ; 0xE719 la vista: fila 5, columna 4
	call tapa_diagonal		;b804   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,002h		;b807
	ld de,0000fh		;b809
	ld hl,0e718h		;b80c   ; 0xE718 la vista: fila 5, columna 3
	call tapa_diagonal		;b80f   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,002h		;b812
	ld de,0ffefh		;b814
	ld hl,0e718h		;b817   ; 0xE718 la vista: fila 5, columna 3
	call tapa_diagonal		;b81a   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,001h		;b81d
	ld de,0000fh		;b81f
	ld hl,0e717h		;b822   ; 0xE717 la vista: fila 5, columna 2
	call tapa_diagonal		;b825   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,001h		;b828
	ld de,0ffefh		;b82a
	ld hl,0e717h		;b82d   ; 0xE717 la vista: fila 5, columna 2
	call tapa_diagonal		;b830   ; y desde la casilla de al lado
	ld c,006h		;b833
	ld de,00011h		;b835
	ld hl,0e71dh		;b838   ; 0xE71D la vista: fila 5, columna 8
	call tapa_diagonal		;b83b   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,006h		;b83e
	ld de,0fff1h		;b840
	ld hl,0e71dh		;b843   ; 0xE71D la vista: fila 5, columna 8
	call tapa_diagonal		;b846   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,005h		;b849
	ld de,00011h		;b84b
	ld hl,0e71eh		;b84e   ; 0xE71E la vista: fila 5, columna 9
	call tapa_diagonal		;b851   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,005h		;b854
	ld de,0fff1h		;b856
	ld hl,0e71eh		;b859   ; 0xE71E la vista: fila 5, columna 9
	call tapa_diagonal		;b85c   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,004h		;b85f
	ld de,00011h		;b861
	ld hl,0e71fh		;b864   ; 0xE71F la vista: fila 5, columna 10
	call tapa_diagonal		;b867   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,004h		;b86a
	ld de,0fff1h		;b86c
	ld hl,0e71fh		;b86f   ; 0xE71F la vista: fila 5, columna 10
	call tapa_diagonal		;b872   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,003h		;b875
	ld de,00011h		;b877
	ld hl,0e720h		;b87a   ; 0xE720 la vista: fila 5, columna 11
	call tapa_diagonal		;b87d   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,003h		;b880
	ld de,0fff1h		;b882
	ld hl,0e720h		;b885   ; 0xE720 la vista: fila 5, columna 11
	call tapa_diagonal		;b888   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,002h		;b88b
	ld de,00011h		;b88d
	ld hl,0e721h		;b890   ; 0xE721 la vista: fila 5, columna 12
	call tapa_diagonal		;b893   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,002h		;b896
	ld de,0fff1h		;b898
	ld hl,0e721h		;b89b   ; 0xE721 la vista: fila 5, columna 12
	call tapa_diagonal		;b89e   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,001h		;b8a1
	ld de,00011h		;b8a3
	ld hl,0e722h		;b8a6   ; 0xE722 la vista: fila 5, columna 13
	call tapa_diagonal		;b8a9   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ld c,001h		;b8ac
	ld de,0fff1h		;b8ae
	ld hl,0e722h		;b8b1   ; 0xE722 la vista: fila 5, columna 13
	call tapa_diagonal		;b8b4   ; tapa_diagonal: Lo mismo a saltos de DE, C casillas
	ret			;b8b7
tapa_derecha_de:		; Desde la primera que tape, todo lo que quede a la derecha
	inc hl			;b8b8
	ld a,(hl)			;b8b9
	and 040h		;b8ba
	jp z,tapa_derecha_sigue		;b8bc   ; tapa_derecha_sigue: Esa deja ver
	ld d,000h		;b8bf
	inc hl			;b8c1
	ld c,062h		;b8c2
	push de			;b8c4
	call 044c8h		;b8c5   ; borra_ram: DE bytes desde HL con C
	dec sp			;b8c8
	pop af			;b8c9   ; recupera un solo byte
	inc sp			;b8ca
	ret			;b8cb
tapa_derecha_sigue:		; Esa deja ver
	dec e			;b8cc
	jp nz,tapa_derecha_de		;b8cd   ; tapa_derecha_de: Desde la primera que tape, todo lo que quede a la derecha
	xor a			;b8d0   ; devuelve 0
	ret			;b8d1
tapa_izquierda_de:		; Lo mismo a la izquierda
	ld c,l			;b8d2   ; BC = HL
	ld b,h			;b8d3
tapa_izquierda_otra:		; Otra
	dec bc			;b8d4
	ld a,(bc)			;b8d5
	and 040h		;b8d6
	jp z,tapa_izquierda_sigue		;b8d8   ; tapa_izquierda_sigue: Esa deja ver
	ld d,000h		;b8db
	ld l,e			;b8dd
	ld h,000h		;b8de   ; el indice, en 16 bits
	ld a,c			;b8e0   ; resta de dos parejas
	sub l			;b8e1
	ld l,a			;b8e2   ; la parte baja
	ld a,b			;b8e3
	sbc a,h			;b8e4   ; la alta, con lo que se lleve
	ld h,a			;b8e5
	ld c,062h		;b8e6
	push de			;b8e8
	call 044c8h		;b8e9   ; borra_ram: DE bytes desde HL con C
	dec sp			;b8ec
	pop af			;b8ed   ; recupera un solo byte
	inc sp			;b8ee
	ret			;b8ef
tapa_izquierda_sigue:		; Esa deja ver
	dec e			;b8f0
	jp nz,tapa_izquierda_otra		;b8f1   ; tapa_izquierda_otra: Otra
	xor a			;b8f4   ; devuelve 0
	ret			;b8f5
tapa_diagonal:		; Lo mismo a saltos de DE, C casillas
	ld b,c			;b8f6
	ld c,040h		;b8f7
tapa_diagonal_otra:		; Otra
	add hl,de			;b8f9
	ld a,c			;b8fa
	and (hl)			;b8fb
	jp nz,tapa_diagonal_ya		;b8fc   ; tapa_diagonal_ya: Esta tapa
	djnz tapa_diagonal_otra		;b8ff   ; tapa_diagonal_otra: Otra
	ret			;b901
tapa_diagonal_ya:		; Esta tapa
	ld a,062h		;b902
tapa_diagonal_pon:		; Las que quedan
	add hl,de			;b904
	ld (hl),a			;b905
	djnz tapa_diagonal_pon		;b906   ; tapa_diagonal_pon: Las que quedan
	ret			;b908
tapa_recto:		; Hacia arriba o abajo, con las dos columnas de al lado
	ld b,c			;b909
	ld c,040h		;b90a
tapa_recto_otra:		; Otra
	add hl,de			;b90c
	ld a,c			;b90d
	and (hl)			;b90e
	jp nz,tapa_recto_ya		;b90f   ; tapa_recto_ya: Esta tapa
	djnz tapa_recto_otra		;b912   ; tapa_recto_otra: Otra
	ret			;b914
tapa_recto_ya:		; Esta tapa
	push hl			;b915
	push bc			;b916
	inc hl			;b917
	call tapa_lado		;b918   ; tapa_lado: La columna de al lado
	pop bc			;b91b
	pop hl			;b91c
	push hl			;b91d
	push bc			;b91e
	dec hl			;b91f
	call tapa_lado		;b920   ; tapa_lado: La columna de al lado
	pop bc			;b923
	pop hl			;b924
	ld a,062h		;b925
tapa_recto_pon:		; Las que quedan
	add hl,de			;b927
	ld (hl),a			;b928
	djnz tapa_recto_pon		;b929   ; tapa_recto_pon: Las que quedan
	ret			;b92b
tapa_lado:		; La columna de al lado
	ld a,c			;b92c
	and (hl)			;b92d
	jp nz,tapa_lado_ya		;b92e   ; tapa_lado_ya: Esta tapa
	add hl,de			;b931
	djnz tapa_lado		;b932   ; tapa_lado: La columna de al lado
	ret			;b934
tapa_lado_ya:		; Esta tapa
	ld a,062h		;b935
tapa_lado_pon:		; Las que quedan
	add hl,de			;b937
	ld (hl),a			;b938
	djnz tapa_lado_pon		;b939   ; tapa_lado_pon: Las que quedan
	ret			;b93b

; ----------------------------------------------------------------------
; DATOS hueco_3: Ceros hasta el final del banco
;   0xb93c..0xc000  (1732 bytes)
DATA_hueco_3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b93c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b94c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b95c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b96c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b97c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b98c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b99c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; babc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bacc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; badc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bafc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbcc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bccc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdcc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bddc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bebc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; becc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bedc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; befc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfcc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfec  ................
	defb 000h,000h,000h,000h	; bffc
