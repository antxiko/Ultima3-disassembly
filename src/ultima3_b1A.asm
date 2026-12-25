; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 1A
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS t_rutinas_1A: Las dieciseis rutinas que se llaman desde fuera: una por
;   orden del menu, y usar un objeto en la pelea
;   0xa000..0xa020  (32 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 1A: las ordenes (hablar, tiendas, cofres, objetos, dinero, rezar...) y el final =====
; ----------------------------------------------------------------------
DATA_t_rutinas_1A:
	defb 0e6h,0a0h	; a000
	defb 020h,0a0h	; a002
	defb 034h,0a0h	; a004
	defb 031h,0b3h	; a006
	defb 0a8h,0aeh	; a008
	defb 06ah,0b1h	; a00a
	defb 01fh,0b8h	; a00c
	defb 044h,0a0h	; a00e
	defb 0a5h,0b8h	; a010
	defb 0d6h,0b8h	; a012
	defb 04fh,0a2h	; a014
	defb 097h,0a2h	; a016
	defb 007h,0a2h	; a018
	defb 0ech,0b9h	; a01a
	defb 020h,0a0h	; a01c
	defb 0dah,0aeh	; a01e

; ======================================================================
; CODIGO 0xa020..0xa022  (2 bytes)
; ======================================================================


orden_nada:		; No hace nada
	xor a			;a020   ; devuelve 0
	ret			;a021

; ----------------------------------------------------------------------
; DATOS t_dx_dy_1A: Lo que suma cada rumbo a la X y a la Y. No la lee nadie:
;   cada fichero de C lleva la suya
;   0xa022..0xa034  (18 bytes)
DATA_t_dx_dy_1A:
	defb 000h,000h,000h,001h,000h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,000h,001h,000h	; a022  ................
	defb 000h,000h	; a032

; ======================================================================
; CODIGO 0xa034..0xa0ca  (150 bytes)
; ======================================================================


orden_atacar:		; Atacar al de delante
	call a_quien_ataca		;a034   ; a_quien_ataca: La de quien hay delante, monstruos tambien
	ld a,l			;a037
	or h			;a038
	jp nz,orden_atacar_si		;a039   ; orden_atacar_si: 8
	xor a			;a03c   ; devuelve 0
	ret			;a03d
orden_atacar_si:		; 8: pelea
	call 08b8ah		;a03e   ; b02 apunta_enemigo: Contra quien es la pelea, y donde esta
	ld a,008h		;a041
	ret			;a043
orden_escalera:		; Subir o bajar: solo en los calabozos
	ld a,(0e114h)		;a044   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;a047   ; compara con 3
	jp nz,orden_escalera_no		;a049   ; orden_escalera_no: 11h
	call usa_escalera		;a04c   ; usa_escalera: La escalera de la casilla
	or a			;a04f   ; que ha dicho?
	ret nz			;a050
orden_escalera_no:		; 11h: no hay escalera
	ld e,011h		;a051   ; mensaje 11: Aquí no hay ninguna escalera.
	xor a			;a053
	call 08231h		;a054   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;a057   ; devuelve 0
	ret			;a058
usa_escalera:		; La escalera de la casilla: 3 sube, 4 baja, 5 las dos cosas
	ld a,(0e7e6h)		;a059   ; 0xE7E6 Y en el calabozo
	ld e,a			;a05c
	ld a,(0e7e5h)		;a05d   ; 0xE7E5 X en el calabozo
	call 07645h		;a060   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	ld (0ebcch),a		;a063   ; 0xEBCC la casilla
	sub 003h		;a066
	cp 003h		;a068
	jp c,usa_escalera_si		;a06a   ; usa_escalera_si: Hay
	xor a			;a06d   ; devuelve 0
	ret			;a06e
usa_escalera_si:		; Hay
	ld a,(0ebcch)		;a06f   ; 0xEBCC la casilla
	cp 005h		;a072   ; compara con 5
	jp nz,usa_escalera_cual		;a074   ; usa_escalera_cual: 3, sube
	ld c,035h		;a077
	ld de,00606h		;a079
	ld hl,00c04h		;a07c
	call 057fch		;a07f   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,002h		;a082   ; 35h: subir o bajar
	ld hl,00d06h		;a084
	call 08263h		;a087   ; b02 elige: Menu de E lineas en HL
	or a			;a08a   ; que ha dicho?
	jp z,usa_escalera_sube		;a08b   ; usa_escalera_sube: Sube
	ld hl,00004h		;a08e
	jp usa_escalera_ya		;a091   ; usa_escalera_ya: La que sea
usa_escalera_sube:		; Sube
	ld hl,00003h		;a094
usa_escalera_ya:		; La que sea
	ld a,l			;a097
usa_escalera_cual:		; 3, sube
	cp 003h		;a098
	jp nz,usa_escalera_baja		;a09a   ; usa_escalera_baja: 4, baja
	ld hl,0e7e3h		;a09d   ; 0xE7E3 piso del calabozo
	dec (hl)			;a0a0
	ld a,(hl)			;a0a1   ; es FFh, el final?
	inc a			;a0a2   ; era FFh?
	jp nz,usa_escalera_arriba		;a0a3   ; usa_escalera_arriba: Un piso arriba
	ld e,01fh		;a0a6   ; mensaje 1F: Volvéis a la superficie.
	xor a			;a0a8
	call 08231h		;a0a9   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,001h		;a0ac   ; del primer piso se sale a la calle
	ret			;a0ae
usa_escalera_arriba:		; Un piso arriba
	ld e,01ch		;a0af   ; mensaje 1C: Subís un piso.
	xor a			;a0b1
	call 08231h		;a0b2   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	jp usa_escalera_fin		;a0b5   ; usa_escalera_fin: 6
usa_escalera_baja:		; 4, baja
	cp 004h		;a0b8
	jp nz,usa_escalera_fin		;a0ba   ; usa_escalera_fin: 6
	ld e,01bh		;a0bd   ; mensaje 1B: Bajáis un piso.
	xor a			;a0bf
	call 08231h		;a0c0   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld hl,0e7e3h		;a0c3   ; 0xE7E3 piso del calabozo
	inc (hl)			;a0c6
usa_escalera_fin:		; 6: ha cambiado de piso
	ld a,006h		;a0c7
	ret			;a0c9

; ----------------------------------------------------------------------
; DATOS t_oficio_gente: Lo que hace cada codigo de F0h a FDh: adivino, medico,
;   armas, armaduras, comida, taberna, objetos, caballos, guardar, iglesia,
;   casino, templo, Lord British y Noriko
;   0xa0ca..0xa0e6  (28 bytes)
DATA_t_oficio_gente:
	defb 06fh,0a9h	; a0ca
	defb 088h,0abh	; a0cc
	defb 088h,0a4h	; a0ce
	defb 088h,0a4h	; a0d0
	defb 088h,0a4h	; a0d2
	defb 0e1h,0a7h	; a0d4
	defb 088h,0a4h	; a0d6
	defb 0e6h,0a9h	; a0d8
	defb 0c6h,0adh	; a0da
	defb 044h,0adh	; a0dc
	defb 07dh,0a8h	; a0de
	defb 02dh,0aah	; a0e0
	defb 086h,0aah	; a0e2
	defb 096h,0a1h	; a0e4

; ======================================================================
; CODIGO 0xa0e6..0xa3d3  (749 bytes)
; ======================================================================


orden_hablar:		; Hablar con el de delante
	call con_quien		;a0e6   ; con_quien: La ficha de quien hay delante, si es gente
	ld (0ebceh),hl		;a0e9   ; 0xEBCE ficha de con quien se habla
	ld a,l			;a0ec
	or h			;a0ed
	jp nz,hablar_si		;a0ee   ; hablar_si: Su frase
	xor a			;a0f1   ; devuelve 0
	ret			;a0f2
hablar_si:		; Su frase
	ld bc,0000ah		;a0f3
	add hl,bc			;a0f6
	ld a,(hl)			;a0f7   ; la palabra a la que apunta
	inc hl			;a0f8
	ld h,(hl)			;a0f9
	ld l,a			;a0fa   ; en HL
	ld (0e878h),hl		;a0fb   ; 0xE878 con quien se habla
	inc hl			;a0fe
	ld a,(hl)			;a0ff
	ld (0ebcdh),a		;a100   ; 0xEBCD frase
	cp 0f0h		;a103   ; compara con 240
	jp c,hablar_dice		;a105   ; F0h en adelante: tiene un oficio
	ld hl,hablar_vuelve		;a108
	push hl			;a10b
	ld (0ebcdh),a		;a10c   ; 0xEBCD frase
	add a,010h		;a10f
	ld l,a			;a111
	ld h,000h		;a112   ; dos bytes por oficio
	add hl,hl			;a114   ; x2: dos bytes por entrada
	ld bc,0a0cah		;a115
	add hl,bc			;a118
	ld c,(hl)			;a119   ; la palabra, en BC
	inc hl			;a11a
	ld b,(hl)			;a11b
	push bc			;a11c
	ld a,(0ebcdh)		;a11d   ; 0xEBCD frase
	add a,010h		;a120
	ret			;a122
hablar_vuelve:		; Vuelve del oficio
	jp hablar_fin		;a123   ; hablar_fin: 0
hablar_dice:		; Dice la frase
	ld e,a			;a126
	ld a,001h		;a127
	call 057beh		;a129   ; dice: El mensaje E de la tabla A en la ventana de abajo
	cp 0f7h		;a12c   ; compara con 247
	jp nz,hablar_segunda		;a12e   ; hablar_segunda: Es la segunda vez seguida que se habla con el?
	ld hl,00c06h		;a131   ; F7h: pregunta si o no
	call si_o_no		;a134   ; si_o_no: Menu de si y no
	or a			;a137   ; que ha dicho?
	jp z,hablar_que_si		;a138   ; hablar_que_si: Si
	ld hl,00001h		;a13b
	jp hablar_sigue		;a13e   ; hablar_sigue: La frase que toque
hablar_que_si:		; Si: la siguiente
	ld hl,00000h		;a141
hablar_sigue:		; La frase que toque
	inc l			;a144
	ld a,(0ebcdh)		;a145   ; 0xEBCD frase
	add a,l			;a148
	ld (0ebcdh),a		;a149   ; si, la frase siguiente; no, la otra
	jp hablar_dice		;a14c   ; hablar_dice: Dice la frase
hablar_segunda:		; Es la segunda vez seguida que se habla con el?
	ld hl,(0e878h)		;a14f   ; 0xE878 con quien se habla
	ex de,hl			;a152
	ld hl,(0e876h)		;a153   ; 0xE876 con quien se hablo antes
	ld a,e			;a156
	cp l			;a157
	jp nz,hablar_segunda_2		;a158   ; hablar_segunda_2: Compara lo alto
	ld a,d			;a15b
	cp h			;a15c
hablar_segunda_2:		; Compara lo alto
	jp nz,hablar_reza		;a15d   ; hablar_reza: E4h
	ld a,(0ebcdh)		;a160   ; 0xEBCD frase
	cp 0a0h		;a163   ; compara con 160
	jp nz,hablar_reza		;a165   ; hablar_reza: E4h
	ld a,(0e10ch)		;a168   ; A0h: la segunda frase ensena a sobornar
	or 001h		;a16b
	ld (0e10ch),a		;a16d   ; 0xE10C ordenes aprendidas: bit 0 regalar, bit 1 rezar
	jp hablar_apunta		;a170   ; hablar_apunta: Con quien se ha hablado
hablar_reza:		; E4h: ensena a rezar
	ld a,(0ebcdh)		;a173   ; 0xEBCD frase
	cp 0e4h		;a176   ; compara con 228
	jp nz,hablar_apunta		;a178   ; hablar_apunta: Con quien se ha hablado
	ld a,(0e10ch)		;a17b   ; 0xE10C ordenes aprendidas: bit 0 regalar, bit 1 rezar
	or 002h		;a17e
	ld (0e10ch),a		;a180   ; 0xE10C ordenes aprendidas: bit 0 regalar, bit 1 rezar
hablar_apunta:		; Con quien se ha hablado
	ld hl,(0ebceh)		;a183   ; 0xEBCE ficha de con quien se habla
	ld bc,0000ah		;a186
	add hl,bc			;a189
	ld a,(hl)			;a18a   ; la palabra a la que apunta
	inc hl			;a18b
	ld h,(hl)			;a18c
	ld l,a			;a18d   ; en HL
	ld (0e876h),hl		;a18e   ; 0xE876 con quien se hablo antes
	call 0574ah		;a191   ; espera_boton: Espera a que se suelte todo y se apriete un boton o el mando
hablar_fin:		; 0
	xor a			;a194   ; devuelve 0
	ret			;a195
noriko:		; Hidaka Noriko pregunta si se ha comprado su disco, con su musica
	ld a,008h		;a196   ; musica 8: la del castillo de Lord British
	ld (0c000h),a		;a198   ; 0xC000 musica que se pide
	xor a			;a19b
noriko_otra:		; Lo pregunta hasta que se diga que si
	ld e,06fh		;a19c   ; mensaje 6F: Soy Noriko Hidaka. ¿Habéis comprado mi disco?
	push af			;a19e   ; 6Fh
	xor a			;a19f
	call 057beh		;a1a0   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld hl,00c04h		;a1a3
	call si_o_no		;a1a6   ; si_o_no: Menu de si y no
	pop hl			;a1a9
	ld l,h			;a1aa
	or a			;a1ab
	jp nz,noriko_no		;a1ac   ; noriko_no: No
	inc l			;a1af   ; es cero?
	dec l			;a1b0
	jp z,noriko_a_la_primera		;a1b1   ; noriko_a_la_primera: A la primera
	ld hl,00099h		;a1b4
	jp noriko_dice		;a1b7   ; noriko_dice: Lo que contesta
noriko_a_la_primera:		; A la primera
	ld hl,0008ch		;a1ba
noriko_dice:		; Lo que contesta
	ld e,l			;a1bd   ; si se dice que no y luego que si, no se lo cree
	xor a			;a1be
	call 08231h		;a1bf   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;a1c2
noriko_no:		; No
	inc a			;a1c3   ; era FFh?
	jp nz,noriko_insiste		;a1c4   ; noriko_insiste: Otra vez
	ret			;a1c7
noriko_insiste:		; Otra vez
	ld a,001h		;a1c8
	jp noriko_otra		;a1ca   ; noriko_otra: Lo pregunta hasta que se diga que si
si_o_no:		; Menu de si y no: 0, si
	ld de,00606h		;a1cd
	ld c,065h		;a1d0
	push hl			;a1d2
	call 057fch		;a1d3   ; di_en: Lo mismo en la ventana que digan HL y DE
	pop hl			;a1d6
	inc h			;a1d7
	inc hl			;a1d8
	inc hl			;a1d9
	ld e,002h		;a1da
	call 08263h		;a1dc   ; b02 elige: Menu de E lineas en HL
	ret			;a1df
pregunta:		; Dice A y pregunta; si no, contesta E
	ld hl,0ebd0h		;a1e0   ; 0xEBD0 mensaje si dice que no
	ld (hl),e			;a1e3
	ld e,a			;a1e4
	xor a			;a1e5
	call 057beh		;a1e6   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld hl,00c06h		;a1e9
	call si_o_no		;a1ec   ; si_o_no: Menu de si y no
	push af			;a1ef
	ld hl,0ebd0h		;a1f0   ; 0xEBD0 mensaje si dice que no
	ld e,(hl)			;a1f3
	or a			;a1f4
	jp z,pregunta_fin		;a1f5   ; pregunta_fin: Lo que ha elegido
	dec a			;a1f8   ; era 1?
	jp nz,pregunta_fin		;a1f9   ; pregunta_fin: Lo que ha elegido
	ld a,e			;a1fc
	inc a			;a1fd   ; era FFh?
	jp z,pregunta_fin		;a1fe   ; pregunta_fin: Lo que ha elegido
	xor a			;a201
	call 08231h		;a202   ; b02 di_y_espera: Dice el mensaje E y espera un boton
pregunta_fin:		; Lo que ha elegido
	pop af			;a205
	ret			;a206
orden_soborno:		; Sobornar con 100 monedas al de delante: si es un guardia, se va
	call con_quien		;a207   ; con_quien: La ficha de quien hay delante, si es gente
	ld a,l			;a20a
	or h			;a20b
	jp nz,soborno_quien		;a20c   ; soborno_quien: Quien paga
	xor a			;a20f   ; devuelve 0
	ret			;a210
soborno_quien:		; Quien paga
	ld a,001h		;a211
	push hl			;a213
	call paga_quien		;a214   ; paga_quien: Quien paga, y su dinero
	ld (0ebd1h),a		;a217   ; 0xEBD1 quien paga
	pop de			;a21a
	cp 0ffh		;a21b   ; FFh: no hay, o se acaba
	jp z,soborno_no		;a21d   ; soborno_no: No puede
	push de			;a220
	ld de,00064h		;a221
	call le_llega		;a224   ; le_llega: Si el personaje A tiene DE monedas
	pop de			;a227
	or a			;a228
	jp nz,soborno_paga		;a229   ; soborno_paga: Paga
soborno_no:		; No puede
	xor a			;a22c   ; devuelve 0
	ret			;a22d
soborno_paga:		; Paga
	push de			;a22e
	ld a,(0ebd1h)		;a22f   ; 0xEBD1 quien paga
	ld de,0ff9ch		;a232
	call paga		;a235   ; paga: Suma DE al dinero de A, y la ventana
	ld e,058h		;a238   ; mensaje 58: Gracias.
	xor a			;a23a
	call 08231h		;a23b   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	pop de			;a23e
	ld hl,00001h		;a23f
	add hl,de			;a242
	ld a,(hl)			;a243   ; 0Eh: un guardia
	cp 00eh		;a244
	jp nz,soborno_fin		;a246   ; soborno_fin: 0
	ex de,hl			;a249
	call 08e47h		;a24a   ; b02 borra_ficha: Lo borra del todo
soborno_fin:		; 0
	xor a			;a24d   ; devuelve 0
	ret			;a24e
orden_caballo:		; Montar o bajar del caballo
	ld a,(0e10bh)		;a24f   ; 0xE10B tienen caballos
	or a			;a252   ; es cero?
	jp nz,caballo_si		;a253   ; caballo_si: Los hay
	ld e,013h		;a256   ; mensaje 13: No tenéis caballos.
	xor a			;a258
	call 08231h		;a259   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;a25c   ; devuelve 0
	ret			;a25d
caballo_si:		; Los hay
	ld a,(0e11ah)		;a25e   ; 0xE11A van a caballo
	xor 001h		;a261
	ld (0e11ah),a		;a263   ; 0xE11A van a caballo
	or a			;a266
	jp z,caballo_pie		;a267   ; caballo_pie: A pie
	ld a,(0e9b6h)		;a26a   ; 0xE9B6 van en barco
	or a			;a26d   ; es cero?
	jp nz,caballo_pie		;a26e   ; caballo_pie: A pie
	ld hl,00001h		;a271
	jp caballo_paso		;a274   ; embarcados, no
caballo_pie:		; A pie
	ld hl,00000h		;a277
caballo_paso:		; Dos o tres cuadros por paso
	ld bc,00003h		;a27a
	ld a,c			;a27d   ; resta de dos parejas
	sub l			;a27e
	ld c,a			;a27f   ; la parte baja
	ld a,b			;a280
	sbc a,h			;a281   ; la alta, con lo que se lleve
	ld b,a			;a282
	ld a,c			;a283
	ld (0e9b8h),a		;a284   ; 0xE9B8 cuadros por paso
	call 04dc8h		;a287   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	ld hl,0e11ah		;a28a   ; 0xE11A van a caballo
	ld a,062h		;a28d
	sub (hl)			;a28f   ; 61h monta, 62h baja
	ld e,a			;a290
	xor a			;a291
	call 08231h		;a292   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;a295   ; devuelve 0
	ret			;a296
orden_orden:		; Cambiar el orden de dos del grupo
	push bc			;a297
	push bc			;a298
	push bc			;a299
	push bc			;a29a
	push bc			;a29b
	push bc			;a29c
	push bc			;a29d
	push bc			;a29e
	push bc			;a29f
	push bc			;a2a0
	push bc			;a2a1
	push bc			;a2a2
	push bc			;a2a3
	push bc			;a2a4
	push bc			;a2a5
	push bc			;a2a6
	push bc			;a2a7
	push bc			;a2a8
	push bc			;a2a9
	push bc			;a2aa
	push bc			;a2ab
	push bc			;a2ac
	push bc			;a2ad
	push bc			;a2ae
	push bc			;a2af
	push bc			;a2b0
	push bc			;a2b1
	push bc			;a2b2
	push bc			;a2b3
	push bc			;a2b4
	push bc			;a2b5
	push bc			;a2b6
	push bc			;a2b7
	ld a,001h		;a2b8   ; 65 bytes en la pila, con 33 `push bc`
	call 08238h		;a2ba   ; b02 quien: Quien lo hace? A = 1, que este vivo
	cp 0ffh		;a2bd   ; compara con 255
	jp z,orden_no		;a2bf   ; orden_no: Se deja
	push af			;a2c2
	ld a,001h		;a2c3
	call 08242h		;a2c5   ; b02 a_quien: A quien? A = 1, que este vivo
	pop hl			;a2c8
	ld l,h			;a2c9
	cp 0ffh		;a2ca   ; FFh: no hay, o se acaba
	jp nz,orden_cambia		;a2cc   ; orden_cambia: Los dos
orden_no:		; Se deja
	xor a			;a2cf
	jp orden_fin		;a2d0   ; orden_fin: Suelta los 65 bytes
orden_cambia:		; Los dos
	ld h,000h		;a2d3
	push hl			;a2d5
	ld c,l			;a2d6
	ld b,h			;a2d7
	add hl,hl			;a2d8   ; x2
	add hl,hl			;a2d9   ; x4
	add hl,hl			;a2da   ; x8
	add hl,hl			;a2db   ; x16
	add hl,hl			;a2dc   ; x32
	add hl,hl			;a2dd   ; x64
	add hl,bc			;a2de   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a2df   ; 0xE12A personaje 1
	add hl,bc			;a2e2   ; el que toca
	push hl			;a2e3
	ld hl,00004h		;a2e4   ; un sitio de la pila
	add hl,sp			;a2e7
	ex de,hl			;a2e8
	ld bc,00041h		;a2e9
	pop hl			;a2ec
	ld (0ebd3h),a		;a2ed   ; 0xEBD3 el otro
	call 044aeh		;a2f0   ; copia: LDIR
	pop hl			;a2f3
	ld h,000h		;a2f4
	push hl			;a2f6
	ld c,l			;a2f7   ; guarda el primero
	ld b,h			;a2f8
	add hl,hl			;a2f9   ; x2
	add hl,hl			;a2fa   ; x4
	add hl,hl			;a2fb   ; x8
	add hl,hl			;a2fc   ; x16
	add hl,hl			;a2fd   ; x32
	add hl,hl			;a2fe   ; x64
	add hl,bc			;a2ff   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a300   ; 0xE12A personaje 1
	add hl,bc			;a303   ; el que toca
	ex de,hl			;a304
	ld a,(0ebd3h)		;a305   ; 0xEBD3 el otro
	ld l,a			;a308
	ld h,000h		;a309   ; el indice, en 16 bits
	ld c,l			;a30b
	ld b,h			;a30c
	add hl,hl			;a30d   ; x2
	add hl,hl			;a30e   ; x4
	add hl,hl			;a30f   ; x8
	add hl,hl			;a310   ; x16
	add hl,hl			;a311   ; x32
	add hl,hl			;a312   ; x64
	add hl,bc			;a313   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a314   ; 0xE12A personaje 1
	add hl,bc			;a317   ; el que toca
	ld bc,00041h		;a318
	push af			;a31b
	call 044aeh		;a31c   ; el segundo, en su sitio
	pop hl			;a31f
	ld l,h			;a320
	ld h,000h		;a321   ; el indice, en 16 bits
	ld a,l			;a323
	ld (0ebd3h),a		;a324   ; 0xEBD3 el otro
	ld c,l			;a327
	ld b,h			;a328
	add hl,hl			;a329   ; x2
	add hl,hl			;a32a   ; x4
	add hl,hl			;a32b   ; x8
	add hl,hl			;a32c   ; x16
	add hl,hl			;a32d   ; x32
	add hl,hl			;a32e   ; x64
	add hl,bc			;a32f   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a330   ; 0xE12A personaje 1
	add hl,bc			;a333   ; el que toca
	ex de,hl			;a334
	ld bc,00041h		;a335
	ld hl,00002h		;a338   ; un sitio de la pila
	add hl,sp			;a33b
	call 044aeh		;a33c   ; y el guardado
	pop hl			;a33f
	ld h,000h		;a340
	ld a,l			;a342
	ld (0ebd2h),a		;a343   ; 0xEBD2 uno
	push hl			;a346
	ld bc,0e107h		;a347   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a34a   ; el que toca
	ld a,(hl)			;a34b
	ld hl,0ebd3h		;a34c   ; 0xEBD3 el otro
	ld e,(hl)			;a34f
	ld l,e			;a350
	ld h,000h		;a351   ; el indice, en 16 bits
	ld bc,0e107h		;a353   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a356   ; el que toca
	push af			;a357
	ld a,(hl)			;a358
	ld hl,(0ebd2h)		;a359   ; 0xEBD2 uno
	ld h,000h		;a35c
	ld bc,0e107h		;a35e   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a361   ; los numeros de personaje
	ld (hl),a			;a362
	ld l,e			;a363
	ld h,000h		;a364   ; el indice, en 16 bits
	ld bc,0e107h		;a366   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a369   ; el que toca
	pop af			;a36a
	ld (hl),a			;a36b
	pop hl			;a36c
	ld h,000h		;a36d
	ld a,l			;a36f
	ld (0ebd2h),a		;a370   ; 0xEBD2 uno
	push hl			;a373
	add hl,hl			;a374   ; x2
	add hl,hl			;a375   ; x4
	add hl,hl			;a376   ; x8
	ld bc,0e233h		;a377   ; 0xE233 oficio con que se pinta
	add hl,bc			;a37a   ; el que toca
	ld a,(hl)			;a37b
	ld l,e			;a37c
	ld h,000h		;a37d   ; el indice, en 16 bits
	add hl,hl			;a37f   ; x2
	add hl,hl			;a380   ; x4
	add hl,hl			;a381   ; x8
	ld bc,0e233h		;a382   ; 0xE233 oficio con que se pinta
	add hl,bc			;a385   ; el que toca
	push af			;a386
	ld a,(hl)			;a387
	ld hl,(0ebd2h)		;a388   ; 0xEBD2 uno
	ld h,000h		;a38b
	add hl,hl			;a38d   ; x2
	add hl,hl			;a38e   ; x4
	add hl,hl			;a38f   ; x8
	ld bc,0e233h		;a390   ; 0xE233 oficio con que se pinta
	add hl,bc			;a393   ; el que toca
	ld (hl),a			;a394
	ld l,e			;a395
	ld h,000h		;a396   ; el indice, en 16 bits
	add hl,hl			;a398   ; x2
	add hl,hl			;a399   ; x4
	add hl,hl			;a39a   ; x8
	ld bc,0e233h		;a39b   ; 0xE233 oficio con que se pinta
	add hl,bc			;a39e   ; el que toca
	pop af			;a39f
	ld (hl),a			;a3a0   ; y los oficios con que se pintan
	ld l,e			;a3a1
	ld h,000h		;a3a2   ; el indice, en 16 bits
	add hl,hl			;a3a4   ; x2
	add hl,hl			;a3a5   ; x4
	add hl,hl			;a3a6   ; x8
	ld bc,0e235h		;a3a7   ; 0xE235 dibujo puesto
	add hl,bc			;a3aa   ; el que toca
	ld (hl),0ffh		;a3ab
	pop hl			;a3ad
	ld h,000h		;a3ae
	add hl,hl			;a3b0   ; x2
	add hl,hl			;a3b1   ; x4
	add hl,hl			;a3b2   ; x8
	ld bc,0e235h		;a3b3   ; 0xE235 dibujo puesto
	add hl,bc			;a3b6   ; el que toca
	ld (hl),0ffh		;a3b7
	call 04801h		;a3b9   ; colores_grupo: Los colores de los cuatro del grupo
	call 04dc8h		;a3bc   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	ld e,00eh		;a3bf
	ld a,002h		;a3c1
	call 0419ah		;a3c3   ; vdp_registro: A al registro E del VDP
	ld e,016h		;a3c6   ; mensaje 16: Os habéis cambiado de sitio.
	xor a			;a3c8
	call 08231h		;a3c9   ; se pintan otra vez
	xor a			;a3cc
orden_fin:		; Suelta los 65 bytes
	ld hl,00042h		;a3cd   ; un sitio de la pila
	add hl,sp			;a3d0
	ld sp,hl			;a3d1
	ret			;a3d2

; ----------------------------------------------------------------------
; DATOS t_vende_armas: A como se venden las armas, de la 1 a la 7
;   0xa3d3..0xa3e1  (14 bytes)
DATA_t_vende_armas:
	defb 005h,000h	; a3d3
	defb 01eh,000h	; a3d5
	defb 03ch,000h	; a3d7
	defb 07dh,000h	; a3d9
	defb 05eh,001h	; a3db
	defb 0c8h,000h	; a3dd
	defb 0fah,000h	; a3df

; ----------------------------------------------------------------------
; DATOS t_vende_armaduras: Las armaduras, de la 1 a la 6
;   0xa3e1..0xa3ed  (12 bytes)
DATA_t_vende_armaduras:
	defb 04bh,000h	; a3e1
	defb 0c3h,000h	; a3e3
	defb 03fh,002h	; a3e5
	defb 0c4h,009h	; a3e7
	defb 0f2h,017h	; a3e9
	defb 03ah,020h	; a3eb

; ----------------------------------------------------------------------
; DATOS t_vende_comida: La comida: 10, 50 y 100
;   0xa3ed..0xa3f3  (6 bytes)
DATA_t_vende_comida:
	defb 00ah,000h	; a3ed
	defb 032h,000h	; a3ef
	defb 064h,000h	; a3f1

; ----------------------------------------------------------------------
; DATOS t_vende_armas_dawn: Las armas de Dawn, de la 8 a la 14
;   0xa3f3..0xa401  (14 bytes)
DATA_t_vende_armas_dawn:
	defb 090h,001h	; a3f3
	defb 01ah,004h	; a3f5
	defb 020h,003h	; a3f7
	defb 0b0h,004h	; a3f9
	defb 08ch,00ah	; a3fb
	defb 096h,019h	; a3fd
	defb 0c6h,011h	; a3ff

; ----------------------------------------------------------------------
; DATOS t_vende_objetos: Los objetos: velas, llave, gema, arena y tienda
;   0xa401..0xa40b  (10 bytes)
DATA_t_vende_objetos:
	defb 01eh,000h	; a401
	defb 032h,000h	; a403
	defb 04bh,000h	; a405
	defb 05ah,000h	; a407
	defb 064h,000h	; a409

; ----------------------------------------------------------------------
; DATOS t_compra_armas: A como las compran: armas
;   0xa40b..0xa419  (14 bytes)
DATA_t_compra_armas:
	defb 004h,000h	; a40b
	defb 019h,000h	; a40d
	defb 032h,000h	; a40f
	defb 064h,000h	; a411
	defb 018h,001h	; a413
	defb 0a0h,000h	; a415
	defb 0c8h,000h	; a417

; ----------------------------------------------------------------------
; DATOS t_compra_armaduras: Armaduras
;   0xa419..0xa425  (12 bytes)
DATA_t_compra_armaduras:
	defb 040h,001h	; a419
	defb 048h,003h	; a41b
	defb 080h,002h	; a41d
	defb 0c0h,003h	; a41f
	defb 070h,008h	; a421
	defb 078h,014h	; a423

; ----------------------------------------------------------------------
; DATOS t_compra_armas_dawn: Y armas de Dawn
;   0xa425..0xa433  (14 bytes)
DATA_t_compra_armas_dawn:
	defb 038h,00eh	; a425
	defb 03ch,000h	; a427
	defb 0a0h,000h	; a429
	defb 0cch,001h	; a42b
	defb 0d0h,007h	; a42d
	defb 024h,013h	; a42f
	defb 0c8h,019h	; a431

; ----------------------------------------------------------------------
; DATOS t_tiendas: Las cinco tiendas, 16 bytes: saludo, si compra, ventana,
;   lista, opciones, precios, rutina, y lo de vender
;   0xa433..0xa488  (85 bytes)
DATA_t_tiendas:
	defb 077h,001h,004h,00ch,010h,012h,0aeh,002h,007h,0d3h,0a3h,0b8h,0a6h,007h,000h,00bh	; a433  w...............
	defb 0a4h,078h,001h,004h,00ch,00eh,012h,0abh,002h,006h,0e1h,0a3h,0cah,0a6h,006h,000h	; a443  .x..............
	defb 027h,0a4h,079h,000h,000h,00ah,00ah,00ch,0b1h,004h,003h,0edh,0a3h,00dh,0a7h,000h	; a453  '.y.............
	defb 000h,000h,000h,077h,001h,004h,00ch,010h,012h,0b0h,002h,007h,0f3h,0a3h,0beh,0a6h	; a463  ...w............
	defb 00eh,008h,00bh,0a4h,07ah,000h,004h,00ch,00ch,012h,0ach,002h,005h,001h,0a4h,0d0h	; a473  ....z...........
	defb 0a6h,000h,000h,000h,000h	; a483

; ======================================================================
; CODIGO 0xa488..0xa707  (639 bytes)
; ======================================================================


tienda:		; Una tienda: armas, armaduras, comida u objetos
	ld (0ebd4h),a		;a488   ; 0xEBD4 clase de tienda
	cp 002h		;a48b   ; compara con 2
	jp nz,tienda_ficha		;a48d   ; tienda_ficha: Su ficha
	ld a,(0e113h)		;a490   ; en Dawn, las armas son otras
	cp 003h		;a493
	jp nz,tienda_ficha		;a495   ; tienda_ficha: Su ficha
	ld a,005h		;a498
	ld (0ebd4h),a		;a49a   ; 0xEBD4 clase de tienda
tienda_ficha:		; Su ficha
	ld a,(0ebd4h)		;a49d   ; 0xEBD4 clase de tienda
	dec a			;a4a0
	dec a			;a4a1
	ld l,a			;a4a2
	ld h,000h		;a4a3   ; el indice, en 16 bits
	ld c,l			;a4a5   ; BC = HL
	ld b,h			;a4a6
	add hl,hl			;a4a7   ; x2
	add hl,hl			;a4a8   ; x4
	add hl,hl			;a4a9   ; x8
	add hl,hl			;a4aa   ; x16
	add hl,bc			;a4ab
	ld bc,0a433h		;a4ac
	add hl,bc			;a4af
	ld (0ebd8h),hl		;a4b0   ; 0xEBD8 ficha de la tienda
	ld a,(hl)			;a4b3   ; el saludo
	ld e,a			;a4b4
	xor a			;a4b5
	call 057beh		;a4b6   ; dice: El mensaje E de la tabla A en la ventana de abajo
tienda_que:		; Comprar o vender
	xor a			;a4b9
	ld (0ebd7h),a		;a4ba   ; 0xEBD7 0 compra, 1 vende
	ld hl,(0ebd8h)		;a4bd   ; 0xEBD8 ficha de la tienda
	inc hl			;a4c0
	ld a,(hl)			;a4c1
	or a			;a4c2   ; es cero?
	jp z,tienda_quien		;a4c3   ; tienda_quien: Quien
	call compra_o_vende		;a4c6   ; compra_o_vende: 80h
	ld (0ebd7h),a		;a4c9   ; 0xEBD7 0 compra, 1 vende
	inc a			;a4cc   ; era FFh?
	ret z			;a4cd
tienda_quien:		; Quien
	ld a,001h		;a4ce
	call paga_quien		;a4d0   ; paga_quien: Quien paga, y su dinero
	ld (0ebd5h),a		;a4d3   ; 0xEBD5 quien paga
	inc a			;a4d6   ; era FFh?
	ret z			;a4d7
tienda_vende:		; Vende?
	ld a,(0ebd7h)		;a4d8   ; 0xEBD7 0 compra, 1 vende
	or a			;a4db   ; es cero?
	jp z,tienda_lista		;a4dc   ; tienda_lista: La lista de lo que hay
	ld a,(0ebd4h)		;a4df   ; 0xEBD4 clase de tienda
	ld c,a			;a4e2
	ld a,(0ebd5h)		;a4e3   ; 0xEBD5 quien paga
	ld e,a			;a4e6
	ld hl,(0ebd8h)		;a4e7   ; 0xEBD8 ficha de la tienda
	call tienda_compra		;a4ea   ; tienda_compra: La tienda compra lo que lleva
	inc a			;a4ed   ; era FFh?
	jp nz,tienda_mas		;a4ee   ; tienda_mas: 85h
	ret			;a4f1
tienda_lista:		; La lista de lo que hay
	ld hl,(0ebd8h)		;a4f2   ; 0xEBD8 ficha de la tienda
	ex de,hl			;a4f5
	ld hl,00006h		;a4f6
	add hl,de			;a4f9
	ld c,(hl)			;a4fa
	push de			;a4fb
	push bc			;a4fc
	ld hl,00004h		;a4fd
	add hl,de			;a500
	ld c,e			;a501   ; BC = DE
	ld b,d			;a502
	ld e,(hl)			;a503   ; la palabra, en DE
	inc hl			;a504
	ld d,(hl)			;a505
	ld hl,00002h		;a506
	add hl,bc			;a509
	ld a,(hl)			;a50a   ; la palabra a la que apunta
	inc hl			;a50b
	ld h,(hl)			;a50c
	ld l,a			;a50d   ; en HL
	pop bc			;a50e
	call 057fch		;a50f   ; di_en: Lo mismo en la ventana que digan HL y DE
	pop bc			;a512
	ld hl,00008h		;a513
	add hl,bc			;a516
	ld e,(hl)			;a517
	push bc			;a518
	push de			;a519
	ld hl,00002h		;a51a
	add hl,bc			;a51d
	ld e,c			;a51e   ; DE = BC
	ld d,b			;a51f
	ld c,(hl)			;a520   ; la palabra, en BC
	inc hl			;a521
	ld b,(hl)			;a522
	ld hl,00007h		;a523
	add hl,de			;a526
	ld l,(hl)			;a527
	ld h,000h		;a528   ; el indice, en 16 bits
	add hl,bc			;a52a
	inc h			;a52b
	pop de			;a52c
	call 08263h		;a52d   ; b02 elige: Menu de E lineas en HL
	ld c,a			;a530
	ld a,c			;a531
	pop hl			;a532
	inc a			;a533   ; era FFh?
	ret z			;a534
	inc hl			;a535
	ld a,(hl)			;a536
	or a			;a537   ; es cero?
	jp z,tienda_precio		;a538   ; tienda_precio: El precio
	ld a,(0ebd4h)		;a53b   ; 0xEBD4 clase de tienda
	ld e,a			;a53e
	ld a,(0ebd5h)		;a53f   ; si no lo puede usar, avisa
	push bc			;a542
	call tienda_puede		;a543   ; tienda_puede: Mira si el oficio puede con eso
	pop bc			;a546
	or a			;a547
	jp nz,tienda_mas		;a548   ; tienda_mas: 85h
tienda_precio:		; El precio
	ld hl,0ebd6h		;a54b   ; 0xEBD6 que compra
	ld (hl),c			;a54e
	ld hl,(0ebd8h)		;a54f   ; 0xEBD8 ficha de la tienda
	push bc			;a552
	ld bc,00009h		;a553
	add hl,bc			;a556
	ld c,(hl)			;a557   ; la palabra, en BC
	inc hl			;a558
	ld b,(hl)			;a559
	push bc			;a55a
	ld hl,0ebd6h		;a55b   ; 0xEBD6 que compra
	ld c,(hl)			;a55e
	ld l,c			;a55f
	ld h,000h		;a560   ; el indice, en 16 bits
	add hl,hl			;a562   ; x2: dos bytes por entrada
	pop bc			;a563
	add hl,bc			;a564
	ld e,(hl)			;a565   ; la palabra, en DE
	inc hl			;a566
	ld d,(hl)			;a567
	ld a,(0ebd5h)		;a568   ; 0xEBD5 quien paga
	ex de,hl			;a56b   ; guarda DE, por HL
	ld (0ebdah),hl		;a56c   ; 0xEBDA precio
	ex de,hl			;a56f
	call le_llega		;a570   ; le_llega: Si el personaje A tiene DE monedas
	pop bc			;a573
	ld hl,(0ebdah)		;a574   ; 0xEBDA precio
	or a			;a577
	jp z,tienda_mas		;a578   ; tienda_mas: 85h
	push hl			;a57b
	ld hl,0ebd6h		;a57c   ; le llega?
	ld (hl),c			;a57f
	ld hl,tienda_vuelve		;a580
	push hl			;a583
	ld hl,(0ebd8h)		;a584   ; 0xEBD8 ficha de la tienda
	ex de,hl			;a587   ; la rutina que se lo da
	ld hl,0000bh		;a588
	add hl,de			;a58b
	ld c,(hl)			;a58c   ; la palabra, en BC
	inc hl			;a58d
	ld b,(hl)			;a58e
	push bc			;a58f
	ld hl,00001h		;a590
	add hl,de			;a593
	ld a,(0ebd6h)		;a594   ; 0xEBD6 que compra
	ld c,a			;a597
	ld a,c			;a598
	add a,(hl)			;a599
	ld e,a			;a59a
	ld a,(0ebd5h)		;a59b   ; 0xEBD5 quien paga
	ret			;a59e
tienda_vuelve:		; 84h: no le cabe
	pop hl			;a59f
	or a			;a5a0
	jp z,tienda_cobra		;a5a1   ; tienda_cobra: Cobra
	ld e,084h		;a5a4   ; mensaje 84: {nombre} no puede llevar más.
	xor a			;a5a6
	call 08231h		;a5a7   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	jp tienda_mas		;a5aa   ; tienda_mas: 85h
tienda_cobra:		; Cobra
	ld a,l			;a5ad
	cpl			;a5ae
	ld e,a			;a5af
	ld a,h			;a5b0
	cpl			;a5b1
	ld d,a			;a5b2
	inc de			;a5b3
	ld a,(0ebd5h)		;a5b4   ; 0xEBD5 quien paga
	call paga		;a5b7   ; paga: Suma DE al dinero de A, y la ventana
tienda_mas:		; 85h: algo mas?
	ld e,086h		;a5ba   ; mensaje 86: Gracias por su compra.
	ld a,085h		;a5bc   ; mensaje 85: Muchas gracias. ¿Desea algo más?
	call pregunta		;a5be   ; pregunta: Dice A y pregunta
	or a			;a5c1   ; que ha dicho?
	ret nz			;a5c2
	ld a,(0ebd4h)		;a5c3   ; 0xEBD4 clase de tienda
	cp 005h		;a5c6   ; compara con 5
	jp nz,tienda_que		;a5c8   ; tienda_que: Comprar o vender
	jp tienda_vende		;a5cb   ; tienda_vende: Vende?
tienda_puede:		; Mira si el oficio puede con eso
	push af			;a5ce
	ld a,e			;a5cf
	cp 005h		;a5d0
	jp nz,tienda_puede_1		;a5d2   ; tienda_puede_1: Las armas de la 1
	ld hl,00008h		;a5d5
	jp tienda_puede_ya		;a5d8   ; tienda_puede_ya: Cual es
tienda_puede_1:		; Las armas de la 1
	ld hl,00001h		;a5db
tienda_puede_ya:		; Cual es
	push af			;a5de
	ld a,c			;a5df
	add a,l			;a5e0
	ld e,a			;a5e1
	pop af			;a5e2
	pop hl			;a5e3
	ld l,h			;a5e4
	cp 003h		;a5e5
	jp nz,tienda_puede_arma		;a5e7   ; tienda_puede_arma: Un arma
	ld h,000h		;a5ea
	ld c,l			;a5ec
	ld b,h			;a5ed
	add hl,hl			;a5ee   ; x2
	add hl,hl			;a5ef   ; x4
	add hl,hl			;a5f0   ; x8
	add hl,hl			;a5f1   ; x16
	add hl,hl			;a5f2   ; x32
	add hl,hl			;a5f3   ; x64
	add hl,bc			;a5f4   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a5f5   ; 0xE12A personaje 1
	add hl,bc			;a5f8   ; el que toca
	call 0708ah		;a5f9   ; b01 puede_armadura: Lo mismo con la armadura E
	or a			;a5fc   ; que ha dicho?
	jp z,tienda_puede_no		;a5fd   ; tienda_puede_no: 83h
	xor a			;a600   ; devuelve 0
	ret			;a601
tienda_puede_arma:		; Un arma
	ld h,000h		;a602
	ld c,l			;a604
	ld b,h			;a605
	add hl,hl			;a606   ; x2
	add hl,hl			;a607   ; x4
	add hl,hl			;a608   ; x8
	add hl,hl			;a609   ; x16
	add hl,hl			;a60a   ; x32
	add hl,hl			;a60b   ; x64
	add hl,bc			;a60c   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a60d   ; 0xE12A personaje 1
	add hl,bc			;a610   ; el que toca
	call 0706ah		;a611   ; b01 puede_arma: Si el oficio de HL puede con el arma E
	or a			;a614   ; que ha dicho?
	jp z,tienda_puede_no		;a615   ; tienda_puede_no: 83h
	xor a			;a618   ; devuelve 0
	ret			;a619
tienda_puede_no:		; 83h: no la puede llevar; aun asi, la quiere?
	ld e,0ffh		;a61a   ; mensaje FF: (vacío)
	ld a,083h		;a61c   ; mensaje 83: {nombre} no puede llevar esto. ¿Lo quiere igualmente?
	call pregunta		;a61e   ; pregunta: Dice A y pregunta
	ret			;a621
tienda_compra:		; La tienda compra lo que lleva
	ld a,c			;a622
	ld (0ebddh),a		;a623   ; 0xEBDD la tienda
	ld a,e			;a626
	ld (0ebdch),a		;a627   ; 0xEBDC quien vende
	push hl			;a62a
	ld a,c			;a62b
	cp 003h		;a62c
	jp nz,tienda_compra_arma		;a62e   ; tienda_compra_arma: Un arma
	ld a,001h		;a631
	jp tienda_compra_que		;a633   ; tienda_compra_que: Que vende
tienda_compra_arma:		; Un arma
	xor a			;a636
tienda_compra_que:		; Que vende
	inc a			;a637
	ld c,0edh		;a638
	call elige_cosa		;a63a   ; elige_cosa: Elige un objeto, arma o armadura de los que lleva
	ld e,a			;a63d   ; EDh: la que lleva puesta no
	ld a,e			;a63e
	and 080h		;a63f
	pop bc			;a641
	or a			;a642
	jp z,tienda_compra_mira		;a643   ; tienda_compra_mira: Si es de las que quieren aqui
	ld a,e			;a646
	ret			;a647
tienda_compra_mira:		; Si es de las que quieren aqui
	ld hl,0000dh		;a648   ; ficha +0x0D: armas que tiene
	add hl,bc			;a64b   ; donde esta ese dato
	ld a,(hl)			;a64c   ; armas que tiene
	cp e			;a64d
	jp c,tienda_compra_no		;a64e   ; tienda_compra_no: F1h
	ld hl,0000eh		;a651
	add hl,bc			;a654
	ld a,e			;a655
	cp (hl)			;a656
	jp nc,tienda_compra_precio		;a657   ; tienda_compra_precio: Cuanto dan
tienda_compra_no:		; F1h: aqui no la quieren
	ld e,0f1h		;a65a   ; mensaje F1: Lo siento, pero con eso no trabajamos aquí.
	xor a			;a65c
	call 08231h		;a65d   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,001h		;a660   ; devuelve 1
	ret			;a662
tienda_compra_precio:		; Cuanto dan
	ld hl,0000fh		;a663
	add hl,bc			;a666
	ld c,(hl)			;a667   ; la palabra, en BC
	inc hl			;a668
	ld b,(hl)			;a669
	ld l,e			;a66a
	ld h,000h		;a66b   ; el indice, en 16 bits
	add hl,hl			;a66d   ; x2: dos bytes por entrada
	add hl,bc			;a66e
	dec hl			;a66f
	dec hl			;a670
	push de			;a671
	ld a,(hl)			;a672   ; la palabra a la que apunta
	inc hl			;a673
	ld h,(hl)			;a674
	ld l,a			;a675   ; en HL
	ld e,002h		;a676
	ld (0ebdeh),hl		;a678   ; 0xEBDE lo que dan
	call 072deh		;a67b   ; b01 cifra_mensaje: Deja el numero HL como texto E de los mensajes
	ld e,0ffh		;a67e   ; mensaje FF: (vacío)
	ld a,0d6h		;a680   ; mensaje D6: Se lo compro por {cosa} GP. ¿Le parece bien?
	call pregunta		;a682   ; pregunta: Dice A y pregunta
	pop de			;a685
	ld hl,(0ebdeh)		;a686   ; 0xEBDE lo que dan
	or a			;a689   ; D6h
	jp z,tienda_compra_paga		;a68a   ; tienda_compra_paga: Se la quita y paga
	ld a,001h		;a68d   ; devuelve 1
	ret			;a68f
tienda_compra_paga:		; Se la quita y paga
	push hl			;a690
	ld hl,tienda_compra_vuelve		;a691
	push hl			;a694
	ld a,(0ebddh)		;a695   ; 0xEBDD la tienda
	cp 003h		;a698   ; compara con 3
	jp nz,tienda_compra_quita		;a69a   ; tienda_compra_quita: La rutina de quitar armas
	ld hl,quita_armadura		;a69d
	jp tienda_compra_va		;a6a0   ; tienda_compra_va: A ella
tienda_compra_quita:		; La rutina de quitar armas
	ld hl,quita_arma		;a6a3
tienda_compra_va:		; A ella
	push hl			;a6a6
	ld a,(0ebdch)		;a6a7   ; 0xEBDC quien vende
	ld (0ebdch),a		;a6aa   ; 0xEBDC quien vende
	ret			;a6ad
tienda_compra_vuelve:		; Le da el dinero
	pop hl			;a6ae
	ex de,hl			;a6af
	ld a,(0ebdch)		;a6b0   ; 0xEBDC quien vende
	call paga		;a6b3   ; paga: Suma DE al dinero de A, y la ventana
	xor a			;a6b6   ; devuelve 0
	ret			;a6b7
da_arma:		; Le da un arma
	ld c,001h		;a6b8
	call suma_arma		;a6ba   ; suma_arma: Suma C a su cuenta del arma E
	ret			;a6bd
da_arma_dawn:		; Las de Dawn son de la 8 en adelante
	push af			;a6be
	ld a,e			;a6bf
	add a,007h		;a6c0
	ld e,a			;a6c2
	pop af			;a6c3
	ld c,001h		;a6c4
	call suma_arma		;a6c6   ; suma_arma: Suma C a su cuenta del arma E
	ret			;a6c9
da_armadura:		; Una armadura
	ld c,001h		;a6ca
	call suma_armadura		;a6cc   ; suma_armadura: Lo mismo con una armadura
	ret			;a6cf
da_objeto:		; Un objeto: las velas, de cinco en cinco
	inc e			;a6d0   ; es cero?
	dec e			;a6d1
	jp nz,da_objeto_uno		;a6d2   ; da_objeto_uno: Uno
	ld hl,00005h		;a6d5
	jp da_objeto_ya		;a6d8   ; da_objeto_ya: Se lo da
da_objeto_uno:		; Uno
	ld hl,00001h		;a6db
da_objeto_ya:		; Se lo da
	ld c,l			;a6de
	call suma_objeto		;a6df   ; suma_objeto: Y con un objeto
	ret			;a6e2
da_otro_objeto:		; Uno solo
	ld c,001h		;a6e3
	call suma_objeto		;a6e5   ; suma_objeto: Y con un objeto
	ret			;a6e8
quita_arma:		; Le quita un arma
	ld c,0ffh		;a6e9
	call suma_arma		;a6eb   ; suma_arma: Suma C a su cuenta del arma E
	ret			;a6ee
quita_arma_dawn:		; De las de Dawn
	push af			;a6ef
	ld a,e			;a6f0
	add a,007h		;a6f1
	ld e,a			;a6f3
	pop af			;a6f4
	ld c,0ffh		;a6f5
	call suma_arma		;a6f7   ; suma_arma: Suma C a su cuenta del arma E
	ret			;a6fa
quita_armadura:		; Una armadura
	ld c,0ffh		;a6fb
	call suma_armadura		;a6fd   ; suma_armadura: Lo mismo con una armadura
	ret			;a700
quita_objeto:		; Un objeto
	ld c,0ffh		;a701
	call suma_objeto		;a703   ; suma_objeto: Y con un objeto
	ret			;a706

; ----------------------------------------------------------------------
; DATOS t_raciones: Las raciones que se compran: 10, 50 y 100
;   0xa707..0xa70d  (6 bytes)
DATA_t_raciones:
	defb 00ah,000h	; a707
	defb 032h,000h	; a709
	defb 064h,000h	; a70b

; ======================================================================
; CODIGO 0xa70d..0xa7d1  (196 bytes)
; ======================================================================


da_comida:		; Le da comida
	ld l,e			;a70d
	ld h,000h		;a70e   ; el indice, en 16 bits
	add hl,hl			;a710   ; x2: dos bytes por entrada
	ld bc,0a707h		;a711
	add hl,bc			;a714
	ld e,(hl)			;a715   ; la palabra, en DE
	inc hl			;a716
	ld d,(hl)			;a717
	ld l,a			;a718
	ld h,000h		;a719   ; el indice, en 16 bits
	ld c,l			;a71b
	ld b,h			;a71c
	add hl,hl			;a71d   ; x2
	add hl,hl			;a71e   ; x4
	add hl,hl			;a71f   ; x8
	add hl,hl			;a720   ; x16
	add hl,hl			;a721   ; x32
	add hl,hl			;a722   ; x64
	add hl,bc			;a723   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a724   ; 0xE12A personaje 1
	add hl,bc			;a727   ; el que toca
	call 08269h		;a728   ; b02 suma_comida: Suma DE a la comida de HL, entre 0 y 9999
	xor a			;a72b   ; devuelve 0
	ret			;a72c
suma_arma:		; Suma C a su cuenta del arma E: 1 si no puede
	ld hl,0ebe0h		;a72d   ; 0xEBE0 sumar o quitar
	ld (hl),c			;a730
	ld l,a			;a731
	ld h,000h		;a732   ; el indice, en 16 bits
	ld c,l			;a734
	ld b,h			;a735
	add hl,hl			;a736   ; x2
	add hl,hl			;a737   ; x4
	add hl,hl			;a738   ; x8
	add hl,hl			;a739   ; x16
	add hl,hl			;a73a   ; x32
	add hl,hl			;a73b   ; x64
	add hl,bc			;a73c   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a73d   ; 0xE12A personaje 1
	add hl,bc			;a740   ; el que toca
	push de			;a741
	ex de,hl			;a742
	pop hl			;a743
	ld h,000h		;a744
	add hl,de			;a746
	ld bc,0000dh		;a747   ; ficha +0x0D: armas que tiene
	add hl,bc			;a74a   ; donde esta ese dato
	push hl			;a74b
	ld l,e			;a74c   ; HL = DE
	ld h,d			;a74d
	ld e,001h		;a74e
	call 08830h		;a750   ; no mas de nueve clases
	pop hl			;a753
	cp 009h		;a754
	jp c,suma_arma_mira		;a756   ; suma_arma_mira: Hasta 99
	ld a,(hl)			;a759
	or a			;a75a   ; es cero?
	jp z,suma_arma_no		;a75b   ; suma_arma_no: No puede
suma_arma_mira:		; Hasta 99
	ld a,(hl)			;a75e
	push af			;a75f
	ld a,(0ebe0h)		;a760   ; 0xEBE0 sumar o quitar
	ld e,a			;a763
	pop af			;a764
	add a,e			;a765
	cp 064h		;a766   ; ni mas de 99
	jp c,suma_arma_si		;a768   ; suma_arma_si: Hecho
suma_arma_no:		; No puede
	ld a,001h		;a76b   ; devuelve 1
	ret			;a76d
suma_arma_si:		; Hecho
	ld a,(hl)			;a76e
	add a,e			;a76f
	ld (hl),a			;a770
	xor a			;a771   ; devuelve 0
	ret			;a772
suma_armadura:		; Lo mismo con una armadura
	push de			;a773
	ld e,c			;a774
	ld l,a			;a775
	ld h,000h		;a776   ; el indice, en 16 bits
	ld c,l			;a778
	ld b,h			;a779
	add hl,hl			;a77a   ; x2
	add hl,hl			;a77b   ; x4
	add hl,hl			;a77c   ; x8
	add hl,hl			;a77d   ; x16
	add hl,hl			;a77e   ; x32
	add hl,hl			;a77f   ; x64
	add hl,bc			;a780   ; x65: la ficha de un personaje
	pop bc			;a781
	ld b,000h		;a782
	add hl,bc			;a784
	ld bc,0e147h		;a785   ; 0xE147 armaduras
	add hl,bc			;a788   ; el que toca
	ld a,(hl)			;a789
	add a,e			;a78a
	cp 064h		;a78b
	jp c,suma_armadura_si		;a78d   ; suma_armadura_si: Hecho
	ld a,001h		;a790   ; devuelve 1
	ret			;a792
suma_armadura_si:		; Hecho
	ld a,(hl)			;a793
	add a,e			;a794
	ld (hl),a			;a795
	xor a			;a796   ; devuelve 0
	ret			;a797
suma_objeto:		; Y con un objeto
	push de			;a798
	ld e,c			;a799
	ld l,a			;a79a
	ld h,000h		;a79b   ; el indice, en 16 bits
	ld c,l			;a79d
	ld b,h			;a79e
	add hl,hl			;a79f   ; x2
	add hl,hl			;a7a0   ; x4
	add hl,hl			;a7a1   ; x8
	add hl,hl			;a7a2   ; x16
	add hl,hl			;a7a3   ; x32
	add hl,hl			;a7a4   ; x64
	add hl,bc			;a7a5   ; x65: la ficha de un personaje
	pop bc			;a7a6
	ld b,000h		;a7a7
	add hl,bc			;a7a9
	ld bc,0e14fh		;a7aa   ; 0xE14F objetos
	add hl,bc			;a7ad   ; el que toca
	ld a,(hl)			;a7ae
	add a,e			;a7af
	cp 064h		;a7b0
	jp c,suma_objeto_si		;a7b2   ; suma_objeto_si: Hecho
	ld a,001h		;a7b5   ; devuelve 1
	ret			;a7b7
suma_objeto_si:		; Hecho
	ld a,(hl)			;a7b8
	add a,e			;a7b9
	ld (hl),a			;a7ba
	xor a			;a7bb   ; devuelve 0
	ret			;a7bc
compra_o_vende:		; 80h: comprar o vender
	ld c,080h		;a7bd
	ld de,00a06h		;a7bf
	ld hl,00a00h		;a7c2
	call 057fch		;a7c5   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,002h		;a7c8
	ld hl,00b02h		;a7ca
	call 08263h		;a7cd   ; b02 elige: Menu de E lineas en HL
	ret			;a7d0

; ----------------------------------------------------------------------
; DATOS t_rumores: Lo que se cuenta en la taberna de cada pueblo
;   0xa7d1..0xa7e1  (16 bytes)
DATA_t_rumores:
	defb 0ffh,0bbh,0ffh,0bfh,0beh,0ffh,0ffh,0ffh,0bdh,0b7h,0ffh,0b8h,0ffh,0bah,0bch,0b9h	; a7d1  ................

; ======================================================================
; CODIGO 0xa7e1..0xa871  (144 bytes)
; ======================================================================


taberna:		; La taberna: diez monedas el vaso
	ld e,089h		;a7e1   ; mensaje 89: Gracias. Hasta otra.
	ld a,088h		;a7e3   ; 88h
	call pregunta		;a7e5   ; pregunta: Dice A y pregunta
	or a			;a7e8   ; que ha dicho?
	ret nz			;a7e9
	xor a			;a7ea
	ld (0ebe2h),a		;a7eb   ; 0xEBE2 vasos bebidos
taberna_otro:		; Otro vaso
	ld a,001h		;a7ee
	call paga_quien		;a7f0   ; paga_quien: Quien paga, y su dinero
	ld (0ebe1h),a		;a7f3   ; 0xEBE1 quien paga
	cp 0ffh		;a7f6   ; compara con 255
	ret z			;a7f8
	ld de,0000ah		;a7f9
	call le_llega		;a7fc   ; le_llega: Si el personaje A tiene DE monedas
	or a			;a7ff   ; que ha dicho?
	ret z			;a800
	ld a,(0ebe1h)		;a801   ; 0xEBE1 quien paga
	ld de,0fff6h		;a804
	call paga		;a807   ; paga: Suma DE al dinero de A, y la ventana
	ld e,074h		;a80a   ; mensaje 74: A que está bueno el vino de la casa. Es que lo hacemos de una manera especial.
	xor a			;a80c
	call 08231h		;a80d   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,(0ebe2h)		;a810   ; 0xEBE2 vasos bebidos
	inc a			;a813   ; el tercero y el quinto cuentan algo; el cuarto, que ya son bastantes
	ld (0ebe2h),a		;a814   ; 0xEBE2 vasos bebidos
	cp 003h		;a817   ; compara con 3
	jp c,taberna_mas		;a819   ; taberna_mas: 82h
	cp 004h		;a81c
	jp nz,taberna_quinto		;a81e   ; taberna_quinto: El tercero y el quinto
	ld e,07eh		;a821   ; mensaje 7E: Beber demasiado es malo para el cuerpo.
	xor a			;a823
	call 08231h		;a824   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	jp taberna_mas		;a827   ; taberna_mas: 82h
taberna_quinto:		; El tercero y el quinto: el rumor
	push af			;a82a
	cp 005h		;a82b
	jp nz,taberna_rumor		;a82d   ; taberna_rumor: El de ese pueblo
	ld a,(0e113h)		;a830   ; 0xE113 lugar
	cp 004h		;a833   ; compara con 4
	jp z,taberna_casino		;a835   ; en el lugar 4 y en el 0Fh hablan del casino
	ld a,(0e113h)		;a838   ; 0xE113 lugar
	cp 00fh		;a83b   ; compara con 15
	jp nz,taberna_rumor		;a83d   ; taberna_rumor: El de ese pueblo
taberna_casino:		; 7Fh
	ld e,07fh		;a840   ; mensaje 7F: Te diré algo bueno: ahí detrás hacen cosas muy entretenidas.
	xor a			;a842
	call 08231h		;a843   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	jp taberna_echa		;a846   ; taberna_echa: Y despues del quinto, se acabo
taberna_rumor:		; El de ese pueblo
	ld hl,0e113h		;a849   ; 0xE113 lugar
	ld c,(hl)			;a84c
	ld b,000h		;a84d   ; en 16 bits
	ld hl,0a7d1h		;a84f
	add hl,bc			;a852
	ld e,(hl)			;a853
	xor a			;a854
	call 08231h		;a855   ; b02 di_y_espera: Dice el mensaje E y espera un boton
taberna_echa:		; Y despues del quinto, se acabo
	pop af			;a858
	cp 005h		;a859
	jp nz,taberna_mas		;a85b   ; taberna_mas: 82h
	ld e,089h		;a85e   ; mensaje 89: Gracias. Hasta otra.
	xor a			;a860
	call 08231h		;a861   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;a864
taberna_mas:		; 82h: otro?
	ld e,089h		;a865   ; mensaje 89: Gracias. Hasta otra.
	ld a,082h		;a867   ; mensaje 82: ¿Te tomas otro?
	call pregunta		;a869   ; pregunta: Dice A y pregunta
	or a			;a86c   ; que ha dicho?
	jp z,taberna_otro		;a86d   ; taberna_otro: Otro vaso
	ret			;a870

; ----------------------------------------------------------------------
; DATOS t_apuestas: 10, 50 y 100
;   0xa871..0xa877  (6 bytes)
DATA_t_apuestas:
	defb 00ah,000h	; a871
	defb 032h,000h	; a873
	defb 064h,000h	; a875

; ----------------------------------------------------------------------
; DATOS t_manos: Las seis manos que van pasando: piedra, tijeras, papel,
;   papel, tijeras y piedra
;   0xa877..0xa87d  (6 bytes)
DATA_t_manos:
	defb 000h,001h,002h,002h,001h,000h	; a877

; ======================================================================
; CODIGO 0xa87d..0xa965  (232 bytes)
; ======================================================================


casino:		; Piedra, papel o tijeras
	ld e,09ah		;a87d   ; mensaje 9A: Pues hasta otra.
	ld a,098h		;a87f   ; mensaje 98: Esto es un casino. Si ganas a piedra, papel o tijera, tu dinero se dobla. ¿Juegas?
	call pregunta		;a881   ; pregunta: Dice A y pregunta
	or a			;a884   ; que ha dicho?
	ret nz			;a885
	ld a,001h		;a886
	call paga_quien		;a888   ; paga_quien: Quien paga, y su dinero
	ld (0ebe3h),a		;a88b   ; 0xEBE3 quien juega
	inc a			;a88e   ; era FFh?
	ret z			;a88f   ; cuanto
	ld c,09bh		;a890
	ld de,00c0ah		;a892
	ld hl,00a02h		;a895
	call 057fch		;a898   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,003h		;a89b
	ld hl,00b06h		;a89d
	call 08263h		;a8a0   ; b02 elige: Menu de E lineas en HL
	cp 0ffh		;a8a3   ; compara con 255
	ret z			;a8a5
	ld l,a			;a8a6
	ld h,000h		;a8a7   ; el indice, en 16 bits
	add hl,hl			;a8a9   ; x2: dos bytes por entrada
	ld bc,0a871h		;a8aa
	add hl,bc			;a8ad
	ld e,(hl)			;a8ae   ; la palabra, en DE
	inc hl			;a8af
	ld d,(hl)			;a8b0
	ex de,hl			;a8b1   ; guarda DE, por HL
	ld (0ebe5h),hl		;a8b2   ; 0xEBE5 apuesta
	ex de,hl			;a8b5
	ld a,(0ebe3h)		;a8b6   ; le llega?
	call le_llega		;a8b9   ; le_llega: Si el personaje A tiene DE monedas
	or a			;a8bc   ; que ha dicho?
	ret z			;a8bd
casino_mano:		; Que saca
	ld c,09ch		;a8be
	ld de,00808h		;a8c0
	ld hl,00a02h		;a8c3
	call 057fch		;a8c6   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,003h		;a8c9
	ld hl,00b04h		;a8cb
	call 08263h		;a8ce   ; b02 elige: Menu de E lineas en HL
	cp 0ffh		;a8d1   ; compara con 255
	ret z			;a8d3
	push af			;a8d4
	call 06deah		;a8d5   ; b01 cursor_nuevo: El cursor aun no esta puesto
	ld a,005h		;a8d8
	call 0878fh		;a8da   ; b02 dado: Un numero al azar de 0 a A
	add a,012h		;a8dd   ; de 18 a 23 pasos
	ld l,a			;a8df
	xor a			;a8e0
casino_gira:		; Las manos van pasando
	cp l			;a8e1
	jp nc,casino_mira		;a8e2   ; casino_mira: Empate
	ld b,006h		;a8e5
	push hl			;a8e7
	push af			;a8e8
	call 065fdh		;a8e9   ; b01 divide_8: A entre B
	ld c,b			;a8ec
	ld b,000h		;a8ed   ; en 16 bits
	ld hl,0a877h		;a8ef
	add hl,bc			;a8f2
	ld a,(hl)			;a8f3
	ld (0ebe4h),a		;a8f4   ; 0xEBE4 lo que saca el del casino
	add a,a			;a8f7
	add a,004h		;a8f8
	ld e,a			;a8fa
	ld a,00fh		;a8fb
	call 06df7h		;a8fd   ; b01 pon_cursor_menu: El cursor que gira, en la columna A y la fila E
	ld hl,00000h		;a900
casino_espera:		; Un rato
	ld a,l			;a903   ; compara la pareja con un numero
	sub 0d0h		;a904   ; 0xd0, la parte baja
	ld a,h			;a906
	sbc a,007h		;a907   ; y la alta, 0x7
	jp nc,casino_gira_sigue		;a909   ; casino_gira_sigue: Otra
	inc hl			;a90c
	jp casino_espera		;a90d   ; casino_espera: Un rato
casino_gira_sigue:		; Otra
	pop af			;a910
	inc a			;a911
	pop hl			;a912
	jp casino_gira		;a913   ; casino_gira: Las manos van pasando
casino_mira:		; Empate: otra vez
	ld a,(0ebe4h)		;a916   ; 0xEBE4 lo que saca el del casino
	pop hl			;a919
	ld l,h			;a91a
	cp l			;a91b
	jp nz,casino_gana		;a91c   ; casino_gana: Gana la que va detras de la otra
	ld e,0d8h		;a91f   ; mensaje D8: Empate: otra vez.
	xor a			;a921
	call 08231h		;a922   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	jp casino_mano		;a925   ; casino_mano: Que saca
casino_gana:		; Gana la que va detras de la otra
	ld a,l			;a928
	inc a			;a929
	ld b,003h		;a92a
	call 065fdh		;a92c   ; b01 divide_8: A entre B
	ld a,b			;a92f
	ld hl,(0ebe4h)		;a930   ; 0xEBE4 lo que saca el del casino
	cp l			;a933
	jp nz,casino_pierde		;a934   ; casino_pierde: Pierde
	ld a,001h		;a937
	jp casino_paga		;a939   ; casino_paga: Cobra o paga
casino_pierde:		; Pierde
	xor a			;a93c
casino_paga:		; Cobra o paga
	push af			;a93d
	or a			;a93e
	jp z,casino_resta		;a93f   ; casino_resta: Paga
	ld hl,(0ebe5h)		;a942   ; 0xEBE5 apuesta
	jp casino_fin		;a945   ; casino_fin: 9Dh gana, 9Eh pierde
casino_resta:		; Paga
	ld hl,(0ebe5h)		;a948   ; 0xEBE5 apuesta
	ld a,l			;a94b
	cpl			;a94c
	ld l,a			;a94d
	ld a,h			;a94e
	cpl			;a94f
	ld h,a			;a950
	inc hl			;a951
casino_fin:		; 9Dh gana, 9Eh pierde
	ld e,l			;a952   ; DE = HL
	ld d,h			;a953
	ld a,(0ebe3h)		;a954   ; 0xEBE3 quien juega
	call paga		;a957   ; paga: Suma DE al dinero de A, y la ventana
	ld a,09eh		;a95a
	pop hl			;a95c
	ld l,h			;a95d
	sub l			;a95e
	ld e,a			;a95f
	xor a			;a960
	call 08231h		;a961   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;a964

; ----------------------------------------------------------------------
; DATOS t_adivino: Lo que cobra el adivino: 100, 300, 500, 700 y 900
;   0xa965..0xa96f  (10 bytes)
DATA_t_adivino:
	defb 064h,000h	; a965
	defb 02ch,001h	; a967
	defb 0f4h,001h	; a969
	defb 0bch,002h	; a96b
	defb 084h,003h	; a96d

; ======================================================================
; CODIGO 0xa96f..0xaa25  (182 bytes)
; ======================================================================


adivino:		; El adivino: cuanto mas se paga, otra pista
	ld e,066h		;a96f   ; mensaje 66: Pues es una pena.
	ld a,064h		;a971   ; mensaje 64: ¿Te preocupa algo? ¿Quieres que te lo adivine?
	call pregunta		;a973   ; pregunta: Dice A y pregunta
	or a			;a976   ; que ha dicho?
	ret nz			;a977
	ld a,001h		;a978
	call paga_quien		;a97a   ; paga_quien: Quien paga, y su dinero
	ld (0ebe7h),a		;a97d   ; 0xEBE7 quien paga
	inc a			;a980   ; era FFh?
	ret z			;a981
	ld c,067h		;a982
	ld de,00c0eh		;a984
	ld hl,00a02h		;a987   ; cuanto
	call 057fch		;a98a   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,005h		;a98d
	ld hl,00b06h		;a98f
	call 08263h		;a992   ; b02 elige: Menu de E lineas en HL
	cp 0ffh		;a995   ; compara con 255
	ret z			;a997
	ld l,a			;a998
	ld h,000h		;a999   ; el indice, en 16 bits
	add hl,hl			;a99b   ; x2: dos bytes por entrada
	ld bc,0a965h		;a99c
	add hl,bc			;a99f
	ld e,(hl)			;a9a0   ; la palabra, en DE
	inc hl			;a9a1
	ld d,(hl)			;a9a2
	push af			;a9a3
	ld a,(0ebe7h)		;a9a4   ; 0xEBE7 quien paga
	call le_llega		;a9a7   ; le_llega: Si el personaje A tiene DE monedas
	pop hl			;a9aa
	ld l,h			;a9ab
	or a			;a9ac
	ret z			;a9ad
	ld h,000h		;a9ae
	push hl			;a9b0
	add hl,hl			;a9b1   ; x2: dos bytes por entrada
	ld bc,0a965h		;a9b2
	add hl,bc			;a9b5
	ld a,(hl)			;a9b6
	cpl			;a9b7
	ld e,a			;a9b8
	inc hl			;a9b9
	ld a,(hl)			;a9ba
	cpl			;a9bb
	ld d,a			;a9bc
	inc de			;a9bd
	ld a,(0ebe7h)		;a9be   ; 0xEBE7 quien paga
	call paga		;a9c1   ; paga: Suma DE al dinero de A, y la ventana
	ld a,(0e113h)		;a9c4   ; 0xE113 lugar
	cp 003h		;a9c7   ; compara con 3
	jp nz,adivino_otro		;a9c9   ; adivino_otro: En los demas sitios
	ld a,001h		;a9cc
	jp adivino_dice		;a9ce   ; adivino_dice: C0h a C9h
adivino_otro:		; En los demas sitios
	xor a			;a9d1
adivino_dice:		; C0h a C9h: segun el precio, y si es el de Dawn
	ld b,a			;a9d2
	dec sp			;a9d3
	pop af			;a9d4   ; recupera un solo byte
	inc sp			;a9d5
	add a,a			;a9d6
	sub 040h		;a9d7
	add a,b			;a9d9
	ld e,a			;a9da
	xor a			;a9db
	call 08231h		;a9dc   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld e,069h		;a9df   ; mensaje 69: Vuelve cuando te preocupe algo.
	xor a			;a9e1
	call 08231h		;a9e2   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;a9e5
establo:		; Cuatro caballos, por 800
	ld e,08eh		;a9e6   ; mensaje 8E: Vaya, qué pena.
	ld a,08bh		;a9e8   ; mensaje 8B: Esto es un establo. Tenemos caballos rápidos. ¿Compráis? Los cuatro, 800 GP.
	call pregunta		;a9ea   ; pregunta: Dice A y pregunta
	or a			;a9ed   ; que ha dicho?
	ret nz			;a9ee
	ld a,(0e10bh)		;a9ef   ; 0xE10B tienen caballos
	or a			;a9f2   ; es cero?
	jp z,establo_paga		;a9f3   ; establo_paga: Quien paga
	ld e,08dh		;a9f6   ; mensaje 8D: Lo siento, ya no os puedo vender más.
	xor a			;a9f8
	call 08231h		;a9f9   ; ya los tienen
	ret			;a9fc
establo_paga:		; Quien paga
	ld a,001h		;a9fd
	call paga_quien		;a9ff   ; paga_quien: Quien paga, y su dinero
	ld (0ebe8h),a		;aa02   ; 0xEBE8 quien paga
	cp 0ffh		;aa05   ; compara con 255
	ret z			;aa07
	ld de,00320h		;aa08
	call le_llega		;aa0b   ; le_llega: Si el personaje A tiene DE monedas
	or a			;aa0e   ; que ha dicho?
	ret z			;aa0f
	ld a,001h		;aa10
	ld (0e10bh),a		;aa12   ; 0xE10B tienen caballos
	ld a,(0ebe8h)		;aa15   ; 0xEBE8 quien paga
	ld de,0fce0h		;aa18
	call paga		;aa1b   ; paga: Suma DE al dinero de A, y la ventana
	ld e,08fh		;aa1e   ; mensaje 8F: Son caballos rápidos. Cuidadlos.
	xor a			;aa20
	call 08231h		;aa21   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;aa24

; ----------------------------------------------------------------------
; DATOS t_templo_dice: Lo que dice cada templo
;   0xaa25..0xaa29  (4 bytes)
DATA_t_templo_dice:
	defb 09fh,07ch,07bh,07dh	; aa25

; ----------------------------------------------------------------------
; DATOS t_templo_da: El atributo que sube: destreza, sabiduria, inteligencia y
;   fuerza
;   0xaa29..0xaa2d  (4 bytes)
DATA_t_templo_da:
	defb 001h,003h,002h,000h	; aa29

; ======================================================================
; CODIGO 0xaa2d..0xab71  (324 bytes)
; ======================================================================


templo:		; Un templo de Ambrosia: cien monedas, un punto
	ld a,(0e113h)		;aa2d   ; 0xE113 lugar
	sub 010h		;aa30
	ld (0ebe9h),a		;aa32   ; 0xEBE9 el templo
	ld l,a			;aa35
	ld h,000h		;aa36   ; el indice, en 16 bits
	ld bc,0aa25h		;aa38
	add hl,bc			;aa3b
	ld e,(hl)			;aa3c
	xor a			;aa3d
	call 057beh		;aa3e   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld a,001h		;aa41
	call paga_quien		;aa43   ; paga_quien: Quien paga, y su dinero
	ld (0ebeah),a		;aa46   ; 0xEBEA quien paga
	inc a			;aa49   ; era FFh?
	ret z			;aa4a
templo_paga:		; Cobra
	ld a,(0ebeah)		;aa4b   ; 0xEBEA quien paga
	ld de,00064h		;aa4e
	call le_llega		;aa51   ; le_llega: Si el personaje A tiene DE monedas
	or a			;aa54   ; que ha dicho?
	ret z			;aa55
	ld a,014h		;aa56   ; sonido 20: sube un atributo o de nivel
	ld (0c001h),a		;aa58   ; 0xC001 sonido que se pide
	ld a,001h		;aa5b
	call 087dah		;aa5d   ; b02 destello: La pantalla se pone blanca A veces
	ld hl,(0ebe9h)		;aa60   ; 0xEBE9 el templo
	ld h,000h		;aa63   ; el que toque
	ld bc,0aa29h		;aa65
	add hl,bc			;aa68
	ld e,(hl)			;aa69
	ld a,(0ebeah)		;aa6a   ; 0xEBEA quien paga
	ld c,001h		;aa6d
	push af			;aa6f
	call 071c9h		;aa70   ; b01 sube_atributo: Suma C al atributo E del personaje A, sin pasar del tope de su raza, y
	pop af			;aa73
	ld de,0ff9ch		;aa74
	call paga		;aa77   ; paga: Suma DE al dinero de A, y la ventana
	ld e,0a1h		;aa7a   ; mensaje A1: Es una pena.
	ld a,0a0h		;aa7c   ; mensaje A0: Muchas gracias. Ya que son tan amables, ¿nos darían otros 100 GP?
	call pregunta		;aa7e   ; pregunta: Dice A y pregunta
	or a			;aa81   ; A0h: otras cien?
	jp z,templo_paga		;aa82   ; templo_paga: Cobra
	ret			;aa85
lord_british:		; Lord British sube de nivel
	ld a,001h		;aa86
	call 08238h		;aa88   ; b02 quien: Quien lo hace? A = 1, que este vivo
	ld l,a			;aa8b
	ld a,l			;aa8c
	inc a			;aa8d   ; era FFh?
	ret z			;aa8e
	ld a,009h		;aa8f   ; musica 9: la de empezar
	ld (0c000h),a		;aa91   ; 0xC000 musica que se pide
	ld h,000h		;aa94
	ld c,l			;aa96
	ld b,h			;aa97
	add hl,hl			;aa98   ; x2
	add hl,hl			;aa99   ; x4
	add hl,hl			;aa9a   ; x8
	add hl,hl			;aa9b   ; x16
	add hl,hl			;aa9c   ; x32
	add hl,hl			;aa9d   ; x64
	add hl,bc			;aa9e   ; x65: la ficha de un personaje
	ld bc,0e12ah		;aa9f   ; 0xE12A personaje 1
	add hl,bc			;aaa2   ; el que toca
	ld (0ebebh),hl		;aaa3   ; 0xEBEB la ficha
	push hl			;aaa6
	ld bc,0003ch		;aaa7   ; ficha +0x3C: experiencia
	add hl,bc			;aaaa   ; donde esta ese dato
	ld a,(hl)			;aaab   ; experiencia
	inc hl			;aaac
	ld h,(hl)			;aaad
	ld l,a			;aaae   ; en HL
	ld (0ebedh),hl		;aaaf   ; 0xEBED la experiencia
	pop hl			;aab2
	ld bc,00036h		;aab3   ; ficha +0x36: nivel
	add hl,bc			;aab6   ; donde esta ese dato
	ld l,(hl)			;aab7
	ld a,l			;aab8
	ld (0ebefh),a		;aab9   ; 0xEBEF el nivel
	ld h,000h		;aabc
	add hl,hl			;aabe   ; x2
	add hl,hl			;aabf   ; x4
	ld c,l			;aac0   ; BC = HL
	ld b,h			;aac1
	add hl,hl			;aac2   ; cien puntos por nivel
	add hl,hl			;aac3   ; x4
	add hl,hl			;aac4   ; x8
	ld e,l			;aac5   ; DE = HL
	ld d,h			;aac6
	add hl,hl			;aac7   ; x2: dos bytes por entrada
	add hl,bc			;aac8
	add hl,de			;aac9
	ex de,hl			;aaca   ; trae DE, por HL
	ld hl,(0ebedh)		;aacb   ; 0xEBED la experiencia
	ex de,hl			;aace
	ld a,e			;aacf   ; compara dos parejas
	sub l			;aad0
	ld a,d			;aad1
	sbc a,h			;aad2   ; acarreo: la primera es menor
	jp nc,british_puede		;aad3   ; british_puede: Le llega
	ld e,0cah		;aad6   ; CAh: todavia no
	xor a			;aad8
	call 08231h		;aad9   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;aadc
british_puede:		; Le llega
	ld a,(0ebefh)		;aadd   ; 0xEBEF el nivel
	cp 019h		;aae0   ; compara con 25
	jp nz,british_sello		;aae2   ; british_sello: Del 5 no se pasa sin la marca del rey
	ld e,0cch		;aae5   ; 25 es el ultimo
	xor a			;aae7
	call 08231h		;aae8   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;aaeb
british_sello:		; Del 5 no se pasa sin la marca del rey
	cp 005h		;aaec
	jp nz,british_sube		;aaee   ; british_sube: Sube
	ld hl,(0ebebh)		;aaf1   ; 0xEBEB la ficha
	ld bc,0003eh		;aaf4   ; ficha +0x3E: marcas
	add hl,bc			;aaf7   ; donde esta ese dato
	ld a,(hl)			;aaf8   ; marcas
	and 008h		;aaf9   ; bit 3
	jp nz,british_sube		;aafb   ; british_sube: Sube
	ld e,0d0h		;aafe   ; mensaje D0: {nombre}, me alegro de verte de vuelta. Este viaje habrá sido duro. Lo has hecho de maravilla, pero
	xor a			;ab00
	call 08231h		;ab01   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;ab04
british_sube:		; Sube: la experiencia entre cien, mas uno
	push de			;ab05
	ld e,0cbh		;ab06   ; mensaje CB: {nombre}, me alegro de verte de vuelta. Este viaje habrá sido duro. Lo has hecho de maravilla, y com
	xor a			;ab08
	call 08231h		;ab09   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,014h		;ab0c   ; sonido 20: sube un atributo o de nivel
	ld (0c001h),a		;ab0e   ; 0xC001 sonido que se pide
	ld a,001h		;ab11
	call 087dah		;ab13   ; b02 destello: La pantalla se pone blanca A veces
	pop de			;ab16
	ex de,hl			;ab17
	ld de,00064h		;ab18
	call 06638h		;ab1b   ; b01 divide: HL = HL / DE
	inc l			;ab1e
	ld a,l			;ab1f
	ld (0ebefh),a		;ab20   ; 0xEBEF el nivel
	cp 006h		;ab23   ; compara con 6
	jp c,british_pon		;ab25   ; british_pon: Su nivel, y la vida
	ld hl,(0ebebh)		;ab28   ; 0xEBEB la ficha
	ld bc,0003eh		;ab2b   ; ficha +0x3E: marcas
	add hl,bc			;ab2e   ; donde esta ese dato
	ld a,(hl)			;ab2f   ; marcas
	and 008h		;ab30
	jp nz,british_tope		;ab32   ; british_tope: Hasta 25
	ld a,005h		;ab35
	jp british_pon		;ab37   ; british_pon: Su nivel, y la vida
british_tope:		; Hasta 25
	ld a,(0ebefh)		;ab3a   ; 0xEBEF el nivel
	cp 01ah		;ab3d   ; compara con 26
	jp c,british_pon		;ab3f   ; british_pon: Su nivel, y la vida
	ld a,019h		;ab42
british_pon:		; Su nivel, y la vida: cien por nivel y cincuenta mas
	ld hl,(0ebebh)		;ab44   ; 0xEBEB la ficha
	push hl			;ab47
	ld bc,00036h		;ab48   ; ficha +0x36: nivel
	add hl,bc			;ab4b   ; donde esta ese dato
	ld (hl),a			;ab4c   ; pone: nivel
	ld l,a			;ab4d
	ld h,000h		;ab4e   ; el indice, en 16 bits
	add hl,hl			;ab50   ; x2
	add hl,hl			;ab51   ; x4
	ld c,l			;ab52   ; BC = HL
	ld b,h			;ab53
	add hl,hl			;ab54   ; x2
	add hl,hl			;ab55   ; x4
	add hl,hl			;ab56   ; x8
	ld e,l			;ab57   ; DE = HL
	ld d,h			;ab58
	add hl,hl			;ab59   ; x2: dos bytes por entrada
	add hl,bc			;ab5a
	add hl,de			;ab5b
	ld bc,00032h		;ab5c   ; ficha +0x32: magia
	add hl,bc			;ab5f   ; donde esta ese dato
	ex de,hl			;ab60
	pop bc			;ab61
	ld hl,00039h		;ab62   ; ficha +0x39: vida maxima
	add hl,bc			;ab65   ; donde esta ese dato
	ld (hl),e			;ab66   ; pone: vida maxima
	inc hl			;ab67
	ld (hl),d			;ab68
	ld hl,00030h		;ab69   ; ficha +0x30: vida
	add hl,bc			;ab6c   ; donde esta ese dato
	ld (hl),e			;ab6d   ; pone: vida
	inc hl			;ab6e
	ld (hl),d			;ab6f
	ret			;ab70

; ----------------------------------------------------------------------
; DATOS t_medico: Que hace cada opcion, en los dos medicos
;   0xab71..0xab78  (7 bytes)
DATA_t_medico:
	defb 001h,000h,003h,004h,000h,002h,003h	; ab71

; ----------------------------------------------------------------------
; DATOS t_medico_precio: 100, 100, 200 y 500
;   0xab78..0xab80  (8 bytes)
DATA_t_medico_precio:
	defb 064h,000h	; ab78
	defb 064h,000h	; ab7a
	defb 0c8h,000h	; ab7c
	defb 0f4h,001h	; ab7e

; ----------------------------------------------------------------------
; DATOS t_medico_hace: Quitar el veneno, el catarro, curar y resucitar
;   0xab80..0xab88  (8 bytes)
DATA_t_medico_hace:
	defb 017h,0adh	; ab80
	defb 02dh,0adh	; ab82
	defb 0d7h,072h	; ab84
	defb 0d5h,0ach	; ab86

; ======================================================================
; CODIGO 0xab88..0xae96  (782 bytes)
; ======================================================================


medico:		; Un medico; los de los lugares 3 y 0Fh hacen mas cosas
	ld a,(0e113h)		;ab88   ; 0xE113 lugar
	cp 003h		;ab8b   ; compara con 3
	jp z,medico_otro		;ab8d   ; medico_otro: Ese
	ld a,(0e113h)		;ab90   ; 0xE113 lugar
	cp 00fh		;ab93   ; compara con 15
	jp nz,medico_normal		;ab95   ; medico_normal: Los demas
medico_otro:		; Ese
	ld a,001h		;ab98
	jp medico_menu		;ab9a   ; medico_menu: 6Ah
medico_normal:		; Los demas
	xor a			;ab9d
medico_menu:		; 6Ah: que hace falta
	ld (0ebf2h),a		;ab9e   ; 0xEBF2 es de los otros medicos
	ld e,06ah		;aba1   ; mensaje 6A: Soy médico. ¿Qué le ocurre?
	push af			;aba3
	xor a			;aba4
	call 057beh		;aba5   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld a,06ch		;aba8
	pop hl			;abaa
	ld l,h			;abab
	sub l			;abac
	ld c,a			;abad
	push hl			;abae
	ld de,0140ah		;abaf
	ld hl,00a02h		;abb2
	call 057fch		;abb5   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld a,004h		;abb8
	pop hl			;abba
	sub l			;abbb
	ld e,a			;abbc
	ld hl,00b04h		;abbd
	call 08263h		;abc0   ; b02 elige: Menu de E lineas en HL
	ld l,a			;abc3
	ld a,l			;abc4
	inc a			;abc5   ; era FFh?
	ret z			;abc6
	ld a,(0ebf2h)		;abc7   ; 0xEBF2 es de los otros medicos
	add a,a			;abca   ; x2
	add a,a			;abcb   ; x4
	add a,l			;abcc
	ld l,a			;abcd
	ld h,000h		;abce   ; el indice, en 16 bits
	ld bc,0ab71h		;abd0
	add hl,bc			;abd3
	ld a,(hl)			;abd4
	cp 004h		;abd5
	jp nz,medico_cura		;abd7   ; medico_cura: Quien paga
	ld a,001h		;abda   ; 4: dar sangre
	call 08238h		;abdc   ; b02 quien: Quien lo hace? A = 1, que este vivo
	ld e,a			;abdf
	ld a,e			;abe0
	inc a			;abe1   ; era FFh?
	ret z			;abe2
	ld l,e			;abe3
	ld h,000h		;abe4   ; el indice, en 16 bits
	ld c,l			;abe6
	ld b,h			;abe7
	add hl,hl			;abe8   ; x2
	add hl,hl			;abe9   ; x4
	add hl,hl			;abea   ; x8
	add hl,hl			;abeb   ; x16
	add hl,hl			;abec   ; x32
	add hl,hl			;abed   ; x64
	add hl,bc			;abee   ; x65: la ficha de un personaje
	ld bc,0e15ah		;abef   ; 0xE15A vida
	add hl,bc			;abf2   ; el que toca
	ld a,(hl)			;abf3
	sub 064h		;abf4
	inc hl			;abf6
	ld a,(hl)			;abf7
	sbc a,000h		;abf8
	jp nc,medico_sangre		;abfa   ; medico_sangre: Cien de vida por treinta monedas
	ld e,072h		;abfd   ; sin cien de vida, no
	xor a			;abff
	call 08231h		;ac00   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;ac03
medico_sangre:		; Cien de vida por treinta monedas
	ld l,e			;ac04
	ld h,000h		;ac05   ; el indice, en 16 bits
	ld c,l			;ac07
	ld b,h			;ac08
	add hl,hl			;ac09   ; x2
	add hl,hl			;ac0a   ; x4
	add hl,hl			;ac0b   ; x8
	add hl,hl			;ac0c   ; x16
	add hl,hl			;ac0d   ; x32
	add hl,hl			;ac0e   ; x64
	add hl,bc			;ac0f   ; x65: la ficha de un personaje
	ld bc,0e15ah		;ac10   ; 0xE15A vida
	add hl,bc			;ac13   ; el que toca
	ld a,e			;ac14
	ld e,(hl)			;ac15   ; la palabra, en DE
	inc hl			;ac16
	ld d,(hl)			;ac17
	push hl			;ac18
	ld hl,0ff9ch		;ac19
	add hl,de			;ac1c
	ex de,hl			;ac1d
	pop hl			;ac1e
	ld (hl),d			;ac1f
	dec hl			;ac20
	ld (hl),e			;ac21
	ld l,a			;ac22
	ld h,000h		;ac23   ; el indice, en 16 bits
	ld c,l			;ac25
	ld b,h			;ac26
	add hl,hl			;ac27   ; x2
	add hl,hl			;ac28   ; x4
	add hl,hl			;ac29   ; x8
	add hl,hl			;ac2a   ; x16
	add hl,hl			;ac2b   ; x32
	add hl,hl			;ac2c   ; x64
	add hl,bc			;ac2d   ; x65: la ficha de un personaje
	ld bc,0e12ah		;ac2e   ; 0xE12A personaje 1
	add hl,bc			;ac31   ; el que toca
	ld de,0001eh		;ac32
	call 08294h		;ac35   ; b02 suma_dinero: Lo mismo con el dinero
	ld e,073h		;ac38   ; mensaje 73: Gracias por colaborar. Tenga, un zumo.
	xor a			;ac3a
	call 08231h		;ac3b   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;ac3e
medico_cura:		; Quien paga
	push af			;ac3f
	ld a,001h		;ac40
	call paga_quien_2		;ac42   ; paga_quien_2: F9h
	ld (0ebf4h),a		;ac45   ; 0xEBF4 quien paga
	pop hl			;ac48
	ld l,h			;ac49
	cp 0ffh		;ac4a   ; FFh: no hay, o se acaba
	ret z			;ac4c
	ld h,000h		;ac4d
	push hl			;ac4f
	add hl,hl			;ac50   ; x2: dos bytes por entrada
	ld bc,0ab78h		;ac51
	add hl,bc			;ac54
	ld e,(hl)			;ac55   ; la palabra, en DE
	inc hl			;ac56
	ld d,(hl)			;ac57
	ex de,hl			;ac58   ; guarda DE, por HL
	ld (0ebf0h),hl		;ac59   ; 0xEBF0 el precio
	ex de,hl			;ac5c
	call le_llega		;ac5d   ; le_llega: Si el personaje A tiene DE monedas
	pop hl			;ac60
	push hl			;ac61
	ld hl,(0ebf0h)		;ac62   ; 0xEBF0 el precio
	ld c,l			;ac65   ; BC = HL
	ld b,h			;ac66
	pop hl			;ac67
	or a			;ac68
	ret z			;ac69
	push bc			;ac6a
	ld a,l			;ac6b
	cp 003h		;ac6c
	jp z,medico_a_todos		;ac6e   ; medico_a_todos: Para resucitar, vale un muerto
	ld a,001h		;ac71
	jp medico_a_quien		;ac73   ; medico_a_quien: A quien
medico_a_todos:		; Para resucitar, vale un muerto
	xor a			;ac76
medico_a_quien:		; A quien
	push hl			;ac77
	call 08242h		;ac78   ; b02 a_quien: A quien? A = 1, que este vivo
	pop hl			;ac7b
	pop bc			;ac7c
	cp 0ffh		;ac7d   ; FFh: no hay, o se acaba
	ret z			;ac7f
	push bc			;ac80
	push af			;ac81
	ld a,l			;ac82
	ld (0ebf3h),a		;ac83   ; 0xEBF3 lo que se le pide
	pop af			;ac86
	ld hl,medico_vuelve		;ac87
	push hl			;ac8a
	ld hl,(0ebf3h)		;ac8b   ; 0xEBF3 lo que se le pide
	ld h,000h		;ac8e
	add hl,hl			;ac90   ; x2: dos bytes por entrada
	ld bc,0ab80h		;ac91
	add hl,bc			;ac94
	ld c,(hl)			;ac95   ; la palabra, en BC
	inc hl			;ac96
	ld b,(hl)			;ac97
	push bc			;ac98
	ld l,a			;ac99
	ld h,000h		;ac9a   ; el indice, en 16 bits
	ld c,l			;ac9c
	ld b,h			;ac9d
	add hl,hl			;ac9e   ; x2
	add hl,hl			;ac9f   ; x4
	add hl,hl			;aca0   ; x8
	add hl,hl			;aca1   ; x16
	add hl,hl			;aca2   ; x32
	add hl,hl			;aca3   ; x64
	add hl,bc			;aca4   ; x65: la ficha de un personaje
	ld bc,0e12ah		;aca5   ; 0xE12A personaje 1
	add hl,bc			;aca8   ; el que toca
	ret			;aca9
medico_vuelve:		; 75h: no le hacia falta
	pop bc			;acaa
	cp 001h		;acab
	jp nz,medico_cobra		;acad   ; medico_cobra: Cobra
	ld e,075h		;acb0   ; mensaje 75: Por lo que veo, no tiene usted nada.
	xor a			;acb2
	call 08231h		;acb3   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;acb6
medico_cobra:		; Cobra
	push af			;acb7
	ld a,c			;acb8
	cpl			;acb9
	ld e,a			;acba
	ld a,b			;acbb
	cpl			;acbc
	ld d,a			;acbd
	inc de			;acbe
	ld a,(0ebf4h)		;acbf   ; 0xEBF4 quien paga
	call paga		;acc2   ; paga: Suma DE al dinero de A, y la ventana
	pop af			;acc5
	or a			;acc6
	ret nz			;acc7
	ld e,0ebh		;acc8   ; mensaje EB: Ya está usted bien.
	xor a			;acca
	call 08231h		;accb   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld e,076h		;acce   ; mensaje 76: Cuídese. Vuelva si le ocurre algo.
	xor a			;acd0
	call 08231h		;acd1   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;acd4
medico_resucita:		; Resucita: 13 de cada 100 veces, a cenizas
	push hl			;acd5
	ld bc,0000ch		;acd6
	add hl,bc			;acd9
	ld a,(hl)			;acda
	pop hl			;acdb
	cp 003h		;acdc
	jp z,medico_resucita_si		;acde   ; medico_resucita_si: Esta muerto
	ld a,001h		;ace1   ; devuelve 1
	ret			;ace3
medico_resucita_si:		; Esta muerto
	push hl			;ace4
	ld e,070h		;ace5   ; mensaje 70: Creo que es demasiado tarde, pero haré todo lo que pueda.
	xor a			;ace7
	call 08231h		;ace8   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,063h		;aceb
	call 0878fh		;aced   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;acf0
	cp 00ch		;acf1
	jp nc,medico_resucita_vive		;acf3   ; medico_resucita_vive: Vive
	ld (0e91ah),hl		;acf6   ; 0xE91A a que nombre apunta F3h
	ld e,071h		;acf9   ; mensaje 71: Era imposible. {nombre} se ha convertido en ceniza.
	xor a			;acfb
	push hl			;acfc
	call 08231h		;acfd   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	pop hl			;ad00
	ld bc,0000ch		;ad01
	add hl,bc			;ad04
	ld (hl),004h		;ad05
	ld a,0ffh		;ad07
	ret			;ad09
medico_resucita_vive:		; Vive
	ld e,0ech		;ad0a   ; mensaje EC: La operación ha sido un éxito.
	xor a			;ad0c
	push hl			;ad0d
	call 08231h		;ad0e   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	pop hl			;ad11
	call 07386h		;ad12   ; b01 resucita: Vuelve a la vida sin vida ni magia
	xor a			;ad15   ; devuelve 0
	ret			;ad16
medico_veneno:		; Quita el veneno
	push hl			;ad17
	ld bc,0000ch		;ad18
	add hl,bc			;ad1b
	ld a,(hl)			;ad1c
	pop hl			;ad1d
	dec a			;ad1e   ; era 1?
	jp z,medico_veneno_si		;ad1f   ; medico_veneno_si: Lo tenia
	ld a,001h		;ad22   ; devuelve 1
	ret			;ad24
medico_veneno_si:		; Lo tenia
	ld bc,0000ch		;ad25
	add hl,bc			;ad28
	ld (hl),000h		;ad29
	xor a			;ad2b   ; devuelve 0
	ret			;ad2c
medico_catarro:		; Quita el catarro
	push hl			;ad2d
	ld bc,0000ch		;ad2e
	add hl,bc			;ad31
	ld a,(hl)			;ad32
	pop hl			;ad33
	cp 002h		;ad34
	jp z,medico_catarro_si		;ad36   ; medico_catarro_si: Lo tenia
	ld a,001h		;ad39   ; devuelve 1
	ret			;ad3b
medico_catarro_si:		; Lo tenia
	ld bc,0000ch		;ad3c
	add hl,bc			;ad3f
	ld (hl),000h		;ad40
	xor a			;ad42   ; devuelve 0
	ret			;ad43
iglesia:		; La iglesia: confesarse, o devolver un alma por 900
	ld e,092h		;ad44   ; mensaje 92: Esto es una iglesia. ¿Qué desea?
	xor a			;ad46
	call 057beh		;ad47   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld c,093h		;ad4a
	ld de,00e06h		;ad4c
	ld hl,00a02h		;ad4f
	call 057fch		;ad52   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,002h		;ad55
	ld hl,00b04h		;ad57
	call 08263h		;ad5a   ; b02 elige: Menu de E lineas en HL
	cp 0ffh		;ad5d   ; compara con 255
	ret z			;ad5f
	or a			;ad60
	jp nz,iglesia_alma		;ad61   ; iglesia_alma: A un muerto o a unas cenizas
	ld e,094h		;ad64   ; mensaje 94: Rezad. Oh, Dios, salva a estas pobres ovejas.
	xor a			;ad66
	call 08231h		;ad67   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;ad6a
iglesia_alma:		; A un muerto o a unas cenizas
	ld e,0ffh		;ad6b   ; mensaje FF: (vacío)
	ld a,096h		;ad6d   ; mensaje 96: Pedimos un donativo de 900 GP. ¿Está de acuerdo?
	call pregunta		;ad6f   ; pregunta: Dice A y pregunta
	or a			;ad72   ; que ha dicho?
	ret nz			;ad73
	ld a,001h		;ad74
	call paga_quien_2		;ad76   ; paga_quien_2: F9h
	ld (0ebf5h),a		;ad79   ; 0xEBF5 quien paga
	cp 0ffh		;ad7c   ; compara con 255
	ret z			;ad7e
	ld de,00384h		;ad7f
	call le_llega		;ad82   ; le_llega: Si el personaje A tiene DE monedas
	or a			;ad85   ; que ha dicho?
	ret z			;ad86
	xor a			;ad87
	call 08242h		;ad88   ; b02 a_quien: A quien? A = 1, que este vivo
	cp 0ffh		;ad8b   ; compara con 255
	ret z			;ad8d
	ld l,a			;ad8e
	ld h,000h		;ad8f   ; el indice, en 16 bits
	ld c,l			;ad91
	ld b,h			;ad92
	add hl,hl			;ad93   ; x2
	add hl,hl			;ad94   ; x4
	add hl,hl			;ad95   ; x8
	add hl,hl			;ad96   ; x16
	add hl,hl			;ad97   ; x32
	add hl,hl			;ad98   ; x64
	add hl,bc			;ad99   ; x65: la ficha de un personaje
	ld bc,0e12ah		;ad9a   ; 0xE12A personaje 1
	add hl,bc			;ad9d   ; el que toca
	push hl			;ad9e
	ld bc,0000ch		;ad9f
	add hl,bc			;ada2
	ld a,(hl)			;ada3
	pop hl			;ada4
	cp 003h		;ada5
	jp nc,iglesia_alma_si		;ada7   ; iglesia_alma_si: Vuelve
	ld e,075h		;adaa   ; mensaje 75: Por lo que veo, no tiene usted nada.
	xor a			;adac
	call 08231h		;adad   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;adb0
iglesia_alma_si:		; Vuelve
	push hl			;adb1
	ld a,(0ebf5h)		;adb2   ; 0xEBF5 quien paga
	ld de,0fc7ch		;adb5
	call paga		;adb8   ; paga: Suma DE al dinero de A, y la ventana
	pop hl			;adbb
	call 07386h		;adbc   ; b01 resucita: Vuelve a la vida sin vida ni magia
	ld e,0eah		;adbf   ; mensaje EA: El alma de {nombre} ha vuelto.
	xor a			;adc1
	call 08231h		;adc2   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;adc5
guarda:		; Guarda la partida
	ld e,090h		;adc6   ; mensaje 90: Esto es el Departamento de Guardar. ¿Guardáis la partida?
	xor a			;adc8
	call 057beh		;adc9   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld hl,00c06h		;adcc
	call si_o_no		;adcf   ; si_o_no: Menu de si y no
	or a			;add2   ; que ha dicho?
	ret nz			;add3
	call guarda_sram		;add4   ; guarda_sram: Los 41 bytes y los cuatro personajes, a la SRAM
	ld e,091h		;add7   ; mensaje 91: Guardado. Hasta la próxima.
	xor a			;add9
	call 08231h		;adda   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;addd
guarda_sram:		; Los 41 bytes y los cuatro personajes, a la SRAM
	ld de,0e101h		;adde   ; 0xE101 la partida: el nombre
	ld a,(0e256h)		;ade1   ; 0xE256 partida en curso (0 a 2)
	call 0653dh		;ade4   ; b01 guarda_partida: Y al reves, a la SRAM
	xor a			;ade7
guarda_personajes:		; Uno
	cp 004h		;ade8
	ret nc			;adea
	ld l,a			;adeb
	ld h,000h		;adec   ; el indice, en 16 bits
	ld bc,0e107h		;adee   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;adf1   ; el que toca
	ld e,(hl)			;adf2
	push af			;adf3
	ld l,a			;adf4
	ld h,000h		;adf5   ; el indice, en 16 bits
	ld c,l			;adf7
	ld b,h			;adf8
	add hl,hl			;adf9   ; x2
	add hl,hl			;adfa   ; x4
	add hl,hl			;adfb   ; x8
	add hl,hl			;adfc   ; x16
	add hl,hl			;adfd   ; x32
	add hl,hl			;adfe   ; x64
	add hl,bc			;adff   ; x65: la ficha de un personaje
	ld bc,0e12ah		;ae00   ; 0xE12A personaje 1
	add hl,bc			;ae03   ; el que toca
	ld c,l			;ae04   ; BC = HL
	ld b,h			;ae05
	ld a,(0e256h)		;ae06   ; 0xE256 partida en curso (0 a 2)
	call 06594h		;ae09   ; b01 guarda_personaje: Y de BC a la SRAM
	pop af			;ae0c
	inc a			;ae0d
	jp guarda_personajes		;ae0e   ; guarda_personajes: Uno
le_llega:		; Si el personaje A tiene DE monedas
	ld l,a			;ae11
	ld h,000h		;ae12   ; el indice, en 16 bits
	ld c,l			;ae14
	ld b,h			;ae15
	add hl,hl			;ae16   ; x2
	add hl,hl			;ae17   ; x4
	add hl,hl			;ae18   ; x8
	add hl,hl			;ae19   ; x16
	add hl,hl			;ae1a   ; x32
	add hl,hl			;ae1b   ; x64
	add hl,bc			;ae1c   ; x65: la ficha de un personaje
	ld bc,0e15dh		;ae1d   ; 0xE15D dinero
	add hl,bc			;ae20   ; el que toca
	ld a,(hl)			;ae21
	sub e			;ae22
	inc hl			;ae23
	ld a,(hl)			;ae24
	sbc a,d			;ae25
	jp c,le_llega_no		;ae26   ; le_llega_no: 68h
	ld a,001h		;ae29   ; devuelve 1
	ret			;ae2b
le_llega_no:		; 68h: no le llega
	ld e,068h		;ae2c   ; mensaje 68: Lo siento, pero no te llega el dinero.
	xor a			;ae2e
	call 08231h		;ae2f   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;ae32   ; devuelve 0
	ret			;ae33
con_quien:		; La ficha de quien hay delante, si es gente
	call delante		;ae34   ; delante: Quien hay delante del grupo
	ex de,hl			;ae37
	ld a,e			;ae38
	or d			;ae39
	jp z,con_quien_nadie		;ae3a   ; con_quien_nadie: Nadie
	ld hl,00001h		;ae3d
	add hl,de			;ae40
	ld a,(hl)			;ae41
	sub 015h		;ae42
	cp 008h		;ae44   ; los monstruos no hablan
	jp c,con_quien_nadie		;ae46   ; con_quien_nadie: Nadie
	ld hl,00001h		;ae49
	add hl,de			;ae4c
	ld a,(hl)			;ae4d
	cp 005h		;ae4e   ; ni los barcos
	jp nz,con_quien_si		;ae50   ; con_quien_si: Ese
con_quien_nadie:		; Nadie
	ld e,002h		;ae53   ; mensaje 02: No hay nadie.
	xor a			;ae55
	call 08231h		;ae56   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld hl,00000h		;ae59
	ret			;ae5c
con_quien_si:		; Ese
	ex de,hl			;ae5d
	ret			;ae5e
a_quien_ataca:		; La de quien hay delante, monstruos tambien
	call delante		;ae5f   ; delante: Quien hay delante del grupo
	ld a,l			;ae62
	or h			;ae63
	jp z,a_quien_ataca_no		;ae64   ; a_quien_ataca_no: Nadie
	push hl			;ae67
	inc hl			;ae68
	ld a,(hl)			;ae69
	pop hl			;ae6a
	cp 005h		;ae6b
	ret nz			;ae6d
a_quien_ataca_no:		; Nadie
	ld e,002h		;ae6e   ; mensaje 02: No hay nadie.
	xor a			;ae70
	call 08231h		;ae71   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld hl,00000h		;ae74
	ret			;ae77
delante:		; Quien hay delante del grupo
	ld hl,(0e231h)		;ae78   ; 0xE231 Y del grupo, en puntos
	ld c,l			;ae7b   ; BC = HL
	ld b,h			;ae7c
	ld hl,(0e22fh)		;ae7d   ; 0xE22F X del grupo, en puntos
	ex de,hl			;ae80
	ld a,(0e234h)		;ae81   ; 0xE234 rumbo
	call 08879h		;ae84   ; b02 busca_delante: La ficha de quien hay delante, o detras de un mostrador
	ret			;ae87
figura_delante:		; Que figura es, o FFh
	call delante		;ae88   ; delante: Quien hay delante del grupo
	ld a,l			;ae8b
	or h			;ae8c
	jp z,figura_delante_no		;ae8d   ; figura_delante_no: Nadie
	inc hl			;ae90
	ld a,(hl)			;ae91
	ret			;ae92
figura_delante_no:		; Nadie
	ld a,0ffh		;ae93
	ret			;ae95

; ----------------------------------------------------------------------
; DATOS t_dx_1A: Lo que suma cada rumbo a la X
;   0xae96..0xae9f  (9 bytes)
DATA_t_dx_1A:
	defb 000h,000h,000h,001h,000h,000h,000h,0ffh,000h	; ae96  .........

; ----------------------------------------------------------------------
; DATOS t_dy_1A: Y a la Y
;   0xae9f..0xaea8  (9 bytes)
DATA_t_dy_1A:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h	; ae9f  .........

; ======================================================================
; CODIGO 0xaea8..0xaec8  (32 bytes)
; ======================================================================


orden_objeto:		; Usar un objeto: quien
	ld a,001h		;aea8
	call 08238h		;aeaa   ; b02 quien: Quien lo hace? A = 1, que este vivo
	cp 0ffh		;aead   ; compara con 255
	jp nz,orden_objeto_quien		;aeaf   ; orden_objeto_quien: Ese
	xor a			;aeb2   ; devuelve 0
	ret			;aeb3
orden_objeto_quien:		; Ese
	ld l,a			;aeb4
	ld h,000h		;aeb5   ; el indice, en 16 bits
	ld c,l			;aeb7
	ld b,h			;aeb8
	add hl,hl			;aeb9   ; x2
	add hl,hl			;aeba   ; x4
	add hl,hl			;aebb   ; x8
	add hl,hl			;aebc   ; x16
	add hl,hl			;aebd   ; x32
	add hl,hl			;aebe   ; x64
	add hl,bc			;aebf   ; x65: la ficha de un personaje
	ld bc,0e12ah		;aec0   ; 0xE12A personaje 1
	add hl,bc			;aec3   ; el que toca
	call usa_objeto		;aec4   ; usa_objeto: Elige uno de los que lleva y lo usa
	ret			;aec7

; ----------------------------------------------------------------------
; DATOS t_usa_objeto: Lo que hace cada uno de los nueve
;   0xaec8..0xaeda  (18 bytes)
DATA_t_usa_objeto:
	defb 04eh,0afh	; aec8
	defb 086h,0afh	; aeca
	defb 055h,0afh	; aecc
	defb 0ceh,0afh	; aece
	defb 05ah,0afh	; aed0
	defb 0d5h,0afh	; aed2
	defb 003h,0b0h	; aed4
	defb 031h,0b0h	; aed6
	defb 0c8h,0b0h	; aed8

; ======================================================================
; CODIGO 0xaeda..0xb0d1  (503 bytes)
; ======================================================================


usa_objeto:		; Elige uno de los que lleva y lo usa
	ex de,hl			;aeda   ; dos cambios que se anulan: cosa del compilador
	ex de,hl			;aedb
	ld (0ebf6h),hl		;aedc   ; 0xEBF6 la ficha
	ex de,hl			;aedf
	ld hl,0e12ah		;aee0   ; 0xE12A personaje 1
	ld a,e			;aee3   ; resta de dos parejas
	sub l			;aee4
	ld l,a			;aee5   ; la parte baja
	ld a,d			;aee6
	sbc a,h			;aee7   ; la alta, con lo que se lleve
	ld h,a			;aee8
	push de			;aee9
	ld de,00041h		;aeea
	call 06612h		;aeed   ; b01 divide_signo: HL = HL / DE, con signo
	ld a,l			;aef0
	ld (0ebf8h),a		;aef1   ; 0xEBF8 el personaje
	pop hl			;aef4
	ld de,00a02h		;aef5
	ld c,000h		;aef8
	call lista_objetos		;aefa   ; lista_objetos: Y la de sus objetos
	ld (0ebf9h),a		;aefd   ; 0xEBF9 el objeto
	cp 0ffh		;af00   ; compara con 255
	jp nz,usa_objeto_nada		;af02   ; usa_objeto_nada: 30h
	xor a			;af05   ; devuelve 0
	ret			;af06
usa_objeto_nada:		; 30h
	cp 0feh		;af07
	jp nz,usa_objeto_vale		;af09   ; usa_objeto_vale: Si vale aqui
	call dice_nada		;af0c   ; no lleva nada
	xor a			;af0f   ; devuelve 0
	ret			;af10
usa_objeto_vale:		; Si vale aqui
	call objeto_donde		;af11   ; objeto_donde: Si el objeto A vale aqui
	or a			;af14   ; que ha dicho?
	jp nz,usa_objeto_gasta		;af15   ; usa_objeto_gasta: Los cinco primeros y el iman se gastan
	ld e,0f5h		;af18   ; mensaje F5: No se puede usar.
	xor a			;af1a
	call 08231h		;af1b   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;af1e   ; devuelve 0
	ret			;af1f
usa_objeto_gasta:		; Los cinco primeros y el iman se gastan
	ld a,(0ebf9h)		;af20   ; 0xEBF9 el objeto
	ld (0ebf9h),a		;af23   ; 0xEBF9 el objeto
	cp 005h		;af26   ; compara con 5
	jp c,usa_objeto_quita		;af28   ; usa_objeto_quita: Uno menos
	cp 008h		;af2b
	jp nz,usa_objeto_hace		;af2d   ; usa_objeto_hace: Lo usa
usa_objeto_quita:		; Uno menos
	ld e,a			;af30
	ld a,(0ebf8h)		;af31   ; 0xEBF8 el personaje
	call quita_objeto		;af34   ; quita_objeto: Un objeto
usa_objeto_hace:		; Lo usa
	ld hl,usa_objeto_fin		;af37
	push hl			;af3a
	ld hl,(0ebf9h)		;af3b   ; 0xEBF9 el objeto
	ld h,000h		;af3e
	add hl,hl			;af40   ; x2: dos bytes por entrada
	ld bc,0aec8h		;af41
	add hl,bc			;af44
	ld c,(hl)			;af45   ; la palabra, en BC
	inc hl			;af46
	ld b,(hl)			;af47
	push bc			;af48
	ld hl,(0ebf6h)		;af49   ; 0xEBF6 la ficha
	ret			;af4c
usa_objeto_fin:		; Hecho
	ret			;af4d
usa_vela:		; Vela: 230 pasos de luz
	ld a,0e6h		;af4e
	call 07a52h		;af50   ; b01 enciende_luz: Luz para A pasos
	xor a			;af53   ; devuelve 0
	ret			;af54
usa_gema:		; Gema: el mapa
	call 07e03h		;af55   ; b01 mira_gema: El mapa entero, con la gema
	xor a			;af58   ; devuelve 0
	ret			;af59
usa_tienda:		; Tienda de campana: 100 de vida a los cuatro
	ld de,00064h		;af5a
	ld hl,0e12ah		;af5d   ; 0xE12A personaje 1
	call 0726ah		;af60   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	ld de,00064h		;af63
	ld hl,0e16bh		;af66   ; 0xE16B personaje 2
	call 0726ah		;af69   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	ld de,00064h		;af6c
	ld hl,0e1ach		;af6f   ; 0xE1AC personaje 3
	call 0726ah		;af72   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	ld de,00064h		;af75
	ld hl,0e1edh		;af78   ; 0xE1ED personaje 4
	call 0726ah		;af7b   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	ld e,031h		;af7e   ; mensaje 31: Habéis descansado en la tienda. Todos han recuperado fuerzas.
	xor a			;af80
	call 08231h		;af81   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;af84   ; devuelve 0
	ret			;af85
usa_llave:		; Llave: abre la puerta de delante
	call 0776dh		;af86   ; b01 casilla_delante: La casilla de delante
	cp 0c8h		;af89   ; C8h: una puerta cerrada
	jp z,usa_llave_si		;af8b   ; usa_llave_si: La hay
	ld e,0f5h		;af8e   ; mensaje F5: No se puede usar.
	xor a			;af90
	call 08231h		;af91   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;af94   ; devuelve 0
	ret			;af95
usa_llave_si:		; La hay
	call 0501ah		;af96   ; pagina_0: La de jugar
	call 07d3fh		;af99   ; b01 pinta_grupo: Los cuatro en la pantalla
	ld a,004h		;af9c   ; sonido 4: abre, o para el tiempo
	ld (0c001h),a		;af9e   ; 0xC001 sonido que se pide
	ld hl,0e234h		;afa1   ; 0xE234 rumbo
	ld c,(hl)			;afa4
	ld b,000h		;afa5   ; en 16 bits
	ld hl,0ae9fh		;afa7
	add hl,bc			;afaa
	ld a,(0e10eh)		;afab   ; 0xE10E Y
	add a,(hl)			;afae
	ld e,a			;afaf
	ld hl,0e234h		;afb0   ; 0xE234 rumbo
	ld c,(hl)			;afb3
	ld b,000h		;afb4   ; en 16 bits
	ld hl,0ae96h		;afb6
	add hl,bc			;afb9
	ld a,(0e10dh)		;afba   ; 0xE10D X
	add a,(hl)			;afbd
	ld c,011h		;afbe
	call 076dch		;afc0   ; b01 pon_mapa: Pone C en el mapa, y en la pantalla si se ve
	call 05025h		;afc3   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld e,03eh		;afc6   ; 11h: abierta
	xor a			;afc8
	call 08231h		;afc9   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;afcc   ; devuelve 0
	ret			;afcd
usa_arena:		; Arena del tiempo: se para diez turnos
	ld a,00ah		;afce
	call 049e8h		;afd0   ; para_tiempo: El tiempo se para A cuadros del juego
	xor a			;afd3   ; devuelve 0
	ret			;afd4
usa_pico_plata:		; Pico de plata: en X = 32, Y = 3 de Sosaria sale el Tenno Tsurugi
	ld a,(0e113h)		;afd5   ; 0xE113 lugar
	cp 00ah		;afd8   ; compara con 10
	jp nz,usa_pico_plata_no		;afda   ; usa_pico_plata_no: 5Fh
	ld a,(0e10dh)		;afdd   ; 0xE10D X
	cp 020h		;afe0   ; compara con 32
	jp nz,usa_pico_plata_no		;afe2   ; usa_pico_plata_no: 5Fh
	ld a,(0e10eh)		;afe5   ; 0xE10E Y
	cp 003h		;afe8   ; compara con 3
	jp nz,usa_pico_plata_no		;afea   ; usa_pico_plata_no: 5Fh
	ld bc,0001ch		;afed   ; ficha +0x1C: arma 15, el Tenno Tsurugi
	add hl,bc			;aff0   ; donde esta ese dato
	ld (hl),001h		;aff1   ; pone: arma 15, el Tenno Tsurugi
	ld e,05dh		;aff3   ; mensaje 5D: Al cavar con el pico de plata ha salido la espada del cielo.
	xor a			;aff5
	call 08231h		;aff6   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;aff9   ; devuelve 0
	ret			;affa
usa_pico_plata_no:		; 5Fh: nada
	ld e,05fh		;affb   ; mensaje 5F: Habéis cavado con el pico de plata, pero no ha salido nada.
	xor a			;affd
	call 08231h		;affe   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b001   ; devuelve 0
	ret			;b002
usa_pico_oro:		; Pico de oro: en X = 19, Y = 44, la armadura de la tierra
	ld a,(0e113h)		;b003   ; 0xE113 lugar
	cp 00ah		;b006   ; compara con 10
	jp nz,usa_pico_oro_no		;b008   ; usa_pico_oro_no: 60h
	ld a,(0e10dh)		;b00b   ; 0xE10D X
	cp 013h		;b00e   ; compara con 19
	jp nz,usa_pico_oro_no		;b010   ; usa_pico_oro_no: 60h
	ld a,(0e10eh)		;b013   ; 0xE10E Y
	cp 02ch		;b016   ; compara con 44
	jp nz,usa_pico_oro_no		;b018   ; usa_pico_oro_no: 60h
	ld bc,00024h		;b01b   ; ficha +0x24: armadura 7, la de la tierra
	add hl,bc			;b01e   ; donde esta ese dato
	ld (hl),001h		;b01f   ; pone: armadura 7, la de la tierra
	ld e,05eh		;b021   ; mensaje 5E: Al cavar con el pico de oro ha salido la armadura de la tierra.
	xor a			;b023
	call 08231h		;b024   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b027   ; devuelve 0
	ret			;b028
usa_pico_oro_no:		; 60h: nada
	ld e,060h		;b029   ; mensaje 60: Habéis cavado con el pico de oro, pero no ha salido nada.
	xor a			;b02b
	call 08231h		;b02c   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b02f   ; devuelve 0
	ret			;b030
usa_cuerno:		; Cuerno de plata: su musica
	ld a,00bh		;b031   ; musica 11: el cuerno de plata
	ld (0c000h),a		;b033   ; 0xC000 musica que se pide
	ld a,0ffh		;b036
	call 07bbdh		;b038   ; b01 espera_cuadros: Espera A cuadros
	ld a,(0e938h)		;b03b   ; 0xE938 se esta en una pelea
	or a			;b03e   ; es cero?
	jp z,usa_cuerno_mapa		;b03f   ; usa_cuerno_mapa: Alguien tiene que llevar la marca de la serpiente
	ld e,05ch		;b042   ; mensaje 5C: Habéis tocado el cuerno de plata, pero no ha pasado nada.
	xor a			;b044
	call 08231h		;b045   ; en la pelea no sirve
	ld a,005h		;b048   ; musica 5: la pelea
	ld (0c000h),a		;b04a   ; 0xC000 musica que se pide
	xor a			;b04d   ; devuelve 0
	ret			;b04e
usa_cuerno_mapa:		; Alguien tiene que llevar la marca de la serpiente
	call hay_marca_serpiente		;b04f   ; hay_marca_serpiente: Si alguno de los cuatro la lleva
	or a			;b052   ; que ha dicho?
	jp z,usa_cuerno_nada		;b053   ; usa_cuerno_nada: 5Ch
	ld a,(0e10dh)		;b056   ; 0xE10D X
	cp 00ah		;b059   ; delante de ella, por arriba o por abajo
	jp nz,usa_cuerno_nada		;b05b   ; usa_cuerno_nada: 5Ch
	ld a,(0e10eh)		;b05e   ; 0xE10E Y
	cp 03bh		;b061   ; compara con 59
	jp z,usa_cuerno_serpiente		;b063   ; usa_cuerno_serpiente: La serpiente se hunde
	ld a,(0e10eh)		;b066   ; 0xE10E Y
	cp 038h		;b069   ; compara con 56
	jp nz,usa_cuerno_nada		;b06b   ; usa_cuerno_nada: 5Ch
usa_cuerno_serpiente:		; La serpiente se hunde: cuatro casillas de agua
	ld a,0b8h		;b06e
	ld (0c3bbh),a		;b070   ; 0xC3BB X = 10, Y = 59: la serpiente
	ld (0c3bah),a		;b073   ; 0xC3BA X = 10, Y = 58
	ld (0c3b9h),a		;b076   ; 0xC3B9 X = 10, Y = 57
	ld (0c3b8h),a		;b079   ; 0xC3B8 el mapa en X = 10, Y = 56
	ld a,001h		;b07c
	ld (0e935h),a		;b07e   ; 0xE935 hay que volver a pintar el sitio
	ld a,(0e10eh)		;b081   ; 0xE10E Y
	cp 03bh		;b084   ; compara con 59
	jp nz,usa_cuerno_fin		;b086   ; usa_cuerno_fin: Vuelve la musica
	ld e,0f8h		;b089   ; mensaje F8: Al sonar el cuerno de plata, la serpiente roja se ha hundido en el fondo del mar.
	xor a			;b08b
	call 08231h		;b08c   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	jp usa_cuerno_fin		;b08f   ; usa_cuerno_fin: Vuelve la musica
usa_cuerno_nada:		; 5Ch: nada
	ld e,05ch		;b092   ; mensaje 5C: Habéis tocado el cuerno de plata, pero no ha pasado nada.
	xor a			;b094
	call 08231h		;b095   ; b02 di_y_espera: Dice el mensaje E y espera un boton
usa_cuerno_fin:		; Vuelve la musica
	ld a,(0e113h)		;b098   ; 0xE113 lugar
	call 062a9h		;b09b   ; b01 musica_de: La musica del lugar A
	ld (0c000h),a		;b09e   ; 0xC000 musica que se pide
	xor a			;b0a1   ; devuelve 0
	ret			;b0a2
hay_marca_serpiente:		; Si alguno de los cuatro la lleva
	ld a,(0e168h)		;b0a3   ; 0xE168 marcas del 1
	and 004h		;b0a6
	jp nz,hay_marca_serpiente_si		;b0a8   ; hay_marca_serpiente_si: Si
	ld a,(0e1a9h)		;b0ab   ; 0xE1A9 marcas del 2
	and 004h		;b0ae
	jp nz,hay_marca_serpiente_si		;b0b0   ; hay_marca_serpiente_si: Si
	ld a,(0e1eah)		;b0b3   ; 0xE1EA marcas del 3
	and 004h		;b0b6
	jp nz,hay_marca_serpiente_si		;b0b8   ; hay_marca_serpiente_si: Si
	ld a,(0e22bh)		;b0bb   ; 0xE22B marcas del 4
	and 004h		;b0be
	jp z,hay_marca_serpiente_no		;b0c0   ; hay_marca_serpiente_no: No
hay_marca_serpiente_si:		; Si
	ld a,001h		;b0c3   ; devuelve 1
	ret			;b0c5
hay_marca_serpiente_no:		; No
	xor a			;b0c6   ; devuelve 0
	ret			;b0c7
usa_iman:		; Iman de corazones: 4, al castillo de Lord British
	ld e,0d3h		;b0c8   ; mensaje D3: Usáis el imán de corazones y volvéis al castillo de Lord British.
	xor a			;b0ca
	call 08231h		;b0cb   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,004h		;b0ce
	ret			;b0d0

; ----------------------------------------------------------------------
; DATOS t_objeto_vale: Donde vale cada objeto: nueve filas de ocho sitios
;   0xb0d1..0xb119  (72 bytes)
DATA_t_objeto_vale:
	defb 000h,000h,000h,000h,001h,000h,000h,000h	; b0d1  ........
	defb 002h,002h,002h,002h,000h,002h,002h,000h	; b0d9  ........
	defb 002h,002h,000h,000h,002h,002h,000h,000h	; b0e1  ........
	defb 002h,002h,002h,002h,002h,002h,000h,002h	; b0e9  ........
	defb 002h,000h,000h,000h,002h,002h,000h,000h	; b0f1  ........
	defb 002h,000h,000h,000h,001h,000h,000h,000h	; b0f9  ........
	defb 002h,000h,000h,000h,001h,000h,000h,000h	; b101  ........
	defb 002h,002h,002h,002h,002h,002h,002h,002h	; b109  ........
	defb 002h,002h,002h,002h,002h,002h,002h,002h	; b111  ........

; ======================================================================
; CODIGO 0xb119..0xb158  (63 bytes)
; ======================================================================


objeto_donde:		; Si el objeto A vale aqui
	ld (0ebfah),a		;b119   ; 0xEBFA el objeto
	push af			;b11c
	call 0879bh		;b11d   ; b02 clase_sitio: Que columna de las tablas de hechizos y objetos toca
	ld e,a			;b120
	ld d,000h		;b121
	ld hl,(0ebfah)		;b123   ; 0xEBFA el objeto
	ld h,000h		;b126
	add hl,hl			;b128   ; x2
	add hl,hl			;b129   ; x4
	add hl,hl			;b12a   ; x8
	add hl,de			;b12b
	ld bc,0b0d1h		;b12c
	add hl,bc			;b12f
	ld l,(hl)			;b130
	push af			;b131
	ld a,l			;b132
	ld (0ebfbh),a		;b133   ; 0xEBFB lo que dice la tabla
	pop af			;b136
	pop hl			;b137
	ld l,h			;b138
	cp 006h		;b139
	jp z,objeto_donde_fin		;b13b   ; objeto_donde_fin: 0, 1 o 2
	ld a,(0e938h)		;b13e   ; en el castillo de Exodus vale siempre su columna, tambien en la pelea: alli no se puede parar el tiempo con la arena
	or a			;b141   ; es cero?
	jp z,objeto_donde_fin		;b142   ; en las demas peleas, la ultima
	ld h,000h		;b145
	add hl,hl			;b147   ; x2
	add hl,hl			;b148   ; x4
	add hl,hl			;b149   ; x8
	ld bc,0b0d8h		;b14a
	add hl,bc			;b14d
	ld l,(hl)			;b14e
	ld a,l			;b14f
	ld (0ebfbh),a		;b150   ; 0xEBFB lo que dice la tabla
objeto_donde_fin:		; 0, 1 o 2
	ld hl,(0ebfbh)		;b153   ; 0xEBFB lo que dice la tabla
	ld a,l			;b156
	ret			;b157

; ----------------------------------------------------------------------
; DATOS t_dar: Dar un objeto, un arma o una armadura: la lista, darla y
;   quitarla
;   0xb158..0xb16a  (18 bytes)
DATA_t_dar:
	defb 0a6h,0b6h,0e3h,0a6h,001h,0a7h	; b158
	defb 050h,0b6h,0b8h,0a6h,0e9h,0a6h	; b15e
	defb 07bh,0b6h,0cah,0a6h,0fbh,0a6h	; b164

; ======================================================================
; CODIGO 0xb16a..0xb30d  (419 bytes)
; ======================================================================


orden_dar:		; Dar algo a otro
	xor a			;b16a
	call 08238h		;b16b   ; b02 quien: Quien lo hace? A = 1, que este vivo
	ld (0ebfch),a		;b16e   ; 0xEBFC quien da
	cp 0ffh		;b171   ; compara con 255
	jp nz,dar_quien		;b173   ; dar_quien: Quien da
	xor a			;b176   ; devuelve 0
	ret			;b177
dar_quien:		; Quien da
	push af			;b178
	call figura_delante		;b179   ; figura_delante: Que figura es, o FFh
	pop hl			;b17c
	ld l,h			;b17d
	cp 01dh		;b17e
	jp nz,dar_que		;b180   ; dar_que: 5Bh
	ld h,000h		;b183   ; 1Dh: a Noriko, la flor
	push hl			;b185
	ld c,l			;b186
	ld b,h			;b187
	add hl,hl			;b188   ; x2
	add hl,hl			;b189   ; x4
	add hl,hl			;b18a   ; x8
	add hl,hl			;b18b   ; x16
	add hl,hl			;b18c   ; x32
	add hl,hl			;b18d   ; x64
	add hl,bc			;b18e   ; x65: la ficha de un personaje
	ld bc,0e16ah		;b18f   ; 0xE16A lleva la flor
	add hl,bc			;b192   ; el que toca
	ex de,hl			;b193
	ld a,(de)			;b194
	pop hl			;b195
	or a			;b196
	jp nz,dar_flor		;b197   ; dar_flor: La flor
	ld e,0ceh		;b19a   ; mensaje CE: No tienes nada que darle.
	xor a			;b19c
	call 08231h		;b19d   ; no la lleva
	xor a			;b1a0   ; devuelve 0
	ret			;b1a1
dar_flor:		; La flor: a cambio, el iman de corazones
	xor a			;b1a2
	ld (de),a			;b1a3
	ld h,000h		;b1a4
	push hl			;b1a6
	ld c,l			;b1a7
	ld b,h			;b1a8
	add hl,hl			;b1a9   ; x2
	add hl,hl			;b1aa   ; x4
	add hl,hl			;b1ab   ; x8
	add hl,hl			;b1ac   ; x16
	add hl,hl			;b1ad   ; x32
	add hl,hl			;b1ae   ; x64
	add hl,bc			;b1af   ; x65: la ficha de un personaje
	ld bc,0e157h		;b1b0   ; 0xE157 iman de corazones
	add hl,bc			;b1b3   ; el que toca
	ld a,(hl)			;b1b4
	or a			;b1b5   ; es cero?
	jp z,dar_flor_primera		;b1b6   ; dar_flor_primera: El primero
	ld hl,0008ah		;b1b9
	jp dar_flor_dice		;b1bc   ; dar_flor_dice: Lo que contesta
dar_flor_primera:		; El primero
	ld hl,0006eh		;b1bf
dar_flor_dice:		; Lo que contesta
	ld e,l			;b1c2
	xor a			;b1c3
	call 08231h		;b1c4   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	pop hl			;b1c7
	ld h,000h		;b1c8
	ld c,l			;b1ca
	ld b,h			;b1cb
	add hl,hl			;b1cc   ; x2
	add hl,hl			;b1cd   ; x4
	add hl,hl			;b1ce   ; x8
	add hl,hl			;b1cf   ; x16
	add hl,hl			;b1d0   ; x32
	add hl,hl			;b1d1   ; x64
	add hl,bc			;b1d2   ; x65: la ficha de un personaje
	ld bc,0e157h		;b1d3   ; 0xE157 iman de corazones
	add hl,bc			;b1d6   ; el que toca
	ld (hl),001h		;b1d7
	xor a			;b1d9   ; devuelve 0
	ret			;b1da
dar_que:		; 5Bh: objeto, arma o armadura
	ld c,05bh		;b1db
	push hl			;b1dd
	ld de,00608h		;b1de
	ld hl,00a00h		;b1e1
	call 057fch		;b1e4   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,003h		;b1e7
	ld hl,00b02h		;b1e9
	call 08263h		;b1ec   ; b02 elige: Menu de E lineas en HL
	pop de			;b1ef
	cp 0ffh		;b1f0   ; FFh: no hay, o se acaba
	jp nz,dar_cual		;b1f2   ; dar_cual: Cual, que no lo lleve puesto
	xor a			;b1f5   ; devuelve 0
	ret			;b1f6
dar_cual:		; Cual, que no lo lleve puesto
	ld c,0f4h		;b1f7
	push af			;b1f9
	call elige_cosa		;b1fa   ; elige_cosa: Elige un objeto, arma o armadura de los que lleva
	ld (0ebfdh),a		;b1fd   ; 0xEBFD que cosa
	and 080h		;b200
	pop hl			;b202
	ld l,h			;b203
	or a			;b204
	jp nz,dar_no		;b205   ; a quien
	push hl			;b208
	xor a			;b209
	call 08242h		;b20a   ; b02 a_quien: A quien? A = 1, que este vivo
	pop hl			;b20d
	cp 0ffh		;b20e   ; FFh: no hay, o se acaba
	jp nz,dar_da		;b210   ; dar_da: Se lo da
dar_no:		; Se deja
	xor a			;b213   ; devuelve 0
	ret			;b214
dar_da:		; Se lo da
	ld h,000h		;b215
	add hl,hl			;b217   ; x2: dos bytes por entrada
	ld c,l			;b218   ; BC = HL
	ld b,h			;b219
	add hl,hl			;b21a   ; x2: dos bytes por entrada
	add hl,bc			;b21b
	ld bc,0b158h		;b21c
	add hl,bc			;b21f
	ex de,hl			;b220
	ld hl,dar_quita		;b221
	push hl			;b224
	ld hl,00002h		;b225
	add hl,de			;b228
	ld c,(hl)			;b229   ; la palabra, en BC
	inc hl			;b22a
	ld b,(hl)			;b22b
	push bc			;b22c
	ex de,hl			;b22d   ; guarda DE, por HL
	ld (0ebfeh),hl		;b22e   ; 0xEBFE que clase de cosa
	ex de,hl			;b231
	ld hl,0ebfdh		;b232   ; 0xEBFD que cosa
	ld e,(hl)			;b235
	ld hl,0ebfdh		;b236   ; 0xEBFD que cosa
	ld (hl),e			;b239
	ret			;b23a
dar_quita:		; Y se lo quita al otro
	ld hl,dar_fin		;b23b
	push hl			;b23e
	ld hl,(0ebfeh)		;b23f   ; 0xEBFE que clase de cosa
	ex de,hl			;b242
	ld hl,00004h		;b243
	add hl,de			;b246
	ld c,(hl)			;b247   ; la palabra, en BC
	inc hl			;b248
	ld b,(hl)			;b249
	push bc			;b24a
	ld hl,0ebfdh		;b24b   ; 0xEBFD que cosa
	ld e,(hl)			;b24e
	ld a,(0ebfch)		;b24f   ; 0xEBFC quien da
	ret			;b252
dar_fin:		; F3h
	ld e,0f3h		;b253   ; mensaje F3: Entregado.
	xor a			;b255
	call 08231h		;b256   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b259   ; devuelve 0
	ret			;b25a
elige_cosa:		; Elige un objeto, arma o armadura de los que lleva; C, el mensaje si lo lleva puesto
	ld (0ec00h),a		;b25b   ; 0xEC00 la clase de cosa
	ld l,a			;b25e
	ld h,000h		;b25f   ; el indice, en 16 bits
	push bc			;b261
	add hl,hl			;b262   ; x2: dos bytes por entrada
	ld c,l			;b263   ; BC = HL
	ld b,h			;b264
	add hl,hl			;b265   ; x2: dos bytes por entrada
	add hl,bc			;b266
	ld bc,0b158h		;b267
	add hl,bc			;b26a
	ld (0ec04h),hl		;b26b   ; 0xEC04 la clase de cosa
	ld hl,elige_cosa_vuelve		;b26e   ; la lista que toque
	push hl			;b271
	ld hl,(0ec04h)		;b272   ; 0xEC04 la clase de cosa
	ld c,(hl)			;b275   ; la palabra, en BC
	inc hl			;b276
	ld b,(hl)			;b277
	push bc			;b278
	ld l,e			;b279
	ld h,000h		;b27a   ; el indice, en 16 bits
	ld c,l			;b27c
	ld b,h			;b27d
	add hl,hl			;b27e   ; x2
	add hl,hl			;b27f   ; x4
	add hl,hl			;b280   ; x8
	add hl,hl			;b281   ; x16
	add hl,hl			;b282   ; x32
	add hl,hl			;b283   ; x64
	add hl,bc			;b284   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b285   ; 0xE12A personaje 1
	add hl,bc			;b288   ; el que toca
	ld (0ec02h),hl		;b289   ; 0xEC02 la ficha
	ld de,00a02h		;b28c
	ld c,001h		;b28f
	ret			;b291
elige_cosa_vuelve:		; Que ha elegido
	ld e,a			;b292
	ld hl,0ec01h		;b293   ; 0xEC01 la cosa
	ld (hl),e			;b296
	ld a,e			;b297
	pop bc			;b298
	inc a			;b299   ; era FFh?
	jp nz,elige_cosa_nada		;b29a   ; elige_cosa_nada: FEh
	ld a,0ffh		;b29d
	ret			;b29f
elige_cosa_nada:		; FEh: no lleva nada
	ld a,e			;b2a0
	cp 0feh		;b2a1
	jp nz,elige_cosa_mira		;b2a3   ; elige_cosa_mira: Si es arma o armadura
	call dice_nada		;b2a6   ; dice_nada: 30h
	ld a,0feh		;b2a9
	ret			;b2ab
elige_cosa_mira:		; Si es arma o armadura
	ld a,(0ec00h)		;b2ac   ; 0xEC00 la clase de cosa
	or a			;b2af   ; es cero?
	jp z,elige_cosa_fin		;b2b0   ; elige_cosa_fin: La que sea
	push bc			;b2b3
	dec a			;b2b4   ; era 1?
	jp nz,elige_cosa_armadura		;b2b5   ; elige_cosa_armadura: Armadura
	ld l,e			;b2b8
	ld h,000h		;b2b9   ; el indice, en 16 bits
	ex de,hl			;b2bb   ; trae DE, por HL
	ld hl,(0ec02h)		;b2bc   ; 0xEC02 la ficha
	ex de,hl			;b2bf
	add hl,de			;b2c0
	ld bc,0000dh		;b2c1   ; ficha +0x0D: armas que tiene
	add hl,bc			;b2c4   ; cuantas tiene
	ld a,(hl)			;b2c5   ; armas que tiene
	jp elige_cosa_una		;b2c6   ; elige_cosa_una: Solo tiene una
elige_cosa_armadura:		; Armadura
	ld l,e			;b2c9
	ld h,000h		;b2ca   ; el indice, en 16 bits
	ex de,hl			;b2cc   ; trae DE, por HL
	ld hl,(0ec02h)		;b2cd   ; 0xEC02 la ficha
	ex de,hl			;b2d0
	add hl,de			;b2d1
	ld bc,0001dh		;b2d2   ; ficha +0x1D: armaduras que tiene
	add hl,bc			;b2d5   ; donde esta ese dato
	ld a,(hl)			;b2d6   ; armaduras que tiene
elige_cosa_una:		; Solo tiene una
	pop bc			;b2d7
	dec a			;b2d8   ; era 1?
	jp nz,elige_cosa_fin		;b2d9   ; elige_cosa_fin: La que sea
	ld a,(0ec00h)		;b2dc   ; 0xEC00 la clase de cosa
	dec a			;b2df   ; era 1?
	jp nz,elige_cosa_puesta		;b2e0   ; elige_cosa_puesta: La que lleva
	ld hl,00037h		;b2e3   ; ficha +0x37: arma puesta
	add hl,de			;b2e6   ; donde esta ese dato
	ld a,(hl)			;b2e7   ; arma puesta
	jp elige_cosa_compara		;b2e8   ; elige_cosa_compara: Es esa?
elige_cosa_puesta:		; La que lleva
	ld hl,00038h		;b2eb   ; ficha +0x38: armadura puesta
	add hl,de			;b2ee   ; donde esta ese dato
	ld a,(hl)			;b2ef   ; armadura puesta
elige_cosa_compara:		; Es esa?
	ld hl,0ec01h		;b2f0   ; 0xEC01 la cosa
	ld e,(hl)			;b2f3
	cp e			;b2f4
	jp nz,elige_cosa_fin		;b2f5   ; elige_cosa_fin: La que sea
	ld e,c			;b2f8
	xor a			;b2f9
	call 08231h		;b2fa   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,0fdh		;b2fd
	ret			;b2ff
elige_cosa_fin:		; La que sea
	ld hl,0ec01h		;b300   ; 0xEC01 la cosa
	ld e,(hl)			;b303
	ld a,e			;b304
	ret			;b305
dice_nada:		; 30h: no lleva nada
	ld e,030h		;b306   ; mensaje 30: {nombre} no lleva nada.
	xor a			;b308
	call 08231h		;b309   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;b30c

; ----------------------------------------------------------------------
; DATOS t_rotulos_estado: Los rotulos: atributos, MMP, MHP, EXP y GOLD
;   0xb30d..0xb331  (36 bytes)
DATA_t_rotulos_estado:
	defb 012h,026h,00bh,0fdh,007h,026h,003h,00bh,0fdh,01fh,028h,032h,008h,0fdh,01eh,003h	; b30d  .&...&....(2....
	defb 028h,007h,0fdh,096h,096h,099h,0fdh,096h,091h,099h,0fdh,08eh,0a1h,099h,0fdh,090h	; b31d  (...............
	defb 098h,095h,08dh,0ffh	; b32d

; ======================================================================
; CODIGO 0xb331..0xb4e2  (433 bytes)
; ======================================================================


orden_estado:		; La pantalla de estado de los cuatro
	call 053c7h		;b331   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	call 07c51h		;b334   ; b01 a_screen_5: Pasa a SCREEN 5
estado_pinta:		; Los cuatro
	ld c,0f1h		;b337
	push bc			;b339
	ld c,008h		;b33a
	ld e,00eh		;b33c
	ld hl,0b30dh		;b33e
	call 05b2ah		;b341   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b344
	ld e,002h		;b345
	xor a			;b347
	call estado_uno		;b348   ; estado_uno: Uno
	ld e,008h		;b34b
	ld a,001h		;b34d
	call estado_uno		;b34f   ; estado_uno: Uno
	ld e,012h		;b352
	ld a,002h		;b354
	call estado_uno		;b356   ; estado_uno: Uno
	ld e,018h		;b359
	ld a,003h		;b35b
	call estado_uno		;b35d   ; estado_uno: Uno
	ld bc,00000h		;b360
	push bc			;b363
	ld bc,00101h		;b364
	push bc			;b367
	ld bc,00001h		;b368
	push bc			;b36b
	ld c,008h		;b36c   ; elige a uno
	push bc			;b36e
	ld c,004h		;b36f
	ld e,001h		;b371
	ld hl,00300h		;b373
	call 074a0h		;b376   ; b01 menu: Un menu con cursor
	pop bc			;b379   ; suelta lo que se le ha pasado por la pila
	pop bc			;b37a
	pop bc			;b37b
	pop bc			;b37c
	cp 0ffh		;b37d   ; FFh: no hay, o se acaba
	jp z,estado_fin		;b37f   ; estado_fin: Vuelve
	call cambia_ropa		;b382   ; cambia_ropa: Lo que lleva uno
	call 053b6h		;b385   ; borra_pagina: Rellena de negro la SCREEN 5
	jp estado_pinta		;b388   ; estado_pinta: Los cuatro
estado_fin:		; Vuelve
	call 07c7fh		;b38b   ; b01 a_screen_4: Vuelve a SCREEN 4
	call 0501fh		;b38e   ; pagina_2: La de los mensajes
	ld a,(0e114h)		;b391   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	call 07a3ch		;b394   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld a,001h		;b397
	call 07ba8h		;b399   ; b01 pon_colores: De golpe
	xor a			;b39c   ; devuelve 0
	ret			;b39d
estado_uno:		; Uno: retrato y numeros
	ld l,a			;b39e
	ld a,e			;b39f
	ld h,000h		;b3a0   ; el indice, en 16 bits
	ld c,l			;b3a2
	ld b,h			;b3a3
	add hl,hl			;b3a4   ; x2
	add hl,hl			;b3a5   ; x4
	add hl,hl			;b3a6   ; x8
	add hl,hl			;b3a7   ; x16
	add hl,hl			;b3a8   ; x32
	add hl,hl			;b3a9   ; x64
	add hl,bc			;b3aa   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b3ab   ; 0xE12A personaje 1
	add hl,bc			;b3ae   ; el que toca
	ld (0ec07h),hl		;b3af   ; 0xEC07 la ficha
	ld bc,00007h		;b3b2
	add hl,bc			;b3b5
	ld c,(hl)			;b3b6
	ld (0ec06h),a		;b3b7   ; 0xEC06 la columna
	add a,a			;b3ba   ; x2
	add a,a			;b3bb   ; x4
	add a,a			;b3bc   ; x8
	ld e,008h		;b3bd
	call 08104h		;b3bf   ; b02 pon_retrato: Copia el retrato del oficio C a la pantalla
	ld c,0f1h		;b3c2
	push bc			;b3c4   ; la fuerza
	ld c,008h		;b3c5
	push bc			;b3c7
	ld hl,0ec06h		;b3c8   ; 0xEC06 la columna
	ld c,(hl)			;b3cb
	inc c			;b3cc
	inc c			;b3cd
	push bc			;b3ce
	ld hl,(0ec07h)		;b3cf   ; 0xEC07 la ficha
	ld (0ec07h),hl		;b3d2   ; 0xEC07 la ficha
	ld bc,00008h		;b3d5
	add hl,bc			;b3d8
	ld l,(hl)			;b3d9
	ld h,000h		;b3da   ; el indice, en 16 bits
	ld e,002h		;b3dc
	pop bc			;b3de
	ld a,c			;b3df
	ld (0ec06h),a		;b3e0   ; 0xEC06 la columna
	call 05d6bh		;b3e3   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b3e6
	pop bc			;b3e7
	ld c,0f1h		;b3e8
	push bc			;b3ea
	ld c,00ah		;b3eb   ; la destreza
	push bc			;b3ed
	ld hl,0ec06h		;b3ee   ; 0xEC06 la columna
	ld c,(hl)			;b3f1
	push bc			;b3f2
	ld hl,(0ec07h)		;b3f3   ; 0xEC07 la ficha
	ld (0ec07h),hl		;b3f6   ; 0xEC07 la ficha
	ld bc,00009h		;b3f9
	add hl,bc			;b3fc
	ld l,(hl)			;b3fd
	ld h,000h		;b3fe   ; el indice, en 16 bits
	ld e,002h		;b400
	pop bc			;b402
	ld a,c			;b403
	ld (0ec06h),a		;b404   ; la inteligencia
	call 05d6bh		;b407   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b40a
	pop bc			;b40b
	ld c,0f1h		;b40c
	push bc			;b40e
	ld c,00ch		;b40f
	push bc			;b411
	ld hl,0ec06h		;b412   ; 0xEC06 la columna
	ld c,(hl)			;b415
	push bc			;b416
	ld hl,(0ec07h)		;b417   ; 0xEC07 la ficha
	ld (0ec07h),hl		;b41a   ; 0xEC07 la ficha
	ld bc,0000ah		;b41d
	add hl,bc			;b420
	ld l,(hl)			;b421
	ld h,000h		;b422   ; el indice, en 16 bits
	ld e,002h		;b424
	pop bc			;b426
	ld a,c			;b427
	ld (0ec06h),a		;b428   ; 0xEC06 la columna
	call 05d6bh		;b42b   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b42e
	pop bc			;b42f
	ld c,0f1h		;b430
	push bc			;b432
	ld c,00eh		;b433
	push bc			;b435   ; la sabiduria
	ld hl,0ec06h		;b436   ; 0xEC06 la columna
	ld c,(hl)			;b439
	push bc			;b43a
	ld hl,(0ec07h)		;b43b   ; 0xEC07 la ficha
	ld (0ec07h),hl		;b43e   ; 0xEC07 la ficha
	ld bc,0000bh		;b441
	add hl,bc			;b444
	ld l,(hl)			;b445
	ld h,000h		;b446   ; el indice, en 16 bits
	ld e,002h		;b448
	pop bc			;b44a
	ld a,c			;b44b
	ld (0ec06h),a		;b44c   ; 0xEC06 la columna
	call 05d6bh		;b44f   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b452
	pop bc			;b453
	ld c,0f1h		;b454
	push bc			;b456
	ld c,010h		;b457
	push bc			;b459
	ld hl,0ec06h		;b45a   ; 0xEC06 la columna
	ld c,(hl)			;b45d
	push bc			;b45e
	ld hl,(0ec07h)		;b45f   ; la magia maxima
	ld (0ec07h),hl		;b462   ; 0xEC07 la ficha
	ld bc,0003bh		;b465   ; ficha +0x3B: magia maxima
	add hl,bc			;b468   ; donde esta ese dato
	ld l,(hl)			;b469
	ld h,000h		;b46a   ; el indice, en 16 bits
	ld e,002h		;b46c
	pop bc			;b46e
	ld a,c			;b46f
	ld (0ec06h),a		;b470   ; 0xEC06 la columna
	call 05d6bh		;b473   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b476
	pop bc			;b477
	ld c,0f1h		;b478
	push bc			;b47a
	ld c,012h		;b47b
	push bc			;b47d
	ld hl,0ec06h		;b47e   ; 0xEC06 la columna
	ld c,(hl)			;b481
	dec c			;b482
	push bc			;b483
	ld hl,(0ec07h)		;b484   ; la vida maxima
	ld (0ec07h),hl		;b487   ; 0xEC07 la ficha
	ld bc,00039h		;b48a   ; ficha +0x39: vida maxima
	add hl,bc			;b48d   ; donde esta ese dato
	ld a,(hl)			;b48e   ; vida maxima
	inc hl			;b48f
	ld h,(hl)			;b490
	ld l,a			;b491   ; en HL
	ld e,004h		;b492
	pop bc			;b494
	ld a,c			;b495
	ld (0ec06h),a		;b496   ; 0xEC06 la columna
	call 05d6bh		;b499   ; la experiencia
	pop bc			;b49c
	pop bc			;b49d
	ld c,0f1h		;b49e
	push bc			;b4a0
	ld c,014h		;b4a1
	push bc			;b4a3
	ld hl,0ec06h		;b4a4   ; 0xEC06 la columna
	ld c,(hl)			;b4a7
	push bc			;b4a8
	ld hl,(0ec07h)		;b4a9   ; 0xEC07 la ficha
	ld (0ec07h),hl		;b4ac   ; 0xEC07 la ficha
	ld bc,0003ch		;b4af   ; ficha +0x3C: experiencia
	add hl,bc			;b4b2   ; donde esta ese dato
	ld a,(hl)			;b4b3   ; experiencia
	inc hl			;b4b4
	ld h,(hl)			;b4b5
	ld l,a			;b4b6   ; en HL
	ld e,004h		;b4b7
	pop bc			;b4b9
	ld a,c			;b4ba
	ld (0ec06h),a		;b4bb   ; 0xEC06 la columna
	call 05d6bh		;b4be   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b4c1
	pop bc			;b4c2
	ld c,0f1h		;b4c3
	push bc			;b4c5
	ld c,016h		;b4c6
	push bc			;b4c8
	ld hl,0ec06h		;b4c9   ; el dinero
	ld c,(hl)			;b4cc
	push bc			;b4cd
	ld hl,(0ec07h)		;b4ce   ; 0xEC07 la ficha
	ld bc,00033h		;b4d1   ; ficha +0x33: dinero
	add hl,bc			;b4d4   ; donde esta ese dato
	ld a,(hl)			;b4d5   ; dinero
	inc hl			;b4d6
	ld h,(hl)			;b4d7
	ld l,a			;b4d8   ; en HL
	ld e,004h		;b4d9
	pop bc			;b4db
	call 05d6bh		;b4dc   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b4df
	pop bc			;b4e0
	ret			;b4e1

; ----------------------------------------------------------------------
; DATOS t_ropa_arma: "Arma"
;   0xb4e2..0xb4e6  (4 bytes)
DATA_t_ropa_arma:
	defb 01ch,0fbh,007h,0ffh	; b4e2

; ----------------------------------------------------------------------
; DATOS t_ropa_armadura: "Armadura"
;   0xb4e6..0xb4ea  (4 bytes)
DATA_t_ropa_armadura:
	defb 026h,02bh,002h,0ffh	; b4e6

; ----------------------------------------------------------------------
; DATOS t_ropa_flor: "Flor de Ambrosia"
;   0xb4ea..0xb4f5  (11 bytes)
DATA_t_ropa_flor:
	defb 044h,071h,05fh,0fbh,06eh,04fh,044h,019h,01ah,015h,0ffh	; b4ea  Dq_.nOD....

; ======================================================================
; CODIGO 0xb4f5..0xb6c2  (461 bytes)
; ======================================================================


cambia_ropa:		; Lo que lleva uno: arma y marcas, y armadura y tablillas
	ld l,a			;b4f5
	ld h,000h		;b4f6   ; el indice, en 16 bits
	ld c,l			;b4f8
	ld b,h			;b4f9
	add hl,hl			;b4fa   ; x2
	add hl,hl			;b4fb   ; x4
	add hl,hl			;b4fc   ; x8
	add hl,hl			;b4fd   ; x16
	add hl,hl			;b4fe   ; x32
	add hl,hl			;b4ff   ; x64
	add hl,bc			;b500   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b501   ; 0xE12A personaje 1
	add hl,bc			;b504   ; el que toca
	ld (0ec09h),hl		;b505   ; 0xEC09 la ficha
	xor a			;b508
	ld (0ec0bh),a		;b509   ; 0xEC0B arma o armadura
ropa_dos:		; Las dos listas
	cp 002h		;b50c   ; compara con 2
	ret nc			;b50e
ropa_otra:		; Una
	call 053b6h		;b50f   ; borra_pagina: Rellena de negro la SCREEN 5
	ld hl,(0ec09h)		;b512   ; 0xEC09 la ficha
	push hl			;b515
	ld bc,00007h		;b516
	add hl,bc			;b519
	ld c,(hl)			;b51a
	ld e,018h		;b51b
	ld a,020h		;b51d
	call 08104h		;b51f   ; b02 pon_retrato: Copia el retrato del oficio C a la pantalla
	pop hl			;b522
	push hl			;b523
	call ropa_nombres		;b524   ; ropa_nombres: Su raza y su oficio
	ld a,(0ec0bh)		;b527   ; 0xEC0B arma o armadura
	ld e,a			;b52a
	pop hl			;b52b
	ld (0ec09h),hl		;b52c   ; 0xEC09 la ficha
	push af			;b52f
	call ropa_marcas		;b530   ; ropa_marcas: Sus marcas
	pop af			;b533
	ld (0ec0bh),a		;b534   ; 0xEC0B arma o armadura
	push af			;b537
	or a			;b538
	jp nz,ropa_titulo		;b539   ; ropa_titulo: Su titulo
	ld hl,(0ec09h)		;b53c   ; la flor
	ld bc,00040h		;b53f
	add hl,bc			;b542
	ld a,(hl)			;b543
	or a			;b544   ; es cero?
	jp z,ropa_titulo		;b545   ; ropa_titulo: Su titulo
	ld c,0f1h		;b548
	push bc			;b54a
	ld c,019h		;b54b
	ld e,004h		;b54d
	ld hl,0b4eah		;b54f
	call 05b2ah		;b552   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b555
ropa_titulo:		; Su titulo
	ld c,0f1h		;b556
	push bc			;b558
	ld a,(0ec0bh)		;b559   ; 0xEC0B arma o armadura
	or a			;b55c   ; es cero?
	jp z,ropa_titulo_arma		;b55d   ; ropa_titulo_arma: Arma
	ld hl,0b4e6h		;b560
	jp ropa_elige		;b563   ; ropa_elige: Elige
ropa_titulo_arma:		; Arma
	ld hl,0b4e2h		;b566
ropa_elige:		; Elige
	ld e,012h		;b569
	ld c,001h		;b56b
	ld (0ec0bh),a		;b56d   ; 0xEC0B arma o armadura
	call 05b2ah		;b570   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b573
	ld hl,ropa_vuelve		;b574
	push hl			;b577
	ld a,(0ec0bh)		;b578   ; 0xEC0B arma o armadura
	or a			;b57b   ; es cero?
	jp z,ropa_lista_arma		;b57c   ; ropa_lista_arma: Las armas
	ld hl,lista_armaduras		;b57f
	jp ropa_lista_va		;b582   ; ropa_lista_va: A la lista
ropa_lista_arma:		; Las armas
	ld hl,lista_armas		;b585
ropa_lista_va:		; A la lista
	push hl			;b588
	ld hl,(0ec09h)		;b589   ; 0xEC09 la ficha
	ld de,00e03h		;b58c
	ld c,000h		;b58f
	ret			;b591
ropa_vuelve:		; Que ha elegido
	pop hl			;b592
	ld l,h			;b593
	cp 0ffh		;b594   ; FFh: no hay, o se acaba
	jp z,ropa_sigue		;b596   ; ropa_sigue: La otra lista
	inc l			;b599   ; es cero?
	dec l			;b59a
	jp z,ropa_pon_arma		;b59b   ; ropa_pon_arma: Se pone el arma
	ld e,a			;b59e
	ld hl,(0ec09h)		;b59f   ; 0xEC09 la ficha
	push af			;b5a2
	push hl			;b5a3
	call 0708ah		;b5a4   ; b01 puede_armadura: Lo mismo con la armadura E
	pop hl			;b5a7   ; si no puede con ella, otra vez
	pop de			;b5a8
	ld e,d			;b5a9
	or a			;b5aa
	jp z,ropa_otra		;b5ab   ; ropa_otra: Una
	ld bc,00038h		;b5ae   ; ficha +0x38: armadura puesta
	add hl,bc			;b5b1   ; donde esta ese dato
	ld (hl),e			;b5b2   ; pone: armadura puesta
	jp ropa_sigue		;b5b3   ; ropa_sigue: La otra lista
ropa_pon_arma:		; Se pone el arma
	ld e,a			;b5b6
	ld hl,(0ec09h)		;b5b7   ; 0xEC09 la ficha
	push af			;b5ba
	push hl			;b5bb
	call 0706ah		;b5bc   ; b01 puede_arma: Si el oficio de HL puede con el arma E
	pop hl			;b5bf
	pop de			;b5c0
	ld e,d			;b5c1
	or a			;b5c2
	jp z,ropa_otra		;b5c3   ; ropa_otra: Una
	ld bc,00037h		;b5c6   ; ficha +0x37: arma puesta
	add hl,bc			;b5c9   ; donde esta ese dato
	ld (hl),e			;b5ca   ; pone: arma puesta
ropa_sigue:		; La otra lista
	ld a,(0ec0bh)		;b5cb   ; 0xEC0B arma o armadura
	inc a			;b5ce
	ld (0ec0bh),a		;b5cf   ; 0xEC0B arma o armadura
	jp ropa_dos		;b5d2   ; ropa_dos: Las dos listas
ropa_nombres:		; Su raza y su oficio
	push hl			;b5d5
	ld bc,00006h		;b5d6
	add hl,bc			;b5d9
	ld c,(hl)			;b5da
	ld e,00ah		;b5db
	ld a,004h		;b5dd
	call 05934h		;b5df   ; di_raza: El nombre de la raza C
	pop hl			;b5e2
	ld bc,00007h		;b5e3
	add hl,bc			;b5e6
	ld c,(hl)			;b5e7
	ld e,00ch		;b5e8
	ld a,004h		;b5ea
	call 0593fh		;b5ec   ; di_oficio: El del oficio C
	ret			;b5ef
ropa_marcas:		; Sus marcas (E = 0) o sus tablillas
	ld a,e			;b5f0
	ld (0ec0ch),a		;b5f1   ; 0xEC0C marcas o tablillas
	inc e			;b5f4   ; es cero?
	dec e			;b5f5
	jp z,ropa_marcas_0		;b5f6   ; ropa_marcas_0: Las marcas
	ld bc,0003fh		;b5f9   ; ficha +0x3F: tablillas
	add hl,bc			;b5fc   ; donde esta ese dato
	ld a,(hl)			;b5fd   ; tablillas
	jp ropa_marcas_ya		;b5fe   ; ropa_marcas_ya: Los cuatro bits
ropa_marcas_0:		; Las marcas
	ld bc,0003eh		;b601   ; ficha +0x3E: marcas
	add hl,bc			;b604   ; donde esta ese dato
	ld a,(hl)			;b605   ; marcas
ropa_marcas_ya:		; Los cuatro bits
	ld (0ec0dh),a		;b606   ; 0xEC0D los cuatro bits
	ld e,000h		;b609
	ld a,00fh		;b60b
	ld (0ec0eh),a		;b60d   ; 0xEC0E la fila
ropa_marcas_bit:		; Uno
	ld a,e			;b610
	cp 004h		;b611
	ret nc			;b613
	ld b,e			;b614
	ld hl,00001h		;b615
	call 065f7h		;b618   ; b01 por_2n_16: HL por 2 elevado a B
	push de			;b61b
	ld a,(0ec0dh)		;b61c   ; 0xEC0D los cuatro bits
	and l			;b61f
	jp z,ropa_marcas_sigue		;b620   ; ropa_marcas_sigue: El siguiente
	ld a,(0ec0ch)		;b623   ; 0xEC0C marcas o tablillas
	or a			;b626   ; es cero?
	jp z,ropa_marcas_marca		;b627   ; ropa_marcas_marca: Una marca
	ld c,e			;b62a
	ld a,(0ec0eh)		;b62b   ; 0xEC0E la fila
	inc a			;b62e
	inc a			;b62f
	ld (0ec0eh),a		;b630   ; 0xEC0E la fila
	ld e,a			;b633
	ld a,004h		;b634
	call 05976h		;b636   ; di_carta: El de la tablilla C
	jp ropa_marcas_sigue		;b639   ; ropa_marcas_sigue: El siguiente
ropa_marcas_marca:		; Una marca
	ld c,e			;b63c
	ld a,(0ec0eh)		;b63d   ; 0xEC0E la fila
	inc a			;b640
	inc a			;b641
	ld (0ec0eh),a		;b642   ; 0xEC0E la fila
	ld e,a			;b645
	ld a,004h		;b646
	call 0596bh		;b648   ; di_senal: El de la marca C
ropa_marcas_sigue:		; El siguiente
	pop de			;b64b
	inc e			;b64c
	jp ropa_marcas_bit		;b64d   ; ropa_marcas_bit: Uno
lista_armas:		; La lista de sus armas
	ld a,c			;b650
	ld (0ec11h),a		;b651   ; 0xEC11 la columna
	ld c,000h		;b654
	push bc			;b656
	ld (0ec0fh),hl		;b657   ; 0xEC0F la ficha
	ld bc,00037h		;b65a   ; ficha +0x37: arma puesta
	add hl,bc			;b65d   ; donde esta ese dato
	ld l,(hl)			;b65e
	push hl			;b65f
	ld c,010h		;b660
	push bc			;b662
	ld hl,0ec11h		;b663   ; 0xEC11 la columna
	ld c,(hl)			;b666
	push bc			;b667
	ld hl,(0ec0fh)		;b668   ; 0xEC0F la ficha
	push hl			;b66b
	ld bc,0000dh		;b66c   ; ficha +0x0D: armas que tiene
	add hl,bc			;b66f   ; donde esta ese dato
	ld c,l			;b670   ; BC = HL
	ld b,h			;b671
	pop hl			;b672
	call lista_cosas		;b673   ; lista_cosas: Una lista de lo que tiene, con cuantas
	pop bc			;b676   ; suelta lo que se le ha pasado por la pila
	pop bc			;b677
	pop bc			;b678
	pop bc			;b679
	ret			;b67a
lista_armaduras:		; La de sus armaduras
	ld a,c			;b67b
	ld (0ec14h),a		;b67c   ; 0xEC14 la columna
	ld c,001h		;b67f
	push bc			;b681
	ld (0ec12h),hl		;b682   ; 0xEC12 la ficha
	ld bc,00038h		;b685   ; ficha +0x38: armadura puesta
	add hl,bc			;b688   ; donde esta ese dato
	ld l,(hl)			;b689
	push hl			;b68a
	ld c,008h		;b68b
	push bc			;b68d
	ld hl,0ec14h		;b68e   ; 0xEC14 la columna
	ld c,(hl)			;b691
	push bc			;b692
	ld hl,(0ec12h)		;b693   ; 0xEC12 la ficha
	push hl			;b696
	ld bc,0001dh		;b697   ; ficha +0x1D: armaduras que tiene
	add hl,bc			;b69a   ; donde esta ese dato
	ld c,l			;b69b   ; BC = HL
	ld b,h			;b69c
	pop hl			;b69d
	call lista_cosas		;b69e   ; lista_cosas: Una lista de lo que tiene, con cuantas
	pop bc			;b6a1   ; suelta lo que se le ha pasado por la pila
	pop bc			;b6a2
	pop bc			;b6a3
	pop bc			;b6a4
	ret			;b6a5
lista_objetos:		; Y la de sus objetos
	ld c,002h		;b6a6
	push bc			;b6a8
	ld c,0ffh		;b6a9
	push bc			;b6ab
	ld c,009h		;b6ac
	push bc			;b6ae
	ld c,000h		;b6af
	push bc			;b6b1
	push hl			;b6b2
	ld bc,00025h		;b6b3   ; ficha +0x25: objetos
	add hl,bc			;b6b6   ; donde esta ese dato
	ld c,l			;b6b7   ; BC = HL
	ld b,h			;b6b8
	pop hl			;b6b9
	call lista_cosas		;b6ba   ; lista_cosas: Una lista de lo que tiene, con cuantas
	pop bc			;b6bd   ; suelta lo que se le ha pasado por la pila
	pop bc			;b6be
	pop bc			;b6bf
	pop bc			;b6c0
	ret			;b6c1

; ----------------------------------------------------------------------
; DATOS t_escribe_cosa: Como se escribe un arma, una armadura y un objeto
;   0xb6c2..0xb6c8  (6 bytes)
DATA_t_escribe_cosa:
	defb 04ah,059h	; b6c2
	defb 055h,059h	; b6c4
	defb 060h,059h	; b6c6

; ----------------------------------------------------------------------
; DATOS t_cuenta_cosa: Y como se cuentan
;   0xb6c8..0xb6ce  (6 bytes)
DATA_t_cuenta_cosa:
	defb 030h,088h	; b6c8
	defb 042h,088h	; b6ca
	defb 054h,088h	; b6cc

; ======================================================================
; CODIGO 0xb6ce..0xb8d0  (514 bytes)
; ======================================================================


lista_cosas:		; Una lista de lo que tiene, con cuantas; devuelve la elegida, FEh si no hay nada
	ld (0ec15h),hl		;b6ce   ; 0xEC15 la ficha
	ld hl,0fff6h		;b6d1   ; diez bytes en la pila: que cosa hay en cada linea
	add hl,sp			;b6d4
	ld sp,hl			;b6d5
	ld hl,(0ec15h)		;b6d6   ; 0xEC15 la ficha
	push hl			;b6d9
	ld l,c			;b6da   ; HL = BC
	ld h,b			;b6db
	ld (0ec17h),hl		;b6dc   ; 0xEC17 puntero a las cuentas
	pop hl			;b6df
	ld (0ec15h),hl		;b6e0   ; 0xEC15 la ficha
	ld hl,lista_vuelve		;b6e3
	push de			;b6e6
	push hl			;b6e7
	ld hl,00016h		;b6e8   ; un sitio de la pila
	add hl,sp			;b6eb
	ld l,(hl)			;b6ec
	ld h,000h		;b6ed   ; el indice, en 16 bits
	add hl,hl			;b6ef   ; x2: dos bytes por entrada
	ld bc,0b6c8h		;b6f0
	add hl,bc			;b6f3
	ld c,(hl)			;b6f4   ; la palabra, en BC
	inc hl			;b6f5
	ld b,(hl)			;b6f6
	push bc			;b6f7
	ld hl,00012h		;b6f8   ; un sitio de la pila
	add hl,sp			;b6fb
	ld e,(hl)			;b6fc
	ld hl,(0ec15h)		;b6fd   ; 0xEC15 la ficha
	ret			;b700   ; cuantas clases tiene
lista_vuelve:		; Dos filas por linea
	add a,a			;b701
	pop hl			;b702
	or a			;b703
	jp nz,lista_ventana		;b704   ; lista_ventana: La ventana
	ld a,0feh		;b707
	jp lista_fin		;b709   ; lista_fin: Suelta la pila
lista_ventana:		; La ventana
	inc a			;b70c
	inc a			;b70d
	ld e,a			;b70e
	ld d,000h		;b70f
	ld a,d			;b711
	or 010h		;b712
	ld d,a			;b714
	ld c,000h		;b715
	push hl			;b717
	call 054b5h		;b718   ; ventana: Dibuja una ventana
	pop hl			;b71b
	ld a,h			;b71c
	add a,003h		;b71d
	ld (0ec1ah),a		;b71f   ; 0xEC1A la columna
	ld a,l			;b722
	ld (0ec1bh),a		;b723   ; 0xEC1B la fila
	xor a			;b726
	ld (0ec1dh),a		;b727   ; 0xEC1D cuantas lineas van
	ld (0ec1eh),a		;b72a   ; 0xEC1E la linea de la que lleva puesta
	push hl			;b72d
	ld hl,0000eh		;b72e   ; un sitio de la pila
	add hl,sp			;b731
	ld a,(hl)			;b732   ; lo que hay guardado ahi
	ld (0ec19h),a		;b733   ; 0xEC19 la cosa
	ld l,a			;b736
	ld h,000h		;b737   ; el indice, en 16 bits
	ex de,hl			;b739   ; trae DE, por HL
	ld hl,(0ec17h)		;b73a   ; 0xEC17 puntero a las cuentas
	ex de,hl			;b73d
	add hl,de			;b73e
	ld (0ec17h),hl		;b73f   ; 0xEC17 puntero a las cuentas
lista_otra:		; Una
	ld hl,00010h		;b742   ; un sitio de la pila
	add hl,sp			;b745
	cp (hl)			;b746
	jp nc,lista_menu		;b747   ; lista_menu: Elige
	ld hl,(0ec17h)		;b74a   ; 0xEC17 puntero a las cuentas
	push af			;b74d
	ld a,(hl)			;b74e
	inc hl			;b74f
	ld (0ec17h),hl		;b750   ; 0xEC17 puntero a las cuentas
	ld (0ec1ch),a		;b753   ; no tiene ninguna
	or a			;b756
	jp z,lista_sigue		;b757   ; lista_sigue: La siguiente
	ld a,(0ec1bh)		;b75a   ; 0xEC1B la fila
	inc a			;b75d
	inc a			;b75e
	ld (0ec1bh),a		;b75f   ; 0xEC1B la fila
	ld a,(0ec19h)		;b762   ; 0xEC19 la cosa
	ld hl,0ec1dh		;b765   ; 0xEC1D cuantas lineas van
	ld e,(hl)			;b768
	ld c,e			;b769
	ld b,000h		;b76a   ; en 16 bits
	ld hl,00004h		;b76c   ; un sitio de la pila
	add hl,sp			;b76f
	add hl,bc			;b770
	ld (hl),a			;b771
	ld hl,00014h		;b772   ; un sitio de la pila
	add hl,sp			;b775
	push af			;b776
	push de			;b777
	ld (0ec19h),a		;b778   ; 0xEC19 la cosa
	push af			;b77b
	ld a,(0ec1bh)		;b77c   ; 0xEC1B la fila
	ld c,a			;b77f
	pop af			;b780
	push af			;b781
	ld a,c			;b782
	ld (0ec1bh),a		;b783   ; 0xEC1B la fila
	pop af			;b786
	cp (hl)			;b787
	jp nz,lista_escribe		;b788   ; lista_escribe: Su nombre
	ld hl,0ec1eh		;b78b   ; la que lleva puesta
	ld (hl),e			;b78e
	ld e,c			;b78f
	ld a,(0ec1ah)		;b790   ; 0xEC1A la columna
	dec a			;b793
	call 05c1eh		;b794   ; pon_cursor: Donde va la letra siguiente
	ld e,0f1h		;b797
	ld a,09bh		;b799
	call 05c59h		;b79b   ; con un punto delante
lista_escribe:		; Su nombre
	pop de			;b79e
	inc e			;b79f
	ld hl,0ec1dh		;b7a0   ; 0xEC1D cuantas lineas van
	ld (hl),e			;b7a3
	ld hl,lista_cuantas		;b7a4
	push hl			;b7a7
	ld hl,0001ah		;b7a8   ; un sitio de la pila
	add hl,sp			;b7ab
	ld l,(hl)			;b7ac
	ld h,000h		;b7ad   ; el indice, en 16 bits
	add hl,hl			;b7af   ; x2: dos bytes por entrada
	ld bc,0b6c2h		;b7b0
	add hl,bc			;b7b3
	ld c,(hl)			;b7b4   ; la palabra, en BC
	inc hl			;b7b5
	ld b,(hl)			;b7b6
	push bc			;b7b7
	ld hl,0ec19h		;b7b8   ; 0xEC19 la cosa
	ld c,(hl)			;b7bb
	ld hl,0ec1bh		;b7bc   ; 0xEC1B la fila
	ld e,(hl)			;b7bf
	ld a,(0ec1ah)		;b7c0   ; 0xEC1A la columna
	ret			;b7c3
lista_cuantas:		; Cuantas, si se pide
	pop bc			;b7c4
	ld c,b			;b7c5
	inc c			;b7c6   ; es cero?
	dec c			;b7c7
	jp nz,lista_cifra		;b7c8   ; lista_cifra: Dos cifras
	ld hl,00016h		;b7cb   ; un sitio de la pila
	add hl,sp			;b7ce
	ld a,(hl)			;b7cf   ; lo que hay guardado ahi
	cp 002h		;b7d0
	jp nz,lista_sigue		;b7d2   ; lista_sigue: La siguiente
lista_cifra:		; Dos cifras
	ld c,0f1h		;b7d5
	push bc			;b7d7
	ld a,(0ec1bh)		;b7d8   ; 0xEC1B la fila
	ld c,a			;b7db
	push bc			;b7dc
	ld a,(0ec1ah)		;b7dd   ; 0xEC1A la columna
	add a,009h		;b7e0
	ld c,a			;b7e2
	ld hl,(0ec1ch)		;b7e3   ; 0xEC1C cuantas hay
	ld h,000h		;b7e6
	ld e,002h		;b7e8
	call 05d6bh		;b7ea   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b7ed
	pop bc			;b7ee
lista_sigue:		; La siguiente
	pop af			;b7ef
	inc a			;b7f0
	ld (0ec19h),a		;b7f1   ; 0xEC19 la cosa
	jp lista_otra		;b7f4   ; lista_otra: Una
lista_menu:		; Elige
	ld a,(0ec1eh)		;b7f7   ; 0xEC1E la linea de la que lleva puesta
	ld c,a			;b7fa
	ld a,(0ec1dh)		;b7fb   ; 0xEC1D cuantas lineas van
	ld e,a			;b7fe
	pop hl			;b7ff
	inc h			;b800
	inc hl			;b801
	inc hl			;b802
	call 0824ch		;b803   ; b02 elige_desde: Menu de E lineas en HL, con el cursor en la C
	cp 0ffh		;b806   ; compara con 255
	jp nz,lista_cual		;b808   ; lista_cual: Que cosa es esa linea
	ld a,0ffh		;b80b
	jp lista_fin		;b80d   ; lista_fin: Suelta la pila
lista_cual:		; Que cosa es esa linea
	ld c,a			;b810
	ld b,000h		;b811   ; en 16 bits
	ld hl,00000h		;b813   ; un sitio de la pila
	add hl,sp			;b816
	add hl,bc			;b817
	ld a,(hl)			;b818
lista_fin:		; Suelta la pila
	pop bc			;b819   ; suelta lo que se le ha pasado por la pila
	pop bc			;b81a
	pop bc			;b81b
	pop bc			;b81c
	pop bc			;b81d
	ret			;b81e
orden_abrir:		; Abrir un cofre, o coger una flor
	call 077b0h		;b81f   ; b01 hay_cofre: Si hay un cofre
	or a			;b822   ; que ha dicho?
	jp z,abrir_flor		;b823   ; abrir_flor: En Ambrosia, la casilla 1Bh es una flor
	ld a,001h		;b826
	call 08238h		;b828   ; b02 quien: Quien lo hace? A = 1, que este vivo
	cp 0ffh		;b82b   ; compara con 255
	jp nz,abrir_quien		;b82d   ; abrir_quien: Quien lo abre
	xor a			;b830   ; devuelve 0
	ret			;b831
abrir_quien:		; Quien lo abre: 50 contra la trampa
	ld l,a			;b832
	ld h,000h		;b833   ; el indice, en 16 bits
	ld c,l			;b835
	ld b,h			;b836
	add hl,hl			;b837   ; x2
	add hl,hl			;b838   ; x4
	add hl,hl			;b839   ; x8
	add hl,hl			;b83a   ; x16
	add hl,hl			;b83b   ; x32
	add hl,hl			;b83c   ; x64
	add hl,bc			;b83d   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b83e   ; 0xE12A personaje 1
	add hl,bc			;b841   ; el que toca
	ld e,032h		;b842
	call 0789ah		;b844   ; b01 abre_cofre: Abre un cofre
	xor a			;b847   ; devuelve 0
	ret			;b848
abrir_flor:		; En Ambrosia, la casilla 1Bh es una flor
	ld a,(0e114h)		;b849   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	dec a			;b84c   ; era 1?
	jp nz,abrir_nada		;b84d   ; abrir_nada: 0Fh
	call 07750h		;b850   ; b01 casilla_grupo: La casilla en que se esta
	cp 01bh		;b853   ; compara con 27
	jp nz,abrir_nada		;b855   ; abrir_nada: 0Fh
	ld a,001h		;b858
	call 08238h		;b85a   ; b02 quien: Quien lo hace? A = 1, que este vivo
	cp 0ffh		;b85d   ; compara con 255
	jp nz,abrir_flor_quien		;b85f   ; abrir_flor_quien: Quien la coge
	xor a			;b862   ; devuelve 0
	ret			;b863
abrir_flor_quien:		; Quien la coge
	ld l,a			;b864
	ld h,000h		;b865   ; el indice, en 16 bits
	ld c,l			;b867
	ld b,h			;b868
	add hl,hl			;b869   ; x2
	add hl,hl			;b86a   ; x4
	add hl,hl			;b86b   ; x8
	add hl,hl			;b86c   ; x16
	add hl,hl			;b86d   ; x32
	add hl,hl			;b86e   ; x64
	add hl,bc			;b86f   ; x65: la ficha de un personaje
	ld bc,0e16ah		;b870   ; 0xE16A lleva la flor
	add hl,bc			;b873   ; el que toca
	push af			;b874
	ld a,(hl)			;b875
	or a			;b876   ; es cero?
	jp z,abrir_flor_primera		;b877   ; abrir_flor_primera: Aun no llevaba
	ld hl,0006dh		;b87a
	jp abrir_flor_ya		;b87d   ; abrir_flor_ya: Solo una por persona
abrir_flor_primera:		; Aun no llevaba
	ld hl,00063h		;b880
abrir_flor_ya:		; Solo una por persona
	ld e,l			;b883
	xor a			;b884
	call 08231h		;b885   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	pop hl			;b888
	ld l,h			;b889
	ld h,000h		;b88a   ; el indice, en 16 bits
	ld c,l			;b88c
	ld b,h			;b88d
	add hl,hl			;b88e   ; x2
	add hl,hl			;b88f   ; x4
	add hl,hl			;b890   ; x8
	add hl,hl			;b891   ; x16
	add hl,hl			;b892   ; x32
	add hl,hl			;b893   ; x64
	add hl,bc			;b894   ; x65: la ficha de un personaje
	ld bc,0e16ah		;b895   ; 0xE16A lleva la flor
	add hl,bc			;b898   ; el que toca
	ld (hl),001h		;b899
	xor a			;b89b   ; devuelve 0
	ret			;b89c
abrir_nada:		; 0Fh: no hay nada
	ld e,00fh		;b89d   ; mensaje 0F: No hay nada.
	xor a			;b89f
	call 08231h		;b8a0   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b8a3   ; devuelve 0
	ret			;b8a4
orden_comida:		; Reparte la comida a partes iguales
	ld hl,(0e199h)		;b8a5   ; 0xE199 comida del 2
	ex de,hl			;b8a8
	ld hl,(0e158h)		;b8a9   ; 0xE158 comida
	add hl,de			;b8ac
	ex de,hl			;b8ad
	ld hl,(0e1dah)		;b8ae   ; 0xE1DA comida del 3
	add hl,de			;b8b1
	ex de,hl			;b8b2
	ld hl,(0e21bh)		;b8b3   ; 0xE21B comida del 4
	add hl,de			;b8b6
	ld b,002h		;b8b7   ; entre cuatro
	call 065e8h		;b8b9   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld (0e21bh),hl		;b8bc   ; 0xE21B comida del 4
	ld (0e1dah),hl		;b8bf   ; 0xE1DA comida del 3
	ld (0e199h),hl		;b8c2   ; 0xE199 comida del 2
	ld (0e158h),hl		;b8c5   ; 0xE158 comida
	ld e,012h		;b8c8   ; mensaje 12: Habéis repartido la comida entre todos.
	xor a			;b8ca
	call 08231h		;b8cb   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b8ce   ; devuelve 0
	ret			;b8cf

; ----------------------------------------------------------------------
; DATOS t_pasar_dinero: 10, 100 y 1.000
;   0xb8d0..0xb8d6  (6 bytes)
DATA_t_pasar_dinero:
	defb 00ah,000h	; b8d0
	defb 064h,000h	; b8d2
	defb 0e8h,003h	; b8d4

; ======================================================================
; CODIGO 0xb8d6..0xb980  (170 bytes)
; ======================================================================


orden_dinero:		; Pasa dinero de uno a otro
	push bc			;b8d6
	push bc			;b8d7
	push bc			;b8d8
	xor a			;b8d9
	call paga_quien		;b8da   ; paga_quien: Quien paga, y su dinero
	ld (0ec1fh),a		;b8dd   ; 0xEC1F quien da
	inc a			;b8e0   ; era FFh?
	jp nz,dinero_cuanto		;b8e1   ; dinero_cuanto: Cuanto
	xor a			;b8e4
	jp dinero_fin		;b8e5   ; dinero_fin: Suelta la pila
dinero_cuanto:		; Cuanto
	ld c,0ddh		;b8e8
	ld de,00a0ah		;b8ea
	ld hl,00a02h		;b8ed
	call 057fch		;b8f0   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,003h		;b8f3
	ld hl,00b06h		;b8f5
	call 08263h		;b8f8   ; b02 elige: Menu de E lineas en HL
	cp 0ffh		;b8fb   ; compara con 255
	jp nz,dinero_a_quien		;b8fd   ; dinero_a_quien: A quien
	xor a			;b900
	jp dinero_fin		;b901   ; dinero_fin: Suelta la pila
dinero_a_quien:		; A quien
	push af			;b904
	xor a			;b905
	call 08242h		;b906   ; b02 a_quien: A quien? A = 1, que este vivo
	pop hl			;b909
	ld l,h			;b90a
	cp 0ffh		;b90b   ; FFh: no hay, o se acaba
	jp nz,dinero_pasa		;b90d   ; dinero_pasa: Lo que tenga, si no le llega
	xor a			;b910
	jp dinero_fin		;b911   ; dinero_fin: Suelta la pila
dinero_pasa:		; Lo que tenga, si no le llega
	ld h,000h		;b914
	add hl,hl			;b916   ; x2: dos bytes por entrada
	ld bc,0b8d0h		;b917
	add hl,bc			;b91a
	ld e,(hl)			;b91b   ; la palabra, en DE
	inc hl			;b91c
	ld d,(hl)			;b91d
	ld hl,(0ec1fh)		;b91e   ; 0xEC1F quien da
	ld h,000h		;b921
	push af			;b923
	ld a,l			;b924
	ld (0ec1fh),a		;b925   ; 0xEC1F quien da
	pop af			;b928
	ld c,l			;b929
	ld b,h			;b92a
	add hl,hl			;b92b   ; x2
	add hl,hl			;b92c   ; x4
	add hl,hl			;b92d   ; x8
	add hl,hl			;b92e   ; x16
	add hl,hl			;b92f   ; x32
	add hl,hl			;b930   ; x64
	add hl,bc			;b931   ; x65: la ficha de un personaje
	ld bc,0e15dh		;b932   ; 0xE15D dinero
	add hl,bc			;b935   ; el que toca
	push af			;b936
	ld a,(hl)			;b937   ; la palabra a la que apunta
	inc hl			;b938
	ld h,(hl)			;b939
	ld l,a			;b93a   ; en HL
	ld a,l			;b93b   ; compara dos parejas
	sub e			;b93c
	ld a,h			;b93d
	sbc a,d			;b93e   ; acarreo: la primera es menor
	jp nc,dinero_pasa_ya		;b93f   ; dinero_pasa_ya: Resta y suma
	ex de,hl			;b942
dinero_pasa_ya:		; Resta y suma
	push de			;b943
	ld a,e			;b944
	cpl			;b945
	ld e,a			;b946
	ld a,d			;b947
	cpl			;b948
	ld d,a			;b949
	inc de			;b94a
	ld hl,(0ec1fh)		;b94b   ; 0xEC1F quien da
	ld h,000h		;b94e
	ld c,l			;b950
	ld b,h			;b951
	add hl,hl			;b952   ; x2
	add hl,hl			;b953   ; x4
	add hl,hl			;b954   ; x8
	add hl,hl			;b955   ; x16
	add hl,hl			;b956   ; x32
	add hl,hl			;b957   ; x64
	add hl,bc			;b958   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b959   ; 0xE12A personaje 1
	add hl,bc			;b95c   ; el que toca
	call 08294h		;b95d   ; b02 suma_dinero: Lo mismo con el dinero
	pop de			;b960
	pop af			;b961
	ld l,a			;b962
	ld h,000h		;b963   ; el indice, en 16 bits
	ld c,l			;b965
	ld b,h			;b966
	add hl,hl			;b967   ; x2
	add hl,hl			;b968   ; x4
	add hl,hl			;b969   ; x8
	add hl,hl			;b96a   ; x16
	add hl,hl			;b96b   ; x32
	add hl,hl			;b96c   ; x64
	add hl,bc			;b96d   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b96e   ; 0xE12A personaje 1
	add hl,bc			;b971   ; el que toca
	call 08294h		;b972   ; b02 suma_dinero: Lo mismo con el dinero
	ld e,0deh		;b975   ; mensaje DE: Le ha dado {cosa} GP.
	xor a			;b977
	call 08231h		;b978   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b97b
dinero_fin:		; Suelta la pila
	pop bc			;b97c
	pop bc			;b97d
	pop bc			;b97e
	ret			;b97f

; ----------------------------------------------------------------------
; DATOS t_gp: La cifra y "GP"
;   0xb980..0xb984  (4 bytes)
DATA_t_gp:
	defb 0f4h,090h,099h,0ffh	; b980

; ======================================================================
; CODIGO 0xb984..0xb9e8  (100 bytes)
; ======================================================================


ventana_dinero:		; Una ventana con lo que tiene
	ld l,a			;b984
	ld h,000h		;b985   ; el indice, en 16 bits
	ld c,l			;b987
	ld b,h			;b988
	add hl,hl			;b989   ; x2
	add hl,hl			;b98a   ; x4
	add hl,hl			;b98b   ; x8
	add hl,hl			;b98c   ; x16
	add hl,hl			;b98d   ; x32
	add hl,hl			;b98e   ; x64
	add hl,bc			;b98f   ; x65: la ficha de un personaje
	ld bc,0e15dh		;b990   ; 0xE15D dinero
	add hl,bc			;b993   ; el que toca
	ld a,(hl)			;b994   ; la palabra a la que apunta
	inc hl			;b995
	ld h,(hl)			;b996
	ld l,a			;b997   ; en HL
	ld e,001h		;b998
	call 072deh		;b99a   ; b01 cifra_mensaje: Deja el numero HL como texto E de los mensajes
	ld de,00804h		;b99d
	ld hl,00200h		;b9a0
	call 054b5h		;b9a3   ; ventana: Dibuja una ventana
	ld c,0f1h		;b9a6
	push bc			;b9a8
	ld c,002h		;b9a9
	ld e,003h		;b9ab
	ld hl,0b980h		;b9ad
	call 05b2ah		;b9b0   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b9b3
	ret			;b9b4
paga:		; Suma DE al dinero de A, y la ventana
	ld l,a			;b9b5
	ld h,000h		;b9b6   ; el indice, en 16 bits
	ld c,l			;b9b8
	ld b,h			;b9b9
	add hl,hl			;b9ba   ; x2
	add hl,hl			;b9bb   ; x4
	add hl,hl			;b9bc   ; x8
	add hl,hl			;b9bd   ; x16
	add hl,hl			;b9be   ; x32
	add hl,hl			;b9bf   ; x64
	add hl,bc			;b9c0   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b9c1   ; 0xE12A personaje 1
	add hl,bc			;b9c4   ; el que toca
	push af			;b9c5
	call 08294h		;b9c6   ; b02 suma_dinero: Lo mismo con el dinero
	pop af			;b9c9
	call ventana_dinero		;b9ca   ; ventana_dinero: Una ventana con lo que tiene
	ret			;b9cd
paga_quien_2:		; F9h: quien paga
	ld e,0f9h		;b9ce   ; mensaje F9: ¿Quién paga?
	push af			;b9d0
	xor a			;b9d1
	call 057beh		;b9d2   ; dice: El mensaje E de la tabla A en la ventana de abajo
	pop af			;b9d5
	call paga_quien		;b9d6   ; paga_quien: Quien paga, y su dinero
	ret			;b9d9
paga_quien:		; Quien paga, y su dinero
	call 08238h		;b9da   ; b02 quien: Quien lo hace? A = 1, que este vivo
	push af			;b9dd
	cp 0ffh		;b9de   ; FFh: no hay, o se acaba
	jp z,paga_quien_fin		;b9e0   ; paga_quien_fin: Ese
	call ventana_dinero		;b9e3   ; ventana_dinero: Una ventana con lo que tiene
paga_quien_fin:		; Ese
	pop af			;b9e6
	ret			;b9e7

; ----------------------------------------------------------------------
; DATOS t_da_tablilla: El mensaje de cada tablilla: amor, luna, sol y muerte
;   0xb9e8..0xb9ec  (4 bytes)
DATA_t_da_tablilla:
	defb 0a5h,0a3h,0a2h,0a4h	; b9e8

; ======================================================================
; CODIGO 0xb9ec..0xbae7  (251 bytes)
; ======================================================================


orden_rezar:		; Rezar
	ld a,001h		;b9ec
	call 08238h		;b9ee   ; b02 quien: Quien lo hace? A = 1, que este vivo
	cp 0ffh		;b9f1   ; compara con 255
	jp nz,rezar_quien		;b9f3   ; rezar_quien: Quien reza
	xor a			;b9f6   ; devuelve 0
	ret			;b9f7
rezar_quien:		; Quien reza
	push af			;b9f8
	ld a,00fh		;b9f9   ; sonido 15: reza
	ld (0c001h),a		;b9fb   ; 0xC001 sonido que se pide
	ld a,002h		;b9fe
	call 087dah		;ba00   ; b02 destello: La pantalla se pone blanca A veces
	ld a,(0e113h)		;ba03   ; 0xE113 lugar
	pop hl			;ba06
	ld l,h			;ba07
	cp 007h		;ba08
	jp nz,rezar_templo		;ba0a   ; en el lugar 7, X = 48, Y = 48: el cuerno de plata
	ld a,(0e10dh)		;ba0d   ; 0xE10D X
	cp 030h		;ba10   ; compara con 48
	jp nz,rezar_nada		;ba12   ; rezar_nada: 57h
	ld a,(0e10eh)		;ba15   ; 0xE10E Y
	cp 030h		;ba18   ; compara con 48
	jp nz,rezar_nada		;ba1a   ; rezar_nada: 57h
	ld h,000h		;ba1d
	ld c,l			;ba1f
	ld b,h			;ba20
	add hl,hl			;ba21   ; x2
	add hl,hl			;ba22   ; x4
	add hl,hl			;ba23   ; x8
	add hl,hl			;ba24   ; x16
	add hl,hl			;ba25   ; x32
	add hl,hl			;ba26   ; x64
	add hl,bc			;ba27   ; x65: la ficha de un personaje
	ld bc,0e156h		;ba28   ; 0xE156 cuerno de plata
	add hl,bc			;ba2b   ; el que toca
	ld (hl),001h		;ba2c
	ld e,056h		;ba2e   ; mensaje 56: Una voz ha sonado de no se sabe dónde: «{nombre}, bienvenido. En respuesta a tu oración, te concedo
	xor a			;ba30
	call 08231h		;ba31   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;ba34   ; devuelve 0
	ret			;ba35
rezar_templo:		; En un templo de Ambrosia, la tablilla
	ld a,(0e114h)		;ba36   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 005h		;ba39   ; compara con 5
	jp nz,rezar_exodus		;ba3b   ; rezar_exodus: Delante de los altares de Exodus, con las cuatro tablillas
	push hl			;ba3e
	call figura_delante		;ba3f   ; figura_delante: Que figura es, o FFh
	pop hl			;ba42
	dec a			;ba43   ; era 1?
	jp nz,rezar_exodus		;ba44   ; rezar_exodus: Delante de los altares de Exodus, con las cuatro tablillas
	ld a,l			;ba47
	ld (0ec20h),a		;ba48   ; 0xEC20 quien reza
	ld a,(0e113h)		;ba4b   ; con el sacerdote delante
	sub 010h		;ba4e
	ld l,a			;ba50
	ld b,l			;ba51
	push hl			;ba52
	ld hl,00001h		;ba53
	call 065f7h		;ba56   ; b01 por_2n_16: HL por 2 elevado a B
	ld e,l			;ba59
	ld hl,(0ec20h)		;ba5a   ; un bit por templo
	ld h,000h		;ba5d
	ld c,l			;ba5f
	ld b,h			;ba60
	add hl,hl			;ba61   ; x2
	add hl,hl			;ba62   ; x4
	add hl,hl			;ba63   ; x8
	add hl,hl			;ba64   ; x16
	add hl,hl			;ba65   ; x32
	add hl,hl			;ba66   ; x64
	add hl,bc			;ba67   ; x65: la ficha de un personaje
	ld bc,0e169h		;ba68   ; 0xE169 tablillas del 1
	add hl,bc			;ba6b   ; el que toca
	ld a,(hl)			;ba6c
	and e			;ba6d   ; ya la tiene
	pop hl			;ba6e
	or a			;ba6f
	jp nz,rezar_exodus		;ba70   ; rezar_exodus: Delante de los altares de Exodus, con las cuatro tablillas
	push hl			;ba73
	ld hl,(0ec20h)		;ba74   ; 0xEC20 quien reza
	ld h,000h		;ba77
	ld c,l			;ba79
	ld b,h			;ba7a
	add hl,hl			;ba7b   ; x2
	add hl,hl			;ba7c   ; x4
	add hl,hl			;ba7d   ; x8
	add hl,hl			;ba7e   ; x16
	add hl,hl			;ba7f   ; x32
	add hl,hl			;ba80   ; x64
	add hl,bc			;ba81   ; x65: la ficha de un personaje
	ld bc,0e169h		;ba82   ; 0xE169 tablillas del 1
	add hl,bc			;ba85   ; el que toca
	ld a,(hl)			;ba86
	or e			;ba87
	ld (hl),a			;ba88
	pop hl			;ba89
	ld h,000h		;ba8a
	ld bc,0b9e8h		;ba8c
	add hl,bc			;ba8f   ; lo que oye
	ld e,(hl)			;ba90
	xor a			;ba91
	push de			;ba92
	call 08231h		;ba93   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	dec sp			;ba96
	pop af			;ba97   ; recupera un solo byte
	inc sp			;ba98
	add a,004h		;ba99
	ld e,a			;ba9b
	xor a			;ba9c
	call 08231h		;ba9d   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;baa0   ; devuelve 0
	ret			;baa1
rezar_exodus:		; Delante de los altares de Exodus, con las cuatro tablillas
	ld a,(0e113h)		;baa2   ; 0xE113 lugar
	or a			;baa5   ; es cero?
	jp nz,rezar_nada		;baa6   ; rezar_nada: 57h
	call tienen_cuatro		;baa9   ; tienen_cuatro: Si entre todos tienen las cuatro tablillas
	or a			;baac   ; que ha dicho?
	jp z,rezar_nada		;baad   ; rezar_nada: 57h
	ld a,(0e10eh)		;bab0   ; la fila 11
	cp 00bh		;bab3
	jp nz,rezar_nada		;bab5   ; rezar_nada: 57h
	ld a,(0e10dh)		;bab8   ; 0xE10D X
	sub 01eh		;babb   ; y las cuatro columnas del centro
	cp 004h		;babd
	jp nc,rezar_nada		;babf   ; rezar_nada: 57h
	call altares		;bac2   ; altares: Poner las cuatro tablillas
	ret			;bac5
rezar_nada:		; 57h: nada
	ld e,057h		;bac6   ; mensaje 57: Eres una persona de mucha fe.
	xor a			;bac8
	call 08231h		;bac9   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;bacc   ; devuelve 0
	ret			;bacd
tienen_cuatro:		; Si entre todos tienen las cuatro tablillas
	ld hl,0e1aah		;bace   ; 0xE1AA tablillas del 2
	ld a,(0e169h)		;bad1   ; 0xE169 tablillas del 1
	or (hl)			;bad4
	ld hl,0e1ebh		;bad5   ; 0xE1EB tablillas del 3
	or (hl)			;bad8
	ld hl,0e22ch		;bad9   ; 0xE22C tablillas del 4
	or (hl)			;badc
	cp 00fh		;badd
	jp nz,tienen_cuatro_no		;badf   ; tienen_cuatro_no: No
	ld a,001h		;bae2   ; devuelve 1
	ret			;bae4
tienen_cuatro_no:		; No
	xor a			;bae5   ; devuelve 0
	ret			;bae6

; ----------------------------------------------------------------------
; DATOS t_orden_altares: El orden: amor, sol, luna y muerte
;   0xbae7..0xbaeb  (4 bytes)
DATA_t_orden_altares:
	defb 002h,001h,003h,000h	; bae7

; ======================================================================
; CODIGO 0xbaeb..0xbd1b  (560 bytes)
; ======================================================================


altares:		; Poner las cuatro tablillas
	call vacia_gente		;baeb   ; vacia_gente: Ya no hay nadie en el castillo
	ld a,028h		;baee   ; a oscuras
	call 07bbdh		;baf0   ; b01 espera_cuadros: Espera A cuadros
	call 0501ah		;baf3   ; pagina_0: La de jugar
	ld a,00dh		;baf6   ; musica 13: silencio
	ld (0c000h),a		;baf8   ; 0xC000 musica que se pide
	call paleta_exodus		;bafb   ; paleta_exodus: La pone
	ld a,001h		;bafe
	call 07ba8h		;bb00   ; b01 pon_colores: De golpe
	ld a,03ch		;bb03
	call 07bbdh		;bb05   ; b01 espera_cuadros: Espera A cuadros
	ld a,00ch		;bb08   ; musica 12: los altares de Exodus
	ld (0c000h),a		;bb0a   ; 0xC000 musica que se pide
	call altares_vista		;bb0d   ; la musica 12
	ld a,03ch		;bb10
	call 07bbdh		;bb12   ; b01 espera_cuadros: Espera A cuadros
	ld c,0dch		;bb15
	ld e,048h		;bb17   ; 48h: se oye una voz
	xor a			;bb19
	call 057b1h		;bb1a   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	ld c,04dh		;bb1d
	ld de,00a0ch		;bb1f
	ld hl,0160ch		;bb22
	call 057fch		;bb25   ; 4Dh: las cuatro
	call 06deah		;bb28   ; b01 cursor_nuevo: El cursor aun no esta puesto
	xor a			;bb2b
	ld (0ec21h),a		;bb2c   ; 0xEC21 alguna mal
altares_otro:		; Uno
	cp 004h		;bb2f   ; compara con 4
	jp nc,altares_mira		;bb31   ; altares_mira: Alguna mal
	push af			;bb34
	add a,049h		;bb35
	ld e,a			;bb37
	xor a			;bb38
	call 057beh		;bb39   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld a,014h		;bb3c
	call 07bbdh		;bb3e   ; b01 espera_cuadros: Espera A cuadros
	ld bc,00000h		;bb41
	push bc			;bb44
	ld bc,00001h		;bb45
	push bc			;bb48
	ld bc,00000h		;bb49
	push bc			;bb4c
	ld c,000h		;bb4d
	push bc			;bb4f
	ld c,004h		;bb50
	ld e,004h		;bb52
	ld hl,01710h		;bb54
	call 074a0h		;bb57   ; b01 menu: Un menu con cursor
	pop bc			;bb5a   ; suelta lo que se le ha pasado por la pila
	pop bc			;bb5b
	pop bc			;bb5c
	pop bc			;bb5d
	ld (0ec22h),a		;bb5e   ; 0xEC22 la tablilla
	ld a,011h		;bb61   ; sonido 17: pone una tablilla
	ld (0c001h),a		;bb63   ; 0xC001 sonido que se pide
	ld a,028h		;bb66
	call 07bbdh		;bb68   ; b01 espera_cuadros: Espera A cuadros
	pop af			;bb6b
	ld l,a			;bb6c
	ld h,000h		;bb6d   ; el indice, en 16 bits
	ld bc,0bae7h		;bb6f
	add hl,bc			;bb72
	push af			;bb73
	ld a,(0ec22h)		;bb74   ; si no es la suya, se apunta y sigue
	cp (hl)			;bb77
	jp z,altares_sigue		;bb78   ; altares_sigue: El siguiente
	ld a,001h		;bb7b
	ld (0ec21h),a		;bb7d   ; 0xEC21 alguna mal
altares_sigue:		; El siguiente
	pop af			;bb80
	inc a			;bb81
	jp altares_otro		;bb82   ; altares_otro: Uno
altares_mira:		; Alguna mal: 7, mueren los cuatro
	ld a,032h		;bb85
	call 07bbdh		;bb87   ; b01 espera_cuadros: Espera A cuadros
	ld a,(0ec21h)		;bb8a   ; 0xEC21 alguna mal
	or a			;bb8d   ; es cero?
	jp z,altares_bien		;bb8e   ; altares_bien: Todas bien
	ld a,007h		;bb91
	ret			;bb93
altares_bien:		; Todas bien
	call 0501ah		;bb94   ; pagina_0: La de jugar
	ld a,00dh		;bb97   ; musica 13: silencio
	ld (0c000h),a		;bb99   ; 0xC000 musica que se pide
	ld a,012h		;bb9c   ; sonido 18: se hunde el castillo
	ld (0c001h),a		;bb9e   ; 0xC001 sonido que se pide
	ld a,006h		;bba1
	call 087dah		;bba3   ; seis destellos
	ld a,032h		;bba6
	call 07bbdh		;bba8   ; b01 espera_cuadros: Espera A cuadros
	call exodus_cae		;bbab   ; exodus_cae: Todos los altares cerrados
	call ankh		;bbae   ; ankh: El castillo a la luz, y el Ankh
	call prepara_huida		;bbb1   ; prepara_huida: Marca esas casillas en la copia del mapa
	call 0501ah		;bbb4   ; pagina_0: La de jugar
	ld a,0ffh		;bbb7   ; FFh: el final
	ret			;bbb9
vacia_gente:		; Ya no hay nadie en el castillo
	ld hl,0e872h		;bbba   ; 0xE872 los que hay a la vista: doce fichas de doce bytes
vacia_gente_otro:		; Otro
	ld bc,0000ch		;bbbd
	add hl,bc			;bbc0
	ld a,(hl)			;bbc1   ; es FFh, el final?
	inc a			;bbc2   ; era FFh?
	jp z,vacia_gente_fin		;bbc3   ; vacia_gente_fin: Ni por salir
	ld a,(hl)			;bbc6
	or a			;bbc7   ; es cero?
	jp z,vacia_gente_otro		;bbc8   ; vacia_gente_otro: Otro
	xor a			;bbcb
	ld (hl),a			;bbcc
	jp vacia_gente_otro		;bbcd   ; vacia_gente_otro: Otro
vacia_gente_fin:		; Ni por salir
	ld a,0ffh		;bbd0
	ld (0e7eeh),a		;bbd2   ; 0xE7EE la gente del lugar: 34 fichas de cuatro bytes
	ret			;bbd5
ankh:		; El castillo a la luz, y el Ankh
	call 0501ah		;bbd6   ; pagina_0: La de jugar
	call 07d3fh		;bbd9   ; b01 pinta_grupo: Los cuatro en la pantalla
	ld hl,(0e25eh)		;bbdc   ; los altares, apagados: la casilla 0Ah
	ld bc,00090h		;bbdf
	ld a,c			;bbe2   ; resta de dos parejas
	sub l			;bbe3
	ld c,a			;bbe4   ; la parte baja
	ld a,b			;bbe5
	sbc a,h			;bbe6   ; la alta, con lo que se lleve
	ld b,a			;bbe7
	ld hl,(0e25ch)		;bbe8   ; 0xE25C X de lo que se ve, en puntos
	ld de,001f8h		;bbeb
	ld a,e			;bbee   ; resta de dos parejas
	sub l			;bbef
	ld e,a			;bbf0   ; la parte baja
	ld a,d			;bbf1
	sbc a,h			;bbf2   ; la alta, con lo que se lleve
	ld d,a			;bbf3
	ld a,004h		;bbf4
	call 04d70h		;bbf6   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	ld c,00ah		;bbf9
	ld de,00090h		;bbfb
	ld hl,001e0h		;bbfe
	call pon_casilla_punto		;bc01   ; pon_casilla_punto: La casilla C en el punto X = HL, Y = DE del mapa
	ld c,00ah		;bc04
	ld de,00090h		;bc06
	ld hl,001f0h		;bc09
	call pon_casilla_punto		;bc0c   ; pon_casilla_punto: La casilla C en el punto X = HL, Y = DE del mapa
	ld c,00ah		;bc0f
	ld de,00090h		;bc11
	ld hl,00200h		;bc14
	call pon_casilla_punto		;bc17   ; pon_casilla_punto: La casilla C en el punto X = HL, Y = DE del mapa
	ld c,00ah		;bc1a
	ld de,00090h		;bc1c
	ld hl,00210h		;bc1f
	call pon_casilla_punto		;bc22   ; pon_casilla_punto: La casilla C en el punto X = HL, Y = DE del mapa
	call 05025h		;bc25   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld a,001h		;bc28
	call 07af7h		;bc2a   ; b01 enciende: Los colores, poco a poco
	ld a,078h		;bc2d
	call 07bbdh		;bc2f   ; b01 espera_cuadros: Espera A cuadros
	ld c,0d4h		;bc32
	ld e,000h		;bc34   ; FAh: el Ankh
	ld a,004h		;bc36
	call 04d70h		;bc38   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	ld c,096h		;bc3b
	ld e,0fah		;bc3d   ; mensaje FA: De pronto, {nombre} tenía un ankh en la mano.
	xor a			;bc3f
	call 057b1h		;bc40   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	ld c,096h		;bc43   ; E3h: el castillo se hunde
	ld e,0e3h		;bc45   ; mensaje E3: De repente, el castillo de Exodus ha empezado a derrumbarse.
	xor a			;bc47
	call 057b1h		;bc48   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	ld c,096h		;bc4b
	ld e,0e4h		;bc4d   ; mensaje E4: Ha sonado una voz: «Salid del castillo con el ankh».
	xor a			;bc4f   ; E4h: hay que salir
	call 057b1h		;bc50   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	ret			;bc53
exodus_cae:		; Todos los altares cerrados
	xor a			;bc54
	call 07ba8h		;bc55   ; b01 pon_colores: De golpe
	call 053c7h		;bc58   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	call 0501fh		;bc5b   ; pagina_2: La de los mensajes
	ld c,011h		;bc5e
	ld de,01800h		;bc60
	ld hl,02000h		;bc63
	call 040d4h		;bc66   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld c,000h		;bc69
	ld de,0001eh		;bc6b
	ld hl,0e276h		;bc6e   ; 0xE276 la paleta del sitio
	call 044c8h		;bc71   ; borra_ram: DE bytes desde HL con C
	ld a,001h		;bc74
	call 07af7h		;bc76   ; b01 enciende: Los colores, poco a poco
	ld c,096h		;bc79   ; 53h
	ld e,053h		;bc7b   ; mensaje 53: Todos los altares han quedado sellados, y se ha hecho el silencio.
	xor a			;bc7d
	call 057b1h		;bc7e   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	ld c,096h		;bc81
	ld e,054h		;bc83   ; 54h
	xor a			;bc85
	call 057b1h		;bc86   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	ld c,096h		;bc89
	ld e,0e2h		;bc8b   ; mensaje E2: Ha quedado encerrado en lo más hondo de la tierra.
	xor a			;bc8d
	call 057b1h		;bc8e   ; E2h
	xor a			;bc91
	call 07af7h		;bc92   ; b01 enciende: Los colores, poco a poco
	call paleta_exodus		;bc95   ; paleta_exodus: La pone
	ret			;bc98
altares_vista:		; Los cuatro altares, con sus dibujos
	call 053c7h		;bc99   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	call 07d3fh		;bc9c   ; b01 pinta_grupo: Los cuatro en la pantalla
	call 04a20h		;bc9f   ; carga_exodus: Los dibujos de los cuatro altares de Exodus, y el del ankh
	ld hl,(0e25ch)		;bca2   ; 0xE25C X de lo que se ve, en puntos
	ld bc,001e0h		;bca5
	ld a,c			;bca8   ; resta de dos parejas
	sub l			;bca9
	ld c,a			;bcaa   ; la parte baja
	ld a,b			;bcab
	sbc a,h			;bcac   ; la alta, con lo que se lleve
	ld b,a			;bcad
	ld e,c			;bcae
	ld hl,(0e25eh)		;bcaf   ; 0xE25E Y de lo que se ve, en puntos
	ld bc,00090h		;bcb2
	ld a,c			;bcb5   ; resta de dos parejas
	sub l			;bcb6
	ld c,a			;bcb7   ; la parte baja
	ld a,b			;bcb8
	sbc a,h			;bcb9   ; la alta, con lo que se lleve
	ld b,a			;bcba
	xor a			;bcbb
	push bc			;bcbc
	ld hl,0ec23h		;bcbd   ; 0xEC23 la X
	ld (hl),e			;bcc0
	call 04d70h		;bcc1   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	pop bc			;bcc4
	ld a,(0ec23h)		;bcc5   ; 0xEC23 la X
	push af			;bcc8
	add a,010h		;bcc9
	ld e,a			;bccb
	ld a,001h		;bccc
	push bc			;bcce
	call 04d70h		;bccf   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	pop bc			;bcd2
	pop af			;bcd3
	push af			;bcd4
	add a,020h		;bcd5
	ld e,a			;bcd7
	ld a,002h		;bcd8
	push bc			;bcda
	call 04d70h		;bcdb   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	pop bc			;bcde
	pop af			;bcdf
	add a,030h		;bce0
	ld e,a			;bce2
	ld a,003h		;bce3
	call 04d70h		;bce5   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	ld c,022h		;bce8   ; y sus casillas: la 22h
	ld de,00090h		;bcea
	ld hl,001e0h		;bced
	call pon_casilla_punto		;bcf0   ; pon_casilla_punto: La casilla C en el punto X = HL, Y = DE del mapa
	ld c,022h		;bcf3
	ld de,00090h		;bcf5
	ld hl,001f0h		;bcf8
	call pon_casilla_punto		;bcfb   ; pon_casilla_punto: La casilla C en el punto X = HL, Y = DE del mapa
	ld c,022h		;bcfe
	ld de,00090h		;bd00
	ld hl,00200h		;bd03
	call pon_casilla_punto		;bd06   ; pon_casilla_punto: La casilla C en el punto X = HL, Y = DE del mapa
	ld c,022h		;bd09
	ld de,00090h		;bd0b
	ld hl,00210h		;bd0e
	call pon_casilla_punto		;bd11   ; pon_casilla_punto: La casilla C en el punto X = HL, Y = DE del mapa
	call 05025h		;bd14   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ret			;bd17
siete:		; Devuelve 7. No la llama nadie
	ld a,007h		;bd18
	ret			;bd1a

; ----------------------------------------------------------------------
; DATOS pal_exodus: La paleta de la escena de los altares
;   0xbd1b..0xbd3b  (32 bytes)
DATA_pal_exodus:
	defb 000h,000h,000h,000h,030h,001h,005h,000h,016h,001h,050h,000h,000h,002h,000h,003h	; bd1b  ....0.....P.....
	defb 022h,002h,040h,001h,064h,004h,052h,003h,040h,001h,031h,003h,051h,002h,077h,007h	; bd2b  ".@.d.R.@.1.Q.w.

; ======================================================================
; CODIGO 0xbd3b..0xbd48  (13 bytes)
; ======================================================================


paleta_exodus:		; La pone
	ld bc,00020h		;bd3b
	ld de,0e276h		;bd3e   ; 0xE276 la paleta del sitio
	ld hl,0bd1bh		;bd41
	call 044aeh		;bd44   ; copia: LDIR
	ret			;bd47

; ----------------------------------------------------------------------
; DATOS t_huida: El camino de la huida: las 116 casillas que quedan firmes
;   0xbd48..0xbe32  (234 bytes)
DATA_t_huida:
	defb 01eh,00ch	; bd48
	defb 01fh,00ch	; bd4a
	defb 020h,00ch	; bd4c
	defb 021h,00ch	; bd4e
	defb 020h,00dh	; bd50
	defb 020h,00eh	; bd52
	defb 020h,00fh	; bd54
	defb 01fh,00fh	; bd56
	defb 01fh,010h	; bd58
	defb 01fh,011h	; bd5a
	defb 01fh,012h	; bd5c
	defb 01fh,013h	; bd5e
	defb 01fh,014h	; bd60
	defb 020h,014h	; bd62
	defb 021h,014h	; bd64
	defb 021h,015h	; bd66
	defb 022h,015h	; bd68
	defb 023h,015h	; bd6a
	defb 024h,015h	; bd6c
	defb 025h,015h	; bd6e
	defb 025h,016h	; bd70
	defb 026h,016h	; bd72
	defb 027h,016h	; bd74
	defb 028h,016h	; bd76
	defb 028h,015h	; bd78
	defb 029h,015h	; bd7a
	defb 029h,014h	; bd7c
	defb 029h,013h	; bd7e
	defb 029h,012h	; bd80
	defb 029h,012h	; bd82
	defb 02ah,012h	; bd84
	defb 02bh,012h	; bd86
	defb 02ch,012h	; bd88
	defb 02ch,013h	; bd8a
	defb 02ch,014h	; bd8c
	defb 02ch,015h	; bd8e
	defb 02ch,016h	; bd90
	defb 02ch,017h	; bd92
	defb 02ch,018h	; bd94
	defb 02ch,019h	; bd96
	defb 02dh,019h	; bd98
	defb 02eh,019h	; bd9a
	defb 02eh,018h	; bd9c
	defb 02fh,018h	; bd9e
	defb 030h,018h	; bda0
	defb 030h,019h	; bda2
	defb 030h,01ah	; bda4
	defb 030h,01bh	; bda6
	defb 030h,01ch	; bda8
	defb 02fh,01ch	; bdaa
	defb 02fh,01dh	; bdac
	defb 02fh,01eh	; bdae
	defb 02eh,01eh	; bdb0
	defb 02eh,01fh	; bdb2
	defb 02eh,020h	; bdb4
	defb 02eh,020h	; bdb6
	defb 02fh,020h	; bdb8
	defb 030h,020h	; bdba
	defb 031h,020h	; bdbc
	defb 032h,020h	; bdbe
	defb 032h,021h	; bdc0
	defb 032h,022h	; bdc2
	defb 031h,022h	; bdc4
	defb 030h,022h	; bdc6
	defb 02fh,022h	; bdc8
	defb 02fh,023h	; bdca
	defb 02eh,023h	; bdcc
	defb 02dh,023h	; bdce
	defb 02ch,023h	; bdd0
	defb 02bh,023h	; bdd2
	defb 02bh,024h	; bdd4
	defb 02bh,025h	; bdd6
	defb 02ch,025h	; bdd8
	defb 02dh,025h	; bdda
	defb 02dh,026h	; bddc
	defb 02dh,027h	; bdde
	defb 02ch,027h	; bde0
	defb 02ch,028h	; bde2
	defb 02ch,029h	; bde4
	defb 02bh,029h	; bde6
	defb 02bh,02ah	; bde8
	defb 02bh,02bh	; bdea
	defb 02bh,02ch	; bdec
	defb 02ah,02ch	; bdee
	defb 029h,02ch	; bdf0
	defb 029h,02dh	; bdf2
	defb 028h,02dh	; bdf4
	defb 027h,02dh	; bdf6
	defb 026h,02dh	; bdf8
	defb 026h,02ch	; bdfa
	defb 025h,02ch	; bdfc
	defb 024h,02ch	; bdfe
	defb 023h,02ch	; be00
	defb 022h,02ch	; be02
	defb 022h,02dh	; be04
	defb 022h,02eh	; be06
	defb 022h,02fh	; be08
	defb 022h,030h	; be0a
	defb 021h,030h	; be0c
	defb 021h,031h	; be0e
	defb 021h,032h	; be10
	defb 021h,033h	; be12
	defb 021h,034h	; be14
	defb 021h,035h	; be16
	defb 020h,035h	; be18
	defb 020h,036h	; be1a
	defb 020h,037h	; be1c
	defb 020h,038h	; be1e
	defb 020h,039h	; be20
	defb 01fh,039h	; be22
	defb 01fh,03ah	; be24
	defb 01fh,03bh	; be26
	defb 01fh,03ch	; be28
	defb 01fh,03dh	; be2a
	defb 01fh,03eh	; be2c
	defb 01fh,03fh	; be2e
	defb 0ffh,0ffh	; be30

; ======================================================================
; CODIGO 0xbe32..0xbe9b  (105 bytes)
; ======================================================================


prepara_huida:		; Marca esas casillas en la copia del mapa: las demas se pueden hundir
	ld c,000h		;be32
	ld de,01000h		;be34
	ld hl,0d100h		;be37   ; 0xD100 el mismo mapa, sin tocar
	call 044c8h		;be3a   ; borra_ram: DE bytes desde HL con C
	ld de,0bd47h		;be3d
prepara_huida_otra:		; Una
	inc de			;be40
	ld a,(de)			;be41
	inc a			;be42   ; era FFh?
	ret z			;be43
	ld hl,00001h		;be44
	add hl,de			;be47
	ld c,(hl)			;be48
	ld b,000h		;be49   ; en 16 bits
	ld a,(de)			;be4b
	add a,040h		;be4c
	ld l,a			;be4e
	ld h,000h		;be4f   ; el indice, en 16 bits
	add hl,hl			;be51   ; x2
	add hl,hl			;be52   ; x4
	add hl,hl			;be53   ; x8
	add hl,hl			;be54   ; x16
	add hl,hl			;be55   ; x32
	add hl,hl			;be56   ; x64
	add hl,bc			;be57   ; 64 por columna: la casilla
	ld bc,0c100h		;be58   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;be5b   ; el que toca
	ld (hl),001h		;be5c
	inc de			;be5e
	jp prepara_huida_otra		;be5f   ; prepara_huida_otra: Una
pon_casilla_punto:		; La casilla C en el punto X = HL, Y = DE del mapa
	ex de,hl			;be62   ; guarda DE, por HL
	ld (0ec24h),hl		;be63   ; 0xEC24 la Y
	ex de,hl			;be66
	ex de,hl			;be67
	ld hl,(0e25ch)		;be68   ; 0xE25C X de lo que se ve, en puntos
	ld b,c			;be6b
	push bc			;be6c
	ld a,e			;be6d   ; resta de dos parejas
	sub l			;be6e
	ld c,a			;be6f   ; la parte baja
	ld a,d			;be70
	sbc a,h			;be71   ; la alta, con lo que se lleve
	ld b,a			;be72
	ld hl,00008h		;be73
	add hl,bc			;be76
	ld b,003h		;be77
	call 065e8h		;be79   ; b01 parte_2n_16: HL entre 2 elevado a B
	push hl			;be7c
	ld hl,(0e25eh)		;be7d   ; 0xE25E Y de lo que se ve, en puntos
	ex de,hl			;be80   ; trae DE, por HL
	ld hl,(0ec24h)		;be81   ; 0xEC24 la Y
	ex de,hl			;be84
	ld a,e			;be85   ; resta de dos parejas
	sub l			;be86
	ld l,a			;be87   ; la parte baja
	ld a,d			;be88
	sbc a,h			;be89   ; la alta, con lo que se lleve
	ld h,a			;be8a
	add hl,hl			;be8b   ; x2
	add hl,hl			;be8c   ; x4
	pop de			;be8d
	add hl,de			;be8e
	ld bc,017ffh		;be8f
	add hl,bc			;be92
	pop af			;be93
	add a,a			;be94   ; x2
	add a,a			;be95   ; x4
	ld e,a			;be96
	call 04408h		;be97   ; pon_casilla: Cuatro letras seguidas desde E en la tabla de nombres, en HL
	ret			;be9a

; ----------------------------------------------------------------------
; DATOS hueco_1A: Ceros hasta el final del banco
;   0xbe9b..0xc000  (357 bytes)
DATA_hueco_1A:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bebb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; becb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bedb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beeb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; befb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf1b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfdb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfeb  ................
	defb 000h,000h,000h,000h,000h	; bffb
