; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 19
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS t_rutinas_19: Las dos rutinas que se llaman desde fuera: el principio
;   y una que no hace nada
;   0xa000..0xa004  (4 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 19: la portada, las partidas guardadas y la creacion de personajes =====
; ----------------------------------------------------------------------
DATA_t_rutinas_19:
	defb 004h,0a0h	; a000
	defb 0ebh,0b6h	; a002

; ======================================================================
; CODIGO 0xa004..0xa01c  (24 bytes)
; ======================================================================


empieza:		; Letreros, portada, eleccion de partida, personajes y la escena de salida
	call letreros		;a004   ; letreros: Los ensena uno detras de otro, 90 cuadros cada uno
	call portada_y_sram		;a007   ; portada_y_sram: La portada, hasta que se apriete el boton
	ld a,009h		;a00a   ; la musica 9
	ld (0c000h),a		;a00c   ; 0xC000 musica que se pide
	call elige_partida		;a00f   ; la partida elegida
	ld (0e256h),a		;a012   ; 0xE256 partida en curso (0 a 2)
	call prepara_partida		;a015   ; prepara_partida: Los colores de los once oficios, y el menu si no hay grupo
	call da_paso_a_partida		;a018   ; da_paso_a_partida: Partida nueva
	ret			;a01b

; ----------------------------------------------------------------------
; DATOS t_letreros: Los tres letreros del principio: Origin, Pony Canyon y
;   Newtopia Planning
;   0xa01c..0xa094  (120 bytes)
DATA_t_letreros:
	defb 000h,000h,000h,098h,09bh,092h,090h,092h,097h,08ah,095h,000h,09fh,08eh,09bh,09ch	; a01c  ................
	defb 092h,098h,097h,0fdh,0fdh,088h,000h,098h,09bh,092h,090h,092h,097h,000h,09ch,0a2h	; a02c  ................
	defb 09ch,09dh,08eh,096h,09ch,000h,092h,097h,08ch,086h,0ffh,000h,000h,000h,096h,09ch	; a03c  ................
	defb 0a1h,03ah,000h,09fh,08eh,09bh,09ch,092h,098h,097h,0fdh,0fdh,088h,000h,099h,098h	; a04c  .:..............
	defb 097h,0a2h,000h,08ch,08ah,097h,0a2h,098h,097h,000h,092h,097h,08ch,086h,0ffh,000h	; a05c  ................
	defb 000h,000h,000h,099h,09bh,098h,08dh,09eh,08ch,08eh,08dh,0fdh,000h,000h,000h,000h	; a06c  ................
	defb 000h,000h,000h,08bh,0a2h,0fdh,097h,08eh,0a0h,09dh,098h,099h,092h,08ah,000h,099h	; a07c  ................
	defb 095h,08ah,097h,097h,092h,097h,090h,0ffh	; a08c  ........

; ----------------------------------------------------------------------
; DATOS t_letreros_donde: Sus direcciones
;   0xa094..0xa09a  (6 bytes)
DATA_t_letreros_donde:
	defb 01ch,0a0h	; a094
	defb 047h,0a0h	; a096
	defb 06bh,0a0h	; a098

; ======================================================================
; CODIGO 0xa09a..0xa246  (428 bytes)
; ======================================================================


letreros:		; Los ensena uno detras de otro, 90 cuadros cada uno
	call 07c51h		;a09a   ; b01 a_screen_5: Pasa a SCREEN 5
	xor a			;a09d
	call 07ba8h		;a09e   ; b01 pon_colores: De golpe
	xor a			;a0a1
letreros_otro:		; Uno
	cp 003h		;a0a2
	ret nc			;a0a4
	ld c,0f1h		;a0a5   ; blanco sobre negro
	push af			;a0a7
	push bc			;a0a8
	or a			;a0a9
	jp nz,letreros_2		;a0aa   ; letreros_2: La columna del segundo
	ld hl,00005h		;a0ad
	jp letreros_pon		;a0b0   ; letreros_pon: Lo escribe en la fila 9
letreros_2:		; La columna del segundo
	cp 001h		;a0b3
	jp nz,letreros_3		;a0b5   ; letreros_3: La del tercero
	ld hl,00007h		;a0b8
	jp letreros_pon		;a0bb   ; letreros_pon: Lo escribe en la fila 9
letreros_3:		; La del tercero
	ld hl,00008h		;a0be
letreros_pon:		; Lo escribe en la fila 9
	ld e,l			;a0c1
	ld l,a			;a0c2
	ld h,000h		;a0c3   ; el indice, en 16 bits
	add hl,hl			;a0c5   ; x2: dos bytes por entrada
	ld bc,0a094h		;a0c6
	add hl,bc			;a0c9
	ld a,(hl)			;a0ca   ; la palabra a la que apunta
	inc hl			;a0cb
	ld h,(hl)			;a0cc
	ld l,a			;a0cd   ; en HL
	ld c,009h		;a0ce
	call 05b2ah		;a0d0   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a0d3
	ld a,001h		;a0d4
	call 07af7h		;a0d6   ; b01 enciende: Los colores, poco a poco
	ld a,05ah		;a0d9
	call 07bbdh		;a0db   ; un segundo y medio
	xor a			;a0de
	call 07af7h		;a0df   ; b01 enciende: Los colores, poco a poco
	call 053b6h		;a0e2   ; borra_pagina: Rellena de negro la SCREEN 5
	pop af			;a0e5
	inc a			;a0e6
	jp letreros_otro		;a0e7   ; letreros_otro: Uno
portada_y_sram:		; La portada, hasta que se apriete el boton; y prepara la SRAM si no lleva la firma
	call 047c1h		;a0ea   ; portada: Monta la portada
	ld a,001h		;a0ed   ; la musica 1
	ld (0c000h),a		;a0ef   ; 0xC000 musica que se pide
portada_espera:		; Espera el boton
	call 08145h		;a0f2   ; b02 boton: El primer boton
	or a			;a0f5   ; que ha dicho?
	jp z,portada_espera		;a0f6   ; portada_espera: Espera el boton
	xor a			;a0f9
	call 07af7h		;a0fa   ; b01 enciende: Los colores, poco a poco
	call 053b6h		;a0fd   ; borra_pagina: Rellena de negro la SCREEN 5
	xor a			;a100
	call 07a3ch		;a101   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	call 063eah		;a104   ; b01 hay_sram: Mira si la SRAM lleva la firma
	or a			;a107   ; que ha dicho?
	ret z			;a108
	xor a			;a109
	call partida_vacia		;a10a   ; las tres partidas, vacias
	ld a,001h		;a10d
	call partida_vacia		;a10f   ; partida_vacia: Prepara la partida A vacia
	ld a,002h		;a112
	call partida_vacia		;a114   ; partida_vacia: Prepara la partida A vacia
	call 06415h		;a117   ; b01 firma_sram: Escribe la firma en la SRAM
	ret			;a11a
escena_salida:		; Los cuatro andan hacia el castillo, y se van con el mensaje D1
	call 07c7fh		;a11b   ; b01 a_screen_4: Vuelve a SCREEN 4
	call 0501ah		;a11e   ; pagina_0: La de jugar
	ld a,007h		;a121
	call 05fa6h		;a123   ; pon_letras: Pone el juego de letras del sitio A, si no estaba
	ld a,007h		;a126
	call 07a3ch		;a128   ; el juego de letras y las casillas
	call 05e14h		;a12b   ; trae_escena_inicio: Las 192 casillas de la escena de empezar
	ld hl,00000h		;a12e
	ld (0e25eh),hl		;a131   ; 0xE25E Y de lo que se ve, en puntos
	ld (0e25ch),hl		;a134   ; 0xE25C X de lo que se ve, en puntos
	ld hl,0c100h		;a137   ; 0xC100 el mapa: 64 x 64, por columnas
	ld (0eacfh),hl		;a13a   ; 0xEACF puntero a las casillas
	xor a			;a13d
	ld (0eaceh),a		;a13e   ; 0xEACE la fila
escena_fila:		; Una fila de casillas
	cp 00ch		;a141   ; compara con 12
	jp nc,escena_andan		;a143   ; escena_andan: Entran de uno en uno
	push af			;a146
	xor a			;a147
escena_casilla:		; Una casilla
	cp 010h		;a148
	jp nc,escena_casilla_fin		;a14a   ; escena_casilla_fin: La siguiente
	ld (0eacdh),a		;a14d   ; 0xEACD lo que lleva andado
	push af			;a150
	ld hl,(0eacfh)		;a151   ; 0xEACF puntero a las casillas
	ld a,(hl)			;a154
	inc hl			;a155
	ld (0eacfh),hl		;a156   ; 0xEACF puntero a las casillas
	ld c,a			;a159
	ld a,(0eaceh)		;a15a   ; 0xEACE la fila
	add a,a			;a15d   ; x2
	add a,a			;a15e   ; x4
	add a,a			;a15f   ; x8
	add a,a			;a160
	ld e,a			;a161
	ld d,000h		;a162
	ld a,(0eacdh)		;a164   ; 0xEACD lo que lleva andado
	add a,a			;a167   ; x2
	add a,a			;a168   ; x4
	add a,a			;a169   ; x8
	add a,a			;a16a
	ld l,a			;a16b
	ld h,000h		;a16c   ; el indice, en 16 bits
	call 0796ah		;a16e   ; b01 pon_casilla_en: Pone la casilla C en el punto X = HL, Y = DE de la pantalla
	pop af			;a171
	inc a			;a172
	jp escena_casilla		;a173   ; escena_casilla: Una casilla
escena_casilla_fin:		; La siguiente
	pop af			;a176
	inc a			;a177
	ld (0eaceh),a		;a178   ; 0xEACE la fila
	jp escena_fila		;a17b   ; escena_fila: Una fila de casillas
escena_andan:		; Entran de uno en uno
	call 05025h		;a17e   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld a,001h		;a181
	call 07af7h		;a183   ; b01 enciende: Los colores, poco a poco
	xor a			;a186
	ld (0eacch),a		;a187   ; 0xEACC cual de los cuatro
escena_uno:		; Uno
	cp 004h		;a18a   ; compara con 4
	jp nc,escena_mensaje		;a18c   ; escena_mensaje: "Los cuatro valientes..."
	ld l,a			;a18f
	ld h,000h		;a190   ; el indice, en 16 bits
	ld c,l			;a192
	ld b,h			;a193
	add hl,hl			;a194   ; x2
	add hl,hl			;a195   ; x4
	add hl,hl			;a196   ; x8
	add hl,hl			;a197   ; x16
	add hl,hl			;a198   ; x32
	add hl,hl			;a199   ; x64
	add hl,bc			;a19a   ; x65: la ficha de un personaje
	ld bc,0e131h		;a19b   ; 0xE131 oficio
	add hl,bc			;a19e   ; el que toca
	ld e,(hl)			;a19f
	ld c,001h		;a1a0
	push af			;a1a2
	call 04ef9h		;a1a3   ; su oficio
	pop af			;a1a6
	ld l,a			;a1a7
	ld h,000h		;a1a8   ; el indice, en 16 bits
	ld c,l			;a1aa
	ld b,h			;a1ab
	add hl,hl			;a1ac   ; x2
	add hl,hl			;a1ad   ; x4
	add hl,hl			;a1ae   ; x8
	add hl,hl			;a1af   ; x16
	add hl,hl			;a1b0   ; x32
	add hl,hl			;a1b1   ; x64
	add hl,bc			;a1b2   ; x65: la ficha de un personaje
	ld bc,0e131h		;a1b3   ; 0xE131 oficio
	add hl,bc			;a1b6   ; el que toca
	ld e,(hl)			;a1b7
	ld c,001h		;a1b8
	push af			;a1ba
	call 04872h		;a1bb   ; color_figura: Pone los colores de una figura de 16 x 16
	xor a			;a1be
	ld (0eacdh),a		;a1bf   ; 0xEACD lo que lleva andado
	ld e,a			;a1c2
escena_paso:		; 32 pasos
	ld a,e			;a1c3
	cp 020h		;a1c4
	jp nc,escena_sigue		;a1c6   ; escena_sigue: El siguiente
	ld a,(0eacch)		;a1c9   ; 0xEACC cual de los cuatro
	ld (0eacch),a		;a1cc   ; 0xEACC cual de los cuatro
	dec a			;a1cf
	cp 002h		;a1d0
	jp nc,escena_deprisa		;a1d2   ; escena_deprisa: Cada cuadro
	ld a,e			;a1d5
	cp 00ah		;a1d6
	jp nc,escena_despacio		;a1d8   ; escena_despacio: Uno de cada dos cuadros
	xor a			;a1db
	jp escena_suma		;a1dc   ; escena_suma: Cuanto lleva
escena_despacio:		; Uno de cada dos cuadros
	ld a,e			;a1df
	and 001h		;a1e0
escena_suma:		; Cuanto lleva
	ld hl,(0eacdh)		;a1e2   ; 0xEACD lo que lleva andado
	add a,l			;a1e5
	ld l,a			;a1e6
	ld a,l			;a1e7
	ld (0eacdh),a		;a1e8   ; 0xEACD lo que lleva andado
	jp escena_sitio		;a1eb   ; escena_sitio: Donde esta
escena_deprisa:		; Cada cuadro
	ld l,e			;a1ee
	ld a,l			;a1ef
	ld (0eacdh),a		;a1f0   ; 0xEACD lo que lleva andado
escena_sitio:		; Donde esta
	ld a,e			;a1f3
	add a,020h		;a1f4
	ld c,a			;a1f6
	push de			;a1f7
	ld a,(0eacch)		;a1f8   ; 0xEACC cual de los cuatro
	push af			;a1fb
	cp 002h		;a1fc
	jp nc,escena_derecha		;a1fe   ; escena_derecha: Hacia la derecha
	xor a			;a201
	sub l			;a202
	jp escena_pon		;a203   ; escena_pon: A la pantalla
escena_derecha:		; Hacia la derecha
	ld a,l			;a206
escena_pon:		; A la pantalla
	add a,078h		;a207
	ld e,a			;a209
	pop af			;a20a
	call 04f72h		;a20b   ; pon_del_grupo: Uno del grupo en las dos tablas de atributos
	ld a,004h		;a20e
	call 07bbdh		;a210   ; b01 espera_cuadros: Espera A cuadros
	pop de			;a213
	inc e			;a214
	jp escena_paso		;a215   ; escena_paso: 32 pasos
escena_sigue:		; El siguiente
	pop af			;a218
	inc a			;a219
	ld (0eacch),a		;a21a   ; 0xEACC cual de los cuatro
	jp escena_uno		;a21d   ; escena_uno: Uno
escena_mensaje:		; "Los cuatro valientes..."
	ld de,01806h		;a220
	ld hl,00412h		;a223
	call 054b5h		;a226   ; ventana: Dibuja una ventana
	ld c,000h		;a229
	push bc			;a22b
	ld c,006h		;a22c
	ld e,0d1h		;a22e
	ld hl,00612h		;a230
	call 05861h		;a233   ; escribe_mensaje_espera: Y pasando pantalla cuando se llena
	pop bc			;a236
escena_suelta:		; Que suelte el boton
	call 08145h		;a237   ; b02 boton: El primer boton
	or a			;a23a   ; que ha dicho?
	jp nz,escena_suelta		;a23b   ; escena_suelta: Que suelte el boton
escena_espera:		; Y que lo apriete
	call 08145h		;a23e   ; b02 boton: El primer boton
	or a			;a241   ; que ha dicho?
	jp z,escena_espera		;a242   ; escena_espera: Y que lo apriete
	ret			;a245

; ----------------------------------------------------------------------
; DATOS t_bienvenida: "いらっしゃいませ" (bienvenidos)
;   0xa246..0xa24f  (9 bytes)
DATA_t_bienvenida:
	defb 002h,027h,02fh,00ch,030h,002h,01fh,00eh,0ffh	; a246  .'/.0....

; ======================================================================
; CODIGO 0xa24f..0xa335  (230 bytes)
; ======================================================================


da_paso_a_partida:		; Partida nueva: la escena; si no, la bienvenida
	ld a,(0e117h)		;a24f   ; 0xE117 partida recien hecha
	or a			;a252   ; es cero?
	jp z,bienvenida		;a253   ; ya no es nueva
	call escena_salida		;a256   ; escena_salida: Los cuatro andan hacia el castillo, y se van con el mensaje D1
	xor a			;a259
	ld (0e117h),a		;a25a   ; 0xE117 partida recien hecha
	ld de,0e101h		;a25d   ; 0xE101 la partida: el nombre
	ld a,(0e256h)		;a260   ; 0xE256 partida en curso (0 a 2)
	call 0653dh		;a263   ; b01 guarda_partida: Y al reves, a la SRAM
	jp salida_fin		;a266   ; salida_fin: Vuelve a SCREEN 4
bienvenida:		; La bienvenida, un segundo
	call 053b6h		;a269   ; borra_pagina: Rellena de negro la SCREEN 5
	ld de,01006h		;a26c
	ld hl,00810h		;a26f
	call 054b5h		;a272   ; ventana: Dibuja una ventana
	ld c,0f1h		;a275
	push bc			;a277
	ld c,012h		;a278
	ld e,00ah		;a27a
	ld hl,0a246h		;a27c
	call 05b2ah		;a27f   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a282
	ld a,001h		;a283
	call 07af7h		;a285   ; b01 enciende: Los colores, poco a poco
	ld a,03ch		;a288
	call 07bbdh		;a28a   ; b01 espera_cuadros: Espera A cuadros
salida_fin:		; Vuelve a SCREEN 4
	xor a			;a28d
	call 07af7h		;a28e   ; b01 enciende: Los colores, poco a poco
	call 07c7fh		;a291   ; b01 a_screen_4: Vuelve a SCREEN 4
	call 0501ah		;a294   ; pagina_0: La de jugar
	ret			;a297
prepara_partida:		; Los colores de los once oficios, y el menu si no hay grupo
	xor a			;a298
prepara_colores:		; Uno
	cp 00bh		;a299
	jp nc,prepara_menu		;a29b   ; prepara_menu: Seguir, o personajes
	ld e,a			;a29e
	ld c,000h		;a29f
	push af			;a2a1
	call 04872h		;a2a2   ; color_figura: Pone los colores de una figura de 16 x 16
	pop af			;a2a5
	inc a			;a2a6
	jp prepara_colores		;a2a7   ; prepara_colores: Uno
prepara_menu:		; Seguir, o personajes
	ld l,001h		;a2aa
prepara_menu_otra:		; Seguir la partida?
	ld a,l			;a2ac
	call pregunta_seguir		;a2ad   ; pregunta_seguir: 1 si se sigue
	or a			;a2b0   ; que ha dicho?
	jp nz,prepara_sigue		;a2b1   ; prepara_sigue: A jugar
menu_personajes:		; Ver, crear, borrar, formar el grupo o volver
	call pregunta_personajes		;a2b4   ; pregunta_personajes: El menu de las cinco
	ld (0ead1h),a		;a2b7   ; 0xEAD1 la opcion
	cp 004h		;a2ba   ; compara con 4
	jp nz,personajes_0		;a2bc   ; personajes_0: 0
	jp prepara_menu_vuelve		;a2bf   ; prepara_menu_vuelve: 4
personajes_0:		; 0: ver
	or a			;a2c2
	jp nz,personajes_1		;a2c3   ; personajes_1: 1
	call ver_personajes		;a2c6   ; ver_personajes: Ver la lista
	jp menu_personajes		;a2c9   ; menu_personajes: Ver, crear, borrar, formar el grupo o volver
personajes_1:		; 1: crear
	cp 001h		;a2cc
	jp nz,personajes_2		;a2ce   ; personajes_2: 2
	call crear_personajes		;a2d1   ; crear_personajes: Crear
	or a			;a2d4   ; que ha dicho?
	jp z,menu_personajes		;a2d5   ; menu_personajes: Ver, crear, borrar, formar el grupo o volver
	jp prepara_menu_vuelve		;a2d8   ; prepara_menu_vuelve: 4
personajes_2:		; 2: borrar
	cp 002h		;a2db
	jp nz,personajes_3		;a2dd   ; personajes_3: 3
	call borrar_personajes		;a2e0   ; borrar_personajes: Borrar
	jp menu_personajes		;a2e3   ; menu_personajes: Ver, crear, borrar, formar el grupo o volver
personajes_3:		; 3: formar el grupo
	call formar_grupo		;a2e6   ; formar_grupo: Forma el grupo, si hay cuatro personajes
	or a			;a2e9   ; que ha dicho?
	jp z,menu_personajes		;a2ea   ; menu_personajes: Ver, crear, borrar, formar el grupo o volver
prepara_menu_vuelve:		; 4: atras
	ld l,000h		;a2ed
	ld a,(0ead1h)		;a2ef   ; 0xEAD1 la opcion
	cp 004h		;a2f2   ; compara con 4
	jp z,prepara_menu_otra		;a2f4   ; prepara_menu_otra: Seguir la partida?
prepara_sigue:		; A jugar
	call carga_grupo		;a2f7   ; carga_grupo: Trae los cuatro personajes de la SRAM
	xor a			;a2fa
	call 07af7h		;a2fb   ; b01 enciende: Los colores, poco a poco
	call 053c7h		;a2fe   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	ret			;a301
carga_grupo:		; Trae los cuatro personajes de la SRAM
	ld de,0e101h		;a302   ; 0xE101 la partida: el nombre
	ld a,(0e256h)		;a305   ; 0xE256 partida en curso (0 a 2)
	call 0653dh		;a308   ; b01 guarda_partida: Y al reves, a la SRAM
	xor a			;a30b
carga_grupo_uno:		; Uno
	cp 004h		;a30c
	ret nc			;a30e
	ld l,a			;a30f
	ld h,000h		;a310   ; el indice, en 16 bits
	ld bc,0e107h		;a312   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a315   ; el que toca
	ld e,(hl)			;a316
	push af			;a317
	ld l,a			;a318
	ld h,000h		;a319   ; el indice, en 16 bits
	ld c,l			;a31b
	ld b,h			;a31c
	add hl,hl			;a31d   ; x2
	add hl,hl			;a31e   ; x4
	add hl,hl			;a31f   ; x8
	add hl,hl			;a320   ; x16
	add hl,hl			;a321   ; x32
	add hl,hl			;a322   ; x64
	add hl,bc			;a323   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a324   ; 0xE12A personaje 1
	add hl,bc			;a327   ; el que toca
	ld c,l			;a328   ; BC = HL
	ld b,h			;a329
	ld a,(0e256h)		;a32a   ; 0xE256 partida en curso (0 a 2)
	call 0655fh		;a32d   ; b01 lee_personaje: Los 65 bytes del personaje E de la partida A, a BC
	pop af			;a330
	inc a			;a331
	jp carga_grupo_uno		;a332   ; carga_grupo_uno: Uno

; ----------------------------------------------------------------------
; DATOS t_menu_seguir: "Crear y ver personajes / Seguir la partida"
;   0xa335..0xa34e  (25 bytes)
DATA_t_menu_seguir:
	defb 04ah,073h,06ah,04bh,053h,07bh,02dh,012h,008h,029h,000h,020h,029h,0fdh,04ch,0fbh	; a335  JsjKS{-..). ).L.
	defb 07bh,064h,02dh,012h,012h,0fbh,009h,029h,0ffh	; a345  {d-....).

; ======================================================================
; CODIGO 0xa34e..0xa3ac  (94 bytes)
; ======================================================================


pregunta_seguir:		; 1 si se sigue
	ld (0ead2h),a		;a34e   ; 0xEAD2 con los oficios andando
pregunta_seguir_otra:		; La ventana y los once oficios andando
	ld de,01407h		;a351
	ld hl,00608h		;a354
	call 054b5h		;a357   ; ventana: Dibuja una ventana
	ld c,0f1h		;a35a
	push bc			;a35c
	ld c,00ah		;a35d
	ld e,00ah		;a35f
	ld hl,0a335h		;a361
	call 05b2ah		;a364   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a367
	ld hl,(0ead2h)		;a368   ; 0xEAD2 con los oficios andando
	inc l			;a36b   ; es cero?
	dec l			;a36c
	jp z,pregunta_seguir_menu		;a36d   ; pregunta_seguir_menu: El menu
	call pon_oficios		;a370   ; pon_oficios: Los once, andando en tres filas
	ld a,001h		;a373
	call 07af7h		;a375   ; b01 enciende: Los colores, poco a poco
	ld l,000h		;a378
	ld a,l			;a37a
	ld (0ead2h),a		;a37b   ; 0xEAD2 con los oficios andando
pregunta_seguir_menu:		; El menu
	ld bc,00000h		;a37e
	push bc			;a381
	ld bc,00100h		;a382
	push bc			;a385
	ld bc,00100h		;a386
	push bc			;a389
	ld c,000h		;a38a
	push bc			;a38c
	ld c,002h		;a38d
	ld e,002h		;a38f
	ld hl,0080ah		;a391
	call 074a0h		;a394   ; b01 menu: Un menu con cursor
	pop bc			;a397   ; suelta lo que se le ha pasado por la pila
	pop bc			;a398
	pop bc			;a399
	pop bc			;a39a
	or a			;a39b
	jp nz,pregunta_seguir_si		;a39c   ; pregunta_seguir_si: Hacen falta cuatro
	xor a			;a39f   ; devuelve 0
	ret			;a3a0
pregunta_seguir_si:		; Hacen falta cuatro
	call cuantos_en_grupo		;a3a1   ; cuantos_en_grupo: Cuantos hay en el grupo
	cp 004h		;a3a4   ; compara con 4
	jp nz,pregunta_seguir_otra		;a3a6   ; pregunta_seguir_otra: La ventana y los once oficios andando
	ld a,001h		;a3a9   ; devuelve 1
	ret			;a3ab

; ----------------------------------------------------------------------
; DATOS t_numeros_1: Los numeros del 01 al 10
;   0xa3ac..0xa3ca  (30 bytes)
DATA_t_numeros_1:
	defb 038h,039h,0fdh,038h,03ah,0fdh,038h,03bh,0fdh,038h,03ch,0fdh,038h,03dh,0fdh,038h	; a3ac  89.8:.8..8<.8=.8
	defb 03eh,0fdh,038h,03fh,0fdh,038h,040h,0fdh,038h,041h,0fdh,039h,038h,0ffh	; a3bc  >.8?.8@.8A.98.

; ----------------------------------------------------------------------
; DATOS t_numeros_2: Del 11 al 20
;   0xa3ca..0xa3e8  (30 bytes)
DATA_t_numeros_2:
	defb 039h,039h,0fdh,039h,03ah,0fdh,039h,03bh,0fdh,039h,03ch,0fdh,039h,03dh,0fdh,039h	; a3ca  99.9:.9..9<.9=.9
	defb 03eh,0fdh,039h,03fh,0fdh,039h,040h,0fdh,039h,041h,0fdh,03ah,038h,0ffh	; a3da  >.9?.9@.9A.:8.

; ----------------------------------------------------------------------
; DATOS t_fin: "おわり" (fin)
;   0xa3e8..0xa3ec  (4 bytes)
DATA_t_fin:
	defb 005h,02ch,028h,0ffh	; a3e8

; ======================================================================
; CODIGO 0xa3ec..0xa4bb  (207 bytes)
; ======================================================================


lista_personajes:		; La lista de los veinte; E = 1, con "fin"
	push bc			;a3ec
	push bc			;a3ed
	push bc			;a3ee
	ld (0ead3h),hl		;a3ef   ; 0xEAD3 el titulo
	inc e			;a3f2   ; es cero?
	dec e			;a3f3
	jp z,lista_personajes_titulo		;a3f4   ; lista_personajes_titulo: Los numeros
	ld c,0f1h		;a3f7
	push bc			;a3f9
	ld c,016h		;a3fa
	ld e,015h		;a3fc
	ld hl,0a3e8h		;a3fe
	call 05b2ah		;a401   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a404
lista_personajes_titulo:		; Los numeros
	ld c,0f1h		;a405
	push bc			;a407
	ld hl,(0ead3h)		;a408   ; 0xEAD3 el titulo
	ld e,008h		;a40b
	ld c,000h		;a40d
	call 05b2ah		;a40f   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a412   ; el titulo
	ld c,0f1h		;a413
	push bc			;a415
	ld c,002h		;a416
	ld e,001h		;a418
	ld hl,0a3ach		;a41a
	call 05b2ah		;a41d   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a420
	ld c,0f1h		;a421
	push bc			;a423
	ld c,002h		;a424
	ld e,010h		;a426
	ld hl,0a3cah		;a428
	call 05b2ah		;a42b   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a42e
	xor a			;a42f
lista_personaje:		; Uno
	cp 014h		;a430
	jp nc,lista_personajes_fin		;a432   ; lista_personajes_fin: Suelta la pila
	ld e,a			;a435
	push af			;a436
	ld a,(0e256h)		;a437   ; 0xE256 partida en curso (0 a 2)
	call 064a4h		;a43a   ; b01 hay_personaje: Si el personaje E de la partida A existe
	pop de			;a43d
	ld e,d			;a43e
	push de			;a43f
	or a			;a440
	jp z,lista_personaje_sigue		;a441   ; lista_personaje_sigue: El siguiente
	ld bc,0e12ah		;a444   ; 0xE12A personaje 1
	ld a,(0e256h)		;a447   ; 0xE256 partida en curso (0 a 2)
	ld hl,0ead5h		;a44a   ; 0xEAD5 el personaje
	ld (hl),e			;a44d
	call 0655fh		;a44e   ; b01 lee_personaje: Los 65 bytes del personaje E de la partida A, a BC
	ld c,0f1h		;a451
	push bc			;a453
	ld a,(0ead5h)		;a454   ; 0xEAD5 el personaje
	ld b,00ah		;a457
	push af			;a459
	call 065fdh		;a45a   ; b01 divide_8: A entre B
	ld a,b			;a45d
	add a,a			;a45e
	inc a			;a45f
	inc a			;a460
	ld c,a			;a461
	pop af			;a462
	cp 00ah		;a463   ; los diez primeros a la izquierda
	jp nc,lista_derecha		;a465   ; lista_derecha: A la derecha
	ld hl,00004h		;a468
	jp lista_nombre		;a46b   ; lista_nombre: Lo escribe
lista_derecha:		; A la derecha
	ld hl,00013h		;a46e
lista_nombre:		; Lo escribe
	ld e,l			;a471
	ld hl,0e12ah		;a472   ; 0xE12A personaje 1
	ld (0ead5h),a		;a475   ; 0xEAD5 el personaje
	call 05b2ah		;a478   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a47b
	ld hl,00002h		;a47c   ; un sitio de la pila
	add hl,sp			;a47f   ; su nombre
	ex de,hl			;a480
	ld hl,0e12ah		;a481   ; 0xE12A personaje 1
	call letras_personaje		;a484   ; letras_personaje: Las cuatro letras
	ld c,0f1h		;a487   ; su estado, raza y oficio
	push bc			;a489
	ld a,(0ead5h)		;a48a   ; 0xEAD5 el personaje
	ld b,00ah		;a48d
	push af			;a48f
	call 065fdh		;a490   ; b01 divide_8: A entre B
	ld a,b			;a493
	add a,a			;a494
	inc a			;a495
	inc a			;a496
	ld c,a			;a497
	pop af			;a498
	cp 00ah		;a499
	jp nc,lista_letras_derecha		;a49b   ; lista_letras_derecha: A la derecha
	ld hl,0000ah		;a49e
	jp lista_letras		;a4a1   ; lista_letras: Las escribe
lista_letras_derecha:		; A la derecha
	ld hl,00019h		;a4a4
lista_letras:		; Las escribe
	ld e,l			;a4a7
	ld hl,00004h		;a4a8   ; un sitio de la pila
	add hl,sp			;a4ab
	call 05b2ah		;a4ac   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a4af
lista_personaje_sigue:		; El siguiente
	dec sp			;a4b0
	pop af			;a4b1   ; recupera un solo byte
	inc sp			;a4b2
	inc a			;a4b3
	jp lista_personaje		;a4b4   ; lista_personaje: Uno
lista_personajes_fin:		; Suelta la pila
	pop bc			;a4b7
	pop bc			;a4b8
	pop bc			;a4b9
	ret			;a4ba

; ----------------------------------------------------------------------
; DATOS t_titulo_lista: "Lista de personajes"
;   0xa4bb..0xa4c9  (14 bytes)
DATA_t_titulo_lista:
	defb 014h,003h,02bh,008h,04ah,073h,06ah,04bh,053h,07bh,06bh,050h,057h,0ffh	; a4bb  ..+.JsjKS{kPW.

; ======================================================================
; CODIGO 0xa4c9..0xa4f4  (43 bytes)
; ======================================================================


ver_personajes:		; Ver la lista
	call 053c7h		;a4c9   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	ld e,000h		;a4cc
	ld hl,0a4bbh		;a4ce
	call lista_personajes		;a4d1   ; lista_personajes: La lista de los veinte
ver_personajes_suelta:		; Que suelte los botones
	call 08145h		;a4d4   ; b02 boton: El primer boton
	or a			;a4d7   ; que ha dicho?
	jp nz,ver_personajes_suelta		;a4d8   ; ver_personajes_suelta: Que suelte los botones
	call 08165h		;a4db   ; b02 boton_no: El segundo boton
	or a			;a4de   ; que ha dicho?
	jp nz,ver_personajes_suelta		;a4df   ; ver_personajes_suelta: Que suelte los botones
ver_personajes_espera:		; Hasta que apriete
	call 08145h		;a4e2   ; b02 boton: El primer boton
	or a			;a4e5   ; que ha dicho?
	jp nz,ver_personajes_fin		;a4e6   ; ver_personajes_fin: Fuera
	call 08165h		;a4e9   ; b02 boton_no: El segundo boton
	or a			;a4ec   ; que ha dicho?
	jp z,ver_personajes_espera		;a4ed   ; ver_personajes_espera: Hasta que apriete
ver_personajes_fin:		; Fuera
	call 053b6h		;a4f0   ; borra_pagina: Rellena de negro la SCREEN 5
	ret			;a4f3

; ----------------------------------------------------------------------
; DATOS t_titulo_borra: "Borrar personajes"
;   0xa4f4..0xa4fe  (10 bytes)
DATA_t_titulo_borra:
	defb 04ah,073h,06ah,04bh,053h,07bh,02dh,009h,00dh,0ffh	; a4f4  JsjKS{-...

; ======================================================================
; CODIGO 0xa4fe..0xa589  (139 bytes)
; ======================================================================


borrar_personajes:		; Borrar
	push bc			;a4fe
	push bc			;a4ff
	push bc			;a500
	call 053c7h		;a501   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
borrar_otro:		; Cual
	ld e,001h		;a504
	ld hl,0a4f4h		;a506
	call lista_personajes		;a509   ; lista_personajes: La lista de los veinte
	xor a			;a50c
	call elige_personaje		;a50d   ; elige_personaje: Elige de la lista
	cp 0ffh		;a510   ; compara con 255
	jp nz,borrar_pregunta		;a512   ; borrar_pregunta: Seguro?
	call 053b6h		;a515   ; borra_pagina: Rellena de negro la SCREEN 5
	jp borrar_fin		;a518   ; borrar_fin: Ya
borrar_pregunta:		; Seguro?
	ld de,00a0ah		;a51b
	ld hl,00d06h		;a51e
	push af			;a521
	call 054b5h		;a522   ; ventana: Dibuja una ventana
	pop de			;a525
	ld e,d			;a526
	ld bc,0e12ah		;a527   ; 0xE12A personaje 1
	ld a,(0e256h)		;a52a   ; 0xE256 partida en curso (0 a 2)
	push de			;a52d
	call 0655fh		;a52e   ; b01 lee_personaje: Los 65 bytes del personaje E de la partida A, a BC
	ld c,0f1h		;a531
	push bc			;a533
	ld c,008h		;a534
	ld e,00fh		;a536
	ld hl,0e12ah		;a538   ; 0xE12A personaje 1
	call 05b2ah		;a53b   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a53e
	ld hl,00002h		;a53f   ; un sitio de la pila
	add hl,sp			;a542
	ex de,hl			;a543
	ld hl,0e12ah		;a544   ; 0xE12A personaje 1
	call letras_personaje		;a547   ; letras_personaje: Las cuatro letras
	ld hl,00005h		;a54a   ; un sitio de la pila
	add hl,sp			;a54d
	ld (hl),0ffh		;a54e
	ld c,0f1h		;a550
	push bc			;a552
	ld c,00ah		;a553
	ld e,00fh		;a555
	ld hl,00004h		;a557   ; un sitio de la pila
	add hl,sp			;a55a
	call 05b2ah		;a55b   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a55e
	ld c,001h		;a55f
	push bc			;a561
	ld c,000h		;a562
	ld e,001h		;a564
	ld hl,00f0ch		;a566
	call pregunta_si_no		;a569   ; pregunta_si_no: Escribe la pregunta y elige
	pop bc			;a56c
	pop de			;a56d
	or a			;a56e
	jp z,borrar_sigue		;a56f   ; borrar_sigue: Otro
	ld a,(0e256h)		;a572   ; 0xE256 partida en curso (0 a 2)
	push de			;a575   ; fuera de la SRAM, y del grupo
	call 0644eh		;a576   ; b01 borra_personaje: Borra el personaje E de la partida A
	dec sp			;a579
	pop af			;a57a   ; recupera un solo byte
	inc sp			;a57b
	call saca_de_grupo		;a57c   ; saca_de_grupo: Saca a A
borrar_sigue:		; Otro
	call 053b6h		;a57f   ; borra_pagina: Rellena de negro la SCREEN 5
	jp borrar_otro		;a582   ; borrar_otro: Cual
borrar_fin:		; Ya
	pop bc			;a585
	pop bc			;a586
	pop bc			;a587
	ret			;a588

; ----------------------------------------------------------------------
; DATOS t_titulo_grupo: "Formar el grupo"
;   0xa589..0xa596  (13 bytes)
DATA_t_titulo_grupo:
	defb 05dh,0fch,07bh,056h,077h,02dh,01dh,02eh,00eh,002h,00dh,029h,0ffh	; a589  ].{Vw-.....).

; ======================================================================
; CODIGO 0xa596..0xa81d  (647 bytes)
; ======================================================================


formar_grupo:		; Forma el grupo, si hay cuatro personajes
	call cuantos_personajes		;a596   ; cuantos_personajes: Cuantos tiene la partida
	cp 004h		;a599   ; compara con 4
	jp nc,formar_grupo_si		;a59b   ; formar_grupo_si: Los elige
	xor a			;a59e   ; devuelve 0
	ret			;a59f
formar_grupo_si:		; Los elige
	call 053c7h		;a5a0   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	call 07c7fh		;a5a3   ; b01 a_screen_4: Vuelve a SCREEN 4
	call 0501ah		;a5a6   ; pagina_0: La de jugar
	ld e,001h		;a5a9
	ld hl,0a589h		;a5ab
	call lista_personajes		;a5ae   ; lista_personajes: La lista de los veinte
	call marca_grupo		;a5b1   ; marca_grupo: Un cursor al lado de cada uno de los del grupo
	ld a,001h		;a5b4
	call elige_personaje		;a5b6   ; elige_personaje: Elige de la lista
	call 07c51h		;a5b9   ; b01 a_screen_5: Pasa a SCREEN 5
	ld a,001h		;a5bc   ; devuelve 1
	ret			;a5be
cuantos_en_grupo:		; Cuantos hay en el grupo
	ld e,000h		;a5bf
	ld a,e			;a5c1
cuantos_otro:		; Uno
	cp 004h		;a5c2
	jp nc,cuantos_fin		;a5c4   ; cuantos_fin: Tantos
	ld l,a			;a5c7
	ld h,000h		;a5c8   ; el indice, en 16 bits
	ld bc,0e107h		;a5ca   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a5cd   ; el que toca
	push af			;a5ce
	ld a,(hl)			;a5cf   ; es FFh, el final?
	inc a			;a5d0   ; era FFh?
	jp z,cuantos_sigue		;a5d1   ; cuantos_sigue: Vacio
	inc e			;a5d4
cuantos_sigue:		; Vacio
	pop af			;a5d5
	inc a			;a5d6
	jp cuantos_otro		;a5d7   ; cuantos_otro: Uno
cuantos_fin:		; Tantos
	ld a,e			;a5da
	ret			;a5db
mete_en_grupo:		; Mete a A, si cabe y no estaba: 1
	ld l,a			;a5dc
	ld a,l			;a5dd
	ld (0ead6h),a		;a5de   ; 0xEAD6 el personaje
	ld e,000h		;a5e1
mete_mira:		; Si ya estaba
	ld a,e			;a5e3
	cp 004h		;a5e4
	jp nc,mete_hueco		;a5e6   ; mete_hueco: Un hueco
	push hl			;a5e9
	ld l,e			;a5ea
	ld h,000h		;a5eb   ; el indice, en 16 bits
	ld bc,0e107h		;a5ed   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a5f0   ; el que toca
	ld a,(hl)			;a5f1
	pop hl			;a5f2
	cp l			;a5f3
	jp nz,mete_mira_sigue		;a5f4   ; mete_mira_sigue: Otro
	xor a			;a5f7   ; devuelve 0
	ret			;a5f8
mete_mira_sigue:		; Otro
	inc e			;a5f9
	jp mete_mira		;a5fa   ; mete_mira: Si ya estaba
mete_hueco:		; Un hueco
	ld e,000h		;a5fd
mete_hueco_otro:		; Otro
	ld a,e			;a5ff
	cp 004h		;a600
	jp nc,mete_no		;a602   ; mete_no: No cabe
	ld l,e			;a605
	ld h,000h		;a606   ; el indice, en 16 bits
	ld bc,0e107h		;a608   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a60b   ; el que toca
	ld a,(hl)			;a60c   ; es FFh, el final?
	inc a			;a60d   ; era FFh?
	jp nz,mete_hueco_sigue		;a60e   ; mete_hueco_sigue: Ocupado
	ld l,e			;a611
	ld h,000h		;a612   ; el indice, en 16 bits
	ld bc,0e107h		;a614   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a617   ; el que toca
	ld a,(0ead6h)		;a618   ; 0xEAD6 el personaje
	ld (hl),a			;a61b
	ld a,001h		;a61c   ; devuelve 1
	ret			;a61e
mete_hueco_sigue:		; Ocupado
	inc e			;a61f
	jp mete_hueco_otro		;a620   ; mete_hueco_otro: Otro
mete_no:		; No cabe
	xor a			;a623   ; devuelve 0
	ret			;a624
vacia_grupo:		; Los cuatro huecos, libres
	ld c,0ffh		;a625
	ld de,00004h		;a627
	ld hl,0e107h		;a62a   ; 0xE107 que personaje es cada uno del grupo
	call 044c8h		;a62d   ; borra_ram: DE bytes desde HL con C
	ret			;a630
saca_de_grupo:		; Saca a A: 1 si estaba
	ld l,a			;a631
	ld e,000h		;a632
saca_otro:		; Uno
	ld a,e			;a634
	cp 004h		;a635
	jp nc,saca_no		;a637   ; saca_no: No estaba
	push hl			;a63a
	ld l,e			;a63b
	ld h,000h		;a63c   ; el indice, en 16 bits
	ld bc,0e107h		;a63e   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a641   ; el que toca
	ld a,(hl)			;a642
	pop hl			;a643
	cp l			;a644
	jp nz,saca_sigue		;a645   ; saca_sigue: No es
	ld l,e			;a648
	ld h,000h		;a649   ; el indice, en 16 bits
	ld bc,0e107h		;a64b   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a64e   ; el que toca
	ld (hl),0ffh		;a64f
	ld a,001h		;a651   ; devuelve 1
	ret			;a653
saca_sigue:		; No es
	inc e			;a654
	jp saca_otro		;a655   ; saca_otro: Uno
saca_no:		; No estaba
	xor a			;a658   ; devuelve 0
	ret			;a659
marca_grupo:		; Un cursor al lado de cada uno de los del grupo
	ld e,000h		;a65a
	ld a,e			;a65c
marca_grupo_uno:		; Uno
	cp 004h		;a65d
	jp nc,marca_grupo_fin		;a65f   ; marca_grupo_fin: Ya
	ld l,a			;a662
	ld h,000h		;a663   ; el indice, en 16 bits
	ld bc,0e107h		;a665   ; 0xE107 que personaje es cada uno del grupo
	add hl,bc			;a668   ; el que toca
	push af			;a669
	ld a,(hl)			;a66a
	cp 0ffh		;a66b   ; FFh: no hay, o se acaba
	jp z,marca_sigue		;a66d   ; marca_sigue: El siguiente
	push de			;a670
	push af			;a671
	call 06deah		;a672   ; b01 cursor_nuevo: El cursor aun no esta puesto
	pop af			;a675
	ld b,00ah		;a676
	push af			;a678
	call 065fdh		;a679   ; b01 divide_8: A entre B
	ld a,b			;a67c
	add a,a			;a67d
	inc a			;a67e
	inc a			;a67f
	ld e,a			;a680
	pop af			;a681
	cp 00ah		;a682
	jp c,marca_izquierda		;a684   ; marca_izquierda: A la izquierda
	ld hl,00012h		;a687
	jp marca_pon		;a68a   ; marca_pon: Lo pone
marca_izquierda:		; A la izquierda
	ld hl,00003h		;a68d
marca_pon:		; Lo pone
	ld a,l			;a690
	call 06df7h		;a691   ; b01 pon_cursor_menu: El cursor que gira, en la columna A y la fila E
	pop de			;a694
	inc e			;a695
marca_sigue:		; El siguiente
	pop af			;a696
	inc a			;a697
	jp marca_grupo_uno		;a698   ; marca_grupo_uno: Uno
marca_grupo_fin:		; Ya
	ld a,e			;a69b
	ret			;a69c
elige_personaje:		; Elige de la lista: A = 0 uno, A = 1 marca hasta cuatro
	push bc			;a69d
	ld (0ead7h),a		;a69e   ; 0xEAD7 0 elige uno, 1 marca varios
elige_personaje_suelta:		; Que suelte los botones
	call 08145h		;a6a1   ; b02 boton: El primer boton
	or a			;a6a4   ; que ha dicho?
	jp nz,elige_personaje_suelta		;a6a5   ; elige_personaje_suelta: Que suelte los botones
	call 08165h		;a6a8   ; b02 boton_no: El segundo boton
	or a			;a6ab   ; que ha dicho?
	jp nz,elige_personaje_suelta		;a6ac   ; elige_personaje_suelta: Que suelte los botones
	call 06deah		;a6af   ; b01 cursor_nuevo: El cursor aun no esta puesto
	xor a			;a6b2
	ld (0eadbh),a		;a6b3   ; 0xEADB fila
	ld (0eadah),a		;a6b6   ; 0xEADA columna
elige_personaje_mira:		; La fila 10 es "fin"
	ld a,(0eadbh)		;a6b9   ; 0xEADB fila
	cp 00ah		;a6bc   ; compara con 10
	jp nz,elige_personaje_boton		;a6be   ; elige_personaje_boton: Un boton?
	call 08145h		;a6c1   ; b02 boton: El primer boton
	or a			;a6c4   ; que ha dicho?
	jp z,elige_personaje_sube		;a6c5   ; elige_personaje_sube: De "fin" a la lista
	ld a,(0ead7h)		;a6c8   ; 0xEAD7 0 elige uno, 1 marca varios
	or a			;a6cb   ; es cero?
	jp z,elige_personaje_fin		;a6cc   ; elige_personaje_fin: FFh
	call cuantos_en_grupo		;a6cf   ; cuantos_en_grupo: Cuantos hay en el grupo
	cp 004h		;a6d2   ; compara con 4
	jp nz,elige_personaje_cursor		;a6d4   ; elige_personaje_cursor: El cursor
elige_personaje_fin:		; FFh: fin
	ld a,0ffh		;a6d7
	jp elige_personaje_sale		;a6d9   ; elige_personaje_sale: Suelta la pila
elige_personaje_sube:		; De "fin" a la lista
	call 07bcah		;a6dc   ; b01 rumbo_repite: El rumbo, con repeticion a los 13 cuadros
	cp 007h		;a6df   ; compara con 7
	jp z,elige_personaje_9		;a6e1   ; elige_personaje_9: A la ultima
	cp 008h		;a6e4
	jp z,elige_personaje_9		;a6e6   ; elige_personaje_9: A la ultima
	dec a			;a6e9   ; era 1?
	jp nz,elige_personaje_cursor		;a6ea   ; elige_personaje_cursor: El cursor
elige_personaje_9:		; A la ultima
	ld a,009h		;a6ed
	ld (0eadbh),a		;a6ef   ; 0xEADB fila
	jp elige_personaje_cursor		;a6f2   ; elige_personaje_cursor: El cursor
elige_personaje_boton:		; Un boton?
	call 08145h		;a6f5   ; b02 boton: El primer boton
	ld (0ead9h),a		;a6f8   ; 0xEAD9 el boton
	or a			;a6fb
	jp nz,elige_personaje_cual		;a6fc   ; elige_personaje_cual: Cual es
	ld a,(0ead7h)		;a6ff   ; 0xEAD7 0 elige uno, 1 marca varios
	or a			;a702   ; es cero?
	jp z,elige_personaje_mueve		;a703   ; elige_personaje_mueve: El mando
	call 08165h		;a706   ; b02 boton_no: El segundo boton
	or a			;a709   ; que ha dicho?
	jp z,elige_personaje_mueve		;a70a   ; elige_personaje_mueve: El mando
elige_personaje_cual:		; Cual es
	ld a,(0eadah)		;a70d   ; 0xEADA columna
	add a,a			;a710
	ld b,a			;a711
	add a,a			;a712   ; x2
	add a,a			;a713   ; x4
	add a,b			;a714
	ld hl,(0eadbh)		;a715   ; 0xEADB fila
	add a,l			;a718
	ld (0eadch),a		;a719   ; 0xEADC personaje elegido
	ld e,a			;a71c
	ld a,(0e256h)		;a71d   ; 0xE256 partida en curso (0 a 2)
	call 064a4h		;a720   ; b01 hay_personaje: Si el personaje E de la partida A existe
	or a			;a723   ; que ha dicho?
	jp z,elige_personaje_cursor		;a724   ; no hay nadie ahi
	ld a,(0ead9h)		;a727   ; 0xEAD9 el boton
	or a			;a72a   ; es cero?
	jp z,elige_personaje_saca		;a72b   ; elige_personaje_saca: Fuera del grupo, con el segundo boton
	ld a,(0ead7h)		;a72e   ; 0xEAD7 0 elige uno, 1 marca varios
	or a			;a731   ; es cero?
	jp nz,elige_personaje_mete		;a732   ; elige_personaje_mete: Al grupo
	ld a,(0eadch)		;a735   ; 0xEADC personaje elegido
	jp elige_personaje_sale		;a738   ; elige_personaje_sale: Suelta la pila
elige_personaje_mete:		; Al grupo
	ld a,(0eadch)		;a73b   ; 0xEADC personaje elegido
	call mete_en_grupo		;a73e   ; mete_en_grupo: Mete a A, si cabe y no estaba
	or a			;a741   ; que ha dicho?
	jp z,elige_personaje_cursor		;a742   ; elige_personaje_cursor: El cursor
	call marca_grupo		;a745   ; marca_grupo: Un cursor al lado de cada uno de los del grupo
	call 06deah		;a748   ; b01 cursor_nuevo: El cursor aun no esta puesto
	jp elige_personaje_cursor		;a74b   ; elige_personaje_cursor: El cursor
elige_personaje_saca:		; Fuera del grupo, con el segundo boton
	ld a,(0eadch)		;a74e   ; 0xEADC personaje elegido
	call saca_de_grupo		;a751   ; saca_de_grupo: Saca a A
	or a			;a754   ; que ha dicho?
	jp z,elige_personaje_cursor		;a755   ; elige_personaje_cursor: El cursor
	ld hl,00000h		;a758   ; un sitio de la pila
	add hl,sp			;a75b
	ld (hl),000h		;a75c
	ld hl,00001h		;a75e   ; un sitio de la pila
	add hl,sp			;a761
	ld (hl),0ffh		;a762
	ld c,0f1h		;a764
	push bc			;a766
	ld a,(0eadah)		;a767   ; 0xEADA columna
	ld b,00fh		;a76a
	call 06654h		;a76c   ; b01 multiplica_8: A = A * B
	add a,003h		;a76f
	ld e,a			;a771
	ld a,(0eadbh)		;a772   ; 0xEADB fila
	add a,a			;a775
	inc a			;a776
	inc a			;a777
	ld c,a			;a778
	ld hl,00002h		;a779   ; un sitio de la pila
	add hl,sp			;a77c
	call 05b2ah		;a77d   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a780
	call 06deah		;a781   ; b01 cursor_nuevo: El cursor aun no esta puesto
	jp elige_personaje_cursor		;a784   ; elige_personaje_cursor: El cursor
elige_personaje_mueve:		; El mando
	call 07bcah		;a787   ; b01 rumbo_repite: El rumbo, con repeticion a los 13 cuadros
	ld (0ead8h),a		;a78a   ; 0xEAD8 el rumbo
	sub 003h		;a78d
	cp 003h		;a78f
	jp nc,elige_personaje_izq		;a791   ; elige_personaje_izq: A la izquierda
	ld a,(0eadah)		;a794   ; 0xEADA columna
	dec a			;a797   ; era 1?
	jp nz,elige_personaje_no_fin		;a798   ; elige_personaje_no_fin: No va a "fin"
	ld a,(0eadbh)		;a79b   ; 0xEADB fila
	cp 009h		;a79e   ; compara con 9
	jp nz,elige_personaje_no_fin		;a7a0   ; elige_personaje_no_fin: No va a "fin"
	ld a,00ah		;a7a3
	ld (0eadbh),a		;a7a5   ; 0xEADB fila
	jp elige_personaje_cursor		;a7a8   ; elige_personaje_cursor: El cursor
elige_personaje_no_fin:		; No va a "fin"
	ld a,(0ead8h)		;a7ab   ; 0xEAD8 el rumbo
	cp 003h		;a7ae   ; compara con 3
	jp nz,elige_personaje_baja		;a7b0   ; elige_personaje_baja: Abajo
	ld a,001h		;a7b3
	ld (0eadah),a		;a7b5   ; 0xEADA columna
	jp elige_personaje_cursor		;a7b8   ; elige_personaje_cursor: El cursor
elige_personaje_baja:		; Abajo
	cp 005h		;a7bb
	jp nz,elige_personaje_cursor		;a7bd   ; elige_personaje_cursor: El cursor
	ld a,(0eadbh)		;a7c0   ; 0xEADB fila
	cp 009h		;a7c3   ; compara con 9
	jp nc,elige_personaje_cursor		;a7c5   ; elige_personaje_cursor: El cursor
	inc a			;a7c8
	ld (0eadbh),a		;a7c9   ; 0xEADB fila
	jp elige_personaje_cursor		;a7cc   ; elige_personaje_cursor: El cursor
elige_personaje_izq:		; A la izquierda
	ld a,(0ead8h)		;a7cf   ; 0xEAD8 el rumbo
	cp 007h		;a7d2   ; compara con 7
	jp nz,elige_personaje_arriba		;a7d4   ; elige_personaje_arriba: Arriba
	xor a			;a7d7
	ld (0eadah),a		;a7d8   ; 0xEADA columna
	jp elige_personaje_cursor		;a7db   ; elige_personaje_cursor: El cursor
elige_personaje_arriba:		; Arriba
	dec a			;a7de   ; era 1?
	jp nz,elige_personaje_cursor		;a7df   ; elige_personaje_cursor: El cursor
	ld a,(0eadbh)		;a7e2   ; 0xEADB fila
	or a			;a7e5   ; es cero?
	jp z,elige_personaje_cursor		;a7e6   ; elige_personaje_cursor: El cursor
	dec a			;a7e9
	ld (0eadbh),a		;a7ea   ; 0xEADB fila
elige_personaje_cursor:		; El cursor
	ld a,(0eadbh)		;a7ed   ; 0xEADB fila
	ld (0eadbh),a		;a7f0   ; 0xEADB fila
	add a,a			;a7f3
	inc a			;a7f4
	inc a			;a7f5
	ld e,a			;a7f6
	push de			;a7f7
	ld a,(0eadbh)		;a7f8   ; 0xEADB fila
	cp 00ah		;a7fb   ; compara con 10
	jp nz,elige_personaje_lista		;a7fd   ; elige_personaje_lista: En la lista
	ld hl,00005h		;a800
	jp elige_personaje_pon		;a803   ; elige_personaje_pon: Lo pone
elige_personaje_lista:		; En la lista
	ld hl,00003h		;a806
elige_personaje_pon:		; Lo pone
	push hl			;a809
	ld a,(0eadah)		;a80a   ; 0xEADA columna
	ld b,00fh		;a80d
	call 06654h		;a80f   ; b01 multiplica_8: A = A * B
	pop hl			;a812
	add a,l			;a813
	pop de			;a814
	call 06df7h		;a815   ; b01 pon_cursor_menu: El cursor que gira, en la columna A y la fila E
	jp elige_personaje_mira		;a818   ; elige_personaje_mira: La fila 10 es "fin"
elige_personaje_sale:		; Suelta la pila
	pop bc			;a81b
	ret			;a81c

; ----------------------------------------------------------------------
; DATOS t_menu_personajes: Las cinco opciones: ver, crear, borrar, formar el
;   grupo y volver
;   0xa81d..0xa857  (58 bytes)
DATA_t_menu_personajes:
	defb 04ah,073h,06ah,04bh,053h,07bh,02dh,020h,029h,0fdh,04ah,073h,06ah,04bh,053h,07bh	; a81d  JsjKS{- ).JsjKS{
	defb 02dh,012h,008h,029h,0fdh,04ah,073h,06ah,04bh,053h,07bh,02dh,009h,00dh,0fdh,05dh	; a82d  -..).JsjKS{-...]
	defb 0fch,07bh,056h,077h,07bh,02dh,01dh,02eh,00eh,002h,00dh,029h,0fdh,01fh,004h,019h	; a83d  .{Vw{-.....)....
	defb 006h,0fbh,022h,02eh,016h,023h,014h,0fbh,029h,0ffh	; a84d  .."..#..).

; ======================================================================
; CODIGO 0xa857..0xa894  (61 bytes)
; ======================================================================


pregunta_personajes:		; El menu de las cinco
	ld de,0140ch		;a857
	ld hl,00608h		;a85a
	call 054b5h		;a85d   ; ventana: Dibuja una ventana
	ld c,0f1h		;a860
	push bc			;a862
	ld c,00ah		;a863
	ld e,00ah		;a865
	ld hl,0a81dh		;a867
	call 05b2ah		;a86a   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a86d
	call pon_oficios		;a86e   ; pon_oficios: Los once, andando en tres filas
	ld bc,00000h		;a871
	push bc			;a874
	ld bc,00100h		;a875
	push bc			;a878
	ld bc,00100h		;a879
	push bc			;a87c
	ld c,000h		;a87d
	push bc			;a87f
	ld c,005h		;a880
	ld e,005h		;a882
	ld hl,0080ah		;a884
	call 074a0h		;a887   ; b01 menu: Un menu con cursor
	pop bc			;a88a   ; suelta lo que se le ha pasado por la pila
	pop bc			;a88b
	pop bc			;a88c
	pop bc			;a88d
	push af			;a88e
	call 053b6h		;a88f   ; borra_pagina: Rellena de negro la SCREEN 5
	pop af			;a892
	ret			;a893

; ----------------------------------------------------------------------
; DATOS t_menu_crear: Las tres maneras: crear, elegir uno hecho y volver
;   0xa894..0xa8c3  (47 bytes)
DATA_t_menu_crear:
	defb 04ah,073h,06ah,04bh,053h,07bh,02dh,012h,008h,029h,0fdh,045h,07bh,04fh,0fbh,07bh	; a894  JsjKS{-..).E{O.{
	defb 066h,07bh,057h,0fbh,013h,0fbh,04ah,073h,06ah,04bh,053h,07bh,02dh,004h,027h,01ch	; a8a4  f{W...JsjKS{-.'.
	defb 0fbh,0fdh,01fh,004h,019h,006h,0fbh,022h,02eh,016h,023h,014h,0fbh,029h,0ffh	; a8b4  ......."..#..).

; ======================================================================
; CODIGO 0xa8c3..0xa92b  (104 bytes)
; ======================================================================


crear_personajes:		; Crear
	ld de,01808h		;a8c3
	ld hl,0040ah		;a8c6
	call 054b5h		;a8c9   ; ventana: Dibuja una ventana
	ld c,0f1h		;a8cc
	push bc			;a8ce
	ld c,00ch		;a8cf
	ld e,008h		;a8d1
	ld hl,0a894h		;a8d3
	call 05b2ah		;a8d6   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;a8d9
	call pon_oficios		;a8da   ; pon_oficios: Los once, andando en tres filas
	ld bc,00000h		;a8dd
	push bc			;a8e0
	ld bc,00100h		;a8e1
	push bc			;a8e4
	ld bc,00100h		;a8e5
	push bc			;a8e8
	ld c,000h		;a8e9
	push bc			;a8eb
	ld c,003h		;a8ec
	ld e,003h		;a8ee
	ld hl,0060ch		;a8f0
	call 074a0h		;a8f3   ; b01 menu: Un menu con cursor
	pop bc			;a8f6   ; suelta lo que se le ha pasado por la pila
	pop bc			;a8f7
	pop bc			;a8f8
	pop bc			;a8f9
	push af			;a8fa
	call 053b6h		;a8fb   ; borra_pagina: Rellena de negro la SCREEN 5
	pop af			;a8fe
	cp 002h		;a8ff
	jp nz,crear_cual		;a901   ; crear_cual: A mano o de los hechos
	xor a			;a904   ; devuelve 0
	ret			;a905
crear_cual:		; A mano o de los hechos
	push af			;a906
	call cuantos_personajes		;a907   ; cuantos_personajes: Cuantos tiene la partida
	ld l,a			;a90a
	pop af			;a90b
	dec a			;a90c   ; era 1?
	jp nz,crear_a_mano		;a90d   ; crear_a_mano: A mano, si queda sitio
	ld a,l			;a910
	cp 011h		;a911
	jp nc,crear_personajes		;a913   ; crear_personajes: Crear
	call crear_facil		;a916   ; con 17 o mas no caben cuatro
	ld a,001h		;a919   ; devuelve 1
	ret			;a91b
crear_a_mano:		; A mano, si queda sitio
	ld a,l			;a91c
	cp 014h		;a91d
	jp nc,crear_personajes		;a91f   ; crear_personajes: Crear
	ld hl,0e12ah		;a922   ; 0xE12A personaje 1
	call crear_uno		;a925   ; crear_uno: Raza, oficio, atributos y nombre
	jp crear_personajes		;a928   ; crear_personajes: Crear

; ----------------------------------------------------------------------
; DATOS t_pide_nombre: "Escribe el nombre del personaje"
;   0xa92b..0xa93a  (15 bytes)
DATA_t_pide_nombre:
	defb 04ah,073h,06ah,04bh,053h,07bh,019h,015h,01fh,004h,014h,003h,02bh,008h,0ffh	; a92b  JsjKS{......+..

; ======================================================================
; CODIGO 0xa93a..0xa96c  (50 bytes)
; ======================================================================


pide_nombre:		; Su retrato y el nombre
	push bc			;a93a
	push bc			;a93b
	push bc			;a93c
	push bc			;a93d
	ld a,008h		;a93e
	push hl			;a940
	call 07a3ch		;a941   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld a,001h		;a944
	call 07ba8h		;a946   ; b01 pon_colores: De golpe
	pop hl			;a949
	push hl			;a94a
	ld bc,00007h		;a94b
	add hl,bc			;a94e
	ld c,(hl)			;a94f
	ld e,000h		;a950   ; el retrato
	ld a,0a0h		;a952
	call 08104h		;a954   ; b02 pon_retrato: Copia el retrato del oficio C a la pantalla
	pop hl			;a957
	ld de,0a92bh		;a958
	call escribe_nombre		;a95b   ; escribe_nombre: Escribe un nombre de hasta cinco letras, eligiendolas
	xor a			;a95e
	call 07a3ch		;a95f   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld a,001h		;a962
	call 07ba8h		;a964   ; b01 pon_colores: De golpe
	pop bc			;a967   ; suelta lo que se le ha pasado por la pila
	pop bc			;a968
	pop bc			;a969
	pop bc			;a96a
	ret			;a96b

; ----------------------------------------------------------------------
; DATOS t_titulo_crear: "Creacion de personaje"
;   0xa96c..0xa977  (11 bytes)
DATA_t_titulo_crear:
	defb 04ah,073h,06ah,04bh,053h,07bh,00bh,008h,00eh,002h,0ffh	; a96c  JsjKS{.....

; ----------------------------------------------------------------------
; DATOS t_menu_raza: Las cinco razas
;   0xa977..0xa999  (34 bytes)
DATA_t_menu_raza:
	defb 00ch,031h,00fh,0fbh,008h,0fdh,01bh,014h,0fdh,026h,003h,00eh,002h,0fdh,009h,023h	; a977  .1.......&.....#
	defb 019h,00fh,0fbh,008h,0fdh,00ah,01bh,0fbh,014h,00fh,0fbh,008h,0fdh,01fh,00fh,0fbh	; a987  ................
	defb 008h,0ffh	; a997

; ----------------------------------------------------------------------
; DATOS t_menu_oficio: Los once oficios
;   0xa999..0xa9ee  (85 bytes)
DATA_t_menu_oficio:
	defb 000h,000h,000h,00ch,032h,008h,007h,0fbh,032h,003h,000h,000h,0fdh,00eh,02eh,00ch	; a999  ....2...2.......
	defb 000h,000h,000h,000h,00ch,00ch,0fbh,02eh,0fdh,04fh,050h,053h,07bh,000h,000h,000h	; a9a9  .........OPS{...
	defb 01fh,00ch,0fbh,032h,0fdh,01fh,00ch,0fbh,031h,012h,00ch,000h,000h,00fh,003h,028h	; a9b9  ...2....1......(
	defb 032h,0fdh,014h,003h,00fh,0fbh,008h,000h,000h,000h,006h,006h,0fbh,008h,00ch,030h	; a9c9  2..............0
	defb 0fdh,007h,00ch,000h,000h,000h,000h,000h,06dh,071h,04fh,0fbh,073h,07bh,0fdh,00bh	; a9d9  ........mqO.s{..
	defb 02eh,00fh,0fbh,008h,0ffh	; a9e9

; ----------------------------------------------------------------------
; DATOS t_menu_atributos: Los cuatro atributos y los 50 puntos
;   0xa9ee..0xaa21  (51 bytes)
DATA_t_menu_atributos:
	defb 019h,003h,028h,032h,008h,000h,000h,012h,026h,00bh,000h,007h,026h,003h,00bh,000h	; a9ee  ..(2....&...&...
	defb 01fh,028h,032h,008h,000h,01eh,003h,028h,007h,0fdh,000h,000h,03dh,038h,000h,000h	; a9fe  .(2....(....=8..
	defb 000h,038h,038h,000h,000h,000h,038h,038h,000h,000h,000h,038h,038h,000h,000h,000h	; aa0e  .88...88...88...
	defb 038h,038h,0ffh	; aa1e

; ----------------------------------------------------------------------
; DATOS t_asi: "Lo creo asi?"
;   0xaa21..0xaa33  (18 bytes)
DATA_t_asi:
	defb 00ah,02ah,013h,042h,012h,008h,028h,01fh,00dh,026h,000h,01ah,002h,000h,002h,002h	; aa21  .*.B..(..&......
	defb 004h,0ffh	; aa31

; ======================================================================
; CODIGO 0xaa33..0xac60  (557 bytes)
; ======================================================================


crear_uno:		; Raza, oficio, atributos y nombre
	ld (0eaddh),hl		;aa33   ; 0xEADD la ficha
	push hl			;aa36
crear_uno_empieza:		; Desde cero
	call 053c7h		;aa37   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	ld hl,(0eaddh)		;aa3a   ; 0xEADD la ficha
	ld (0eaddh),hl		;aa3d   ; 0xEADD la ficha
	push hl			;aa40
	call personaje_nuevo		;aa41   ; personaje_nuevo: La ficha de un personaje nuevo
	ld c,0f1h		;aa44
	push bc			;aa46
	ld c,002h		;aa47
	ld e,007h		;aa49
	ld hl,0a96ch		;aa4b
	call 05b2ah		;aa4e   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;aa51
	ld de,0080ch		;aa52
	ld hl,00204h		;aa55
	call 054b5h		;aa58   ; ventana: Dibuja una ventana
	ld c,0f1h		;aa5b
	push bc			;aa5d
	ld c,004h		;aa5e
	ld e,004h		;aa60
	ld hl,0a977h		;aa62
	call 05b2ah		;aa65   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;aa68
	ld bc,00000h		;aa69
	push bc			;aa6c
	ld bc,00100h		;aa6d
	push bc			;aa70
	ld bc,00000h		;aa71
	push bc			;aa74
	ld c,000h		;aa75
	push bc			;aa77
	ld c,005h		;aa78
	ld e,005h		;aa7a
	ld hl,00306h		;aa7c
	call 074a0h		;aa7f   ; b01 menu: Un menu con cursor
	pop bc			;aa82   ; suelta lo que se le ha pasado por la pila
	pop bc			;aa83
	pop bc			;aa84
	pop bc			;aa85
	ld hl,(0eaddh)		;aa86   ; 0xEADD la ficha
	push hl			;aa89
	ld bc,00006h		;aa8a   ; la raza
	add hl,bc			;aa8d
	ld (hl),a			;aa8e
	ld de,0100eh		;aa8f
	ld hl,00804h		;aa92
	call 054b5h		;aa95   ; ventana: Dibuja una ventana
	ld c,0f1h		;aa98
	push bc			;aa9a
	ld c,004h		;aa9b
	ld e,00ah		;aa9d
	ld hl,0a999h		;aa9f
	call 05b2ah		;aaa2   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;aaa5
	ld bc,00000h		;aaa6
	push bc			;aaa9
	ld bc,00100h		;aaaa
	push bc			;aaad
	ld bc,00000h		;aaae
	push bc			;aab1
	ld c,007h		;aab2
	push bc			;aab4
	ld c,00bh		;aab5
	ld e,006h		;aab7
	ld hl,00906h		;aab9
	call 074a0h		;aabc   ; b01 menu: Un menu con cursor
	pop bc			;aabf   ; suelta lo que se le ha pasado por la pila
	pop bc			;aac0
	pop bc			;aac1
	pop bc			;aac2
	pop hl			;aac3
	ld bc,00007h		;aac4   ; el oficio
	add hl,bc			;aac7
	ld (hl),a			;aac8
	ld de,01c04h		;aac9
	ld hl,00213h		;aacc
	call 054b5h		;aacf   ; ventana: Dibuja una ventana
	ld c,0f1h		;aad2
	push bc			;aad4
	ld c,013h		;aad5
	ld e,004h		;aad7
	ld hl,0a9eeh		;aad9
	call 05b2ah		;aadc   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;aadf
	pop hl			;aae0   ; los atributos
	call reparte_puntos		;aae1   ; reparte_puntos: 50 puntos entre los cuatro, de cinco en cinco y hasta 25
	ld c,0f1h		;aae4
	push bc			;aae6
	ld c,017h		;aae7
	ld e,00ch		;aae9
	ld hl,0aa21h		;aaeb
	call 05b2ah		;aaee   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;aaf1
	ld c,000h		;aaf2
	push bc			;aaf4
	ld c,000h		;aaf5
	ld e,001h		;aaf7
	ld hl,01617h		;aaf9
	call elige_si_no		;aafc   ; se queda asi
	pop bc			;aaff
	push af			;ab00
	call 053b6h		;ab01   ; borra_pagina: Rellena de negro la SCREEN 5
	pop af			;ab04
	or a			;ab05
	jp z,crear_uno_empieza		;ab06   ; la magia
	pop hl			;ab09
	push hl			;ab0a
	call 070aah		;ab0b   ; b01 calcula_magia: La magia maxima, de la inteligencia y la sabiduria segun el oficio
	pop hl			;ab0e
	push hl			;ab0f
	call pide_nombre		;ab10   ; el nombre
	pop de			;ab13
	ld a,(0e256h)		;ab14   ; 0xE256 partida en curso (0 a 2)
	call apunta_personaje		;ab17   ; y a la SRAM
	ret			;ab1a
reparte_puntos:		; 50 puntos entre los cuatro, de cinco en cinco y hasta 25
	push bc			;ab1b
	push bc			;ab1c
	ld (0eadfh),hl		;ab1d   ; 0xEADF la ficha
reparte_suelta:		; Que suelte el boton
	call 08145h		;ab20   ; b02 boton: El primer boton
	or a			;ab23   ; que ha dicho?
	jp nz,reparte_suelta		;ab24   ; reparte_suelta: Que suelte el boton
	call 06deah		;ab27   ; b01 cursor_nuevo: El cursor aun no esta puesto
	xor a			;ab2a
	ld (0eae2h),a		;ab2b   ; 0xEAE2 atributo
	ld a,032h		;ab2e
	ld (0eae1h),a		;ab30   ; 0xEAE1 puntos por repartir
	xor a			;ab33
	ld hl,00003h		;ab34   ; un sitio de la pila
	add hl,sp			;ab37
	ld (hl),a			;ab38   ; lo guarda ahi
	ld hl,00002h		;ab39   ; un sitio de la pila
	add hl,sp			;ab3c
	ld (hl),a			;ab3d   ; lo guarda ahi
	ld hl,00001h		;ab3e   ; un sitio de la pila
	add hl,sp			;ab41
	ld (hl),a			;ab42   ; lo guarda ahi
	ld hl,00000h		;ab43   ; un sitio de la pila
	add hl,sp			;ab46
	ld (hl),a			;ab47   ; lo guarda ahi
reparte_vuelta:		; Una vuelta
	call 08145h		;ab48   ; b02 boton: El primer boton
	or a			;ab4b   ; que ha dicho?
	jp z,reparte_mando		;ab4c   ; reparte_mando: El mando
	ld a,(0eae1h)		;ab4f   ; 0xEAE1 puntos por repartir
	or a			;ab52   ; es cero?
	jp nz,reparte_cursor		;ab53   ; el boton solo vale con los 50 puestos
	ld hl,(0eadfh)		;ab56   ; 0xEADF la ficha
	ld bc,00008h		;ab59
	add hl,bc			;ab5c
	ex de,hl			;ab5d
	ld bc,00004h		;ab5e
	ld hl,00000h		;ab61   ; un sitio de la pila
	add hl,sp			;ab64   ; los cuatro, a la ficha
	call 044aeh		;ab65   ; copia: LDIR
	jp reparte_fin		;ab68   ; reparte_fin: Suelta la pila
reparte_mando:		; El mando
	call 07bcah		;ab6b   ; b01 rumbo_repite: El rumbo, con repeticion a los 13 cuadros
	or a			;ab6e   ; que ha dicho?
	jp z,reparte_cursor		;ab6f   ; reparte_cursor: El cursor
	cp 003h		;ab72
	jp nz,reparte_izquierda		;ab74   ; reparte_izquierda: A la izquierda
	ld a,(0eae2h)		;ab77   ; 0xEAE2 atributo
	cp 003h		;ab7a   ; compara con 3
	jp nc,reparte_cursor		;ab7c   ; reparte_cursor: El cursor
	inc a			;ab7f
	ld (0eae2h),a		;ab80   ; 0xEAE2 atributo
	jp reparte_cursor		;ab83   ; reparte_cursor: El cursor
reparte_izquierda:		; A la izquierda
	cp 007h		;ab86
	jp nz,reparte_arriba		;ab88   ; reparte_arriba: Arriba
	ld a,(0eae2h)		;ab8b   ; 0xEAE2 atributo
	or a			;ab8e   ; es cero?
	jp z,reparte_cursor		;ab8f   ; reparte_cursor: El cursor
	dec a			;ab92
	ld (0eae2h),a		;ab93   ; 0xEAE2 atributo
	jp reparte_cursor		;ab96   ; reparte_cursor: El cursor
reparte_arriba:		; Arriba: cinco mas
	cp 001h		;ab99
	jp nz,reparte_abajo		;ab9b   ; reparte_abajo: Abajo
	ld a,(0eae1h)		;ab9e   ; 0xEAE1 puntos por repartir
	or a			;aba1   ; es cero?
	jp z,reparte_cursor		;aba2   ; reparte_cursor: El cursor
	ld hl,0eae2h		;aba5   ; 0xEAE2 atributo
	ld e,(hl)			;aba8
	ld c,e			;aba9
	ld b,000h		;abaa   ; en 16 bits
	ld hl,00000h		;abac   ; un sitio de la pila
	add hl,sp			;abaf
	add hl,bc			;abb0
	ld a,(hl)			;abb1
	cp 019h		;abb2
	jp nc,reparte_cursor		;abb4   ; reparte_cursor: El cursor
	ld c,0f1h		;abb7
	push bc			;abb9
	ld c,015h		;abba
	push bc			;abbc
	ld c,e			;abbd
	ld b,000h		;abbe   ; en 16 bits
	ld hl,00004h		;abc0   ; un sitio de la pila
	add hl,sp			;abc3
	add hl,bc			;abc4
	ld a,(hl)			;abc5
	add a,005h		;abc6
	ld (hl),a			;abc8
	ld l,a			;abc9
	ld h,000h		;abca   ; el indice, en 16 bits
	ld a,e			;abcc
	ld b,a			;abcd
	add a,a			;abce   ; x2
	add a,a			;abcf   ; x4
	add a,b			;abd0
	add a,00bh		;abd1
	ld c,a			;abd3
	ld e,002h		;abd4
	call 05d6bh		;abd6   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;abd9
	pop bc			;abda
	ld c,0f1h		;abdb
	push bc			;abdd
	ld c,015h		;abde
	push bc			;abe0
	ld a,(0eae1h)		;abe1   ; 0xEAE1 puntos por repartir
	sub 005h		;abe4
	ld (0eae1h),a		;abe6   ; 0xEAE1 puntos por repartir
	ld l,a			;abe9
	ld h,000h		;abea   ; el indice, en 16 bits
	ld e,002h		;abec
	ld c,006h		;abee
	call 05d6bh		;abf0   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;abf3
	pop bc			;abf4
	jp reparte_cursor		;abf5   ; reparte_cursor: El cursor
reparte_abajo:		; Abajo: cinco menos
	cp 005h		;abf8
	jp nz,reparte_cursor		;abfa   ; reparte_cursor: El cursor
	ld hl,0eae2h		;abfd   ; 0xEAE2 atributo
	ld e,(hl)			;ac00
	ld c,e			;ac01
	ld b,000h		;ac02   ; en 16 bits
	ld hl,00000h		;ac04   ; un sitio de la pila
	add hl,sp			;ac07
	add hl,bc			;ac08
	ld a,(hl)			;ac09
	or a			;ac0a   ; es cero?
	jp z,reparte_cursor		;ac0b   ; reparte_cursor: El cursor
	ld c,0f1h		;ac0e
	push bc			;ac10
	ld c,015h		;ac11
	push bc			;ac13
	ld c,e			;ac14
	ld b,000h		;ac15   ; en 16 bits
	ld hl,00004h		;ac17   ; un sitio de la pila
	add hl,sp			;ac1a
	add hl,bc			;ac1b
	ld a,(hl)			;ac1c
	sub 005h		;ac1d
	ld (hl),a			;ac1f
	ld l,a			;ac20
	ld h,000h		;ac21   ; el indice, en 16 bits
	ld a,e			;ac23
	ld b,a			;ac24
	add a,a			;ac25   ; x2
	add a,a			;ac26   ; x4
	add a,b			;ac27
	add a,00bh		;ac28
	ld c,a			;ac2a
	ld e,002h		;ac2b
	call 05d6bh		;ac2d   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;ac30
	pop bc			;ac31
	ld c,0f1h		;ac32
	push bc			;ac34
	ld c,015h		;ac35
	push bc			;ac37
	ld a,(0eae1h)		;ac38   ; 0xEAE1 puntos por repartir
	add a,005h		;ac3b
	ld (0eae1h),a		;ac3d   ; 0xEAE1 puntos por repartir
	ld l,a			;ac40
	ld h,000h		;ac41   ; el indice, en 16 bits
	ld e,002h		;ac43
	ld c,006h		;ac45
	call 05d6bh		;ac47   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;ac4a
	pop bc			;ac4b
reparte_cursor:		; El cursor
	ld a,(0eae2h)		;ac4c   ; 0xEAE2 atributo
	ld b,a			;ac4f
	add a,a			;ac50   ; x2
	add a,a			;ac51   ; x4
	add a,b			;ac52
	add a,00ah		;ac53
	ld e,015h		;ac55
	call 06df7h		;ac57   ; b01 pon_cursor_menu: El cursor que gira, en la columna A y la fila E
	jp reparte_vuelta		;ac5a   ; reparte_vuelta: Una vuelta
reparte_fin:		; Suelta la pila
	pop bc			;ac5d
	pop bc			;ac5e
	ret			;ac5f

; ----------------------------------------------------------------------
; DATOS t_nombres_faciles: Las razas y los oficios, sueltos
;   0xac60..0xacb8  (88 bytes)
DATA_t_nombres_faciles:
	defb 01bh,014h,0ffh,026h,003h,00eh,002h,0ffh,009h,023h,019h,00fh,0fbh,008h,0ffh,00ah	; ac60  ...&.....#......
	defb 01bh,0fbh,014h,00fh,0fbh,008h,0ffh,01fh,00fh,0fbh,008h,0ffh,00eh,02eh,00ch,0ffh	; ac70  ................
	defb 04fh,050h,053h,07bh,0ffh,01fh,00ch,0fbh,031h,012h,00ch,0ffh,014h,003h,00fh,0fbh	; ac80  OPS{....1.......
	defb 008h,0ffh,007h,00ch,0ffh,00bh,02eh,00fh,0fbh,008h,0ffh,00ch,00ch,0fbh,02eh,0ffh	; ac90  ................
	defb 01fh,00ch,0fbh,032h,0ffh,00fh,003h,028h,032h,0ffh,006h,006h,0fbh,008h,00ch,030h	; aca0  ...2...(2......0
	defb 0ffh,06dh,071h,04fh,0fbh,073h,07bh,0ffh	; acb0  .mqO.s{.

; ----------------------------------------------------------------------
; DATOS t_oficios_faciles: Donde esta cada oficio
;   0xacb8..0xacce  (22 bytes)
DATA_t_oficios_faciles:
	defb 07ch,0ach	; acb8
	defb 080h,0ach	; acba
	defb 085h,0ach	; acbc
	defb 08ch,0ach	; acbe
	defb 092h,0ach	; acc0
	defb 095h,0ach	; acc2
	defb 09bh,0ach	; acc4
	defb 0a0h,0ach	; acc6
	defb 0a5h,0ach	; acc8
	defb 0aah,0ach	; acca
	defb 0b1h,0ach	; accc

; ----------------------------------------------------------------------
; DATOS t_razas_faciles: Y cada raza
;   0xacce..0xacd8  (10 bytes)
DATA_t_razas_faciles:
	defb 060h,0ach	; acce
	defb 063h,0ach	; acd0
	defb 068h,0ach	; acd2
	defb 06fh,0ach	; acd4
	defb 077h,0ach	; acd6

; ----------------------------------------------------------------------
; DATOS t_titulo_facil: "Elige personaje, modo facil"
;   0xacd8..0xacef  (23 bytes)
DATA_t_titulo_facil:
	defb 045h,07bh,04fh,0fbh,07bh,066h,07bh,057h,0fbh,013h,0fbh,04ah,073h,06ah,04bh,053h	; acd8  E{O.{f{W...JsjKS
	defb 07bh,02dh,004h,027h,01ch,0fbh,0ffh	; ace8

; ----------------------------------------------------------------------
; DATOS t_rotulos_facil: Los rotulos: oficio, raza y atributos
;   0xacef..0xad1a  (43 bytes)
DATA_t_rotulos_facil:
	defb 00ch,032h,008h,007h,0fbh,032h,003h,0fdh,00ch,031h,00fh,0fbh,008h,0fdh,019h,003h	; acef  .2...2...1......
	defb 028h,032h,008h,0fdh,000h,012h,026h,00bh,0fdh,000h,007h,026h,003h,00bh,0fdh,000h	; acff  (2....&....&....
	defb 01fh,028h,032h,008h,0fdh,000h,01eh,003h,028h,007h,0ffh	; ad0f  .(2.....(..

; ======================================================================
; CODIGO 0xad1a..0xadf2  (216 bytes)
; ======================================================================


crear_facil:		; Cuatro personajes de los once hechos, de dos en dos
	push bc			;ad1a
	push bc			;ad1b
	push bc			;ad1c
	call 053c7h		;ad1d   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	ld a,008h		;ad20
	call 07a3ch		;ad22   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld a,001h		;ad25
	call 07ba8h		;ad27   ; b01 pon_colores: De golpe
	call vacia_grupo		;ad2a   ; vacia_grupo: Los cuatro huecos, libres
	ld a,0ffh		;ad2d
	ld (0eae3h),a		;ad2f   ; 0xEAE3 el oficio que se ensena
	xor a			;ad32
	ld (0eae4h),a		;ad33   ; 0xEAE4 cuantos se han elegido
facil_otro:		; Otro
	ld a,(0eae4h)		;ad36   ; 0xEAE4 cuantos se han elegido
	cp 004h		;ad39   ; compara con 4
	jp nc,facil_apunta		;ad3b   ; facil_apunta: Los cuatro elegidos
	ld de,01610h		;ad3e
	ld hl,00408h		;ad41
	call 054b5h		;ad44   ; ventana: Dibuja una ventana
	ld c,0f1h		;ad47
	push bc			;ad49
	ld c,001h		;ad4a
	ld e,004h		;ad4c
	ld hl,0acd8h		;ad4e
	call 05b2ah		;ad51   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;ad54
	ld c,0f1h		;ad55
	push bc			;ad57
	ld c,00ah		;ad58
	ld e,00ch		;ad5a
	ld hl,0acefh		;ad5c
	call 05b2ah		;ad5f   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;ad62
	ld e,000h		;ad63
facil_dos:		; Dos en pantalla
	ld a,e			;ad65
	cp 002h		;ad66
	jp nc,facil_elige		;ad68   ; facil_elige: Cual de los dos
	push de			;ad6b
	ld a,(0eae3h)		;ad6c   ; 0xEAE3 el oficio que se ensena
	inc a			;ad6f
	ld (0eae3h),a		;ad70   ; 0xEAE3 el oficio que se ensena
	cp 00bh		;ad73   ; compara con 11
	jp c,facil_vuelta		;ad75   ; facil_vuelta: Detras del ultimo, el primero
	xor a			;ad78
	ld (0eae3h),a		;ad79   ; 0xEAE3 el oficio que se ensena
facil_vuelta:		; Detras del ultimo, el primero
	ld c,e			;ad7c
	ld b,000h		;ad7d   ; en 16 bits
	ld hl,00002h		;ad7f   ; un sitio de la pila
	add hl,sp			;ad82
	add hl,bc			;ad83
	ld (hl),a			;ad84
	call pinta_hecho		;ad85   ; pinta_hecho: Uno de los once
	pop de			;ad88
	inc e			;ad89
	jp facil_dos		;ad8a   ; facil_dos: Dos en pantalla
facil_elige:		; Cual de los dos; pasar pagina ensena otros
	ld bc,00000h		;ad8d
	push bc			;ad90
	ld bc,00100h		;ad91
	push bc			;ad94
	ld bc,00001h		;ad95
	push bc			;ad98
	ld c,00eh		;ad99
	push bc			;ad9b
	ld c,002h		;ad9c
	ld e,001h		;ad9e
	ld hl,0050ah		;ada0
	call 074a0h		;ada3   ; b01 menu: Un menu con cursor
	pop bc			;ada6   ; suelta lo que se le ha pasado por la pila
	pop bc			;ada7
	pop bc			;ada8
	pop bc			;ada9
	cp 0ffh		;adaa   ; FFh: no hay, o se acaba
	jp z,facil_otro		;adac   ; facil_otro: Otro
	ld c,a			;adaf
	ld b,000h		;adb0   ; en 16 bits
	ld hl,00000h		;adb2   ; un sitio de la pila
	add hl,sp			;adb5
	add hl,bc			;adb6
	ld b,(hl)			;adb7
	ld a,(0eae4h)		;adb8   ; 0xEAE4 cuantos se han elegido
	inc a			;adbb
	ld (0eae4h),a		;adbc   ; 0xEAE4 cuantos se han elegido
	dec a			;adbf
	ld l,a			;adc0
	ld h,000h		;adc1   ; el indice, en 16 bits
	ex de,hl			;adc3
	ld hl,00002h		;adc4   ; un sitio de la pila
	add hl,sp			;adc7
	add hl,de			;adc8
	ld (hl),b			;adc9
	jp facil_otro		;adca   ; facil_otro: Otro
facil_apunta:		; Los cuatro elegidos
	xor a			;adcd
facil_apunta_uno:		; Uno
	cp 004h		;adce
	jp nc,facil_fin		;add0   ; facil_fin: Suelta la pila
	inc a			;add3
	push af			;add4
	dec a			;add5
	ld l,a			;add6
	ld h,000h		;add7   ; el indice, en 16 bits
	ex de,hl			;add9
	ld hl,00004h		;adda   ; un sitio de la pila
	add hl,sp			;addd
	add hl,de			;adde
	ld a,(hl)			;addf
	ld de,0e12ah		;ade0   ; 0xE12A personaje 1
	call crea_hecho		;ade3   ; crea_hecho: Crea el oficio A de los hechos, y lo mete en el grupo
	pop af			;ade6
	jp facil_apunta_uno		;ade7   ; facil_apunta_uno: Uno
facil_fin:		; Suelta la pila
	xor a			;adea
	call 07a3ch		;adeb   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	pop bc			;adee
	pop bc			;adef
	pop bc			;adf0
	ret			;adf1

; ----------------------------------------------------------------------
; DATOS t_hechos: Los once hechos, siete bytes: dos letras, raza, fuerza,
;   destreza, inteligencia y sabiduria
;   0xadf2..0xae3f  (77 bytes)
DATA_t_hechos:
	defb 096h,08fh,002h,019h,00fh,005h,005h	; adf2
	defb 08fh,08ch,002h,005h,00fh,005h,019h	; adf9
	defb 096h,0a0h,004h,005h,00fh,019h,005h	; ae00
	defb 096h,09dh,002h,00fh,019h,005h,005h	; ae07
	defb 08fh,099h,003h,019h,00fh,005h,005h	; ae0e
	defb 096h,08bh,002h,019h,00fh,005h,005h	; ae15
	defb 096h,095h,001h,019h,00fh,005h,005h	; ae1c
	defb 08fh,092h,004h,005h,019h,005h,00fh	; ae23
	defb 096h,08dh,003h,005h,005h,014h,014h	; ae2a
	defb 096h,08ah,001h,005h,014h,014h,005h	; ae31
	defb 096h,09bh,000h,019h,00fh,005h,005h	; ae38

; ----------------------------------------------------------------------
; DATOS t_letra_raza: La letra de cada raza: H, E, D, B y F
;   0xae3f..0xae44  (5 bytes)
DATA_t_letra_raza:
	defb 091h,08eh,08dh,08bh,08fh	; ae3f

; ----------------------------------------------------------------------
; DATOS t_letra_estado: La de cada estado: G, P, C, D y A
;   0xae44..0xae49  (5 bytes)
DATA_t_letra_estado:
	defb 090h,099h,08ch,08dh,08ah	; ae44

; ======================================================================
; CODIGO 0xae49..0xb008  (447 bytes)
; ======================================================================


letras_personaje:		; Las cuatro letras: estado, raza y oficio
	push hl			;ae49
	ld bc,0000ch		;ae4a
	add hl,bc			;ae4d
	ld l,(hl)			;ae4e
	ld h,000h		;ae4f   ; el indice, en 16 bits
	ld bc,0ae44h		;ae51
	add hl,bc			;ae54
	ld a,(hl)			;ae55
	ld (de),a			;ae56
	ex de,hl			;ae57
	ld (0eae5h),hl		;ae58   ; 0xEAE5 destino de las letras
	pop hl			;ae5b
	push hl			;ae5c
	ld bc,00007h		;ae5d
	add hl,bc			;ae60
	ld l,(hl)			;ae61
	ld h,000h		;ae62   ; el indice, en 16 bits
	ld c,l			;ae64   ; BC = HL
	ld b,h			;ae65
	add hl,hl			;ae66   ; x2: dos bytes por entrada
	ld e,l			;ae67   ; DE = HL
	ld d,h			;ae68
	add hl,hl			;ae69   ; x2: dos bytes por entrada
	add hl,bc			;ae6a
	add hl,de			;ae6b
	ld bc,0adf2h		;ae6c
	add hl,bc			;ae6f
	ld a,(hl)			;ae70
	push hl			;ae71
	ld hl,(0eae5h)		;ae72   ; 0xEAE5 destino de las letras
	ex de,hl			;ae75
	ld hl,00001h		;ae76
	add hl,de			;ae79
	ld (hl),a			;ae7a
	pop hl			;ae7b
	inc hl			;ae7c
	ld a,(hl)			;ae7d
	ld hl,00003h		;ae7e
	add hl,de			;ae81
	ld (hl),a			;ae82
	pop hl			;ae83
	ld bc,00006h		;ae84
	add hl,bc			;ae87
	ld l,(hl)			;ae88
	ld h,000h		;ae89   ; el indice, en 16 bits
	ld bc,0ae3fh		;ae8b
	add hl,bc			;ae8e
	ld b,(hl)			;ae8f
	ld hl,00002h		;ae90
	add hl,de			;ae93
	ld (hl),b			;ae94
	ld hl,00004h		;ae95
	add hl,de			;ae98
	ld (hl),0ffh		;ae99
	ret			;ae9b
crea_hecho:		; Crea el oficio A de los hechos, y lo mete en el grupo
	ex de,hl			;ae9c
	push af			;ae9d
	push hl			;ae9e
	call personaje_nuevo		;ae9f   ; personaje_nuevo: La ficha de un personaje nuevo
	pop hl			;aea2
	ld (0eae7h),hl		;aea3   ; 0xEAE7 la ficha
	ld bc,00007h		;aea6
	add hl,bc			;aea9
	pop af			;aeaa
	ld (hl),a			;aeab
	ld l,a			;aeac
	ld h,000h		;aead   ; el indice, en 16 bits
	ld c,l			;aeaf   ; BC = HL
	ld b,h			;aeb0
	add hl,hl			;aeb1   ; x2: dos bytes por entrada
	ld e,l			;aeb2   ; DE = HL
	ld d,h			;aeb3
	add hl,hl			;aeb4   ; x2: dos bytes por entrada
	add hl,bc			;aeb5
	add hl,de			;aeb6
	ld bc,0adf2h		;aeb7
	add hl,bc			;aeba
	ld (0eae9h),hl		;aebb   ; 0xEAE9 el personaje hecho
	inc hl			;aebe
	inc hl			;aebf
	ld a,(hl)			;aec0
	ld hl,(0eae7h)		;aec1   ; 0xEAE7 la ficha
	ex de,hl			;aec4
	ld hl,00006h		;aec5
	add hl,de			;aec8   ; su raza
	ld (hl),a			;aec9
	ld hl,00008h		;aeca
	add hl,de			;aecd
	push de			;aece
	ex de,hl			;aecf
	ld hl,(0eae9h)		;aed0   ; 0xEAE9 el personaje hecho
	inc hl			;aed3
	inc hl			;aed4
	inc hl			;aed5
	ld bc,00004h		;aed6   ; y sus atributos
	call 044aeh		;aed9   ; copia: LDIR
	call 053b6h		;aedc   ; borra_pagina: Rellena de negro la SCREEN 5
	pop hl			;aedf
	push hl			;aee0
	call pide_nombre		;aee1   ; pide_nombre: Su retrato y el nombre
	call 053b6h		;aee4   ; borra_pagina: Rellena de negro la SCREEN 5
	pop hl			;aee7
	push hl			;aee8
	call 070aah		;aee9   ; b01 calcula_magia: La magia maxima, de la inteligencia y la sabiduria segun el oficio
	pop de			;aeec
	ld a,(0e256h)		;aeed   ; 0xE256 partida en curso (0 a 2)
	call apunta_personaje		;aef0   ; apunta_personaje: Lo guarda en el primer hueco libre
	call mete_en_grupo		;aef3   ; mete_en_grupo: Mete a A, si cabe y no estaba
	ret			;aef6
pinta_hecho:		; Uno de los once: retrato y numeros
	ld c,a			;aef7
	push af			;aef8
	ld (0eaebh),a		;aef9   ; 0xEAEB el oficio
	inc e			;aefc   ; es cero?
	dec e			;aefd
	jp z,pinta_hecho_izq		;aefe   ; pinta_hecho_izq: A la izquierda
	ld hl,00090h		;af01
	jp pinta_hecho_retrato		;af04   ; pinta_hecho_retrato: El retrato
pinta_hecho_izq:		; A la izquierda
	ld hl,00020h		;af07
pinta_hecho_retrato:		; El retrato
	ld a,l			;af0a
	ld hl,0eaech		;af0b   ; 0xEAEC a que lado
	ld (hl),e			;af0e
	ld e,010h		;af0f
	call 08104h		;af11   ; b02 pon_retrato: Copia el retrato del oficio C a la pantalla
	ld c,0f1h		;af14
	push bc			;af16
	ld hl,0eaech		;af17   ; 0xEAEC a que lado
	ld e,(hl)			;af1a
	inc e			;af1b   ; es cero?
	dec e			;af1c
	jp z,pinta_hecho_col_izq		;af1d   ; pinta_hecho_col_izq: Su columna
	ld hl,00014h		;af20
	jp pinta_hecho_oficio		;af23   ; pinta_hecho_oficio: Lo escribe
pinta_hecho_col_izq:		; Su columna
	ld hl,00006h		;af26
pinta_hecho_oficio:		; Lo escribe
	ld a,e			;af29
	ld (0eaech),a		;af2a   ; 0xEAEC a que lado
	ld e,l			;af2d
	ld a,l			;af2e
	ld (0eaefh),a		;af2f   ; 0xEAEF la columna
	ld hl,(0eaebh)		;af32   ; 0xEAEB el oficio
	ld h,000h		;af35
	add hl,hl			;af37   ; x2: dos bytes por entrada
	ld bc,0acb8h		;af38
	add hl,bc			;af3b   ; el oficio
	ld a,(hl)			;af3c   ; la palabra a la que apunta
	inc hl			;af3d
	ld h,(hl)			;af3e
	ld l,a			;af3f   ; en HL
	ld c,00ah		;af40
	call 05b2ah		;af42   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;af45
	pop hl			;af46
	ld l,h			;af47
	ld h,000h		;af48   ; el indice, en 16 bits
	ld c,l			;af4a   ; BC = HL
	ld b,h			;af4b
	add hl,hl			;af4c   ; x2: dos bytes por entrada
	ld e,l			;af4d   ; la raza
	ld d,h			;af4e
	add hl,hl			;af4f   ; x2: dos bytes por entrada
	add hl,bc			;af50
	add hl,de			;af51
	ld bc,0adf2h		;af52
	add hl,bc			;af55
	ld c,0f1h		;af56
	push bc			;af58
	ld a,(0eaefh)		;af59   ; 0xEAEF la columna
	ld e,a			;af5c
	ld (0eaedh),hl		;af5d   ; 0xEAED el personaje hecho
	inc hl			;af60
	inc hl			;af61
	ld l,(hl)			;af62
	ld h,000h		;af63   ; el indice, en 16 bits
	add hl,hl			;af65   ; x2: dos bytes por entrada
	ld bc,0acceh		;af66
	add hl,bc			;af69
	ld a,(hl)			;af6a   ; la palabra a la que apunta
	inc hl			;af6b
	ld h,(hl)			;af6c
	ld l,a			;af6d   ; en HL
	ld c,00ch		;af6e   ; la fuerza
	call 05b2ah		;af70   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;af73
	ld c,0f1h		;af74
	push bc			;af76
	ld c,010h		;af77
	push bc			;af79
	ld hl,0eaech		;af7a   ; 0xEAEC a que lado
	ld e,(hl)			;af7d
	inc e			;af7e   ; es cero?
	dec e			;af7f
	jp z,pinta_hecho_num_izq		;af80   ; pinta_hecho_num_izq: La columna de los numeros
	ld hl,00014h		;af83
	jp pinta_hecho_num		;af86   ; pinta_hecho_num: Los escribe
pinta_hecho_num_izq:		; La columna de los numeros
	ld hl,00008h		;af89
pinta_hecho_num:		; Los escribe
	ld c,l			;af8c
	ld a,l			;af8d
	ld (0eaefh),a		;af8e   ; 0xEAEF la columna
	ld hl,(0eaedh)		;af91   ; 0xEAED el personaje hecho
	ld (0eaedh),hl		;af94   ; 0xEAED el personaje hecho
	inc hl			;af97
	inc hl			;af98
	inc hl			;af99
	ld l,(hl)			;af9a
	ld h,000h		;af9b   ; el indice, en 16 bits
	ld e,002h		;af9d
	call 05d6bh		;af9f   ; la destreza
	pop bc			;afa2
	pop bc			;afa3
	ld c,0f1h		;afa4
	push bc			;afa6
	ld c,012h		;afa7
	push bc			;afa9
	ld hl,0eaefh		;afaa   ; 0xEAEF la columna
	ld c,(hl)			;afad
	ld hl,(0eaedh)		;afae   ; 0xEAED el personaje hecho
	ld (0eaedh),hl		;afb1   ; 0xEAED el personaje hecho
	inc hl			;afb4
	inc hl			;afb5
	inc hl			;afb6
	inc hl			;afb7
	ld l,(hl)			;afb8
	ld h,000h		;afb9   ; el indice, en 16 bits
	ld e,002h		;afbb
	ld a,c			;afbd
	ld (0eaefh),a		;afbe   ; 0xEAEF la columna
	call 05d6bh		;afc1   ; la inteligencia
	pop bc			;afc4
	pop bc			;afc5
	ld c,0f1h		;afc6
	push bc			;afc8
	ld c,014h		;afc9
	push bc			;afcb
	ld hl,0eaefh		;afcc   ; 0xEAEF la columna
	ld c,(hl)			;afcf
	push bc			;afd0
	ld hl,(0eaedh)		;afd1   ; 0xEAED el personaje hecho
	ld (0eaedh),hl		;afd4   ; 0xEAED el personaje hecho
	ld bc,00005h		;afd7
	add hl,bc			;afda
	ld l,(hl)			;afdb
	ld h,000h		;afdc   ; el indice, en 16 bits
	ld e,002h		;afde
	pop bc			;afe0
	ld a,c			;afe1
	ld (0eaefh),a		;afe2   ; 0xEAEF la columna
	call 05d6bh		;afe5   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;afe8
	pop bc			;afe9   ; la sabiduria
	ld c,0f1h		;afea
	push bc			;afec
	ld c,016h		;afed
	push bc			;afef
	ld hl,0eaefh		;aff0   ; 0xEAEF la columna
	ld c,(hl)			;aff3
	push bc			;aff4
	ld hl,(0eaedh)		;aff5   ; 0xEAED el personaje hecho
	ld bc,00006h		;aff8
	add hl,bc			;affb
	ld l,(hl)			;affc
	ld h,000h		;affd   ; el indice, en 16 bits
	ld e,002h		;afff
	pop bc			;b001
	call 05d6bh		;b002   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;b005
	pop bc			;b006
	ret			;b007

; ----------------------------------------------------------------------
; DATOS t_fila_oficios: La X de cada uno de los once oficios andando
;   0xb008..0xb013  (11 bytes)
DATA_t_fila_oficios:
	defb 030h,060h,090h,0c0h,040h,070h,0a0h,0d0h,030h,060h,090h	; b008  0`..@p..0`.

; ======================================================================
; CODIGO 0xb013..0xb097  (132 bytes)
; ======================================================================


pon_oficios:		; Los once, andando en tres filas
	xor a			;b013
pon_oficios_uno:		; Uno
	cp 00bh		;b014
	ret nc			;b016
	ld e,a			;b017
	ld c,001h		;b018
	push af			;b01a
	call 04ef9h		;b01b   ; dibujo_oficio: Lleva a la VRAM el dibujo de un oficio
	pop af			;b01e
	ld l,a			;b01f
	ld h,000h		;b020   ; el indice, en 16 bits
	ld bc,0b008h		;b022
	add hl,bc			;b025
	ld e,(hl)			;b026
	ld l,a			;b027
	rrca			;b028
	rrca			;b029
	and 03fh		;b02a   ; los seis bits bajos: de 0 a 63
	add a,a			;b02c   ; x2
	add a,a			;b02d   ; x4
	add a,a			;b02e   ; x8
	add a,a			;b02f
	add a,008h		;b030
	ld c,a			;b032
	ld a,l			;b033
	sub 004h		;b034
	ld h,l			;b036
	push hl			;b037
	call 04d70h		;b038   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	pop af			;b03b
	inc a			;b03c
	jp pon_oficios_uno		;b03d   ; pon_oficios_uno: Uno
elige_partida:		; Cual de las tres partidas, y sus ordenes: poner nombre y borrar
	xor a			;b040
	call menu_partidas		;b041   ; menu_partidas: Las tres partidas, con un caballero delante de cada una
	ld (0eaf0h),a		;b044   ; 0xEAF0 la orden
	cp 003h		;b047   ; compara con 3
	jp c,partida_juega		;b049   ; partida_juega: Esa
	cp 005h		;b04c
	jp nc,elige_partida		;b04e   ; elige_partida: Cual de las tres partidas, y sus ordenes
	call menu_partidas		;b051   ; menu_partidas: Las tres partidas, con un caballero delante de cada una
	ld (0eaf1h),a		;b054   ; 0xEAF1 la partida
	cp 003h		;b057   ; compara con 3
	jp c,partida_borra		;b059   ; partida_borra: Borrar
	call 053b6h		;b05c   ; borra_pagina: Rellena de negro la SCREEN 5
	call 053c7h		;b05f   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	jp elige_partida		;b062   ; elige_partida: Cual de las tres partidas, y sus ordenes
partida_borra:		; Borrar
	ld a,(0eaf0h)		;b065   ; 0xEAF0 la orden
	cp 003h		;b068   ; compara con 3
	jp nz,partida_nombra		;b06a   ; partida_nombra: Nombrar
	call 053b6h		;b06d   ; borra_pagina: Rellena de negro la SCREEN 5
	call 053c7h		;b070   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	ld a,(0eaf1h)		;b073   ; 0xEAF1 la partida
	call nombra_partida		;b076   ; nombra_partida: Pide el nombre y prepara la partida
	jp elige_partida		;b079   ; elige_partida: Cual de las tres partidas, y sus ordenes
partida_nombra:		; Nombrar
	ld a,(0eaf1h)		;b07c   ; 0xEAF1 la partida
	call borra_partida		;b07f   ; borra_partida: Pregunta y la vacia
	jp elige_partida		;b082   ; y otra vez al menu
partida_juega:		; Esa: sus 41 bytes
	push af			;b085
	xor a			;b086
	call 07af7h		;b087   ; b01 enciende: Los colores, poco a poco
	call 053b6h		;b08a   ; borra_pagina: Rellena de negro la SCREEN 5
	pop af			;b08d
	ld de,0e101h		;b08e   ; 0xE101 la partida: el nombre
	push af			;b091
	call 0651ch		;b092   ; b01 lee_partida: Los 41 bytes de la partida A
	pop af			;b095
	ret			;b096

; ----------------------------------------------------------------------
; DATOS t_partidas: "Registrar nombre / Borrar nombre"
;   0xb097..0xb0a7  (16 bytes)
DATA_t_partidas:
	defb 015h,01fh,004h,000h,014h,003h,02bh,008h,0fdh,015h,01fh,004h,000h,009h,00dh,0ffh	; b097  ......+.........

; ======================================================================
; CODIGO 0xb0a7..0xb1fc  (341 bytes)
; ======================================================================


menu_partidas:		; Las tres partidas, con un caballero delante de cada una
	ld (0eaf2h),a		;b0a7   ; 0xEAF2 que opciones se pueden elegir
	or a			;b0aa
	jp nz,menu_partidas_suelta		;b0ab   ; menu_partidas_suelta: Que suelte el boton
	xor a			;b0ae
	call 07ba8h		;b0af   ; b01 pon_colores: De golpe
	ld de,0100fh		;b0b2
	ld hl,00807h		;b0b5
	call 054b5h		;b0b8   ; ventana: Dibuja una ventana
	ld e,000h		;b0bb
	xor a			;b0bd
	call 04938h		;b0be   ; los tres
	ld e,000h		;b0c1
	ld a,001h		;b0c3
	call 04938h		;b0c5   ; color_personaje: Los colores de alguien del mapa
	ld e,000h		;b0c8
	ld a,002h		;b0ca
	call 04938h		;b0cc   ; color_personaje: Los colores de alguien del mapa
	ld c,000h		;b0cf
	ld e,000h		;b0d1
	xor a			;b0d3
	call 04946h		;b0d4   ; dibujo_personaje: Lleva a la VRAM el dibujo de alguien del mapa
	ld c,000h		;b0d7
	ld e,000h		;b0d9
	ld a,001h		;b0db
	call 04946h		;b0dd   ; dibujo_personaje: Lleva a la VRAM el dibujo de alguien del mapa
	ld c,000h		;b0e0
	ld e,000h		;b0e2
	ld a,002h		;b0e4
	call 04946h		;b0e6   ; dibujo_personaje: Lleva a la VRAM el dibujo de alguien del mapa
	ld c,043h		;b0e9
	ld e,060h		;b0eb
	xor a			;b0ed
	call 04d70h		;b0ee   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	ld c,05bh		;b0f1
	ld e,060h		;b0f3
	ld a,001h		;b0f5
	call 04d70h		;b0f7   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	ld c,073h		;b0fa
	ld e,060h		;b0fc
	ld a,002h		;b0fe
	call 04d70h		;b100   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	call nombres_partidas		;b103   ; nombres_partidas: Los tres nombres
	ld c,0f1h		;b106
	push bc			;b108
	ld c,011h		;b109
	ld e,00ch		;b10b
	ld hl,0b097h		;b10d
	call 05b2ah		;b110   ; las dos ordenes
	pop bc			;b113
	ld a,001h		;b114
	call 07af7h		;b116   ; b01 enciende: Los colores, poco a poco
menu_partidas_suelta:		; Que suelte el boton
	call 08145h		;b119   ; b02 boton: El primer boton
	or a			;b11c   ; que ha dicho?
	jp nz,menu_partidas_suelta		;b11d   ; menu_partidas_suelta: Que suelte el boton
	call 06deah		;b120   ; b01 cursor_nuevo: El cursor aun no esta puesto
	xor a			;b123
	ld (0eaf4h),a		;b124   ; 0xEAF4 opcion
	call cursor_partidas		;b127   ; cursor_partidas: Lo pone
menu_partidas_mira:		; Una vuelta
	call 08145h		;b12a   ; b02 boton: El primer boton
	or a			;b12d   ; que ha dicho?
	jp z,menu_partidas_no		;b12e   ; menu_partidas_no: El segundo boton lo deja
	ld a,(0eaf4h)		;b131   ; 0xEAF4 opcion
	cp 003h		;b134   ; compara con 3
	jp nc,menu_partidas_ordenes		;b136   ; menu_partidas_ordenes: Las ordenes
	ld a,(0eaf2h)		;b139   ; 0xEAF2 que opciones se pueden elegir
	cp 003h		;b13c   ; compara con 3
	jp nz,menu_partidas_llena		;b13e   ; las tres primeras son partidas
	ld a,(0eaf4h)		;b141   ; 0xEAF4 opcion
	call 0647eh		;b144   ; b01 hay_partida: Si la partida A tiene nombre
	or a			;b147   ; que ha dicho?
	jp nz,menu_partidas_no		;b148   ; menu_partidas_no: El segundo boton lo deja
	ld a,(0eaf4h)		;b14b   ; 0xEAF4 opcion
	ret			;b14e
menu_partidas_llena:		; Que tenga nombre
	ld a,(0eaf4h)		;b14f   ; 0xEAF4 opcion
	call 0647eh		;b152   ; b01 hay_partida: Si la partida A tiene nombre
	or a			;b155   ; que ha dicho?
	jp z,menu_partidas_no		;b156   ; menu_partidas_no: El segundo boton lo deja
	ld a,(0eaf4h)		;b159   ; 0xEAF4 opcion
	ret			;b15c
menu_partidas_ordenes:		; Las ordenes
	cp 003h		;b15d
	jp nz,menu_partidas_borra		;b15f   ; menu_partidas_borra: Si hay alguna
	xor a			;b162
	call 0647eh		;b163   ; b01 hay_partida: Si la partida A tiene nombre
	or a			;b166   ; que ha dicho?
	jp z,menu_partidas_3		;b167   ; si queda alguna vacia
	ld a,001h		;b16a
	call 0647eh		;b16c   ; b01 hay_partida: Si la partida A tiene nombre
	or a			;b16f   ; que ha dicho?
	jp z,menu_partidas_3		;b170   ; menu_partidas_3: 3
	ld a,002h		;b173
	call 0647eh		;b175   ; b01 hay_partida: Si la partida A tiene nombre
	or a			;b178   ; que ha dicho?
	jp nz,menu_partidas_no		;b179   ; menu_partidas_no: El segundo boton lo deja
menu_partidas_3:		; 3: registrar
	ld a,003h		;b17c
	ret			;b17e
menu_partidas_borra:		; Si hay alguna
	xor a			;b17f
	call 0647eh		;b180   ; b01 hay_partida: Si la partida A tiene nombre
	or a			;b183   ; que ha dicho?
	jp nz,menu_partidas_4		;b184   ; menu_partidas_4: 4
	ld a,001h		;b187
	call 0647eh		;b189   ; b01 hay_partida: Si la partida A tiene nombre
	or a			;b18c   ; que ha dicho?
	jp nz,menu_partidas_4		;b18d   ; menu_partidas_4: 4
	ld a,002h		;b190
	call 0647eh		;b192   ; b01 hay_partida: Si la partida A tiene nombre
	or a			;b195   ; que ha dicho?
	jp z,menu_partidas_no		;b196   ; menu_partidas_no: El segundo boton lo deja
menu_partidas_4:		; 4: borrar
	ld a,004h		;b199
	ret			;b19b
menu_partidas_no:		; El segundo boton lo deja
	ld a,(0eaf2h)		;b19c   ; 0xEAF2 que opciones se pueden elegir
	or a			;b19f   ; es cero?
	jp z,menu_partidas_mando		;b1a0   ; menu_partidas_mando: El mando
	call 08165h		;b1a3   ; b02 boton_no: El segundo boton
	or a			;b1a6   ; que ha dicho?
	jp z,menu_partidas_mando		;b1a7   ; menu_partidas_mando: El mando
	ld a,005h		;b1aa
	ret			;b1ac
menu_partidas_mando:		; El mando
	call 07bcah		;b1ad   ; b01 rumbo_repite: El rumbo, con repeticion a los 13 cuadros
	ld (0eaf3h),a		;b1b0   ; 0xEAF3 el rumbo
	or a			;b1b3
	jp z,menu_partidas_cursor		;b1b4   ; menu_partidas_cursor: El cursor
	cp 005h		;b1b7
	jp nz,menu_partidas_sube		;b1b9   ; menu_partidas_sube: Arriba
	ld hl,(0eaf2h)		;b1bc   ; 0xEAF2 que opciones se pueden elegir
	inc l			;b1bf   ; es cero?
	dec l			;b1c0
	jp z,menu_partidas_tope		;b1c1   ; menu_partidas_tope: Cuantas opciones hay
	ld hl,00002h		;b1c4
	jp menu_partidas_baja		;b1c7   ; menu_partidas_baja: Abajo
menu_partidas_tope:		; Cuantas opciones hay
	ld hl,00004h		;b1ca
menu_partidas_baja:		; Abajo
	ld a,(0eaf4h)		;b1cd   ; 0xEAF4 opcion
	cp l			;b1d0
	jp nc,menu_partidas_sube		;b1d1   ; menu_partidas_sube: Arriba
	inc a			;b1d4
	ld (0eaf4h),a		;b1d5   ; 0xEAF4 opcion
	call cursor_partidas		;b1d8   ; cursor_partidas: Lo pone
	jp menu_partidas_cursor		;b1db   ; menu_partidas_cursor: El cursor
menu_partidas_sube:		; Arriba
	ld a,(0eaf3h)		;b1de   ; 0xEAF3 el rumbo
	dec a			;b1e1   ; era 1?
	jp nz,menu_partidas_cursor		;b1e2   ; menu_partidas_cursor: El cursor
	ld a,(0eaf4h)		;b1e5   ; 0xEAF4 opcion
	or a			;b1e8   ; es cero?
	jp z,menu_partidas_cursor		;b1e9   ; menu_partidas_cursor: El cursor
	dec a			;b1ec
	ld (0eaf4h),a		;b1ed   ; 0xEAF4 opcion
	call cursor_partidas		;b1f0   ; cursor_partidas: Lo pone
menu_partidas_cursor:		; El cursor
	ld a,(0eaf4h)		;b1f3   ; 0xEAF4 opcion
	call cursor_partidas		;b1f6   ; cursor_partidas: Lo pone
	jp menu_partidas_mira		;b1f9   ; menu_partidas_mira: Una vuelta

; ----------------------------------------------------------------------
; DATOS t_filas_partidas: La fila de cada opcion
;   0xb1fc..0xb201  (5 bytes)
DATA_t_filas_partidas:
	defb 009h,00ch,00fh,011h,013h	; b1fc

; ======================================================================
; CODIGO 0xb201..0xb260  (95 bytes)
; ======================================================================


cursor_partidas:		; Lo pone
	ld l,a			;b201
	ld h,000h		;b202   ; el indice, en 16 bits
	ld bc,0b1fch		;b204
	add hl,bc			;b207
	ld e,(hl)			;b208
	ld a,00ah		;b209
	call 06df7h		;b20b   ; b01 pon_cursor_menu: El cursor que gira, en la columna A y la fila E
	ret			;b20e
nombres_partidas:		; Los tres nombres
	push bc			;b20f
	push bc			;b210
	push bc			;b211
	ld hl,00000h		;b212   ; un sitio de la pila
	add hl,sp			;b215
	ex de,hl			;b216
	xor a			;b217
	call 064fbh		;b218   ; b01 lee_nombre: Y de la SRAM
	ld c,0f1h		;b21b
	push bc			;b21d
	ld c,009h		;b21e
	ld e,00fh		;b220
	ld hl,00002h		;b222   ; un sitio de la pila
	add hl,sp			;b225
	call 05b2ah		;b226   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b229
	ld hl,00000h		;b22a   ; un sitio de la pila
	add hl,sp			;b22d
	ex de,hl			;b22e
	ld a,001h		;b22f
	call 064fbh		;b231   ; b01 lee_nombre: Y de la SRAM
	ld c,0f1h		;b234
	push bc			;b236
	ld c,00ch		;b237
	ld e,00fh		;b239
	ld hl,00002h		;b23b   ; un sitio de la pila
	add hl,sp			;b23e
	call 05b2ah		;b23f   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b242
	ld hl,00000h		;b243   ; un sitio de la pila
	add hl,sp			;b246
	ex de,hl			;b247
	ld a,002h		;b248
	call 064fbh		;b24a   ; b01 lee_nombre: Y de la SRAM
	ld c,0f1h		;b24d
	push bc			;b24f
	ld c,00fh		;b250
	ld e,00fh		;b252
	ld hl,00002h		;b254   ; un sitio de la pila
	add hl,sp			;b257
	call 05b2ah		;b258   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b25b   ; suelta lo que se le ha pasado por la pila
	pop bc			;b25c
	pop bc			;b25d
	pop bc			;b25e
	ret			;b25f

; ----------------------------------------------------------------------
; DATOS t_pide_tu_nombre: "Registra tu nombre"
;   0xb260..0xb276  (22 bytes)
DATA_t_pide_tu_nombre:
	defb 001h,015h,010h,019h,000h,015h,01fh,004h,02dh,000h,014h,003h,02bh,008h,00ch,013h	; b260  ........-...+...
	defb 008h,010h,0fbh,00bh,002h,0ffh	; b270

; ======================================================================
; CODIGO 0xb276..0xb294  (30 bytes)
; ======================================================================


nombra_partida:		; Pide el nombre y prepara la partida
	push bc			;b276
	push bc			;b277
	push bc			;b278
	push af			;b279
	call partida_vacia		;b27a   ; partida_vacia: Prepara la partida A vacia
	ld de,0b260h		;b27d
	ld hl,00002h		;b280   ; un sitio de la pila
	add hl,sp			;b283
	call escribe_nombre		;b284   ; escribe_nombre: Escribe un nombre de hasta cinco letras, eligiendolas
	pop af			;b287
	ld hl,00000h		;b288   ; un sitio de la pila
	add hl,sp			;b28b
	ex de,hl			;b28c
	call 064d9h		;b28d   ; b01 guarda_nombre: El nombre de la partida A, a la SRAM
	pop bc			;b290
	pop bc			;b291
	pop bc			;b292
	ret			;b293

; ----------------------------------------------------------------------
; DATOS t_borra_linea: Espacios
;   0xb294..0xb2a2  (14 bytes)
DATA_t_borra_linea:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0fdh,000h,000h,0ffh	; b294  ..............

; ======================================================================
; CODIGO 0xb2a2..0xb2d0  (46 bytes)
; ======================================================================


borra_partida:		; Pregunta y la vacia
	ld (0eaf5h),a		;b2a2   ; 0xEAF5 la partida
	ld c,0f1h		;b2a5
	push bc			;b2a7
	ld c,011h		;b2a8
	ld e,00ah		;b2aa
	ld hl,0b294h		;b2ac
	call 05b2ah		;b2af   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b2b2
	ld c,001h		;b2b3
	push bc			;b2b5
	ld c,001h		;b2b6
	ld e,000h		;b2b8
	ld hl,00c11h		;b2ba
	call pregunta_si_no		;b2bd   ; pregunta_si_no: Escribe la pregunta y elige
	pop bc			;b2c0
	or a			;b2c1
	jp z,borra_partida_no		;b2c2   ; borra_partida_no: No
	ld a,(0eaf5h)		;b2c5   ; 0xEAF5 la partida
	call partida_vacia		;b2c8   ; partida_vacia: Prepara la partida A vacia
	ld a,001h		;b2cb   ; devuelve 1
	ret			;b2cd
borra_partida_no:		; No
	xor a			;b2ce   ; devuelve 0
	ret			;b2cf

; ----------------------------------------------------------------------
; DATOS t_seguro: "Lo borro? si / no"
;   0xb2d0..0xb2de  (14 bytes)
DATA_t_seguro:
	defb 009h,00ch,01fh,00dh,006h,000h,0fdh,01ah,002h,000h,002h,002h,004h,0ffh	; b2d0  ..............

; ======================================================================
; CODIGO 0xb2de..0xb458  (378 bytes)
; ======================================================================


pregunta_si_no:		; Escribe la pregunta y elige: 1, si
	ld a,c			;b2de
	ld (0eaf9h),a		;b2df   ; 0xEAF9 la fila
	ld c,0f1h		;b2e2
	push bc			;b2e4
	ld c,l			;b2e5
	ld a,e			;b2e6
	ld (0eaf8h),a		;b2e7   ; 0xEAF8 la columna
	ld e,h			;b2ea
	ld (0eaf6h),hl		;b2eb   ; 0xEAF6 sitio de la pregunta
	ld hl,0b2d0h		;b2ee
	call 05b2ah		;b2f1   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b2f4
	ld hl,00002h		;b2f5   ; un sitio de la pila
	add hl,sp			;b2f8
	ld l,(hl)			;b2f9
	push hl			;b2fa
	ld hl,0eaf9h		;b2fb   ; 0xEAF9 la fila
	ld c,(hl)			;b2fe
	ld hl,0eaf8h		;b2ff   ; 0xEAF8 la columna
	ld e,(hl)			;b302
	ld hl,(0eaf6h)		;b303   ; 0xEAF6 sitio de la pregunta
	dec h			;b306
	inc hl			;b307
	inc hl			;b308
	call elige_si_no		;b309   ; elige_si_no: Si o no
	pop bc			;b30c
	ret			;b30d
elige_si_no:		; Si o no
	ld (0eafah),hl		;b30e   ; 0xEAFA sitio del menu
	inc e			;b311   ; es cero?
	dec e			;b312
	jp z,elige_si_no_1		;b313   ; elige_si_no_1: Con el cursor en el segundo
	ld hl,00000h		;b316
	jp elige_si_no_ya		;b319   ; elige_si_no_ya: El menu
elige_si_no_1:		; Con el cursor en el segundo
	ld hl,00001h		;b31c
elige_si_no_ya:		; El menu
	push hl			;b31f
	ld hl,00004h		;b320   ; un sitio de la pila
	add hl,sp			;b323
	ld h,(hl)			;b324
	ld l,000h		;b325
	push hl			;b327
	ld b,000h		;b328
	push bc			;b32a
	ld c,003h		;b32b
	push bc			;b32d
	ld hl,(0eafah)		;b32e   ; 0xEAFA sitio del menu
	ld e,001h		;b331
	ld c,002h		;b333
	call 074a0h		;b335   ; b01 menu: Un menu con cursor
	pop bc			;b338   ; suelta lo que se le ha pasado por la pila
	pop bc			;b339
	pop bc			;b33a
	pop bc			;b33b
	or a			;b33c
	jp nz,elige_si_no_0		;b33d   ; elige_si_no_0: No
	ld a,001h		;b340   ; devuelve 1
	ret			;b342
elige_si_no_0:		; No
	xor a			;b343   ; devuelve 0
	ret			;b344
personaje_nuevo:		; La ficha de un personaje nuevo: 100 de comida, 150 de vida, 100 de dinero, nivel 1, daga y ropa
	ld de,00041h		;b345
	ld c,000h		;b348
	push hl			;b34a
	call 044c8h		;b34b   ; borra_ram: DE bytes desde HL con C
	pop de			;b34e
	ld hl,0000ch		;b34f
	add hl,de			;b352
	ld (hl),000h		;b353
	ld hl,0002eh		;b355   ; ficha +0x2E: comida
	add hl,de			;b358   ; donde esta ese dato
	ld (hl),064h		;b359   ; la comida
	inc hl			;b35b
	ld (hl),000h		;b35c
	ld hl,00039h		;b35e   ; ficha +0x39: vida maxima
	add hl,de			;b361   ; donde esta ese dato
	ld (hl),096h		;b362   ; pone: vida maxima
	inc hl			;b364
	ld (hl),000h		;b365   ; la vida maxima
	ld hl,00030h		;b367   ; ficha +0x30: vida
	add hl,de			;b36a   ; donde esta ese dato
	ld (hl),096h		;b36b   ; pone: vida
	inc hl			;b36d
	ld (hl),000h		;b36e   ; la vida
	ld hl,00033h		;b370   ; ficha +0x33: dinero
	add hl,de			;b373   ; donde esta ese dato
	ld (hl),064h		;b374   ; pone: dinero
	inc hl			;b376
	ld (hl),000h		;b377
	ld hl,00036h		;b379   ; el dinero
	add hl,de			;b37c
	ld (hl),001h		;b37d
	ld hl,0001eh		;b37f   ; ficha +0x1E: armadura 1
	add hl,de			;b382   ; el nivel
	ld (hl),001h		;b383   ; pone: armadura 1
	ld hl,0001dh		;b385   ; una armadura 1
	add hl,de			;b388
	ld (hl),001h		;b389   ; sin armadura siempre se puede
	ld hl,0000eh		;b38b
	add hl,de			;b38e
	ld (hl),001h		;b38f   ; una daga
	ld hl,0000dh		;b391   ; ficha +0x0D: armas que tiene
	add hl,de			;b394   ; donde esta ese dato
	ld (hl),001h		;b395   ; sin arma, tambien
	ld hl,00038h		;b397   ; ficha +0x38: armadura puesta
	add hl,de			;b39a   ; donde esta ese dato
	ld (hl),001h		;b39b   ; lleva la armadura 1
	ld hl,00037h		;b39d   ; ficha +0x37: arma puesta
	add hl,de			;b3a0   ; donde esta ese dato
	ld (hl),001h		;b3a1   ; y el arma 1
	ret			;b3a3
apunta_personaje:		; Lo guarda en el primer hueco libre
	ld (0eafch),a		;b3a4   ; 0xEAFC la partida
	push de			;b3a7
	call hueco_personaje		;b3a8   ; hueco_personaje: El primero libre, o FFh
	pop bc			;b3ab
	cp 0ffh		;b3ac   ; FFh: no hay, o se acaba
	jp nz,apunta_personaje_si		;b3ae   ; apunta_personaje_si: Hay sitio
	ld a,0ffh		;b3b1
	ret			;b3b3
apunta_personaje_si:		; Hay sitio
	push af			;b3b4
	ld e,a			;b3b5
	ld a,(0eafch)		;b3b6   ; 0xEAFC la partida
	call 06594h		;b3b9   ; b01 guarda_personaje: Y de BC a la SRAM
	pop af			;b3bc
	ret			;b3bd
hueco_personaje:		; El primero libre, o FFh
	ld (0eafdh),a		;b3be   ; 0xEAFD la partida
	ld e,000h		;b3c1
hueco_personaje_otro:		; Otro
	ld a,e			;b3c3
	cp 014h		;b3c4
	jp nc,hueco_personaje_no		;b3c6   ; hueco_personaje_no: Ninguno
	ld a,(0eafdh)		;b3c9   ; 0xEAFD la partida
	push de			;b3cc
	call 064a4h		;b3cd   ; b01 hay_personaje: Si el personaje E de la partida A existe
	pop de			;b3d0
	or a			;b3d1
	jp nz,hueco_personaje_sigue		;b3d2   ; hueco_personaje_sigue: Ocupado
	ld a,e			;b3d5
	ret			;b3d6
hueco_personaje_sigue:		; Ocupado
	inc e			;b3d7
	jp hueco_personaje_otro		;b3d8   ; hueco_personaje_otro: Otro
hueco_personaje_no:		; Ninguno
	ld a,0ffh		;b3db
	ret			;b3dd
cuantos_personajes:		; Cuantos tiene la partida
	xor a			;b3de
	ld (0eafeh),a		;b3df   ; 0xEAFE la cuenta
cuantos_personajes_otro:		; Otro
	cp 014h		;b3e2   ; compara con 20
	jp nc,cuantos_personajes_fin		;b3e4   ; cuantos_personajes_fin: Tantos
	ld e,a			;b3e7
	push af			;b3e8
	ld a,(0e256h)		;b3e9   ; 0xE256 partida en curso (0 a 2)
	call 064a4h		;b3ec   ; b01 hay_personaje: Si el personaje E de la partida A existe
	ld hl,(0eafeh)		;b3ef   ; 0xEAFE la cuenta
	add a,l			;b3f2
	ld (0eafeh),a		;b3f3   ; 0xEAFE la cuenta
	pop af			;b3f6
	inc a			;b3f7
	jp cuantos_personajes_otro		;b3f8   ; cuantos_personajes_otro: Otro
cuantos_personajes_fin:		; Tantos
	ld a,(0eafeh)		;b3fb   ; 0xEAFE la cuenta
	ret			;b3fe
partida_vacia:		; Prepara la partida A vacia: en Sosaria, al lado del castillo, y sin barco
	ld c,000h		;b3ff
	ld de,00029h		;b401
	ld hl,0e101h		;b404   ; 0xE101 la partida: el nombre
	push af			;b407
	call 044c8h		;b408   ; borra_ram: DE bytes desde HL con C
	ld c,0ffh		;b40b
	ld de,00006h		;b40d
	ld hl,0e101h		;b410   ; 0xE101 la partida: el nombre
	call 044c8h		;b413   ; borra_ram: DE bytes desde HL con C
	ld c,0ffh		;b416
	ld de,00004h		;b418
	ld hl,0e107h		;b41b   ; 0xE107 que personaje es cada uno del grupo
	call 044c8h		;b41e   ; el lugar: el mundo
	ld a,00ah		;b421
	ld (0e113h),a		;b423   ; 0xE113 lugar
	ld a,02dh		;b426
	ld (0e10dh),a		;b428   ; X = 45, Y = 19
	ld a,013h		;b42b
	ld (0e10eh),a		;b42d   ; 0xE10E Y
	ld a,02dh		;b430
	ld (0e10fh),a		;b432   ; 0xE10F X en que se dejo Sosaria
	ld a,012h		;b435
	ld (0e110h),a		;b437   ; 0xE110 Y en que se dejo Sosaria
	xor a			;b43a
	ld (0e114h),a		;b43b   ; y saliendo, por el castillo
	ld a,001h		;b43e
	ld (0e117h),a		;b440   ; 0xE117 partida recien hecha
	ld a,0ffh		;b443   ; sin barco
	ld (0e116h),a		;b445   ; 0xE116 Y del barco
	ld (0e115h),a		;b448   ; 0xE115 X del barco (FFh, no hay)
	pop af			;b44b
	ld de,0e101h		;b44c   ; 0xE101 la partida: el nombre
	push af			;b44f   ; a la SRAM, y sin personajes
	call 0653dh		;b450   ; b01 guarda_partida: Y al reves, a la SRAM
	pop af			;b453
	call 0642dh		;b454   ; b01 borra_personajes: Borra
	ret			;b457

; ----------------------------------------------------------------------
; DATOS t_silabario: El silabario que se ve al escribir un nombre
;   0xb458..0xb4d7  (127 bytes)
DATA_t_silabario:
	defb 07bh,07bh,07bh,07bh,07bh,0fdh,001h,000h,002h,000h,003h,000h,004h,000h,005h,000h	; b458  {{{{{...........
	defb 01ah,000h,01bh,000h,01ch,000h,01dh,000h,01eh,0fdh,006h,000h,007h,000h,008h,000h	; b468  ................
	defb 009h,000h,00ah,000h,01fh,000h,020h,000h,021h,000h,022h,000h,023h,0fdh,00bh,000h	; b478  ...... .!.".#...
	defb 00ch,000h,00dh,000h,00eh,000h,00fh,000h,024h,000h,000h,000h,025h,000h,000h,000h	; b488  ........$...%...
	defb 026h,0fdh,010h,000h,011h,000h,012h,000h,013h,000h,014h,000h,027h,000h,028h,000h	; b498  &...........'.(.
	defb 029h,000h,02ah,000h,02bh,0fdh,015h,000h,016h,000h,017h,000h,018h,000h,019h,000h	; b4a8  ).*.+...........
	defb 02ch,000h,000h,000h,02dh,000h,000h,000h,02eh,0fdh,02fh,000h,030h,000h,031h,000h	; b4b8  ,...-...../.0.1.
	defb 032h,000h,042h,000h,043h,000h,023h,014h,0fbh,029h,000h,005h,02ch,028h,0ffh	; b4c8  2.B.C.#..)..,(.

; ----------------------------------------------------------------------
; DATOS t_silabas: La letra de cada casilla: 6 filas de 10; A4h borra y FFh
;   acaba
;   0xb4d7..0xb513  (60 bytes)
DATA_t_silabas:
	defb 001h,002h,003h,004h,005h,01ah,01bh,01ch,01dh,01eh	; b4d7  ..........
	defb 006h,007h,008h,009h,00ah,01fh,020h,021h,022h,023h	; b4e1  ...... !"#
	defb 00bh,00ch,00dh,00eh,00fh,024h,000h,025h,000h,026h	; b4eb  .....$.%.&
	defb 010h,011h,012h,013h,014h,027h,028h,029h,02ah,02bh	; b4f5  .....'()*+
	defb 015h,016h,017h,018h,019h,02ch,000h,02dh,000h,02eh	; b4ff  .....,.-..
	defb 02fh,030h,031h,032h,042h,043h,0a4h,000h,0ffh,000h	; b509  /012BC....

; ======================================================================
; CODIGO 0xb513..0xb72f  (540 bytes)
; ======================================================================


escribe_nombre:		; Escribe un nombre de hasta cinco letras, eligiendolas
	ld (0eaffh),hl		;b513   ; 0xEAFF destino del nombre
	push hl			;b516
	ld l,e			;b517   ; HL = DE
	ld h,d			;b518
	ld c,0f1h		;b519
	push bc			;b51b
	ld e,004h		;b51c
	ld c,002h		;b51e
	call 05b2ah		;b520   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b523
	ld c,0f1h		;b524
	push bc			;b526
	ld c,006h		;b527
	ld e,006h		;b529
	ld hl,0b458h		;b52b
	call 05b2ah		;b52e   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b531
	pop hl			;b532
	ld de,00005h		;b533
	ld c,07bh		;b536
	push hl			;b538
	call 044c8h		;b539   ; cinco rayas
	pop hl			;b53c
	ld bc,00005h		;b53d
	add hl,bc			;b540
	ld (hl),0ffh		;b541
	call 06deah		;b543   ; b01 cursor_nuevo: El cursor aun no esta puesto
	xor a			;b546
	ld (0eb04h),a		;b547   ; 0xEB04 fila de la letra
	ld (0eb03h),a		;b54a   ; 0xEB03 columna de la letra
	ld (0eb01h),a		;b54d   ; 0xEB01 letras escritas
nombre_suelta:		; Que suelte el boton
	call 08145h		;b550   ; b02 boton: El primer boton
	or a			;b553   ; que ha dicho?
	jp nz,nombre_suelta		;b554   ; nombre_suelta: Que suelte el boton
nombre_mira:		; Una vuelta
	call 07bf7h		;b557   ; b01 boton_1_repite: El primer boton, con repeticion a los 19 cuadros
	or a			;b55a   ; que ha dicho?
	jp z,nombre_mando		;b55b   ; nombre_mando: El mando
	ld hl,(0eb04h)		;b55e   ; 0xEB04 fila de la letra
	ld h,000h		;b561
	add hl,hl			;b563   ; x2: dos bytes por entrada
	ld c,l			;b564   ; BC = HL
	ld b,h			;b565
	add hl,hl			;b566   ; x2
	add hl,hl			;b567   ; x4
	add hl,bc			;b568
	ld a,(0eb03h)		;b569   ; 0xEB03 columna de la letra
	ld c,a			;b56c
	ld b,000h		;b56d   ; en 16 bits
	add hl,bc			;b56f
	ld bc,0b4d7h		;b570
	add hl,bc			;b573   ; la letra que se senala
	ld a,(hl)			;b574
	ld (0eb02h),a		;b575   ; 0xEB02 letra
	cp 0ffh		;b578   ; compara con 255
	jp nz,nombre_borra		;b57a   ; nombre_borra: La vuelta atras
	ld a,(0eb01h)		;b57d   ; el fin
	or a			;b580   ; no se acepta vacio
	jp z,nombre_fin		;b581   ; nombre_fin: Ya
nombre_acaba:		; Lo que falta, con FFh
	cp 005h		;b584
	jp nc,nombre_fin		;b586   ; nombre_fin: Ya
	inc a			;b589
	push af			;b58a
	dec a			;b58b
	ld l,a			;b58c
	ld h,000h		;b58d   ; el indice, en 16 bits
	ex de,hl			;b58f   ; trae DE, por HL
	ld hl,(0eaffh)		;b590   ; 0xEAFF destino del nombre
	ex de,hl			;b593
	add hl,de			;b594
	ld (hl),0ffh		;b595
	pop af			;b597
	jp nombre_acaba		;b598   ; nombre_acaba: Lo que falta, con FFh
nombre_fin:		; Ya
	call 053b6h		;b59b   ; borra_pagina: Rellena de negro la SCREEN 5
	ret			;b59e
nombre_borra:		; La vuelta atras
	cp 0a4h		;b59f
	jp nz,nombre_letra		;b5a1   ; nombre_letra: Una letra, si quedan huecos
	ld hl,(0eb01h)		;b5a4   ; 0xEB01 letras escritas
	inc l			;b5a7   ; es cero?
	dec l			;b5a8
	jp z,nombre_pinta		;b5a9   ; nombre_pinta: Lo escribe
	dec l			;b5ac
	ld a,l			;b5ad
	ld (0eb01h),a		;b5ae   ; 0xEB01 letras escritas
	ld h,000h		;b5b1
	ex de,hl			;b5b3   ; trae DE, por HL
	ld hl,(0eaffh)		;b5b4   ; 0xEAFF destino del nombre
	ex de,hl			;b5b7
	add hl,de			;b5b8
	ld (hl),07bh		;b5b9
	jp nombre_pinta		;b5bb   ; nombre_pinta: Lo escribe
nombre_letra:		; Una letra, si quedan huecos
	ld a,(0eb01h)		;b5be   ; 0xEB01 letras escritas
	cp 005h		;b5c1   ; compara con 5
	jp nc,nombre_pinta		;b5c3   ; nombre_pinta: Lo escribe
	inc a			;b5c6
	ld (0eb01h),a		;b5c7   ; 0xEB01 letras escritas
	dec a			;b5ca
	ld l,a			;b5cb
	ld h,000h		;b5cc   ; el indice, en 16 bits
	ex de,hl			;b5ce   ; trae DE, por HL
	ld hl,(0eaffh)		;b5cf   ; 0xEAFF destino del nombre
	ex de,hl			;b5d2
	add hl,de			;b5d3
	ld a,(0eb02h)		;b5d4   ; 0xEB02 letra
	ld (hl),a			;b5d7
nombre_pinta:		; Lo escribe
	ld c,0f1h		;b5d8
	push bc			;b5da
	ld hl,(0eaffh)		;b5db   ; 0xEAFF destino del nombre
	ld e,006h		;b5de
	ld c,006h		;b5e0
	call 05b2ah		;b5e2   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;b5e5
	jp nombre_cursor		;b5e6   ; nombre_cursor: El cursor
nombre_mando:		; El mando
	call 07bcah		;b5e9   ; b01 rumbo_repite: El rumbo, con repeticion a los 13 cuadros
	or a			;b5ec   ; que ha dicho?
	jp z,nombre_cursor		;b5ed   ; nombre_cursor: El cursor
	cp 003h		;b5f0   ; a la derecha
	jp nz,nombre_izquierda		;b5f2   ; nombre_izquierda: A la izquierda
	ld hl,0eb03h		;b5f5   ; 0xEB03 columna de la letra
	ld e,(hl)			;b5f8
	ld a,e			;b5f9
	cp 009h		;b5fa
	jp nc,nombre_cursor		;b5fc   ; nombre_cursor: El cursor
	ld hl,(0eb04h)		;b5ff   ; 0xEB04 fila de la letra
	ld a,l			;b602
	cp 005h		;b603
	jp nz,nombre_derecha		;b605   ; nombre_derecha: Salta los huecos
	ld a,e			;b608
	cp 008h		;b609
	jp nc,nombre_cursor		;b60b   ; nombre_cursor: El cursor
nombre_derecha:		; Salta los huecos
	ld h,000h		;b60e
	add hl,hl			;b610   ; x2: dos bytes por entrada
	ld c,l			;b611   ; BC = HL
	ld b,h			;b612
	add hl,hl			;b613   ; x2
	add hl,hl			;b614   ; x4
	add hl,bc			;b615
	inc e			;b616
	ld a,e			;b617
	ld (0eb03h),a		;b618   ; 0xEB03 columna de la letra
	ld c,e			;b61b
	ld b,000h		;b61c   ; en 16 bits
	add hl,bc			;b61e
	ld bc,0b4d7h		;b61f
	add hl,bc			;b622
	ld a,(hl)			;b623
	or a			;b624   ; es cero?
	jp nz,nombre_cursor		;b625   ; nombre_cursor: El cursor
	inc e			;b628
	ld hl,0eb03h		;b629   ; 0xEB03 columna de la letra
	ld (hl),e			;b62c
	jp nombre_cursor		;b62d   ; nombre_cursor: El cursor
nombre_izquierda:		; A la izquierda
	cp 007h		;b630
	jp nz,nombre_arriba		;b632   ; nombre_arriba: Arriba
	ld hl,0eb03h		;b635   ; 0xEB03 columna de la letra
	ld e,(hl)			;b638
	inc e			;b639   ; es cero?
	dec e			;b63a
	jp z,nombre_cursor		;b63b   ; nombre_cursor: El cursor
	ld hl,(0eb04h)		;b63e   ; 0xEB04 fila de la letra
	ld h,000h		;b641
	add hl,hl			;b643   ; x2: dos bytes por entrada
	ld c,l			;b644   ; BC = HL
	ld b,h			;b645
	add hl,hl			;b646   ; x2
	add hl,hl			;b647   ; x4
	add hl,bc			;b648
	dec e			;b649
	ld a,e			;b64a
	ld (0eb03h),a		;b64b   ; 0xEB03 columna de la letra
	ld c,e			;b64e
	ld b,000h		;b64f   ; en 16 bits
	add hl,bc			;b651
	ld bc,0b4d7h		;b652
	add hl,bc			;b655
	ld a,(hl)			;b656
	or a			;b657   ; es cero?
	jp nz,nombre_cursor		;b658   ; nombre_cursor: El cursor
	dec e			;b65b
	ld hl,0eb03h		;b65c   ; 0xEB03 columna de la letra
	ld (hl),e			;b65f
	jp nombre_cursor		;b660   ; nombre_cursor: El cursor
nombre_arriba:		; Arriba
	cp 001h		;b663
	jp nz,nombre_abajo		;b665   ; nombre_abajo: Abajo
	ld hl,(0eb04h)		;b668   ; 0xEB04 fila de la letra
	inc l			;b66b   ; es cero?
	dec l			;b66c
	jp z,nombre_cursor		;b66d   ; nombre_cursor: El cursor
	dec l			;b670
	ld a,l			;b671
	ld (0eb04h),a		;b672   ; 0xEB04 fila de la letra
	ld h,000h		;b675
	add hl,hl			;b677   ; x2: dos bytes por entrada
	ld c,l			;b678   ; BC = HL
	ld b,h			;b679
	add hl,hl			;b67a   ; x2
	add hl,hl			;b67b   ; x4
	add hl,bc			;b67c
	ld a,(0eb03h)		;b67d   ; 0xEB03 columna de la letra
	ld c,a			;b680
	ld b,000h		;b681   ; en 16 bits
	add hl,bc			;b683
	ld bc,0b4d7h		;b684
	add hl,bc			;b687
	ld a,(hl)			;b688
	or a			;b689   ; es cero?
	jp nz,nombre_cursor		;b68a   ; nombre_cursor: El cursor
	ld hl,(0eb04h)		;b68d   ; 0xEB04 fila de la letra
	dec l			;b690
	ld a,l			;b691
	ld (0eb04h),a		;b692   ; 0xEB04 fila de la letra
	jp nombre_cursor		;b695   ; nombre_cursor: El cursor
nombre_abajo:		; Abajo
	cp 005h		;b698
	jp nz,nombre_cursor		;b69a   ; nombre_cursor: El cursor
	ld a,(0eb04h)		;b69d   ; 0xEB04 fila de la letra
	cp 005h		;b6a0   ; compara con 5
	jp nc,nombre_cursor		;b6a2   ; nombre_cursor: El cursor
	inc a			;b6a5
	ld (0eb04h),a		;b6a6   ; 0xEB04 fila de la letra
	ld l,a			;b6a9
	ld h,000h		;b6aa   ; el indice, en 16 bits
	add hl,hl			;b6ac   ; x2: dos bytes por entrada
	ld c,l			;b6ad   ; BC = HL
	ld b,h			;b6ae
	add hl,hl			;b6af   ; x2
	add hl,hl			;b6b0   ; x4
	add hl,bc			;b6b1
	ld a,(0eb03h)		;b6b2   ; 0xEB03 columna de la letra
	ld c,a			;b6b5
	ld b,000h		;b6b6   ; en 16 bits
	add hl,bc			;b6b8
	ld bc,0b4d7h		;b6b9
	add hl,bc			;b6bc
	ld a,(hl)			;b6bd
	or a			;b6be   ; es cero?
	jp nz,nombre_cursor		;b6bf   ; nombre_cursor: El cursor
	ld a,(0eb04h)		;b6c2   ; 0xEB04 fila de la letra
	cp 005h		;b6c5   ; compara con 5
	jp nz,nombre_abajo_dos		;b6c7   ; nombre_abajo_dos: Dos filas, si hay un hueco
	ld a,(0eb03h)		;b6ca   ; 0xEB03 columna de la letra
	dec a			;b6cd
	ld (0eb03h),a		;b6ce   ; 0xEB03 columna de la letra
	jp nombre_cursor		;b6d1   ; nombre_cursor: El cursor
nombre_abajo_dos:		; Dos filas, si hay un hueco
	inc a			;b6d4
	ld (0eb04h),a		;b6d5   ; 0xEB04 fila de la letra
nombre_cursor:		; El cursor
	ld a,(0eb04h)		;b6d8   ; 0xEB04 fila de la letra
	add a,a			;b6db
	add a,008h		;b6dc
	ld e,a			;b6de
	ld a,(0eb03h)		;b6df   ; 0xEB03 columna de la letra
	add a,a			;b6e2
	add a,005h		;b6e3
	call 06df7h		;b6e5   ; b01 pon_cursor_menu: El cursor que gira, en la columna A y la fila E
	jp nombre_mira		;b6e8   ; nombre_mira: Una vuelta
nada:		; La rutina 1 de la tabla: devuelve 0. Se la llama en cada vuelta de espera
	xor a			;b6eb   ; devuelve 0
	ret			;b6ec
cura_a_todos:		; DE de vida a los cuatro. No la llama nadie
	ld e,l			;b6ed   ; DE = HL
	ld d,h			;b6ee
	push hl			;b6ef
	ld hl,0e12ah		;b6f0   ; 0xE12A personaje 1
	call 0726ah		;b6f3   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	pop de			;b6f6
	ld hl,0e16bh		;b6f7   ; 0xE16B personaje 2
	push de			;b6fa
	call 0726ah		;b6fb   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	pop de			;b6fe
	ld hl,0e1ach		;b6ff   ; 0xE1AC personaje 3
	push de			;b702
	call 0726ah		;b703   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	pop de			;b706
	ld hl,0e1edh		;b707   ; 0xE1ED personaje 4
	call 0726ah		;b70a   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	ret			;b70d
magia_a_todos:		; A de magia a los cuatro. No la llama nadie
	ld e,a			;b70e
	ld hl,0e12ah		;b70f   ; 0xE12A personaje 1
	push af			;b712
	call 072a3h		;b713   ; b01 suma_magia: Suma E a la magia, entre 0 y la maxima
	pop de			;b716
	ld e,d			;b717
	ld hl,0e16bh		;b718   ; 0xE16B personaje 2
	push de			;b71b
	call 072a3h		;b71c   ; b01 suma_magia: Suma E a la magia, entre 0 y la maxima
	pop de			;b71f
	ld hl,0e1ach		;b720   ; 0xE1AC personaje 3
	push de			;b723
	call 072a3h		;b724   ; b01 suma_magia: Suma E a la magia, entre 0 y la maxima
	pop de			;b727
	ld hl,0e1edh		;b728   ; 0xE1ED personaje 4
	call 072a3h		;b72b   ; b01 suma_magia: Suma E a la magia, entre 0 y la maxima
	ret			;b72e

; ----------------------------------------------------------------------
; DATOS hueco_19: Ceros hasta el final del banco
;   0xb72f..0xc000  (2257 bytes)
DATA_hueco_19:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b72f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b73f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b74f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b75f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b76f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b77f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b78f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b79f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b80f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b81f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b82f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b83f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b84f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b85f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b86f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b87f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b88f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b89f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b90f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b91f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b92f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b93f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b94f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b95f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b96f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b97f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b98f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b99f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; babf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bacf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; badf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bccf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bddf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bebf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; becf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bedf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfef  ................
	defb 000h	; bfff
