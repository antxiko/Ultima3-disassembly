; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 18
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS t_rutinas_18: Las dos rutinas que se llaman desde fuera: la pelea y la
;   orden de magia
;   0xa000..0xa004  (4 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 18: la pelea y los hechizos =====
; ----------------------------------------------------------------------
DATA_t_rutinas_18:
	defb 004h,0a0h	; a000
	defb 074h,0b4h	; a002

; ======================================================================
; CODIGO 0xa004..0xa131  (301 bytes)
; ======================================================================


pelea_entera:		; Una pelea, de principio a fin: 0 si se gana, 7 si mueren todos
	ld a,001h		;a004
	ld (0e938h),a		;a006   ; 0xE938 se esta en una pelea
	xor a			;a009
	call 07ba8h		;a00a   ; a oscuras
	call 053c7h		;a00d   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	call 04801h		;a010   ; colores_grupo: Los colores de los cuatro del grupo
	ld a,(0e275h)		;a013   ; guarda el juego de letras del sitio
	ld (0ec4ch),a		;a016   ; 0xEC4C juego de letras de antes
	xor a			;a019
	call 05fa6h		;a01a   ; pon_letras: Pone el juego de letras del sitio A, si no estaba
	call que_campo		;a01d   ; el campo de batalla
	ld (0e93eh),a		;a020   ; 0xE93E campo de batalla
	call 05e74h		;a023   ; trae_campo: El campo de batalla A
	call pinta_campo		;a026   ; pinta_campo: El campo de batalla
	ld a,(0e93eh)		;a029   ; 0xE93E campo de batalla
	call coloca_cuatro		;a02c   ; los cuatro, en su sitio
	call que_monstruo		;a02f   ; que_monstruo: El monstruo de la figura E93B
	ld (0e940h),a		;a032   ; que monstruo es
	ld a,(0e93eh)		;a035   ; 0xE93E campo de batalla
	ld e,a			;a038
	ld a,(0e940h)		;a039   ; 0xE940 monstruo
	call coloca_enemigos		;a03c   ; los enemigos
	ld a,(0e940h)		;a03f   ; 0xE940 monstruo
	call 059a5h		;a042   ; nombre_monstruo: Deja en E928 el nombre del monstruo A, para los mensajes
	ld a,0f2h		;a045   ; F2h: han aparecido
	call avisa		;a047   ; avisa: El mensaje A en la ventana de la pelea
	xor a			;a04a
	call 07a3ch		;a04b   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld a,005h		;a04e   ; musica 5: la pelea
	ld (0c000h),a		;a050   ; 0xC000 musica que se pide
	ld a,001h		;a053
	call 07ba8h		;a055   ; b01 pon_colores: De golpe
	call turnos		;a058   ; los turnos
	push af			;a05b
	ld a,01eh		;a05c
	call 07bbdh		;a05e   ; b01 espera_cuadros: Espera A cuadros
	xor a			;a061   ; un segundo y a oscuras
	call 07ba8h		;a062   ; b01 pon_colores: De golpe
	ld a,(0e114h)		;a065   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	call 07a3ch		;a068   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	call 053c7h		;a06b   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	xor a			;a06e
	ld (0e938h),a		;a06f   ; 0xE938 se esta en una pelea
	ld a,(0ec4ch)		;a072   ; 0xEC4C juego de letras de antes
	call 05fa6h		;a075   ; si no se ha ganado, se acabo
	pop af			;a078
	or a			;a079
	ret nz			;a07a
	ld a,(0e940h)		;a07b   ; los personajes del mapa no dejan cofre
	cp 014h		;a07e
	jp nc,pelea_ganada		;a080   ; pelea_ganada: Se ha ganado
	call 077ebh		;a083   ; b01 pon_cofre: Deja un cofre donde se ha ganado la pelea
pelea_ganada:		; Se ha ganado
	ld a,(0e114h)		;a086   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;a089   ; compara con 3
	jp z,pelea_ganada_fin		;a08b   ; pelea_ganada_fin: 0
	ld a,(0e940h)		;a08e   ; el suelo de los altares sigue ahi
	cp 023h		;a091
	jp z,pelea_ganada_pinta		;a093   ; pelea_ganada_pinta: Vuelve a pintar a los que quedan
	ld hl,(0e9b3h)		;a096   ; 0xE9B3 ficha del que ha chocado
	call quita_vencido		;a099   ; quita_vencido: Lo quita del mapa
pelea_ganada_pinta:		; Vuelve a pintar a los que quedan
	call repinta_gente		;a09c   ; repinta_gente: Vuelve a cargar los dibujos de los que habia en el mapa
pelea_ganada_fin:		; 0
	xor a			;a09f   ; devuelve 0
	ret			;a0a0
quita_vencido:		; Lo quita del mapa; si era un pirata, deja el barco
	ex de,hl			;a0a1
	ld a,(0e9b6h)		;a0a2   ; 0xE9B6 van en barco
	or a			;a0a5   ; es cero?
	jp nz,quita_vencido_otro		;a0a6   ; quita_vencido_otro: No era un barco
	ld hl,00001h		;a0a9
	add hl,de			;a0ac   ; 1Ch: los piratas
	ld a,(hl)			;a0ad
	cp 01ch		;a0ae
	jp nz,quita_vencido_otro		;a0b0   ; quita_vencido_otro: No era un barco
	push de			;a0b3
	call quita_barcos		;a0b4   ; quita_barcos: Quita el barco que hubiera
	pop de			;a0b7
	ld hl,00003h		;a0b8
	add hl,de			;a0bb
	ld a,(hl)			;a0bc
	ld (0e87ch),a		;a0bd   ; 0xE87C X del barco (FFh, no hay)
	ld hl,00004h		;a0c0   ; su barco, para el grupo
	add hl,de			;a0c3
	ld a,(hl)			;a0c4
	ld (0e87dh),a		;a0c5   ; 0xE87D Y del barco
	ld a,(0e114h)		;a0c8   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	push de			;a0cb
	cp 002h		;a0cc
	jp nc,quita_vencido_barco		;a0ce   ; quita_vencido_barco: El barco, a la vista
	call 089a6h		;a0d1   ; b02 guarda_barco: Donde se queda
quita_vencido_barco:		; El barco, a la vista
	xor a			;a0d4
	pop de			;a0d5
	ld (de),a			;a0d6
	call 08a2fh		;a0d7   ; b02 mete_barco: Mete el barco, echando a otro si hace falta
	ret			;a0da
quita_vencido_otro:		; No era un barco
	ld a,(0e114h)		;a0db   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	dec a			;a0de   ; era 1?
	jp nz,quita_vencido_ya		;a0df   ; quita_vencido_ya: Fuera
	ld hl,00001h		;a0e2
	add hl,de			;a0e5   ; en Ambrosia, el que hace el tipo 0Fh se queda
	ld a,(hl)			;a0e6
	cp 00fh		;a0e7
	jp nz,quita_vencido_ya		;a0e9   ; quita_vencido_ya: Fuera
	ret			;a0ec
quita_vencido_ya:		; Fuera
	xor a			;a0ed
	ld (de),a			;a0ee
	ld hl,00007h		;a0ef
	add hl,de			;a0f2
	ld a,(hl)			;a0f3
	push de			;a0f4
	ld e,000h		;a0f5
	ld c,0d4h		;a0f7
	call 04d70h		;a0f9   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	pop de			;a0fc
	ld hl,00001h		;a0fd
	add hl,de			;a100
	ld a,(hl)			;a101
	sub 015h		;a102
	cp 008h		;a104   ; los monstruos no enfadan a nadie
	ret c			;a106
	ld a,(0e113h)		;a107   ; 0xE113 lugar
	cp 007h		;a10a   ; ni la gente del pueblo de Yew
	ret z			;a10c   ; los demas si: ahora les persiguen
	call 0892ch		;a10d   ; b02 enfada: Desde ahora todos persiguen al grupo, y salen guardias
	ret			;a110
quita_barcos:		; Quita el barco que hubiera
	ld hl,0e872h		;a111   ; 0xE872 los que hay a la vista: doce fichas de doce bytes
quita_barcos_otro:		; Otro
	ld bc,0000ch		;a114
	add hl,bc			;a117
	ld a,(hl)			;a118   ; es FFh, el final?
	inc a			;a119   ; era FFh?
	ret z			;a11a
	ld a,(hl)			;a11b
	push hl			;a11c
	or a			;a11d
	jp z,quita_barcos_sigue		;a11e   ; quita_barcos_sigue: El siguiente
	push hl			;a121
	inc hl			;a122
	ld a,(hl)			;a123
	pop hl			;a124
	cp 005h		;a125
	jp nz,quita_barcos_sigue		;a127   ; quita_barcos_sigue: El siguiente
	call 08e47h		;a12a   ; b02 borra_ficha: Lo borra del todo
quita_barcos_sigue:		; El siguiente
	pop hl			;a12d
	jp quita_barcos_otro		;a12e   ; quita_barcos_otro: Otro

; ----------------------------------------------------------------------
; DATOS t_monstruos: Que monstruos salen de cada figura del mapa: el primero y
;   cuantos mas
;   0xa131..0xa141  (16 bytes)
DATA_t_monstruos:
	defb 000h,003h	; a131
	defb 004h,004h	; a133
	defb 00ch,002h	; a135
	defb 00ah,001h	; a137
	defb 014h,000h	; a139
	defb 00fh,004h	; a13b
	defb 015h,000h	; a13d
	defb 016h,000h	; a13f

; ======================================================================
; CODIGO 0xa141..0xa29e  (349 bytes)
; ======================================================================


que_monstruo:		; El monstruo de la figura E93B
	ld a,(0e93bh)		;a141   ; 0xE93B contra quien es la pelea
	cp 01eh		;a144   ; compara con 30
	jp nz,que_monstruo_gente		;a146   ; 1Eh: el suelo de los altares, el 23h
	ld a,023h		;a149
	ret			;a14b
que_monstruo_gente:		; La gente del mapa, desde el 1Eh
	sub 015h		;a14c
	cp 008h		;a14e
	jp c,que_monstruo_azar		;a150   ; que_monstruo_azar: Los demas, al azar entre unos cuantos
	ld a,(0e93bh)		;a153   ; 0xE93B contra quien es la pelea
	add a,01eh		;a156
	ret			;a158
que_monstruo_azar:		; Los demas, al azar entre unos cuantos
	add a,a			;a159
	push af			;a15a
	inc a			;a15b
	ld l,a			;a15c
	ld h,000h		;a15d   ; el indice, en 16 bits
	ld bc,0a131h		;a15f
	add hl,bc			;a162
	ld a,(hl)			;a163
	call 0878fh		;a164   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;a167
	ld l,h			;a168
	ld h,000h		;a169   ; el indice, en 16 bits
	ld bc,0a131h		;a16b
	add hl,bc			;a16e
	add a,(hl)			;a16f
	ret			;a170
repinta_gente:		; Vuelve a cargar los dibujos de los que habia en el mapa
	ld hl,0e872h		;a171   ; 0xE872 los que hay a la vista: doce fichas de doce bytes
repinta_gente_otro:		; Otro
	ld bc,0000ch		;a174
	add hl,bc			;a177
	ld a,(hl)			;a178
	cp 0ffh		;a179   ; FFh: no hay, o se acaba
	ret z			;a17b
	push hl			;a17c
	or a			;a17d
	jp z,repinta_gente_sigue		;a17e   ; repinta_gente_sigue: El siguiente
	ld (0ec4dh),hl		;a181   ; 0xEC4D la ficha
	push hl			;a184
	inc hl			;a185
	ld e,(hl)			;a186
	ld hl,(0ec4dh)		;a187   ; 0xEC4D la ficha
	ld bc,00007h		;a18a
	add hl,bc			;a18d
	ld a,(hl)			;a18e
	ld hl,0ec4fh		;a18f   ; 0xEC4F la figura
	ld (hl),e			;a192
	ld (0ec50h),a		;a193   ; 0xEC50 el hueco
	call 04938h		;a196   ; color_personaje: Los colores de alguien del mapa
	pop de			;a199
	ld hl,00006h		;a19a
	add hl,de			;a19d
	ld (hl),000h		;a19e
	ld c,000h		;a1a0
	ld hl,0ec4fh		;a1a2   ; 0xEC4F la figura
	ld e,(hl)			;a1a5
	ld a,(0ec50h)		;a1a6   ; 0xEC50 el hueco
	call 04946h		;a1a9   ; dibujo_personaje: Lleva a la VRAM el dibujo de alguien del mapa
repinta_gente_sigue:		; El siguiente
	pop hl			;a1ac
	jp repinta_gente_otro		;a1ad   ; repinta_gente_otro: Otro
pinta_campo:		; El campo de batalla: 9 x 12 casillas con un borde
	ld hl,01a00h		;a1b0
	call 04493h		;a1b3   ; numera_tercio: Escribe 0, 1, 2... 255 en la VRAM desde HL
	ld hl,0e6c5h		;a1b6   ; 0xE6C5 las casillas que se ven
	ld (0ec51h),hl		;a1b9   ; la fila de casillas
	xor a			;a1bc
	ld (0ec54h),a		;a1bd   ; 0xEC54 la fila
pinta_campo_fila:		; Una fila
	cp 00ch		;a1c0   ; compara con 12
	jp nc,pinta_campo_fin		;a1c2   ; pinta_campo_fin: Y la ventana de estado
	push af			;a1c5
	xor a			;a1c6
pinta_campo_casilla:		; Una casilla
	cp 00ah		;a1c7
	jp nc,pinta_campo_sigue		;a1c9   ; pinta_campo_sigue: La siguiente
	ld (0ec53h),a		;a1cc   ; 0xEC53 la columna
	push af			;a1cf
	dec a			;a1d0
	cp 009h		;a1d1
	jp nc,pinta_campo_borde		;a1d3   ; pinta_campo_borde: El borde
	ld hl,(0ec51h)		;a1d6   ; 0xEC51 puntero al campo
	ld a,(hl)			;a1d9
	inc hl			;a1da
	ld (0ec51h),hl		;a1db   ; 0xEC51 puntero al campo
	and 03fh		;a1de   ; los seis bits bajos: de 0 a 63
	jp pinta_campo_pon		;a1e0   ; pinta_campo_pon: La pone
pinta_campo_borde:		; El borde
	ld a,022h		;a1e3
pinta_campo_pon:		; La pone
	ld c,a			;a1e5
	ld a,(0ec54h)		;a1e6   ; 0xEC54 la fila
	add a,a			;a1e9   ; x2
	add a,a			;a1ea   ; x4
	add a,a			;a1eb   ; x8
	add a,a			;a1ec
	ld e,a			;a1ed
	ld d,000h		;a1ee
	ld a,(0ec53h)		;a1f0   ; 0xEC53 la columna
	add a,a			;a1f3   ; x2
	add a,a			;a1f4   ; x4
	add a,a			;a1f5   ; x8
	add a,a			;a1f6
	ld l,a			;a1f7
	ld h,000h		;a1f8   ; el indice, en 16 bits
	call 0796ah		;a1fa   ; b01 pon_casilla_en: Pone la casilla C en el punto X = HL, Y = DE de la pantalla
	pop af			;a1fd
	inc a			;a1fe
	jp pinta_campo_casilla		;a1ff   ; pinta_campo_casilla: Una casilla
pinta_campo_sigue:		; La siguiente
	pop af			;a202
	inc a			;a203
	ld (0ec54h),a		;a204   ; 0xEC54 la fila
	jp pinta_campo_fila		;a207   ; pinta_campo_fila: Una fila
pinta_campo_fin:		; Y la ventana de estado
	ld a,001h		;a20a
	call 0519eh		;a20c   ; ventana_grupo: Abre
	ret			;a20f
turnos:		; Los turnos de la pelea
	xor a			;a210
	ld (0e268h),a		;a211   ; 0xE268 cuenta de turnos
	call pinta_enemigos		;a214   ; pinta_enemigos: Los enemigos
	ld a,0ffh		;a217
	ld (0e24dh),a		;a219   ; 0xE24D dibujo puesto del 4
	ld (0e245h),a		;a21c   ; 0xE245 dibujo puesto del 3
	ld (0e23dh),a		;a21f   ; 0xE23D dibujo puesto del 2
	ld (0e235h),a		;a222   ; 0xE235 dibujo puesto
	call 04dc8h		;a225   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	call 08145h		;a228   ; b02 boton: El primer boton
	or a			;a22b   ; que ha dicho?
	jp nz,turnos_grupo		;a22c   ; turnos_grupo: Primero los cuatro
	call 08165h		;a22f   ; b02 boton_no: El segundo boton
	or a			;a232
turnos_grupo:		; Primero los cuatro
	ld e,000h		;a233
	ld hl,0e983h		;a235   ; 0xE983 una ficha antes de la primera
turnos_uno:		; Uno
	ld bc,00008h		;a238
	add hl,bc			;a23b
	ld a,(hl)			;a23c   ; es FFh, el final?
	inc a			;a23d   ; era FFh?
	jp z,turnos_enemigos		;a23e   ; turnos_enemigos: Luego los enemigos, si el tiempo no esta parado
	ld a,(hl)			;a241
	or a			;a242   ; es cero?
	jp z,turnos_sigue		;a243   ; turnos_sigue: El siguiente
	push de			;a246
	push hl			;a247   ; lo que hace: 1, ha ganado; 4, escapa
	call turno_personaje		;a248   ; turno_personaje: El turno de uno
	pop hl			;a24b
	pop de			;a24c
	cp 001h		;a24d
	jp nz,turnos_escapa		;a24f   ; turnos_escapa: Se han ido
	ld a,02ah		;a252   ; mensaje 2A: Habéis aniquilado a: {cifra}.
	call avisa		;a254   ; 2Ah: los ha vencido a todos
	xor a			;a257   ; devuelve 0
	ret			;a258
turnos_escapa:		; Se han ido
	cp 004h		;a259
	jp nz,turnos_sigue		;a25b   ; turnos_sigue: El siguiente
	ld a,004h		;a25e
	ret			;a260
turnos_sigue:		; El siguiente
	inc e			;a261
	jp turnos_uno		;a262   ; turnos_uno: Uno
turnos_enemigos:		; Luego los enemigos, si el tiempo no esta parado
	ld a,(0e272h)		;a265   ; 0xE272 pasos que quedan con el tiempo parado
	or a			;a268   ; es cero?
	jp nz,turnos_fin		;a269   ; turnos_fin: Pasa un turno
	ld hl,0e93bh		;a26c   ; 0xE93B contra quien es la pelea
turnos_enemigo:		; Uno
	ld bc,00008h		;a26f
	add hl,bc			;a272
	ld a,(hl)			;a273   ; es FFh, el final?
	inc a			;a274   ; era FFh?
	jp z,turnos_fin		;a275   ; turnos_fin: Pasa un turno
	ld a,(hl)			;a278
	or a			;a279   ; es cero?
	jp z,turnos_enemigo		;a27a   ; turnos_enemigo: Uno
	push hl			;a27d
	call turno_enemigo		;a27e   ; turno_enemigo: Lo que hace un enemigo
	pop hl			;a281
	or a			;a282
	jp z,turnos_enemigo		;a283   ; turnos_enemigo: Uno
	ld a,007h		;a286   ; han muerto todos
	ret			;a288
turnos_fin:		; Pasa un turno
	call 0855fh		;a289   ; b02 pasa_turno: Un turno
	ld a,(0e933h)		;a28c   ; 0xE933 cuantos quedan vivos
	or a			;a28f   ; es cero?
	jp nz,turnos_otra		;a290   ; turnos_otra: Otra ronda
	ld a,007h		;a293
	ret			;a295
turnos_otra:		; Otra ronda
	ld a,001h		;a296
	call 0519eh		;a298   ; ventana_grupo: Abre
	jp turnos_grupo		;a29b   ; turnos_grupo: Primero los cuatro

; ----------------------------------------------------------------------
; DATOS t_dx_pelea: Lo que suma a la X cada rumbo
;   0xa29e..0xa2a7  (9 bytes)
DATA_t_dx_pelea:
	defb 000h,000h,000h,001h,000h,000h,000h,0ffh,000h	; a29e  .........

; ----------------------------------------------------------------------
; DATOS t_dy_pelea: Y a la Y
;   0xa2a7..0xa2b0  (9 bytes)
DATA_t_dy_pelea:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h	; a2a7  .........

; ======================================================================
; CODIGO 0xa2b0..0xa665  (949 bytes)
; ======================================================================


pinta_enemigos:		; Los enemigos; los del suelo de los altares no se ven
	ld a,(0e940h)		;a2b0   ; 0xE940 monstruo
	cp 023h		;a2b3   ; compara con 35
	ret z			;a2b5
	ld a,(0e268h)		;a2b6   ; 0xE268 cuenta de turnos
	and 007h		;a2b9
	jp nz,pinta_enemigos_todos		;a2bb   ; pinta_enemigos_todos: Los ocho
	ld a,(0e942h)		;a2be   ; cada ocho turnos cambian de paso
	xor 001h		;a2c1
	ld (0e942h),a		;a2c3   ; 0xE942 paso con que se pinta
pinta_enemigos_todos:		; Los ocho
	ld e,000h		;a2c6
	ld hl,0e93bh		;a2c8   ; 0xE93B contra quien es la pelea
pinta_enemigo:		; Uno
	ld bc,00008h		;a2cb
	add hl,bc			;a2ce
	ld a,(hl)			;a2cf   ; es FFh, el final?
	inc a			;a2d0   ; era FFh?
	ret z			;a2d1
	ld a,(hl)			;a2d2
	push hl			;a2d3
	push de			;a2d4
	or a			;a2d5
	jp z,pinta_enemigo_sigue		;a2d6   ; pinta_enemigo_sigue: El siguiente
	ld a,(0e268h)		;a2d9   ; 0xE268 cuenta de turnos
	and 007h		;a2dc
	ld (0ec55h),hl		;a2de   ; 0xEC55 la ficha
	ld hl,0ec57h		;a2e1   ; 0xEC57 el hueco
	ld (hl),e			;a2e4
	or a			;a2e5
	jp nz,pinta_enemigo_sitio		;a2e6   ; pinta_enemigo_sitio: Donde esta
	ld a,(0e941h)		;a2e9   ; 0xE941 es de los grandes
	ld c,a			;a2ec
	push bc			;a2ed
	ld a,(0e942h)		;a2ee   ; 0xE942 paso con que se pinta
	ld c,a			;a2f1
	ld a,(0e940h)		;a2f2   ; 0xE940 monstruo
	ld hl,0ec57h		;a2f5   ; 0xEC57 el hueco
	ld (hl),e			;a2f8
	ld e,a			;a2f9
	push de			;a2fa
	ld hl,0ec57h		;a2fb   ; 0xEC57 el hueco
	ld e,(hl)			;a2fe
	ld a,e			;a2ff
	pop de			;a300
	call 04af7h		;a301   ; dibujo_combate: Lleva a la VRAM el dibujo de un enemigo de la pelea
	pop bc			;a304
pinta_enemigo_sitio:		; Donde esta
	ld a,(0e941h)		;a305   ; 0xE941 es de los grandes
	ld c,a			;a308
	push bc			;a309
	ld hl,(0ec55h)		;a30a   ; 0xEC55 la ficha
	ex de,hl			;a30d
	ld hl,00002h		;a30e
	add hl,de			;a311
	ld c,(hl)			;a312
	ld hl,00001h		;a313
	add hl,de			;a316
	ld a,(hl)			;a317
	add a,010h		;a318
	ld e,a			;a31a
	push de			;a31b
	ld hl,0ec57h		;a31c   ; 0xEC57 el hueco
	ld e,(hl)			;a31f
	ld a,e			;a320
	pop de			;a321
	call 04cf7h		;a322   ; pon_enemigo: Un enemigo de la pelea en la pantalla
	pop bc			;a325
pinta_enemigo_sigue:		; El siguiente
	pop de			;a326
	inc e			;a327
	pop hl			;a328
	jp pinta_enemigo		;a329   ; pinta_enemigo: Uno
golpe_dibujo:		; El dibujo del golpe, en X = A, Y = E: parpadea cuatro veces
	ld (0ec58h),a		;a32c   ; 0xEC58 la X
	ld hl,0ec59h		;a32f   ; 0xEC59 la Y
	ld (hl),e			;a332
	ld a,00ah		;a333   ; sonido 10: golpe
	ld (0c001h),a		;a335   ; 0xC001 sonido que se pide
	ld a,001h		;a338
	call carga_tiro		;a33a   ; carga_tiro: El dibujo del golpe o del tiro, en el hueco 8
	xor a			;a33d
golpe_parpadea:		; Una vez
	cp 004h		;a33e
	ret nc			;a340
	push af			;a341
	ld a,(0ec59h)		;a342   ; 0xEC59 la Y
	ld e,a			;a345
	ld a,(0ec58h)		;a346   ; 0xEC58 la X
	call pon_tiro		;a349   ; pon_tiro: El tiro, en su sitio
	ld a,004h		;a34c
	call 07bbdh		;a34e   ; b01 espera_cuadros: Espera A cuadros
	call quita_tiro		;a351   ; quita_tiro: Fuera
	ld a,004h		;a354
	call 07bbdh		;a356   ; b01 espera_cuadros: Espera A cuadros
	pop af			;a359
	inc a			;a35a
	jp golpe_parpadea		;a35b   ; golpe_parpadea: Una vez
carga_tiro:		; El dibujo del golpe o del tiro, en el hueco 8
	ld c,000h		;a35e
	push bc			;a360
	ld c,a			;a361
	ld e,017h		;a362
	ld a,008h		;a364
	call 04af7h		;a366   ; dibujo_combate: Lleva a la VRAM el dibujo de un enemigo de la pelea
	pop bc			;a369
	ret			;a36a
pon_tiro:		; El tiro, en su sitio
	ld c,000h		;a36b
	push bc			;a36d
	ld c,e			;a36e
	add a,010h		;a36f
	ld e,a			;a371
	ld a,008h		;a372
	call 04cf7h		;a374   ; pon_enemigo: Un enemigo de la pelea en la pantalla
	pop bc			;a377
	ret			;a378
quita_tiro:		; Fuera
	ld c,000h		;a379
	push bc			;a37b
	ld c,0d4h		;a37c
	ld e,000h		;a37e
	ld a,008h		;a380
	call 04cf7h		;a382   ; pon_enemigo: Un enemigo de la pelea en la pantalla
	pop bc			;a385
	ret			;a386
turno_enemigo:		; Lo que hace un enemigo
	ld (0ec5ah),hl		;a387   ; 0xEC5A la ficha
	ld a,(0e939h)		;a38a   ; 0xE939 el enemigo lanza rayos
	or a			;a38d   ; es cero?
	jp z,enemigo_pega		;a38e   ; enemigo_pega: Si tiene a alguien al lado, le pega
	push hl			;a391   ; lanza rayos, la mitad de las veces
	call 041a8h		;a392   ; azar: Un byte al azar
	and 001h		;a395
	pop hl			;a397
	or a			;a398
	jp z,enemigo_pega		;a399   ; enemigo_pega: Si tiene a alguien al lado, le pega
	call rayo_enemigo		;a39c   ; rayo_enemigo: Un rayo que no falla, a uno al azar
	jp enemigo_fin		;a39f   ; enemigo_fin: Medio segundo
enemigo_pega:		; Si tiene a alguien al lado, le pega
	call alguien_al_lado		;a3a2   ; alguien_al_lado: Quien del grupo esta al lado de este enemigo
	ld a,l			;a3a5
	or h			;a3a6
	jp z,enemigo_dispara		;a3a7   ; enemigo_dispara: Si dispara, la mitad de las veces
	ex de,hl			;a3aa
	ld hl,(0ec5ah)		;a3ab   ; 0xEC5A la ficha
	call pega_enemigo		;a3ae   ; pega_enemigo: Pega a DE
	jp enemigo_fin		;a3b1   ; enemigo_fin: Medio segundo
enemigo_dispara:		; Si dispara, la mitad de las veces
	ld a,(0e93ah)		;a3b4   ; 0xE93A que mas hace el enemigo
	cp 003h		;a3b7   ; compara con 3
	jp nz,enemigo_anda		;a3b9   ; enemigo_anda: Si no, se acerca
	call 041a8h		;a3bc   ; azar: Un byte al azar
	and 001h		;a3bf
	jp z,enemigo_anda		;a3c1   ; enemigo_anda: Si no, se acerca
	ld hl,(0ec5ah)		;a3c4   ; 0xEC5A la ficha
	call dispara_enemigo		;a3c7   ; dispara_enemigo: Un tiro en linea recta
	jp enemigo_fin		;a3ca   ; enemigo_fin: Medio segundo
enemigo_anda:		; Si no, se acerca
	ld hl,(0ec5ah)		;a3cd   ; 0xEC5A la ficha
	call acerca		;a3d0   ; acerca: Se acerca al mas cercano
enemigo_fin:		; Medio segundo; 1 si no queda nadie
	ld a,01eh		;a3d3
	call 07bbdh		;a3d5   ; b01 espera_cuadros: Espera A cuadros
	ld a,(0e933h)		;a3d8   ; 0xE933 cuantos quedan vivos
	or a			;a3db   ; es cero?
	jp nz,enemigo_fin_0		;a3dc   ; enemigo_fin_0: Quedan
	ld a,001h		;a3df   ; devuelve 1
	ret			;a3e1
enemigo_fin_0:		; Quedan
	xor a			;a3e2   ; devuelve 0
	ret			;a3e3
acerca:		; Se acerca al mas cercano; si no puede, por el otro lado
	ld e,000h		;a3e4
	ld (0ec5ch),hl		;a3e6   ; 0xEC5C ficha del enemigo
	push hl			;a3e9
	call hacia_quien		;a3ea   ; hacia_quien: Hacia donde ir para llegar al mas cercano del grupo
	ld hl,(0ec5ch)		;a3ed   ; 0xEC5C ficha del enemigo
	ld bc,00005h		;a3f0
	add hl,bc			;a3f3
	ld (hl),a			;a3f4
	ld (0ec5eh),a		;a3f5   ; 0xEC5E rumbo
	pop hl			;a3f8
	ld de,0e943h		;a3f9   ; 0xE943 los ocho enemigos: fichas de ocho bytes
	call choca_delante		;a3fc   ; hay otro enemigo ahi
	ld a,l			;a3ff
	or h			;a400
	jp nz,acerca_otro		;a401   ; acerca_otro: Por el otro lado
	ld hl,(0ec5ch)		;a404   ; 0xEC5C ficha del enemigo
	call pisa_enemigo		;a407   ; pisa_enemigo: Si el enemigo puede pisar ahi
	or a			;a40a   ; que ha dicho?
	jp z,acerca_anda		;a40b   ; acerca_anda: Anda 16 puntos
acerca_otro:		; Por el otro lado
	ld a,(0ec5eh)		;a40e   ; 0xEC5E rumbo
	cp 001h		;a411   ; compara con 1
	jp z,acerca_lados		;a413   ; acerca_lados: Iba arriba o abajo
	cp 005h		;a416
	jp nz,acerca_arriba		;a418   ; acerca_arriba: Iba a los lados
acerca_lados:		; Iba arriba o abajo
	ld hl,00002h		;a41b
	jp acerca_prueba		;a41e   ; acerca_prueba: Prueba
acerca_arriba:		; Iba a los lados
	ld hl,00001h		;a421
acerca_prueba:		; Prueba
	ld e,l			;a424
	ld hl,(0ec5ch)		;a425   ; 0xEC5C ficha del enemigo
	ld (0ec5ch),hl		;a428   ; 0xEC5C ficha del enemigo
	push hl			;a42b
	call hacia_quien		;a42c   ; hacia_quien: Hacia donde ir para llegar al mas cercano del grupo
	ld hl,(0ec5ch)		;a42f   ; 0xEC5C ficha del enemigo
	ld bc,00005h		;a432
	add hl,bc			;a435
	ld (hl),a			;a436
	ld (0ec5eh),a		;a437   ; 0xEC5E rumbo
	pop hl			;a43a
	ld de,0e943h		;a43b   ; 0xE943 los ocho enemigos: fichas de ocho bytes
	call choca_delante		;a43e   ; choca_delante: Quien de la lista DE esta en la casilla de delante de HL
	ld a,l			;a441
	or h			;a442
	jp nz,acerca_no		;a443   ; acerca_no: No puede
	ld hl,(0ec5ch)		;a446   ; 0xEC5C ficha del enemigo
	call pisa_enemigo		;a449   ; pisa_enemigo: Si el enemigo puede pisar ahi
	or a			;a44c   ; que ha dicho?
	jp z,acerca_anda		;a44d   ; acerca_anda: Anda 16 puntos
acerca_no:		; No puede
	ld a,001h		;a450   ; devuelve 1
	ret			;a452
acerca_anda:		; Anda 16 puntos
	ld a,010h		;a453
acerca_punto:		; Un punto
	push af			;a455
	ld hl,(0ec5ch)		;a456   ; 0xEC5C ficha del enemigo
	push hl			;a459
	inc hl			;a45a
	push hl			;a45b
	ld a,(hl)			;a45c
	ld hl,(0ec5eh)		;a45d   ; 0xEC5E rumbo
	ld h,000h		;a460
	push af			;a462
	ld a,l			;a463
	ld (0ec5eh),a		;a464   ; 0xEC5E rumbo
	pop af			;a467
	ld bc,0a29eh		;a468
	add hl,bc			;a46b
	add a,(hl)			;a46c
	pop hl			;a46d
	ld (hl),a			;a46e
	pop hl			;a46f
	inc hl			;a470
	inc hl			;a471
	push hl			;a472
	ld a,(hl)			;a473
	ld hl,(0ec5eh)		;a474   ; 0xEC5E rumbo
	ld h,000h		;a477
	ld bc,0a2a7h		;a479
	add hl,bc			;a47c
	add a,(hl)			;a47d
	pop hl			;a47e
	ld (hl),a			;a47f
	ld a,001h		;a480
	call 07bbdh		;a482   ; b01 espera_cuadros: Espera A cuadros
	call pinta_enemigos		;a485   ; pinta_enemigos: Los enemigos
	pop af			;a488
	push af			;a489
	and 007h		;a48a
	jp nz,acerca_punto_fin		;a48c   ; acerca_punto_fin: Otro
	call 05e9dh		;a48f   ; mueve_letras: Cada 30 cuadros cambia el dibujo de las letras que se mueven
acerca_punto_fin:		; Otro
	ld hl,0e268h		;a492   ; 0xE268 cuenta de turnos
	inc (hl)			;a495
	pop af			;a496
	dec a			;a497   ; era 1?
	jp nz,acerca_punto		;a498   ; acerca_punto: Un punto
	xor a			;a49b   ; devuelve 0
	ret			;a49c
pisa_enemigo:		; Si el enemigo puede pisar ahi: los del mar, solo agua
	call pisa		;a49d   ; pisa: Que hay delante
	ld l,a			;a4a0
	ld a,(0e940h)		;a4a1   ; 0xE940 monstruo
	sub 014h		;a4a4
	cp 002h		;a4a6
	jp nc,pisa_tierra		;a4a8   ; pisa_tierra: Los de tierra
	ld a,l			;a4ab
	cp 002h		;a4ac
	jp z,pisa_si		;a4ae   ; pisa_si: Puede
	ld a,001h		;a4b1   ; devuelve 1
	ret			;a4b3
pisa_si:		; Puede
	xor a			;a4b4   ; devuelve 0
	ret			;a4b5
pisa_tierra:		; Los de tierra
	inc l			;a4b6   ; es cero?
	dec l			;a4b7
	jp z,pisa_tierra_si		;a4b8   ; pisa_tierra_si: Puede
	ld a,001h		;a4bb   ; devuelve 1
	ret			;a4bd
pisa_tierra_si:		; Puede
	xor a			;a4be   ; devuelve 0
	ret			;a4bf
hacia_quien:		; Hacia donde ir para llegar al mas cercano del grupo
	ld c,l			;a4c0   ; BC = HL
	ld b,h			;a4c1
	ld hl,0e98bh		;a4c2   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	ld (0ec61h),hl		;a4c5   ; 0xEC61 el mas cercano
	ld a,0ffh		;a4c8
	ld (0ec63h),a		;a4ca   ; de momento, lejisimos
	push de			;a4cd
	ld hl,00001h		;a4ce
	add hl,bc			;a4d1
	ld a,(hl)			;a4d2
	rrca			;a4d3   ; entre 2
	rrca			;a4d4   ; entre 4
	rrca			;a4d5   ; entre 8
	rrca			;a4d6   ; entre 16
	and 00fh		;a4d7   ; de puntos a casillas
	ld (0ec64h),a		;a4d9   ; 0xEC64 su X, en casillas
	push af			;a4dc
	ld hl,00002h		;a4dd
	add hl,bc			;a4e0
	ld a,(hl)			;a4e1
	rrca			;a4e2   ; entre 2
	rrca			;a4e3   ; entre 4
	rrca			;a4e4   ; entre 8
	rrca			;a4e5   ; entre 16
	and 00fh		;a4e6   ; de puntos a casillas
	ld hl,0e983h		;a4e8   ; 0xE983 una ficha antes de la primera
	ld (0ec65h),a		;a4eb   ; 0xEC65 su Y, en casillas
hacia_quien_otro:		; Uno
	ld bc,00008h		;a4ee
	add hl,bc			;a4f1
	ld a,(hl)			;a4f2   ; es FFh, el final?
	inc a			;a4f3   ; era FFh?
	jp z,hacia_quien_ya		;a4f4   ; hacia_quien_ya: El mas cercano
	ld a,(hl)			;a4f7
	push hl			;a4f8
	or a			;a4f9
	jp z,hacia_quien_sigue		;a4fa   ; hacia_quien_sigue: El siguiente
	ld (0ec5fh),hl		;a4fd   ; 0xEC5F la ficha del grupo
	inc hl			;a500
	ld a,(hl)			;a501
	rrca			;a502   ; entre 2
	rrca			;a503   ; entre 4
	rrca			;a504   ; entre 8
	rrca			;a505   ; entre 16
	and 00fh		;a506   ; de puntos a casillas
	ld hl,(0ec64h)		;a508   ; 0xEC64 su X, en casillas
	sub l			;a50b
	call cuadrado		;a50c   ; cuadrado: A por A
	push af			;a50f
	ld hl,(0ec5fh)		;a510   ; 0xEC5F la ficha del grupo
	inc hl			;a513
	inc hl			;a514
	ld a,(hl)			;a515
	rrca			;a516   ; entre 2
	rrca			;a517   ; entre 4
	rrca			;a518   ; entre 8
	rrca			;a519   ; entre 16
	and 00fh		;a51a   ; de puntos a casillas
	ld hl,(0ec65h)		;a51c   ; 0xEC65 su Y, en casillas
	sub l			;a51f
	call cuadrado		;a520   ; cuadrado: A por A
	pop hl			;a523
	add a,h			;a524
	ld hl,(0ec63h)		;a525   ; 0xEC63 distancia del mas cercano
	cp l			;a528
	jp nc,hacia_quien_sigue		;a529   ; la suma de los cuadrados
	ld (0ec63h),a		;a52c   ; 0xEC63 distancia del mas cercano
	ld hl,(0ec5fh)		;a52f   ; 0xEC5F la ficha del grupo
	ld (0ec61h),hl		;a532   ; 0xEC61 el mas cercano
hacia_quien_sigue:		; El siguiente
	pop hl			;a535
	jp hacia_quien_otro		;a536   ; hacia_quien_otro: Uno
hacia_quien_ya:		; El mas cercano
	ld hl,(0ec61h)		;a539   ; 0xEC61 el mas cercano
	ld (0ec61h),hl		;a53c   ; 0xEC61 el mas cercano
	inc hl			;a53f
	ld a,(hl)			;a540
	rrca			;a541   ; entre 2
	rrca			;a542   ; entre 4
	rrca			;a543   ; entre 8
	rrca			;a544   ; entre 16
	and 00fh		;a545   ; de puntos a casillas
	pop hl			;a547
	ld l,h			;a548
	sub l			;a549
	ld (0ec67h),a		;a54a   ; 0xEC67 distancia en X
	call absoluto		;a54d   ; absoluto: A sin signo
	push af			;a550
	ld hl,(0ec61h)		;a551   ; 0xEC61 el mas cercano
	ex de,hl			;a554
	ld hl,00002h		;a555
	add hl,de			;a558
	ld a,(hl)			;a559
	rrca			;a55a   ; entre 2
	rrca			;a55b   ; entre 4
	rrca			;a55c   ; entre 8
	rrca			;a55d   ; entre 16
	and 00fh		;a55e   ; de puntos a casillas
	ld hl,(0ec65h)		;a560   ; 0xEC65 su Y, en casillas
	sub l			;a563
	ld (0ec66h),a		;a564   ; 0xEC66 distancia en Y
	call absoluto		;a567   ; absoluto: A sin signo
	pop hl			;a56a
	pop de			;a56b
	cp h			;a56c   ; el eje en que este mas lejos
	jp nc,hacia_x		;a56d   ; hacia_x: E = 2
	ld a,e			;a570
	and 001h		;a571
	jp z,hacia_x_ya		;a573   ; hacia_x_ya: A los lados
hacia_x:		; E = 2: por el otro
	ld a,e			;a576
	and 002h		;a577
	jp z,hacia_y		;a579   ; hacia_y: Arriba o abajo
hacia_x_ya:		; A los lados
	ld a,(0ec67h)		;a57c   ; 0xEC67 distancia en X
	and 080h		;a57f
	jp z,hacia_derecha		;a581   ; hacia_derecha: A la derecha
	ld hl,00007h		;a584
	jp hacia_x_fin		;a587   ; hacia_x_fin: Ese
hacia_derecha:		; A la derecha
	ld hl,00003h		;a58a
hacia_x_fin:		; Ese
	ld a,l			;a58d
	ret			;a58e
hacia_y:		; Arriba o abajo
	ld a,(0ec66h)		;a58f   ; 0xEC66 distancia en Y
	and 080h		;a592
	jp z,hacia_abajo		;a594   ; hacia_abajo: Abajo
	ld hl,00001h		;a597
	jp hacia_y_fin		;a59a   ; hacia_y_fin: Ese
hacia_abajo:		; Abajo
	ld hl,00005h		;a59d
hacia_y_fin:		; Ese
	ld a,l			;a5a0
	ret			;a5a1
cuadrado:		; A por A
	ld b,a			;a5a2
	call 06654h		;a5a3   ; b01 multiplica_8: A = A * B
	ret			;a5a6
absoluto:		; A sin signo
	ld l,a			;a5a7
	ld a,l			;a5a8
	and 080h		;a5a9
	jp z,absoluto_ya		;a5ab   ; absoluto_ya: Positivo
	xor a			;a5ae
	sub l			;a5af
	ret			;a5b0
absoluto_ya:		; Positivo
	ld a,l			;a5b1
	ret			;a5b2
rayo_enemigo:		; Un rayo que no falla, a uno al azar
	push hl			;a5b3
rayo_enemigo_tira:		; Que este vivo
	ld a,003h		;a5b4
	call 0878fh		;a5b6   ; b02 dado: Un numero al azar de 0 a A
	ld l,a			;a5b9
	ld h,000h		;a5ba   ; el indice, en 16 bits
	add hl,hl			;a5bc   ; x2
	add hl,hl			;a5bd   ; x4
	add hl,hl			;a5be   ; x8
	ld bc,0e98bh		;a5bf   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	add hl,bc			;a5c2   ; el que toca
	ld a,(hl)			;a5c3
	or a			;a5c4   ; es cero?
	jp z,rayo_enemigo_tira		;a5c5   ; rayo_enemigo_tira: Que este vivo
	ld a,008h		;a5c8   ; sonido 8: el enemigo lanza un rayo
	ld (0c001h),a		;a5ca   ; 0xC001 sonido que se pide
	ld a,003h		;a5cd
	push hl			;a5cf
	call 087dah		;a5d0   ; b02 destello: La pantalla se pone blanca A veces
	ld a,01eh		;a5d3
	call 07bbdh		;a5d5   ; b01 espera_cuadros: Espera A cuadros
	pop de			;a5d8
	pop hl			;a5d9
	call hiere_grupo		;a5da   ; hiere_grupo: Le hace dano
	ret			;a5dd
pega_enemigo:		; Pega a DE: le da si un numero de 0 a la armadura mas 10 sale menor que 8
	ld (0ec68h),hl		;a5de   ; 0xEC68 la ficha del enemigo
	ex de,hl			;a5e1   ; guarda DE, por HL
	ld (0ec6ah),hl		;a5e2   ; 0xEC6A la ficha del que recibe
	ex de,hl			;a5e5
	ld hl,0e98bh		;a5e6   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	ld a,e			;a5e9   ; resta de dos parejas
	sub l			;a5ea
	ld l,a			;a5eb   ; la parte baja
	ld a,d			;a5ec
	sbc a,h			;a5ed   ; la alta, con lo que se lleve
	ld h,a			;a5ee
	ld de,00008h		;a5ef
	call 06612h		;a5f2   ; b01 divide_signo: HL = HL / DE, con signo
	ld h,000h		;a5f5
	ld c,l			;a5f7
	ld b,h			;a5f8
	add hl,hl			;a5f9   ; x2
	add hl,hl			;a5fa   ; x4
	add hl,hl			;a5fb   ; x8
	add hl,hl			;a5fc   ; x16
	add hl,hl			;a5fd   ; x32
	add hl,hl			;a5fe   ; x64
	add hl,bc			;a5ff   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a600   ; 0xE12A personaje 1
	add hl,bc			;a603   ; el que toca
	ex de,hl			;a604
	ld a,(0e114h)		;a605   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	dec a			;a608   ; era 1?
	jp z,pega_enemigo_exodus		;a609   ; en Ambrosia
	ld a,(0e113h)		;a60c   ; 0xE113 lugar
	or a			;a60f   ; es cero?
	jp nz,pega_enemigo_tira		;a610   ; pega_enemigo_tira: Tira
pega_enemigo_exodus:		; Lleva la 7?
	ld hl,00038h		;a613   ; ficha +0x38: armadura puesta
	add hl,de			;a616   ; y en el castillo de Exodus, sin la armadura 7 no falla nunca
	ld a,(hl)			;a617   ; armadura puesta
	cp 007h		;a618
	jp nz,pega_enemigo_da		;a61a   ; pega_enemigo_da: Le da
pega_enemigo_tira:		; Tira
	ld hl,00038h		;a61d   ; ficha +0x38: armadura puesta
	add hl,de			;a620   ; donde esta ese dato
	ld a,(hl)			;a621   ; armadura puesta
	add a,00ah		;a622
	call 0878fh		;a624   ; b02 dado: Un numero al azar de 0 a A
	cp 008h		;a627   ; compara con 8
	jp nc,pega_enemigo_falla		;a629   ; pega_enemigo_falla: Falla
pega_enemigo_da:		; Le da
	ld hl,(0ec6ah)		;a62c   ; 0xEC6A la ficha del que recibe
	ex de,hl			;a62f
	ld hl,(0ec68h)		;a630   ; 0xEC68 la ficha del enemigo
	call hiere_grupo		;a633   ; hiere_grupo: Le hace dano
	ret			;a636
pega_enemigo_falla:		; Falla
	ld a,00bh		;a637   ; sonido 11: falla
	ld (0c001h),a		;a639   ; 0xC001 sonido que se pide
	ld a,024h		;a63c   ; mensaje 24: El ataque ha fallado.
	call avisa		;a63e   ; avisa: El mensaje A en la ventana de la pelea
	ret			;a641
dispara_enemigo:		; Un tiro en linea recta
	ld (0ec6ch),hl		;a642   ; 0xEC6C la ficha del enemigo
	ld e,000h		;a645
	push hl			;a647
	call hacia_quien		;a648   ; hacia_quien: Hacia donde ir para llegar al mas cercano del grupo
	pop de			;a64b
	ld hl,00005h		;a64c
	add hl,de			;a64f
	ld (hl),a			;a650
	ex de,hl			;a651
	ld de,0e98bh		;a652   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	ld c,000h		;a655
	call tiro		;a657   ; tiro: Un tiro en linea recta desde HL
	ld a,l			;a65a
	or h			;a65b
	ret z			;a65c
	ex de,hl			;a65d
	ld hl,(0ec6ch)		;a65e   ; 0xEC6C la ficha del enemigo
	call pega_enemigo		;a661   ; pega_enemigo: Pega a DE
	ret			;a664

; ----------------------------------------------------------------------
; DATOS t_dano_sitio: Lo que se suma al dano por clase de sitio: 0 el mundo,
;   30 Ambrosia y los castillos (el de Exodus tambien), 10 los calabozos, 20
;   los pueblos
;   0xa665..0xa66b  (6 bytes)
DATA_t_dano_sitio:
	defb 000h,01eh,01eh,00ah,014h,000h	; a665

; ======================================================================
; CODIGO 0xa66b..0xa804  (409 bytes)
; ======================================================================


hiere_grupo:		; Le hace dano: 6 mas un numero de 0 al nivel mas la vida del monstruo entre 8; el doble si es de los grandes
	ld c,e			;a66b   ; BC = DE
	ld b,d			;a66c
	ld a,00ah		;a66d   ; sonido 10: golpe
	ld (0c001h),a		;a66f   ; 0xC001 sonido que se pide
	ld (0ec6eh),hl		;a672   ; 0xEC6E la ficha del enemigo
	ld hl,00002h		;a675
	add hl,bc			;a678
	ld e,(hl)			;a679
	ld hl,00001h		;a67a
	add hl,bc			;a67d
	ld a,(hl)			;a67e
	push bc			;a67f
	call golpe_dibujo		;a680   ; golpe_dibujo: El dibujo del golpe, en X = A, Y = E
	ld hl,0e98bh		;a683   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	pop bc			;a686
	ld a,c			;a687   ; resta de dos parejas
	sub l			;a688
	ld l,a			;a689   ; la parte baja
	ld a,b			;a68a
	sbc a,h			;a68b   ; la alta, con lo que se lleve
	ld h,a			;a68c
	ld de,00008h		;a68d
	push bc			;a690
	call 06612h		;a691   ; b01 divide_signo: HL = HL / DE, con signo
	ld h,000h		;a694
	ld c,l			;a696
	ld b,h			;a697
	add hl,hl			;a698   ; x2
	add hl,hl			;a699   ; x4
	add hl,hl			;a69a   ; x8
	add hl,hl			;a69b   ; x16
	add hl,hl			;a69c   ; x32
	add hl,hl			;a69d   ; x64
	add hl,bc			;a69e   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a69f   ; 0xE12A personaje 1
	add hl,bc			;a6a2   ; el que toca
	ld (0ec70h),hl		;a6a3   ; 0xEC70 el personaje
	push hl			;a6a6
	ld hl,(0ec6eh)		;a6a7   ; 0xEC6E la ficha del enemigo
	ld bc,00007h		;a6aa
	add hl,bc			;a6ad
	ld a,(hl)			;a6ae
	pop hl			;a6af
	push hl			;a6b0   ; el nivel
	ld bc,00036h		;a6b1   ; ficha +0x36: nivel
	add hl,bc			;a6b4   ; donde esta ese dato
	add a,(hl)			;a6b5
	call 0878fh		;a6b6   ; b02 dado: Un numero al azar de 0 a A
	add a,006h		;a6b9
	push af			;a6bb
	ld a,(0e941h)		;a6bc   ; 0xE941 es de los grandes
	ld b,a			;a6bf
	pop af			;a6c0
	call 065f1h		;a6c1   ; b01 por_2n: A por 2 elevado a B
	ld hl,0e114h		;a6c4   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	ld c,(hl)			;a6c7
	ld b,000h		;a6c8   ; en 16 bits
	ld hl,0a665h		;a6ca
	add hl,bc			;a6cd
	add a,(hl)			;a6ce
	ld l,a			;a6cf
	ld h,000h		;a6d0   ; el indice, en 16 bits
	ex de,hl			;a6d2
	pop hl			;a6d3
	call 072f6h		;a6d4   ; b01 quita_vida: Quita DE a la vida de HL
	pop hl			;a6d7
	or a			;a6d8   ; muerto
	jp z,hiere_vivo		;a6d9   ; hiere_vivo: Sigue vivo
	call muere_en_pelea		;a6dc   ; muere_en_pelea: Muerto
	jp hiere_fin		;a6df   ; hiere_fin: Y la ventana de estado
hiere_vivo:		; Sigue vivo
	ld a,022h		;a6e2   ; mensaje 22: {nombre} ha recibido {cosa} de daño.
	call avisa		;a6e4   ; avisa: El mensaje A en la ventana de la pelea
	ld a,(0e93ah)		;a6e7   ; 0xE93A que mas hace el enemigo
	dec a			;a6ea   ; era 1?
	jp nz,hiere_veneno		;a6eb   ; 1: roba
	ld hl,(0ec70h)		;a6ee   ; 0xEC70 el personaje
	call roba		;a6f1   ; roba: Le quita un arma o una armadura que no lleve puesta
	jp hiere_fin		;a6f4   ; hiere_fin: Y la ventana de estado
hiere_veneno:		; 2: envenena
	ld a,(0e93ah)		;a6f7   ; 0xE93A que mas hace el enemigo
	cp 002h		;a6fa   ; compara con 2
	jp nz,hiere_fin		;a6fc   ; hiere_fin: Y la ventana de estado
	ld hl,(0ec70h)		;a6ff   ; 0xEC70 el personaje
	call envenena		;a702   ; envenena: Una de cada cuatro veces
hiere_fin:		; Y la ventana de estado
	ld a,01eh		;a705
	call 07bbdh		;a707   ; b01 espera_cuadros: Espera A cuadros
	ld a,001h		;a70a
	call 0519eh		;a70c   ; ventana_grupo: Abre
	ret			;a70f
envenena:		; Una de cada cuatro veces
	ld a,003h		;a710
	push hl			;a712
	call 0878fh		;a713   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;a716
	or a			;a717
	ret nz			;a718
	call 07360h		;a719   ; b01 veneno: Envenena a quien este sano
	or a			;a71c   ; que ha dicho?
	ret z			;a71d
	call copia_campo		;a71e   ; copia_campo: Pasa el campo a la pagina 2, con los personajes, para escribir encima
	ld c,028h		;a721
	ld e,02eh		;a723   ; mensaje 2E: {nombre} está envenenado.
	xor a			;a725
	call 057b1h		;a726   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	call 0501ah		;a729   ; pagina_0: La de jugar
	call pelea_vuelve		;a72c   ; pelea_vuelve: Vuelve a la pantalla de la pelea
	ret			;a72f
roba:		; Le quita un arma o una armadura que no lleve puesta: 15 de cada 16 veces
	ld (0ec72h),hl		;a730   ; 0xEC72 el personaje
	ld a,00fh		;a733
	push hl			;a735
	call 0878fh		;a736   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;a739
	or a			;a73a
	ret z			;a73b
	push hl			;a73c
	call 041a8h		;a73d   ; azar: Un byte al azar
	and 001h		;a740
	pop hl			;a742
	or a			;a743
	jp z,roba_armadura		;a744   ; un arma o una armadura
	ld e,001h		;a747
	call 08830h		;a749   ; b02 cuenta_armas: Cuantas armas distintas lleva, desde la E
	or a			;a74c   ; que ha dicho?
	ret z			;a74d
	dec a			;a74e   ; era 1?
	jp nz,roba_arma		;a74f   ; roba_arma: Un arma
	ld hl,(0ec72h)		;a752   ; 0xEC72 el personaje
	ld bc,00037h		;a755   ; ficha +0x37: arma puesta
	add hl,bc			;a758   ; donde esta ese dato
	ld a,(hl)			;a759   ; arma puesta
	or a			;a75a   ; es cero?
	ret nz			;a75b
roba_arma:		; Un arma
	ld hl,(0ec72h)		;a75c   ; 0xEC72 el personaje
	ex de,hl			;a75f
	ld hl,0000dh		;a760   ; ficha +0x0D: armas que tiene
	add hl,de			;a763   ; donde esta ese dato
	ld c,l			;a764   ; BC = HL
	ld b,h			;a765
	ld hl,00037h		;a766   ; ficha +0x37: arma puesta
	add hl,de			;a769   ; donde esta ese dato
	ld e,(hl)			;a76a
	ld a,00fh		;a76b
	call quita_una		;a76d   ; quita_una: Deja a cero una de las que tenga, menos la que lleva
	jp roba_avisa		;a770   ; roba_avisa: D7h
roba_armadura:		; Una armadura
	ld a,00fh		;a773
	push hl			;a775
	call 0878fh		;a776   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;a779   ; 15 de cada 16
	or a			;a77a
	jp nz,roba_armadura_si		;a77b   ; roba_armadura_si: Le quita una
	ret			;a77e
roba_armadura_si:		; Le quita una
	ld e,001h		;a77f
	call 08842h		;a781   ; b02 cuenta_armaduras: Y armaduras
	or a			;a784   ; que ha dicho?
	ret z			;a785
	dec a			;a786   ; era 1?
	jp nz,roba_armadura_cual		;a787   ; roba_armadura_cual: Cual
	ld hl,(0ec72h)		;a78a   ; 0xEC72 el personaje
	ld bc,00038h		;a78d   ; ficha +0x38: armadura puesta
	add hl,bc			;a790   ; donde esta ese dato
	ld a,(hl)			;a791   ; armadura puesta
	or a			;a792   ; es cero?
	ret nz			;a793
roba_armadura_cual:		; Cual
	ld hl,(0ec72h)		;a794   ; 0xEC72 el personaje
	ex de,hl			;a797
	ld hl,0001dh		;a798   ; ficha +0x1D: armaduras que tiene
	add hl,de			;a79b   ; donde esta ese dato
	ld c,l			;a79c   ; BC = HL
	ld b,h			;a79d
	ld hl,00038h		;a79e   ; ficha +0x38: armadura puesta
	add hl,de			;a7a1   ; donde esta ese dato
	ld e,(hl)			;a7a2
	ld a,007h		;a7a3
	call quita_una		;a7a5   ; quita_una: Deja a cero una de las que tenga, menos la que lleva
roba_avisa:		; D7h: le han robado algo
	call copia_campo		;a7a8   ; copia_campo: Pasa el campo a la pagina 2, con los personajes, para escribir encima
	ld c,032h		;a7ab
	ld e,0d7h		;a7ad   ; mensaje D7: A {nombre} le han robado algo.
	xor a			;a7af
	call 057b1h		;a7b0   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	call 0501ah		;a7b3   ; pagina_0: La de jugar
	call pelea_vuelve		;a7b6   ; pelea_vuelve: Vuelve a la pantalla de la pelea
	ret			;a7b9
quita_una:		; Deja a cero una de las que tenga, menos la que lleva
	ld hl,0ec75h		;a7ba   ; 0xEC75 la que lleva puesta
	ld (hl),e			;a7bd
	ld l,c			;a7be   ; HL = BC
	ld h,b			;a7bf
	ld (0ec76h),hl		;a7c0   ; 0xEC76 puntero a las cuentas
	ld (0ec74h),a		;a7c3   ; 0xEC74 el tope del azar
quita_una_tira:		; Busca
	call 041a8h		;a7c6   ; azar: Un byte al azar
	ld hl,(0ec74h)		;a7c9   ; 0xEC74 el tope del azar
	and l			;a7cc
	ld (0ec78h),a		;a7cd   ; 0xEC78 la que le toca
	or a			;a7d0
	jp z,quita_una_tira		;a7d1   ; quita_una_tira: Busca
	ld hl,(0ec75h)		;a7d4   ; 0xEC75 la que lleva puesta
	cp l			;a7d7
	jp z,quita_una_tira		;a7d8   ; quita_una_tira: Busca
	ld l,a			;a7db
	ld h,000h		;a7dc   ; el indice, en 16 bits
	ex de,hl			;a7de   ; trae DE, por HL
	ld hl,(0ec76h)		;a7df   ; 0xEC76 puntero a las cuentas
	ex de,hl			;a7e2
	add hl,de			;a7e3
	ld a,(hl)			;a7e4
	or a			;a7e5   ; es cero?
	jp z,quita_una_tira		;a7e6   ; quita_una_tira: Busca
	ld a,(0ec78h)		;a7e9   ; 0xEC78 la que le toca
	ld l,a			;a7ec
	ld h,000h		;a7ed   ; el indice, en 16 bits
	add hl,de			;a7ef
	ld (hl),000h		;a7f0
	ret			;a7f2
muere_en_pelea:		; Muerto: fuera de la pantalla
	xor a			;a7f3
	ld (hl),a			;a7f4
	push hl			;a7f5
	inc hl			;a7f6
	inc hl			;a7f7
	ld (hl),0d4h		;a7f8
	pop hl			;a7fa
	call pinta_del_grupo		;a7fb   ; pinta_del_grupo: Uno
	ld a,029h		;a7fe   ; mensaje 29: {nombre} ha muerto.
	call avisa		;a800   ; avisa: El mensaje A en la ventana de la pelea
	ret			;a803

; ----------------------------------------------------------------------
; DATOS t_ocho_x: Las ocho casillas de alrededor, en X
;   0xa804..0xa80d  (9 bytes)
DATA_t_ocho_x:
	defb 000h,000h,010h,010h,010h,000h,0f0h,0f0h,0f0h	; a804  .........

; ----------------------------------------------------------------------
; DATOS t_ocho_y: Y en Y
;   0xa80d..0xa816  (9 bytes)
DATA_t_ocho_y:
	defb 000h,0f0h,0f0h,000h,010h,010h,010h,000h,0f0h	; a80d  .........

; ======================================================================
; CODIGO 0xa816..0xa87a  (100 bytes)
; ======================================================================


alguien_al_lado:		; Quien del grupo esta al lado de este enemigo; 0, nadie
	ld (0ec79h),hl		;a816   ; 0xEC79 la ficha del enemigo
	ld e,000h		;a819
alguien_al_lado_otro:		; Una de las ocho
	ld a,e			;a81b
	cp 008h		;a81c
	jp nc,alguien_al_lado_no		;a81e   ; alguien_al_lado_no: Nadie
	ld hl,0ec7bh		;a821   ; 0xEC7B que casilla de las ocho
	ld (hl),e			;a824
	ld hl,(0ec79h)		;a825   ; 0xEC79 la ficha del enemigo
	ex de,hl			;a828
	ld hl,00004h		;a829
	add hl,de			;a82c
	ld l,(hl)			;a82d
	push hl			;a82e
	ld hl,00002h		;a82f
	add hl,de			;a832
	ld a,(hl)			;a833
	ex de,hl			;a834
	ld (0ec79h),hl		;a835   ; 0xEC79 la ficha del enemigo
	ld hl,0ec7bh		;a838   ; 0xEC7B que casilla de las ocho
	ld e,(hl)			;a83b
	ld l,e			;a83c
	ld h,000h		;a83d   ; el indice, en 16 bits
	ld bc,0a80dh		;a83f
	add hl,bc			;a842
	add a,(hl)			;a843
	ld l,a			;a844
	push hl			;a845
	ld hl,0ec7bh		;a846   ; 0xEC7B que casilla de las ocho
	ld (hl),e			;a849
	ld hl,(0ec79h)		;a84a   ; 0xEC79 la ficha del enemigo
	ex de,hl			;a84d
	ld hl,00001h		;a84e
	add hl,de			;a851
	ld a,(hl)			;a852
	push de			;a853
	ld hl,0ec7bh		;a854   ; 0xEC7B que casilla de las ocho
	ld e,(hl)			;a857
	ld l,e			;a858
	ld h,000h		;a859   ; el indice, en 16 bits
	ld bc,0a804h		;a85b
	add hl,bc			;a85e
	add a,(hl)			;a85f
	ld c,a			;a860
	pop de			;a861
	ex de,hl			;a862
	ld de,0e98bh		;a863   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	call choca		;a866   ; choca: Quien de la lista DE toca el cuadro X = C
	pop bc			;a869
	pop bc			;a86a
	ld a,l			;a86b
	or h			;a86c
	ret nz			;a86d
	ld hl,0ec7bh		;a86e   ; 0xEC7B que casilla de las ocho
	ld e,(hl)			;a871
	inc e			;a872
	jp alguien_al_lado_otro		;a873   ; alguien_al_lado_otro: Una de las ocho
alguien_al_lado_no:		; Nadie
	ld hl,00000h		;a876
	ret			;a879

; ----------------------------------------------------------------------
; DATOS t_en_pelea: Pelear, magia y objeto
;   0xa87a..0xa880  (6 bytes)
DATA_t_en_pelea:
	defb 0bfh,0a9h	; a87a
	defb 0a9h,0a9h	; a87c
	defb 09bh,0a9h	; a87e

; ======================================================================
; CODIGO 0xa880..0xa97b  (251 bytes)
; ======================================================================


turno_personaje:		; El turno de uno: andar, pasar o el menu
	ld a,e			;a880
	ld (0ec7ch),hl		;a881   ; 0xEC7C la ficha
	ld (0ec7eh),a		;a884   ; 0xEC7E cual de los cuatro
	ld l,a			;a887
	ld h,000h		;a888   ; el indice, en 16 bits
	ld c,l			;a88a
	ld b,h			;a88b
	add hl,hl			;a88c   ; x2
	add hl,hl			;a88d   ; x4
	add hl,hl			;a88e   ; x8
	add hl,hl			;a88f   ; x16
	add hl,hl			;a890   ; x32
	add hl,hl			;a891   ; x64
	add hl,bc			;a892   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a893   ; 0xE12A personaje 1
	add hl,bc			;a896   ; el que toca
	ld (0e91ah),hl		;a897   ; 0xE91A a que nombre apunta F3h
	call 0481bh		;a89a   ; se le marca en blanco
personaje_suelta:		; Que suelte los botones
	call 08175h		;a89d   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	or a			;a8a0   ; que ha dicho?
	jp nz,personaje_suelta		;a8a1   ; personaje_suelta: Que suelte los botones
	call 08165h		;a8a4   ; b02 boton_no: El segundo boton
	or a			;a8a7   ; que ha dicho?
	jp nz,personaje_suelta		;a8a8   ; personaje_suelta: Que suelte los botones
	call 08145h		;a8ab   ; b02 boton: El primer boton
	or a			;a8ae   ; que ha dicho?
	jp nz,personaje_suelta		;a8af   ; personaje_suelta: Que suelte los botones
personaje_espera:		; Espera
	call 08175h		;a8b2   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	or a			;a8b5   ; que ha dicho?
	jp z,personaje_pasa		;a8b6   ; personaje_pasa: El segundo boton
	ld hl,(0ec7eh)		;a8b9   ; 0xEC7E cual de los cuatro
	ld h,000h		;a8bc
	add hl,hl			;a8be   ; x2
	add hl,hl			;a8bf   ; x4
	add hl,hl			;a8c0   ; x8
	ld bc,0e234h		;a8c1   ; 0xE234 rumbo
	add hl,bc			;a8c4   ; el que toca
	ld (hl),a			;a8c5
	ld hl,(0ec7ch)		;a8c6   ; 0xEC7C la ficha
	push hl			;a8c9   ; hacia donde
	ld bc,00005h		;a8ca
	add hl,bc			;a8cd
	ld (hl),a			;a8ce
	call 04dc8h		;a8cf   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	pop hl			;a8d2
	call anda_personaje		;a8d3   ; da un paso
	or a			;a8d6   ; que ha dicho?
	jp nz,personaje_quieto		;a8d7   ; personaje_quieto: No ha hecho nada
	jp personaje_fin		;a8da   ; personaje_fin: Fin del turno
personaje_pasa:		; El segundo boton: pasa
	call 08165h		;a8dd   ; b02 boton_no: El segundo boton
	or a			;a8e0   ; que ha dicho?
	jp z,personaje_menu		;a8e1   ; personaje_menu: El primero
	jp personaje_fin		;a8e4   ; personaje_fin: Fin del turno
personaje_menu:		; El primero: el menu
	call 08145h		;a8e7   ; b02 boton: El primer boton
	or a			;a8ea   ; que ha dicho?
	jp z,personaje_quieto		;a8eb   ; personaje_quieto: No ha hecho nada
	ld a,021h		;a8ee   ; 21h: pelear, magia, objeto
	call avisa		;a8f0   ; avisa: El mensaje A en la ventana de la pelea
	ld e,003h		;a8f3
	ld hl,01612h		;a8f5
	call 08263h		;a8f8   ; b02 elige: Menu de E lineas en HL
	ld (0ec7fh),a		;a8fb   ; 0xEC7F lo elegido
	cp 0ffh		;a8fe   ; compara con 255
	jp z,personaje_ventana		;a900   ; personaje_ventana: Si no era magia, la ventana de estado
	ld hl,personaje_vuelve		;a903
	push hl			;a906
	ld l,a			;a907
	ld h,000h		;a908   ; el indice, en 16 bits
	add hl,hl			;a90a   ; x2: dos bytes por entrada
	ld bc,0a87ah		;a90b
	add hl,bc			;a90e
	ld c,(hl)			;a90f   ; la palabra, en BC
	inc hl			;a910
	ld b,(hl)			;a911
	push bc			;a912
	ld hl,(0ec7eh)		;a913   ; 0xEC7E cual de los cuatro
	ld h,000h		;a916
	ld c,l			;a918
	ld b,h			;a919
	add hl,hl			;a91a   ; x2
	add hl,hl			;a91b   ; x4
	add hl,hl			;a91c   ; x8
	add hl,hl			;a91d   ; x16
	add hl,hl			;a91e   ; x32
	add hl,hl			;a91f   ; x64
	add hl,bc			;a920   ; x65: la ficha de un personaje
	ld bc,0e12ah		;a921   ; 0xE12A personaje 1
	add hl,bc			;a924   ; el que toca
	ex de,hl			;a925
	ld hl,(0ec7ch)		;a926   ; 0xEC7C la ficha
	ret			;a929
personaje_vuelve:		; Vuelve de lo que haya hecho
	cp 004h		;a92a
	jp nz,personaje_ventana		;a92c   ; personaje_ventana: Si no era magia, la ventana de estado
	ld a,004h		;a92f
	ret			;a931
personaje_ventana:		; Si no era magia, la ventana de estado
	ld a,(0ec7fh)		;a932   ; 0xEC7F lo elegido
	dec a			;a935   ; era 1?
	jp nz,personaje_fin		;a936   ; personaje_fin: Fin del turno
	ld a,001h		;a939
	call 0519eh		;a93b   ; ventana_grupo: Abre
	jp personaje_fin		;a93e   ; personaje_fin: Fin del turno
personaje_quieto:		; No ha hecho nada
	call pasa_cuadro		;a941   ; pasa_cuadro: Un cuadro de la pelea
	jp personaje_espera		;a944   ; personaje_espera: Espera
personaje_fin:		; Fin del turno
	ld hl,(0ec7eh)		;a947   ; 0xEC7E cual de los cuatro
	ld h,000h		;a94a
	add hl,hl			;a94c   ; x2
	add hl,hl			;a94d   ; x4
	add hl,hl			;a94e   ; x8
	ld bc,0e234h		;a94f   ; 0xE234 rumbo
	add hl,bc			;a952   ; el que toca
	ld (hl),001h		;a953
	call 04dc8h		;a955   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	call 04801h		;a958   ; colores_grupo: Los colores de los cuatro del grupo
	ld hl,(0ec7ch)		;a95b   ; 0xEC7C la ficha
	call pinta_del_grupo		;a95e   ; pinta_del_grupo: Uno
	ld a,014h		;a961
	call 07bbdh		;a963   ; 1 si no quedan enemigos
	ld a,(0e93fh)		;a966   ; 0xE93F enemigos que quedan
	or a			;a969   ; es cero?
	jp nz,personaje_gana		;a96a   ; personaje_gana: Quedan
	ld a,001h		;a96d   ; devuelve 1
	ret			;a96f
personaje_gana:		; Quedan
	ld de,00c08h		;a970
	ld hl,01410h		;a973
	call 054b5h		;a976   ; ventana: Dibuja una ventana
	xor a			;a979   ; devuelve 0
	ret			;a97a

; ----------------------------------------------------------------------
; DATOS t_armas_pelea: Las 16 armas: lo que suman al dano y si alcanzan lejos
;   0xa97b..0xa99b  (32 bytes)
DATA_t_armas_pelea:
	defb 000h,000h	; a97b
	defb 001h,001h	; a97d
	defb 002h,000h	; a97f
	defb 003h,001h	; a981
	defb 004h,000h	; a983
	defb 005h,001h	; a985
	defb 006h,000h	; a987
	defb 007h,000h	; a989
	defb 008h,000h	; a98b
	defb 009h,001h	; a98d
	defb 00ah,000h	; a98f
	defb 00bh,000h	; a991
	defb 00ch,000h	; a993
	defb 00dh,001h	; a995
	defb 00eh,000h	; a997
	defb 00fh,000h	; a999

; ======================================================================
; CODIGO 0xa99b..0xaec4  (1321 bytes)
; ======================================================================


pelea_objeto:		; Usa un objeto
	push de			;a99b
	call copia_campo		;a99c   ; copia_campo: Pasa el campo a la pagina 2, con los personajes, para escribir encima
	pop hl			;a99f
	call 083fah		;a9a0   ; b02 usa_objeto_pelea: Usar un objeto en la pelea
	push af			;a9a3
	call pelea_vuelve		;a9a4   ; pelea_vuelve: Vuelve a la pantalla de la pelea
	pop af			;a9a7
	ret			;a9a8
pelea_magia:		; Hace un hechizo
	push de			;a9a9
	call copia_campo		;a9aa   ; copia_campo: Pasa el campo a la pagina 2, con los personajes, para escribir encima
	pop hl			;a9ad
	call hechizo		;a9ae   ; hechizo: Elige un hechizo, lo paga y lo hace
	call pelea_vuelve		;a9b1   ; pelea_vuelve: Vuelve a la pantalla de la pelea
	ret			;a9b4
pelea_vuelve:		; Vuelve a la pantalla de la pelea
	call 0501ah		;a9b5   ; pagina_0: La de jugar
	call pinta_cuatro		;a9b8   ; pinta_cuatro: Los cuatro, en la pantalla
	call pinta_enemigos		;a9bb   ; pinta_enemigos: Los enemigos
	ret			;a9be
pelea_ataca:		; Ataca con el arma que lleva
	ld (0ec80h),hl		;a9bf   ; 0xEC80 la ficha en la pelea
	ex de,hl			;a9c2   ; guarda DE, por HL
	ld (0ec82h),hl		;a9c3   ; 0xEC82 el personaje
	ex de,hl			;a9c6
	ld a,(0e113h)		;a9c7   ; 0xE113 lugar
	or a			;a9ca   ; es cero?
	jp nz,ataca_si		;a9cb   ; en el castillo de Exodus solo vale el Tenno Tsurugi
	push hl			;a9ce
	ld hl,00037h		;a9cf   ; ficha +0x37: arma puesta
	add hl,de			;a9d2   ; donde esta ese dato
	ld a,(hl)			;a9d3   ; arma puesta
	pop hl			;a9d4
	cp 00fh		;a9d5
	jp z,ataca_si		;a9d7   ; F5h: no se puede usar
	ld a,0f5h		;a9da   ; mensaje F5: No se puede usar.
	call avisa		;a9dc   ; avisa: El mensaje A en la ventana de la pelea
	ret			;a9df
ataca_si:		; Hacia donde
	push de			;a9e0
	call hacia_donde		;a9e1   ; hacia_donde: Pide un rumbo
	pop de			;a9e4
	cp 0ffh		;a9e5   ; FFh: no hay, o se acaba
	ret z			;a9e7
	push de			;a9e8
	ld hl,(0ec80h)		;a9e9   ; 0xEC80 la ficha en la pelea
	ex de,hl			;a9ec
	ld hl,00005h		;a9ed
	add hl,de			;a9f0
	ld (hl),a			;a9f1
	ld hl,0e98bh		;a9f2   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	push af			;a9f5
	ld a,e			;a9f6   ; resta de dos parejas
	sub l			;a9f7
	ld l,a			;a9f8   ; la parte baja
	ld a,d			;a9f9
	sbc a,h			;a9fa   ; la alta, con lo que se lleve
	ld h,a			;a9fb
	ex de,hl			;a9fc   ; guarda DE, por HL
	ld (0ec80h),hl		;a9fd   ; 0xEC80 la ficha en la pelea
	ex de,hl			;aa00
	ld de,00008h		;aa01
	call 06612h		;aa04   ; b01 divide_signo: HL = HL / DE, con signo
	ld h,000h		;aa07
	add hl,hl			;aa09   ; x2
	add hl,hl			;aa0a   ; x4
	add hl,hl			;aa0b   ; x8
	ld bc,0e234h		;aa0c   ; 0xE234 rumbo
	add hl,bc			;aa0f   ; el que toca
	pop af			;aa10
	ld (hl),a			;aa11
	call 04dc8h		;aa12   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	ld a,014h		;aa15
	call 07bbdh		;aa17   ; b01 espera_cuadros: Espera A cuadros
	pop de			;aa1a
	ld hl,00037h		;aa1b   ; ficha +0x37: arma puesta
	add hl,de			;aa1e   ; donde esta ese dato
	ld l,(hl)			;aa1f   ; el arma
	ld h,000h		;aa20   ; el indice, en 16 bits
	add hl,hl			;aa22   ; x2: dos bytes por entrada
	ld bc,0a97bh		;aa23
	add hl,bc			;aa26
	ld (0ec86h),hl		;aa27   ; 0xEC86 ficha del arma
	inc hl			;aa2a
	ld c,(hl)			;aa2b
	ld hl,0ec88h		;aa2c   ; 0xEC88 el arma alcanza lejos
	ld (hl),c			;aa2f
	ld hl,00037h		;aa30   ; ficha +0x37: arma puesta
	add hl,de			;aa33   ; donde esta ese dato
	ld a,(hl)			;aa34   ; arma puesta
	ld hl,(0ec80h)		;aa35   ; 0xEC80 la ficha en la pelea
	push hl			;aa38   ; la daga se tira si no hay nadie al lado
	dec a			;aa39   ; era 1?
	jp nz,ataca_lejos		;aa3a   ; ataca_lejos: De lejos o de cerca
	push bc			;aa3d
	ld de,0e943h		;aa3e   ; 0xE943 los ocho enemigos: fichas de ocho bytes
	call choca_delante		;aa41   ; choca_delante: Quien de la lista DE esta en la casilla de delante de HL
	pop bc			;aa44
	ld a,l			;aa45
	or h			;aa46
	jp z,ataca_lejos		;aa47   ; ataca_lejos: De lejos o de cerca
	ld c,000h		;aa4a
	ld hl,0ec88h		;aa4c   ; 0xEC88 el arma alcanza lejos
	ld (hl),c			;aa4f
ataca_lejos:		; De lejos o de cerca
	pop hl			;aa50
	inc c			;aa51   ; es cero?
	dec c			;aa52
	jp z,ataca_cerca		;aa53   ; ataca_cerca: De cerca
	ld de,0e943h		;aa56   ; 0xE943 los ocho enemigos: fichas de ocho bytes
	ld c,000h		;aa59
	call tiro		;aa5b   ; tiro: Un tiro en linea recta desde HL
	jp ataca_da		;aa5e   ; ataca_da: Si hay alguien
ataca_cerca:		; De cerca
	call da_cerca		;aa61   ; da_cerca: El enemigo de la casilla de delante
ataca_da:		; Si hay alguien
	ld (0ec84h),hl		;aa64   ; 0xEC84 el enemigo
	ld a,l			;aa67
	or h			;aa68
	jp z,ataca_fin		;aa69   ; ataca_fin: Medio segundo
	ld hl,(0ec82h)		;aa6c   ; 0xEC82 el personaje
	push hl			;aa6f
	ld bc,00009h		;aa70
	add hl,bc			;aa73
	ld a,(hl)			;aa74
	call acierta		;aa75   ; acierta: La mitad de las veces
	pop hl			;aa78
	push hl			;aa79
	or a			;aa7a
	jp nz,ataca_hiere		;aa7b   ; ataca_hiere: Le da
	ld a,00bh		;aa7e   ; sonido 11: falla
	ld (0c001h),a		;aa80   ; 0xC001 sonido que se pide
	ld a,024h		;aa83   ; mensaje 24: El ataque ha fallado.
	call avisa		;aa85   ; avisa: El mensaje A en la ventana de la pelea
	jp ataca_daga		;aa88   ; ataca_daga: La daga tirada se pierde
ataca_hiere:		; Le da
	push hl			;aa8b
	ld hl,(0ec86h)		;aa8c   ; 0xEC86 ficha del arma
	ex de,hl			;aa8f
	pop hl			;aa90
	push hl			;aa91
	call dano_personaje		;aa92   ; dano_personaje: Lo que hace un golpe
	ld c,a			;aa95
	pop de			;aa96
	ld hl,(0ec84h)		;aa97   ; 0xEC84 el enemigo
	call hiere_enemigo		;aa9a   ; hiere_enemigo: Quita C de vida al enemigo HL
ataca_daga:		; La daga tirada se pierde
	pop de			;aa9d
	ld hl,00037h		;aa9e   ; ficha +0x37: arma puesta
	add hl,de			;aaa1   ; donde esta ese dato
	ld a,(hl)			;aaa2   ; arma puesta
	dec a			;aaa3   ; era 1?
	jp nz,ataca_fin		;aaa4   ; ataca_fin: Medio segundo
	ld a,(0ec88h)		;aaa7   ; 0xEC88 el arma alcanza lejos
	or a			;aaaa   ; es cero?
	jp z,ataca_fin		;aaab   ; ataca_fin: Medio segundo
	ld hl,0000eh		;aaae
	add hl,de			;aab1
	dec (hl)			;aab2
	jp nz,ataca_fin		;aab3   ; ataca_fin: Medio segundo
	ld hl,00037h		;aab6   ; ficha +0x37: arma puesta
	add hl,de			;aab9   ; donde esta ese dato
	ld (hl),000h		;aaba   ; y si era la ultima, se queda sin arma
ataca_fin:		; Medio segundo
	ld a,01eh		;aabc
	call 07bbdh		;aabe   ; b01 espera_cuadros: Espera A cuadros
	ret			;aac1
hacia_donde:		; Pide un rumbo: FFh si se deja
	push hl			;aac2
hacia_donde_suelta:		; Que suelte los botones
	call 08175h		;aac3   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	or a			;aac6   ; que ha dicho?
	jp nz,hacia_donde_suelta		;aac7   ; hacia_donde_suelta: Que suelte los botones
	call 08145h		;aaca   ; b02 boton: El primer boton
	or a			;aacd   ; que ha dicho?
	jp nz,hacia_donde_suelta		;aace   ; hacia_donde_suelta: Que suelte los botones
	call 08165h		;aad1   ; b02 boton_no: El segundo boton
	or a			;aad4   ; que ha dicho?
	jp nz,hacia_donde_suelta		;aad5   ; hacia_donde_suelta: Que suelte los botones
	ld a,026h		;aad8   ; 26h: hacia donde?
	call avisa		;aada   ; avisa: El mensaje A en la ventana de la pelea
	pop hl			;aadd
	ld bc,00005h		;aade
	add hl,bc			;aae1
	ld a,(hl)			;aae2
hacia_donde_espera:		; Espera
	call 08165h		;aae3   ; b02 boton_no: El segundo boton
	or a			;aae6   ; que ha dicho?
	jp z,hacia_donde_mira		;aae7   ; hacia_donde_mira: El rumbo
	ld a,0ffh		;aaea
	ret			;aaec
hacia_donde_mira:		; El rumbo
	call 08175h		;aaed   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	or a			;aaf0   ; que ha dicho?
	ret nz			;aaf1
	call pasa_cuadro		;aaf2   ; pasa_cuadro: Un cuadro de la pelea
	jp hacia_donde_espera		;aaf5   ; hacia_donde_espera: Espera
dano_personaje:		; Lo que hace un golpe: (5 a 15) por la fuerza entre 10, mas el arma; la mitad a los grandes
	ld a,00ah		;aaf8
	ld (0ec89h),hl		;aafa   ; 0xEC89 el personaje
	push de			;aafd
	call 0878fh		;aafe   ; b02 dado: Un numero al azar de 0 a A
	add a,005h		;ab01
	ld e,a			;ab03
	ld d,000h		;ab04
	ld hl,(0ec89h)		;ab06   ; 0xEC89 el personaje
	ld bc,00008h		;ab09   ; la fuerza
	add hl,bc			;ab0c
	ld l,(hl)			;ab0d
	ld h,000h		;ab0e   ; el indice, en 16 bits
	call 06661h		;ab10   ; b01 multiplica: HL = HL * DE
	ld de,0000ah		;ab13
	call 06638h		;ab16   ; entre 10
	pop de			;ab19
	ld a,(de)			;ab1a
	ld e,a			;ab1b
	ld d,000h		;ab1c   ; mas lo del arma
	add hl,de			;ab1e
	ld a,(0e941h)		;ab1f   ; 0xE941 es de los grandes
	ld b,a			;ab22
	call 065e8h		;ab23   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;ab26
	ret			;ab27
pasa_cuadro:		; Un cuadro de la pelea
	ld a,(0e272h)		;ab28   ; 0xE272 pasos que quedan con el tiempo parado
	or a			;ab2b   ; es cero?
	jp nz,pasa_cuadro_ya		;ab2c   ; pasa_cuadro_ya: Las letras que se mueven
	call pinta_enemigos		;ab2f   ; pinta_enemigos: Los enemigos
pasa_cuadro_ya:		; Las letras que se mueven
	call 05e9dh		;ab32   ; mueve_letras: Cada 30 cuadros cambia el dibujo de las letras que se mueven
	ld hl,0e268h		;ab35   ; 0xE268 cuenta de turnos
	inc (hl)			;ab38
	ld a,002h		;ab39
	call 07bbdh		;ab3b   ; b01 espera_cuadros: Espera A cuadros
	ret			;ab3e
hiere_enemigo:		; Quita C de vida al enemigo HL; si muere, su experiencia va para DE
	ex de,hl			;ab3f   ; guarda DE, por HL
	ld (0ec8dh),hl		;ab40   ; 0xEC8D quien se lleva la experiencia
	ex de,hl			;ab43
	push bc			;ab44
	ld c,l			;ab45   ; BC = HL
	ld b,h			;ab46
	ld l,c			;ab47   ; HL = BC
	ld h,b			;ab48
	ld (0ec8bh),hl		;ab49   ; 0xEC8B ficha del que recibe
	ld hl,00002h		;ab4c
	add hl,bc			;ab4f
	ld e,(hl)			;ab50
	ld hl,00001h		;ab51
	add hl,bc			;ab54
	ld a,(hl)			;ab55
	call golpe_dibujo		;ab56   ; golpe_dibujo: El dibujo del golpe, en X = A, Y = E
	ld a,(0e940h)		;ab59   ; 0xE940 monstruo
	pop bc			;ab5c
	cp 01eh		;ab5d
	jp z,enemigo_vive		;ab5f   ; enemigo_vive: Aguanta
	ld hl,(0ec8bh)		;ab62   ; 1Eh: al rey no se le hiere
	ex de,hl			;ab65
	ld hl,00003h		;ab66
	add hl,de			;ab69
	ld a,c			;ab6a
	cp (hl)			;ab6b
	jp c,enemigo_vive		;ab6c   ; enemigo_vive: Aguanta
enemigo_muere:		; Muere
	xor a			;ab6f
	ld (de),a			;ab70
	ld hl,00002h		;ab71
	add hl,de			;ab74
	ld (hl),0d4h		;ab75
	ld hl,0e93fh		;ab77   ; 0xE93F enemigos que quedan
	dec (hl)			;ab7a
	ld hl,00004h		;ab7b
	add hl,de			;ab7e
	ld l,(hl)			;ab7f
	push de			;ab80
	push hl			;ab81
	ld hl,0e943h		;ab82   ; 0xE943 los ocho enemigos: fichas de ocho bytes
	ld a,e			;ab85   ; resta de dos parejas
	sub l			;ab86
	ld l,a			;ab87   ; la parte baja
	ld a,d			;ab88
	sbc a,h			;ab89   ; la alta, con lo que se lleve
	ld h,a			;ab8a
	ld de,00008h		;ab8b
	call 06612h		;ab8e   ; b01 divide_signo: HL = HL / DE, con signo
	ld a,l			;ab91
	ld e,000h		;ab92
	ld c,0d4h		;ab94
	call 04cf7h		;ab96   ; pon_enemigo: Un enemigo de la pelea en la pantalla
	pop bc			;ab99
	ld a,023h		;ab9a   ; mensaje 23: {nombre} ha acabado con {cifra}.
	call avisa		;ab9c   ; avisa: El mensaje A en la ventana de la pelea
	ld a,01eh		;ab9f
	call 07bbdh		;aba1   ; b01 espera_cuadros: Espera A cuadros
	pop de			;aba4   ; su experiencia
	ld hl,00006h		;aba5
	add hl,de			;aba8
	ld e,(hl)			;aba9
	ld d,000h		;abaa
	ld hl,(0ec8dh)		;abac   ; 0xEC8D quien se lleva la experiencia
	call 082ceh		;abaf   ; b02 suma_experiencia: Y con la experiencia
	ld a,0dch		;abb2   ; mensaje DC: {nombre} ha ganado {cosa} EXP.
	call avisa		;abb4   ; avisa: El mensaje A en la ventana de la pelea
	ld a,00ah		;abb7
	call 07bbdh		;abb9   ; b01 espera_cuadros: Espera A cuadros
	ld a,001h		;abbc   ; devuelve 1
	ret			;abbe
enemigo_vive:		; Aguanta
	ld l,c			;abbf
	ld h,000h		;abc0   ; el indice, en 16 bits
	ld e,002h		;abc2
	push bc			;abc4
	call 072deh		;abc5   ; b01 cifra_mensaje: Deja el numero HL como texto E de los mensajes
	ld a,028h		;abc8   ; mensaje 28: {nombre} ha hecho {cosa} de daño.
	call avisa		;abca   ; avisa: El mensaje A en la ventana de la pelea
	ld a,01eh		;abcd
	call 07bbdh		;abcf   ; b01 espera_cuadros: Espera A cuadros
	ld hl,(0ec8bh)		;abd2   ; 0xEC8B ficha del que recibe
	inc hl			;abd5
	inc hl			;abd6
	inc hl			;abd7
	ld a,(hl)			;abd8
	pop bc			;abd9
	sub c			;abda
	ld (hl),a			;abdb
	xor a			;abdc   ; devuelve 0
	ret			;abdd
da_cerca:		; El enemigo de la casilla de delante
	ld a,00ah		;abde   ; sonido 10: golpe
	ld (0c001h),a		;abe0   ; 0xC001 sonido que se pide
	ld de,0e943h		;abe3   ; 0xE943 los ocho enemigos: fichas de ocho bytes
	call choca_delante		;abe6   ; choca_delante: Quien de la lista DE esta en la casilla de delante de HL
	ld a,l			;abe9
	or h			;abea
	ret nz			;abeb
	ld a,002h		;abec   ; mensaje 02: No hay nadie.
	call avisa		;abee   ; avisa: El mensaje A en la ventana de la pelea
	ld hl,00000h		;abf1   ; 2: no hay nadie
	ret			;abf4
acierta:		; La mitad de las veces; si no, cuando un numero de 0 a 98 no llega a la destreza
	push af			;abf5
	call 041a8h		;abf6   ; azar: Un byte al azar
	and 001h		;abf9
	pop hl			;abfb
	ld l,h			;abfc
	or a			;abfd
	jp nz,acierta_si		;abfe   ; acierta_si: Si
	push hl			;ac01
	ld a,062h		;ac02
	call 0878fh		;ac04   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;ac07
	cp l			;ac08
	jp nc,acierta_no		;ac09   ; acierta_no: No
acierta_si:		; Si
	ld a,001h		;ac0c   ; devuelve 1
	ret			;ac0e
acierta_no:		; No
	xor a			;ac0f   ; devuelve 0
	ret			;ac10
tiro:		; Un tiro en linea recta desde HL: a quien da de la lista DE, o 0
	ld (0ec8fh),hl		;ac11   ; 0xEC8F desde donde
	ex de,hl			;ac14   ; guarda DE, por HL
	ld (0ec91h),hl		;ac15   ; 0xEC91 la lista en que se busca
	ex de,hl			;ac18
	ld a,009h		;ac19   ; sonido 9: tiro o ataque
	ld (0c001h),a		;ac1b   ; 0xC001 sonido que se pide
	ld a,c			;ac1e
	add a,a			;ac1f
	push hl			;ac20
	call carga_tiro		;ac21   ; carga_tiro: El dibujo del golpe o del tiro, en el hueco 8
	pop de			;ac24
	ld hl,00001h		;ac25
	add hl,de			;ac28
	ld a,(hl)			;ac29
	ld (0ec93h),a		;ac2a   ; 0xEC93 X del tiro
	ld hl,00002h		;ac2d
	add hl,de			;ac30
	ld a,(hl)			;ac31
	ld (0ec94h),a		;ac32   ; 0xEC94 Y del tiro
tiro_casilla:		; Otra casilla
	xor a			;ac35
tiro_paso:		; Cuatro puntos
	cp 004h		;ac36
	jp nc,tiro_mira		;ac38   ; tiro_mira: Si se puede pasar
	push af			;ac3b
	ld hl,(0ec8fh)		;ac3c   ; 0xEC8F desde donde
	ld (0ec8fh),hl		;ac3f   ; 0xEC8F desde donde
	ld bc,00005h		;ac42
	add hl,bc			;ac45
	ld l,(hl)			;ac46
	ld h,000h		;ac47   ; el indice, en 16 bits
	ld bc,0a2a7h		;ac49
	add hl,bc			;ac4c
	ld a,(hl)			;ac4d
	add a,a			;ac4e   ; x2
	add a,a			;ac4f   ; x4
	ld hl,(0ec94h)		;ac50   ; 0xEC94 Y del tiro
	add a,l			;ac53
	ld (0ec94h),a		;ac54   ; 0xEC94 Y del tiro
	ld e,a			;ac57
	push de			;ac58
	ld hl,(0ec8fh)		;ac59   ; 0xEC8F desde donde
	ex de,hl			;ac5c
	ld hl,00005h		;ac5d
	add hl,de			;ac60
	ld l,(hl)			;ac61
	ld h,000h		;ac62   ; el indice, en 16 bits
	ld bc,0a29eh		;ac64
	add hl,bc			;ac67
	ld a,(hl)			;ac68
	add a,a			;ac69   ; x2
	add a,a			;ac6a   ; x4
	ld hl,(0ec93h)		;ac6b   ; 0xEC93 X del tiro
	add a,l			;ac6e
	ld (0ec93h),a		;ac6f   ; 0xEC93 X del tiro
	pop de			;ac72
	call pon_tiro		;ac73   ; pon_tiro: El tiro, en su sitio
	ld a,001h		;ac76
	call 07bbdh		;ac78   ; b01 espera_cuadros: Espera A cuadros
	pop af			;ac7b
	inc a			;ac7c
	jp tiro_paso		;ac7d   ; tiro_paso: Cuatro puntos
tiro_mira:		; Si se puede pasar
	ld a,(0ec94h)		;ac80   ; 0xEC94 Y del tiro
	push af			;ac83
	rrca			;ac84   ; entre 2
	rrca			;ac85   ; entre 4
	rrca			;ac86   ; entre 8
	rrca			;ac87   ; entre 16
	and 00fh		;ac88   ; de puntos a casillas
	ld e,a			;ac8a
	ld a,(0ec93h)		;ac8b   ; 0xEC93 X del tiro
	ld (0ec93h),a		;ac8e   ; 0xEC93 X del tiro
	rrca			;ac91   ; entre 2
	rrca			;ac92   ; entre 4
	rrca			;ac93   ; entre 8
	rrca			;ac94   ; entre 16
	and 00fh		;ac95   ; de puntos a casillas
	ld c,000h		;ac97
	call pisa_en		;ac99   ; pisa_en: Que hay en X = A, Y = E del campo
	pop bc			;ac9c
	ld c,b			;ac9d
	ld hl,(0ec93h)		;ac9e   ; 0xEC93 X del tiro
	dec a			;aca1   ; era 1?
	jp nz,tiro_da		;aca2   ; tiro_da: Si da a alguien
	ld a,00bh		;aca5   ; sonido 11: falla
	ld (0c001h),a		;aca7   ; 0xC001 sonido que se pide
	call quita_tiro		;acaa   ; quita_tiro: Fuera
	ld hl,00000h		;acad
	ret			;acb0
tiro_da:		; Si da a alguien
	ld a,c			;acb1
	ld (0ec94h),a		;acb2   ; 0xEC94 Y del tiro
	ld c,000h		;acb5
	push bc			;acb7
	ld a,(0ec94h)		;acb8   ; 0xEC94 Y del tiro
	ld c,a			;acbb
	push bc			;acbc
	ld c,l			;acbd
	ld hl,(0ec91h)		;acbe   ; 0xEC91 la lista en que se busca
	ex de,hl			;acc1
	ld hl,00000h		;acc2
	call choca		;acc5   ; choca: Quien de la lista DE toca el cuadro X = C
	pop bc			;acc8
	pop bc			;acc9
	ld a,l			;acca
	or h			;accb
	jp z,tiro_casilla		;accc   ; tiro_casilla: Otra casilla
	push hl			;accf
	call quita_tiro		;acd0   ; quita_tiro: Fuera
	pop hl			;acd3
	ret			;acd4
anda_personaje:		; Da un paso en la pelea, si puede
	ld (0ec95h),hl		;acd5   ; 0xEC95 la ficha
	push hl			;acd8
	call pisa		;acd9   ; pisa: Que hay delante
	pop hl			;acdc
	or a			;acdd
	jp nz,anda_no		;acde   ; anda_no: 2Ch
	ld de,0e98bh		;ace1   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	call choca_delante		;ace4   ; choca_delante: Quien de la lista DE esta en la casilla de delante de HL
	ld a,l			;ace7
	or h			;ace8
	jp nz,anda_no		;ace9   ; anda_no: 2Ch
	ld hl,(0ec95h)		;acec   ; 0xEC95 la ficha
	ld de,0e943h		;acef   ; 0xE943 los ocho enemigos: fichas de ocho bytes
	call choca_delante		;acf2   ; choca_delante: Quien de la lista DE esta en la casilla de delante de HL
	ld a,l			;acf5
	or h			;acf6
	jp z,anda_si		;acf7   ; anda_si: 16 puntos
anda_no:		; 2Ch: por ahi no
	ld a,02ch		;acfa   ; mensaje 2C: Por ahí no se puede ir.
	call avisa		;acfc   ; avisa: El mensaje A en la ventana de la pelea
	ld a,01eh		;acff
	call 07bbdh		;ad01   ; b01 espera_cuadros: Espera A cuadros
	ld a,001h		;ad04   ; devuelve 1
	ret			;ad06
anda_si:		; 16 puntos
	ld a,010h		;ad07
anda_punto:		; Un punto
	ld hl,(0ec95h)		;ad09   ; 0xEC95 la ficha
	ex de,hl			;ad0c
	ld hl,00001h		;ad0d
	add hl,de			;ad10
	push af			;ad11
	push hl			;ad12
	ld a,(hl)			;ad13
	ld hl,00005h		;ad14
	add hl,de			;ad17
	ld l,(hl)			;ad18
	ld h,000h		;ad19   ; el indice, en 16 bits
	ld bc,0a29eh		;ad1b
	add hl,bc			;ad1e
	add a,(hl)			;ad1f
	pop hl			;ad20
	ld (hl),a			;ad21
	ld hl,00002h		;ad22
	add hl,de			;ad25
	push hl			;ad26
	ld a,(hl)			;ad27
	ld hl,00005h		;ad28
	add hl,de			;ad2b
	ld l,(hl)			;ad2c
	ld h,000h		;ad2d   ; el indice, en 16 bits
	ld bc,0a2a7h		;ad2f
	add hl,bc			;ad32
	add a,(hl)			;ad33
	pop hl			;ad34
	ld (hl),a			;ad35
	ex de,hl			;ad36
	call pinta_del_grupo		;ad37   ; pinta_del_grupo: Uno
	ld a,001h		;ad3a
	call 07bbdh		;ad3c   ; b01 espera_cuadros: Espera A cuadros
	pop af			;ad3f
	dec a			;ad40   ; era 1?
	jp nz,anda_punto		;ad41   ; anda_punto: Un punto
	xor a			;ad44   ; devuelve 0
	ret			;ad45
pisa:		; Que hay delante: 0 se pisa, 1 el borde, 2 agua
	push hl			;ad46
	inc hl			;ad47
	inc hl			;ad48
	ld a,(hl)			;ad49
	rrca			;ad4a   ; entre 2
	rrca			;ad4b   ; entre 4
	rrca			;ad4c   ; entre 8
	rrca			;ad4d   ; entre 16
	and 00fh		;ad4e   ; de puntos a casillas
	pop hl			;ad50
	ld (0ec97h),hl		;ad51   ; 0xEC97 la ficha
	ld bc,00005h		;ad54
	add hl,bc			;ad57
	ld l,(hl)			;ad58
	ld h,000h		;ad59   ; el indice, en 16 bits
	ld bc,0a2a7h		;ad5b
	add hl,bc			;ad5e
	add a,(hl)			;ad5f
	ld e,a			;ad60
	push de			;ad61
	ld hl,(0ec97h)		;ad62   ; 0xEC97 la ficha
	ex de,hl			;ad65
	ld hl,00001h		;ad66
	add hl,de			;ad69
	ld a,(hl)			;ad6a
	rrca			;ad6b   ; entre 2
	rrca			;ad6c   ; entre 4
	rrca			;ad6d   ; entre 8
	rrca			;ad6e   ; entre 16
	and 00fh		;ad6f   ; de puntos a casillas
	ld hl,00005h		;ad71
	add hl,de			;ad74
	ld l,(hl)			;ad75
	ld h,000h		;ad76   ; el indice, en 16 bits
	ld bc,0a29eh		;ad78
	add hl,bc			;ad7b
	add a,(hl)			;ad7c
	ld hl,00004h		;ad7d
	add hl,de			;ad80
	ld c,(hl)			;ad81
	pop de			;ad82
	call pisa_en		;ad83   ; pisa_en: Que hay en X = A, Y = E del campo
	ret			;ad86
pisa_en:		; Que hay en X = A, Y = E del campo
	ld l,e			;ad87
	ld e,a			;ad88
	ld a,00bh		;ad89
	sub c			;ad8b
	cp l			;ad8c
	jp c,pisa_borde		;ad8d   ; pisa_borde: El borde
	ld a,008h		;ad90
	sub c			;ad92
	cp e			;ad93
	jp nc,pisa_casilla		;ad94   ; pisa_casilla: La casilla
pisa_borde:		; El borde
	ld a,001h		;ad97   ; devuelve 1
	ret			;ad99
pisa_casilla:		; La casilla
	ld h,000h		;ad9a
	ld c,l			;ad9c   ; BC = HL
	ld b,h			;ad9d
	add hl,hl			;ad9e   ; x2
	add hl,hl			;ad9f   ; x4
	add hl,hl			;ada0   ; x8
	add hl,bc			;ada1
	ld c,e			;ada2
	ld b,000h		;ada3   ; en 16 bits
	add hl,bc			;ada5
	ld bc,0e6c5h		;ada6   ; 0xE6C5 las casillas que se ven
	add hl,bc			;ada9
	ld l,(hl)			;adaa
	ld a,l			;adab
	and 03fh		;adac   ; los seis bits bajos: de 0 a 63
	cp 028h		;adae
	jp c,pisa_no		;adb0   ; pisa_no: El bit 7
	ld a,002h		;adb3
	ret			;adb5
pisa_no:		; El bit 7
	ld a,l			;adb6
	and 080h		;adb7
	ret			;adb9
pinta_cuatro:		; Los cuatro, en la pantalla
	ld hl,0e98bh		;adba   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	call pinta_del_grupo		;adbd   ; pinta_del_grupo: Uno
	ld hl,0e993h		;adc0   ; 0xE993 el segundo
	call pinta_del_grupo		;adc3   ; pinta_del_grupo: Uno
	ld hl,0e99bh		;adc6   ; 0xE99B el tercero
	call pinta_del_grupo		;adc9   ; pinta_del_grupo: Uno
	ld hl,0e9a3h		;adcc   ; 0xE9A3 el cuarto
	call pinta_del_grupo		;adcf   ; pinta_del_grupo: Uno
	ret			;add2
pinta_del_grupo:		; Uno
	ex de,hl			;add3
	ld hl,0e98bh		;add4   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	ld a,e			;add7   ; resta de dos parejas
	sub l			;add8
	ld l,a			;add9   ; la parte baja
	ld a,d			;adda
	sbc a,h			;addb   ; la alta, con lo que se lleve
	ld h,a			;addc
	ex de,hl			;addd   ; guarda DE, por HL
	ld (0ec99h),hl		;adde   ; 0xEC99 la ficha
	ex de,hl			;ade1
	ld de,00008h		;ade2
	call 06612h		;ade5   ; b01 divide_signo: HL = HL / DE, con signo
	ld h,l			;ade8
	push hl			;ade9
	ld hl,(0ec99h)		;adea   ; 0xEC99 la ficha
	ld c,l			;aded   ; BC = HL
	ld b,h			;adee
	ld hl,00001h		;adef
	add hl,bc			;adf2
	ld a,(hl)			;adf3
	add a,010h		;adf4
	ld e,a			;adf6
	ld hl,00002h		;adf7
	add hl,bc			;adfa
	ld c,(hl)			;adfb
	pop af			;adfc
	call 04f72h		;adfd   ; pon_del_grupo: Uno del grupo en las dos tablas de atributos
	ret			;ae00
choca_delante:		; Quien de la lista DE esta en la casilla de delante de HL
	ex de,hl			;ae01   ; guarda DE, por HL
	ld (0ec9bh),hl		;ae02   ; 0xEC9B la ficha
	ex de,hl			;ae05
	ex de,hl			;ae06
	ld hl,00004h		;ae07
	add hl,de			;ae0a
	ld l,(hl)			;ae0b
	push hl			;ae0c
	ld hl,00005h		;ae0d
	add hl,de			;ae10
	ld l,(hl)			;ae11
	ld h,000h		;ae12   ; el indice, en 16 bits
	ld bc,0a2a7h		;ae14
	add hl,bc			;ae17
	ld a,(hl)			;ae18
	add a,a			;ae19   ; x2
	add a,a			;ae1a   ; x4
	add a,a			;ae1b   ; x8
	add a,a			;ae1c
	ld hl,00002h		;ae1d
	add hl,de			;ae20
	add a,(hl)			;ae21
	ld l,a			;ae22
	push hl			;ae23
	ld hl,00005h		;ae24
	add hl,de			;ae27
	ld l,(hl)			;ae28
	ld h,000h		;ae29   ; el indice, en 16 bits
	ld bc,0a29eh		;ae2b
	add hl,bc			;ae2e
	ld a,(hl)			;ae2f
	add a,a			;ae30   ; x2
	add a,a			;ae31   ; x4
	add a,a			;ae32   ; x8
	add a,a			;ae33
	ld hl,00001h		;ae34
	add hl,de			;ae37
	add a,(hl)			;ae38
	ld c,a			;ae39
	ex de,hl			;ae3a   ; dos cambios que se anulan: cosa del compilador
	ex de,hl			;ae3b
	ld hl,(0ec9bh)		;ae3c   ; 0xEC9B la ficha
	ex de,hl			;ae3f
	call choca		;ae40   ; choca: Quien de la lista DE toca el cuadro X = C
	pop bc			;ae43
	pop bc			;ae44
	ret			;ae45
choca:		; Quien de la lista DE toca el cuadro X = C; el tamano, en la pila
	ld a,c			;ae46
	ld (0ec9fh),a		;ae47   ; 0xEC9F la X
	ld (0ec9dh),hl		;ae4a   ; 0xEC9D la ficha que no cuenta
choca_otro:		; Uno
	ld a,(de)			;ae4d
	inc a			;ae4e   ; era FFh?
	jp z,choca_nadie		;ae4f   ; choca_nadie: Nadie
	ld a,(de)			;ae52
	or a			;ae53   ; es cero?
	jp z,choca_sigue		;ae54   ; choca_sigue: El siguiente
	ld hl,(0ec9dh)		;ae57   ; 0xEC9D la ficha que no cuenta
	ld a,l			;ae5a
	cp e			;ae5b
	jp nz,choca_mismo		;ae5c   ; choca_mismo: El mismo no
	ld a,h			;ae5f
	cp d			;ae60
choca_mismo:		; El mismo no
	jp z,choca_sigue		;ae61   ; choca_sigue: El siguiente
	ld hl,00004h		;ae64
	add hl,de			;ae67
	ld a,(hl)			;ae68
	or a			;ae69   ; es cero?
	jp z,choca_chico		;ae6a   ; choca_chico: 15 puntos
	ld hl,0001fh		;ae6d
	jp choca_grande		;ae70   ; choca_grande: Los grandes, 31
choca_chico:		; 15 puntos
	ld hl,0000fh		;ae73
choca_grande:		; Los grandes, 31
	ld c,l			;ae76
	ld hl,00004h		;ae77
	add hl,de			;ae7a
	ld a,(hl)			;ae7b
	or a			;ae7c   ; es cero?
	jp nz,choca_margen		;ae7d   ; choca_margen: Con el de los grandes
	ld hl,00004h		;ae80   ; un sitio de la pila
	add hl,sp			;ae83
	ld a,(hl)			;ae84   ; lo que hay guardado ahi
	or a			;ae85   ; es cero?
	jp z,choca_margen_chico		;ae86   ; choca_margen_chico: 30
choca_margen:		; Con el de los grandes
	ld hl,0002eh		;ae89
	jp choca_mide		;ae8c   ; choca_mide: La distancia en X y en Y
choca_margen_chico:		; 30
	ld hl,0001eh		;ae8f
choca_mide:		; La distancia en X y en Y
	ld h,l			;ae92
	push hl			;ae93
	ld hl,00001h		;ae94
	add hl,de			;ae97
	ld a,(hl)			;ae98
	ld hl,(0ec9fh)		;ae99   ; 0xEC9F la X
	sub l			;ae9c
	add a,c			;ae9d
	ld h,a			;ae9e
	pop af			;ae9f
	cp h			;aea0
	jp c,choca_sigue		;aea1   ; choca_sigue: El siguiente
	ld hl,00002h		;aea4
	add hl,de			;aea7
	push af			;aea8
	ld a,(hl)			;aea9
	ld hl,00004h		;aeaa   ; un sitio de la pila
	add hl,sp			;aead
	sub (hl)			;aeae
	add a,c			;aeaf
	ld h,a			;aeb0
	pop af			;aeb1
	cp h			;aeb2
	jp c,choca_sigue		;aeb3   ; choca_sigue: El siguiente
	ex de,hl			;aeb6
	ret			;aeb7
choca_sigue:		; El siguiente
	ld hl,00008h		;aeb8
	add hl,de			;aebb
	ex de,hl			;aebc
	jp choca_otro		;aebd   ; choca_otro: Uno
choca_nadie:		; Nadie
	ld hl,00000h		;aec0
	ret			;aec3

; ----------------------------------------------------------------------
; DATOS t_puestos: Donde empieza cada uno en cada campo de batalla, siete
;   bytes por campo: cuatro X y tres Y (la ultima se solapa)
;   0xaec4..0xaf0a  (70 bytes)
DATA_t_puestos:
	defb 003h,005h,002h,006h,007h,00ah,000h	; aec4
	defb 003h,005h,002h,006h,007h,00ah,000h	; aecb
	defb 003h,005h,002h,006h,007h,00ah,000h	; aed2
	defb 003h,005h,002h,006h,007h,00ah,000h	; aed9
	defb 003h,005h,002h,006h,007h,00ah,000h	; aee0
	defb 003h,005h,002h,006h,008h,00ah,000h	; aee7
	defb 002h,004h,002h,004h,005h,007h,001h	; aeee
	defb 003h,005h,002h,006h,008h,00ah,002h	; aef5
	defb 002h,004h,002h,004h,008h,00ah,000h	; aefc
	defb 002h,004h,002h,004h,008h,00ah,002h	; af03

; ======================================================================
; CODIGO 0xaf0a..0xafcd  (195 bytes)
; ======================================================================


coloca_cuatro:		; Los cuatro, en los puestos del campo A
	ld hl,00000h		;af0a
	ld (0e25eh),hl		;af0d   ; 0xE25E Y de lo que se ve, en puntos
	ld (0e25ch),hl		;af10   ; 0xE25C X de lo que se ve, en puntos
	ld l,a			;af13
	ld h,000h		;af14   ; el indice, en 16 bits
	ld c,l			;af16   ; BC = HL
	ld b,h			;af17
	add hl,hl			;af18   ; x2: dos bytes por entrada
	ld e,l			;af19   ; DE = HL
	ld d,h			;af1a
	add hl,hl			;af1b   ; x2: dos bytes por entrada
	add hl,bc			;af1c
	add hl,de			;af1d
	ld bc,0aec4h		;af1e
	add hl,bc			;af21
	ld (0eca0h),hl		;af22   ; 0xECA0 los puestos
	ld a,0ffh		;af25
	ld (0e9abh),a		;af27   ; 0xE9AB acaba la lista
	xor a			;af2a
	ld hl,0e983h		;af2b   ; 0xE983 una ficha antes de la primera
	ld (0eca2h),hl		;af2e   ; 0xECA2 la ficha
coloca_cuatro_uno:		; Uno
	cp 004h		;af31   ; compara con 4
	ret nc			;af33
	ld l,a			;af34
	ld h,000h		;af35   ; el indice, en 16 bits
	add hl,hl			;af37   ; x2
	add hl,hl			;af38   ; x4
	add hl,hl			;af39   ; x8
	ld bc,0e22eh		;af3a   ; 0xE22E el grupo en el mapa: cuatro fichas de ocho bytes
	add hl,bc			;af3d   ; el que toca
	push af			;af3e
	ld a,(hl)			;af3f
	ld hl,(0eca2h)		;af40   ; 0xECA2 la ficha
	ld bc,00008h		;af43
	add hl,bc			;af46
	ld e,l			;af47   ; DE = HL
	ld d,h			;af48
	ex de,hl			;af49   ; guarda DE, por HL
	ld (0eca2h),hl		;af4a   ; 0xECA2 la ficha
	ex de,hl			;af4d
	ld (de),a			;af4e
	pop hl			;af4f
	ld l,h			;af50
	push af			;af51
	ld a,l			;af52
	ld (0eca4h),a		;af53   ; 0xECA4 cual de los cuatro
	pop af			;af56
	ld h,l			;af57
	push hl			;af58
	or a			;af59
	jp nz,coloca_cuatro_vivo		;af5a   ; coloca_cuatro_vivo: Vivo
	ld hl,00002h		;af5d
	add hl,de			;af60
	ld (hl),0d4h		;af61
	jp coloca_cuatro_mira		;af63   ; coloca_cuatro_mira: Mirando arriba
coloca_cuatro_vivo:		; Vivo
	ex de,hl			;af66   ; guarda DE, por HL
	ld (0eca2h),hl		;af67   ; 0xECA2 la ficha
	ex de,hl			;af6a
	ld h,000h		;af6b
	push hl			;af6d
	ex de,hl			;af6e   ; trae DE, por HL
	ld hl,(0eca0h)		;af6f   ; 0xECA0 los puestos
	ex de,hl			;af72
	add hl,de			;af73
	ld a,(hl)			;af74
	add a,a			;af75   ; x2
	add a,a			;af76   ; x4
	add a,a			;af77   ; x8
	add a,a			;af78
	ex de,hl			;af79
	ld (0eca0h),hl		;af7a   ; 0xECA0 los puestos
	ld hl,(0eca2h)		;af7d   ; 0xECA2 la ficha
	ex de,hl			;af80
	ld hl,00001h		;af81
	add hl,de			;af84
	ld (hl),a			;af85
	ex de,hl			;af86
	ld (0eca2h),hl		;af87   ; 0xECA2 la ficha
	pop hl			;af8a
	ld a,l			;af8b
	rrca			;af8c
	and 07fh		;af8d
	ld l,a			;af8f
	ld h,000h		;af90   ; el indice, en 16 bits
	ex de,hl			;af92   ; trae DE, por HL
	ld hl,(0eca0h)		;af93   ; 0xECA0 los puestos
	ex de,hl			;af96
	add hl,de			;af97
	inc hl			;af98
	inc hl			;af99
	inc hl			;af9a
	inc hl			;af9b
	ld a,(hl)			;af9c
	add a,a			;af9d   ; x2
	add a,a			;af9e   ; x4
	add a,a			;af9f   ; x8
	add a,a			;afa0
	ld hl,(0eca2h)		;afa1   ; 0xECA2 la ficha
	ex de,hl			;afa4
	ld hl,00002h		;afa5
	add hl,de			;afa8
	ld (hl),a			;afa9
coloca_cuatro_mira:		; Mirando arriba
	ld hl,00004h		;afaa
	add hl,de			;afad
	ld (hl),000h		;afae
	ld hl,(0eca4h)		;afb0   ; 0xECA4 cual de los cuatro
	ld h,000h		;afb3
	add hl,hl			;afb5   ; x2
	add hl,hl			;afb6   ; x4
	add hl,hl			;afb7   ; x8
	ld bc,0e234h		;afb8   ; 0xE234 rumbo
	add hl,bc			;afbb   ; el que toca
	ld (hl),001h		;afbc
	ld hl,00005h		;afbe
	add hl,de			;afc1
	ld (hl),001h		;afc2
	ex de,hl			;afc4
	call pinta_del_grupo		;afc5   ; pinta_del_grupo: Uno
	pop af			;afc8
	inc a			;afc9
	jp coloca_cuatro_uno		;afca   ; coloca_cuatro_uno: Uno

; ----------------------------------------------------------------------
; DATOS t_formaciones: Las cuatro formaciones de los enemigos: ocho X y ocho Y
;   cada una
;   0xafcd..0xb00d  (64 bytes)
DATA_t_formaciones:
	defb 004h,002h,006h,001h,004h,007h,003h,005h	; afcd  ........
	defb 000h,001h,001h,002h,002h,002h,003h,003h	; afd5  ........
	defb 001h,006h,002h,005h,002h,005h,001h,006h	; afdd  ........
	defb 000h,000h,002h,002h,00ah,00ah,00bh,00bh	; afe5  ........
	defb 003h,004h,002h,005h,002h,003h,004h,005h	; afed  ........
	defb 002h,002h,003h,003h,004h,004h,004h,004h	; aff5  ........
	defb 001h,005h,000h,000h,000h,000h,000h,000h	; affd  ........
	defb 002h,002h,000h,000h,000h,000h,000h,000h	; b005  ........

; ----------------------------------------------------------------------
; DATOS t_monstruo: Los 47 monstruos, cinco bytes: vida, grande, lanza rayos,
;   que mas hace (1 roba, 2 envenena, 3 dispara) y experiencia
;   0xb00d..0xb0f8  (235 bytes)
DATA_t_monstruo:
	defb 030h,000h,000h,000h,003h	; b00d
	defb 030h,000h,000h,000h,003h	; b012
	defb 050h,000h,000h,000h,004h	; b017
	defb 050h,000h,000h,000h,004h	; b01c
	defb 070h,000h,000h,000h,006h	; b021
	defb 070h,000h,000h,000h,006h	; b026
	defb 070h,000h,000h,000h,006h	; b02b
	defb 080h,000h,000h,001h,005h	; b030
	defb 080h,000h,000h,001h,005h	; b035
	defb 000h,000h,000h,000h,000h	; b03a
	defb 0c0h,000h,000h,002h,00ah	; b03f
	defb 0c0h,000h,000h,002h,00ah	; b044
	defb 0b4h,000h,000h,002h,00ah	; b049
	defb 0b4h,000h,000h,002h,00ah	; b04e
	defb 0b4h,000h,001h,002h,00ah	; b053
	defb 0e0h,001h,001h,003h,00fh	; b058
	defb 0e0h,001h,001h,003h,00fh	; b05d
	defb 0e0h,001h,001h,003h,00fh	; b062
	defb 0f0h,001h,001h,002h,014h	; b067
	defb 0f0h,001h,001h,002h,014h	; b06c
	defb 0e0h,000h,000h,003h,00fh	; b071
	defb 0f0h,000h,001h,002h,00fh	; b076
	defb 080h,000h,000h,000h,008h	; b07b
	defb 000h,000h,000h,000h,000h	; b080
	defb 000h,000h,000h,000h,000h	; b085
	defb 000h,000h,000h,000h,000h	; b08a
	defb 000h,000h,000h,000h,000h	; b08f
	defb 000h,000h,000h,000h,000h	; b094
	defb 000h,000h,000h,000h,000h	; b099
	defb 000h,000h,000h,000h,000h	; b09e
	defb 0ffh,000h,001h,000h,000h	; b0a3
	defb 001h,000h,000h,000h,001h	; b0a8
	defb 0e0h,000h,000h,000h,00fh	; b0ad
	defb 001h,000h,000h,000h,001h	; b0b2
	defb 001h,000h,000h,000h,001h	; b0b7
	defb 030h,000h,000h,000h,003h	; b0bc
	defb 001h,000h,000h,000h,001h	; b0c1
	defb 001h,000h,000h,000h,001h	; b0c6
	defb 001h,000h,000h,000h,001h	; b0cb
	defb 001h,000h,000h,000h,001h	; b0d0
	defb 001h,000h,000h,000h,001h	; b0d5
	defb 001h,000h,000h,000h,001h	; b0da
	defb 001h,000h,000h,000h,001h	; b0df
	defb 001h,000h,000h,000h,001h	; b0e4
	defb 0e0h,000h,000h,000h,00fh	; b0e9
	defb 001h,000h,000h,000h,001h	; b0ee
	defb 001h,000h,000h,000h,001h	; b0f3

; ----------------------------------------------------------------------
; DATOS t_monstruo_sobra: Trece fichas mas, todas iguales, sin nombre en la
;   lista del banco 0F
;   0xb0f8..0xb139  (65 bytes)
DATA_t_monstruo_sobra:
	defb 001h,000h,000h,000h,001h	; b0f8
	defb 001h,000h,000h,000h,001h	; b0fd
	defb 001h,000h,000h,000h,001h	; b102
	defb 001h,000h,000h,000h,001h	; b107
	defb 001h,000h,000h,000h,001h	; b10c
	defb 001h,000h,000h,000h,001h	; b111
	defb 001h,000h,000h,000h,001h	; b116
	defb 001h,000h,000h,000h,001h	; b11b
	defb 001h,000h,000h,000h,001h	; b120
	defb 001h,000h,000h,000h,001h	; b125
	defb 001h,000h,000h,000h,001h	; b12a
	defb 001h,000h,000h,000h,001h	; b12f
	defb 001h,000h,000h,000h,001h	; b134

; ======================================================================
; CODIGO 0xb139..0xb494  (859 bytes)
; ======================================================================


coloca_enemigos:		; Prepara los enemigos: el monstruo E en el campo A
	ld l,a			;b139
	xor a			;b13a
	ld (0e942h),a		;b13b   ; 0xE942 paso con que se pinta
	ld h,000h		;b13e
	ld c,l			;b140   ; BC = HL
	ld b,h			;b141
	add hl,hl			;b142   ; x2
	add hl,hl			;b143   ; x4
	add hl,bc			;b144
	ld bc,0b00dh		;b145
	add hl,bc			;b148
	ld (0eca7h),hl		;b149   ; 0xECA7 sus datos
	push hl			;b14c
	ld l,e			;b14d
	ld h,000h		;b14e   ; el indice, en 16 bits
	ld c,l			;b150   ; BC = HL
	ld b,h			;b151
	add hl,hl			;b152   ; x2: dos bytes por entrada
	ld e,l			;b153   ; DE = HL
	ld d,h			;b154
	add hl,hl			;b155   ; x2: dos bytes por entrada
	add hl,bc			;b156
	add hl,de			;b157
	ld bc,0aec4h		;b158
	add hl,bc			;b15b
	pop de			;b15c
	push hl			;b15d
	ld hl,00001h		;b15e
	add hl,de			;b161
	ld a,(hl)			;b162
	ld (0e941h),a		;b163   ; 0xE941 es de los grandes
	pop hl			;b166
	or a			;b167
	jp z,coloca_formacion		;b168   ; coloca_formacion: La del campo
	ld a,003h		;b16b   ; los grandes, en la formacion 3
	jp coloca_formacion_ya		;b16d   ; coloca_formacion_ya: Su direccion
coloca_formacion:		; La del campo
	ld bc,00006h		;b170
	add hl,bc			;b173
	ld a,(hl)			;b174
coloca_formacion_ya:		; Su direccion
	ld l,a			;b175
	ld h,000h		;b176   ; el indice, en 16 bits
	add hl,hl			;b178   ; x2
	add hl,hl			;b179   ; x4
	add hl,hl			;b17a   ; x8
	add hl,hl			;b17b   ; x16
	ld bc,0afcdh		;b17c
	add hl,bc			;b17f
	ld (0eca9h),hl		;b180   ; 0xECA9 la formacion
	ld hl,00003h		;b183
	add hl,de			;b186
	ld a,(hl)			;b187   ; lo que hace
	ld (0e93ah),a		;b188   ; 0xE93A que mas hace el enemigo
	ld hl,00002h		;b18b
	add hl,de			;b18e
	ld a,(hl)			;b18f
	ld (0e939h),a		;b190   ; 0xE939 el enemigo lanza rayos
	ld hl,0e93bh		;b193   ; el banco 1Eh en adelante, la gente: uno solo
	ld (0eca5h),hl		;b196   ; 0xECA5 la ficha del enemigo
	xor a			;b199
	ld (0e93fh),a		;b19a   ; 0xE93F enemigos que quedan
	ld a,(0e940h)		;b19d   ; 0xE940 monstruo
	cp 01eh		;b1a0   ; compara con 30
	jp c,coloca_grandes		;b1a2   ; coloca_grandes: Los grandes, dos
	ld hl,00001h		;b1a5
	jp coloca_cuantos		;b1a8   ; coloca_cuantos: Los soldados y el suelo, ocho tambien
coloca_grandes:		; Los grandes, dos
	ld a,(0e941h)		;b1ab   ; 0xE941 es de los grandes
	or a			;b1ae   ; es cero?
	jp z,coloca_chicos		;b1af   ; coloca_chicos: Los pequenos, ocho
	ld hl,00002h		;b1b2
	jp coloca_cuantos		;b1b5   ; coloca_cuantos: Los soldados y el suelo, ocho tambien
coloca_chicos:		; Los pequenos, ocho
	ld hl,00008h		;b1b8
coloca_cuantos:		; Los soldados y el suelo, ocho tambien
	ld a,(0e940h)		;b1bb   ; 0xE940 monstruo
	cp 020h		;b1be   ; compara con 32
	jp z,coloca_seguro		;b1c0   ; coloca_seguro: Y no falta ninguno
	ld a,(0e940h)		;b1c3   ; 0xE940 monstruo
	cp 02ch		;b1c6   ; compara con 44
	jp z,coloca_seguro		;b1c8   ; coloca_seguro: Y no falta ninguno
	ld a,(0e940h)		;b1cb   ; 0xE940 monstruo
	cp 023h		;b1ce   ; compara con 35
	jp nz,coloca_no_seguro		;b1d0   ; coloca_no_seguro: Los demas
coloca_seguro:		; Y no falta ninguno
	ld a,001h		;b1d3
	jp coloca_seguro_ya		;b1d5   ; coloca_seguro_ya: Lo apunta
coloca_no_seguro:		; Los demas
	xor a			;b1d8
coloca_seguro_ya:		; Lo apunta
	ld (0ecach),a		;b1d9   ; 0xECAC salen todos
	or a			;b1dc
	jp z,coloca_todos		;b1dd   ; coloca_todos: Uno a uno
	ld l,008h		;b1e0
coloca_todos:		; Uno a uno
	xor a			;b1e2
	ld (0ecabh),a		;b1e3   ; 0xECAB el puesto
coloca_enemigo:		; Cada uno sale 71 de cada 101 veces
	cp l			;b1e6
	jp nc,coloca_enemigos_fin		;b1e7   ; coloca_enemigos_fin: Que salga al menos uno
	ld a,064h		;b1ea
	push hl			;b1ec
	call 0878fh		;b1ed   ; b02 dado: Un numero al azar de 0 a A
	cp 046h		;b1f0   ; compara con 70
	jp c,coloca_enemigo_si		;b1f2   ; coloca_enemigo_si: Sale
	ld a,(0e941h)		;b1f5   ; 0xE941 es de los grandes
	or a			;b1f8   ; es cero?
	jp nz,coloca_enemigo_si		;b1f9   ; coloca_enemigo_si: Sale
	ld a,(0ecach)		;b1fc   ; 0xECAC salen todos
	or a			;b1ff   ; es cero?
	jp z,coloca_enemigo_sigue		;b200   ; coloca_enemigo_sigue: El siguiente
coloca_enemigo_si:		; Sale
	ld hl,(0ecabh)		;b203   ; 0xECAB el puesto
	ld h,000h		;b206
	push hl			;b208
	ex de,hl			;b209   ; trae DE, por HL
	ld hl,(0eca9h)		;b20a   ; 0xECA9 la formacion
	ex de,hl			;b20d
	add hl,de			;b20e
	ld a,(hl)			;b20f
	add a,a			;b210   ; x2
	add a,a			;b211   ; x4
	add a,a			;b212   ; x8
	add a,a			;b213
	ld hl,(0eca5h)		;b214   ; 0xECA5 la ficha del enemigo
	ld bc,00008h		;b217
	add hl,bc			;b21a
	ex de,hl			;b21b   ; guarda DE, por HL
	ld (0eca9h),hl		;b21c   ; 0xECA9 la formacion
	ex de,hl			;b21f
	ex de,hl			;b220
	ld hl,00001h		;b221
	add hl,de			;b224
	ld (hl),a			;b225
	ex de,hl			;b226
	ld (0eca5h),hl		;b227   ; 0xECA5 la ficha del enemigo
	pop hl			;b22a
	ld h,000h		;b22b
	ex de,hl			;b22d   ; trae DE, por HL
	ld hl,(0eca9h)		;b22e   ; 0xECA9 la formacion
	ex de,hl			;b231
	add hl,de			;b232
	ld bc,00008h		;b233
	add hl,bc			;b236
	ld a,(hl)			;b237
	add a,a			;b238   ; x2
	add a,a			;b239   ; x4
	add a,a			;b23a   ; x8
	add a,a			;b23b
	ld hl,(0eca5h)		;b23c   ; 0xECA5 la ficha del enemigo
	ex de,hl			;b23f
	ld hl,00002h		;b240
	add hl,de			;b243
	ld (hl),a			;b244
	ld hl,(0eca7h)		;b245   ; 0xECA7 sus datos
	ld a,(hl)			;b248
	push hl			;b249
	ld hl,00003h		;b24a
	add hl,de			;b24d
	ld (hl),a			;b24e
	ld hl,00003h		;b24f
	add hl,de			;b252
	ld a,(hl)			;b253
	rrca			;b254   ; el dano: la vida entre 8
	rrca			;b255   ; entre 4
	rrca			;b256   ; entre 8
	and 01fh		;b257
	ld hl,00007h		;b259
	add hl,de			;b25c
	ld (hl),a			;b25d
	pop hl			;b25e
	inc hl			;b25f
	inc hl			;b260
	inc hl			;b261
	inc hl			;b262
	ld a,(hl)			;b263
	ld hl,00006h		;b264
	add hl,de			;b267   ; la experiencia
	ld (hl),a			;b268
	ld a,001h		;b269
	ld (de),a			;b26b
	ld hl,00004h		;b26c
	add hl,de			;b26f
	ld a,(0e941h)		;b270   ; 0xE941 es de los grandes
	ld (hl),a			;b273
	ld hl,00005h		;b274
	add hl,de			;b277
	ld (hl),005h		;b278
	ld hl,0e93fh		;b27a   ; 0xE93F enemigos que quedan
	inc (hl)			;b27d
coloca_enemigo_sigue:		; El siguiente
	ld a,(0ecabh)		;b27e   ; 0xECAB el puesto
	inc a			;b281
	ld (0ecabh),a		;b282   ; 0xECAB el puesto
	pop hl			;b285
	jp coloca_enemigo		;b286   ; coloca_enemigo: Cada uno sale 71 de cada 101 veces
coloca_enemigos_fin:		; Que salga al menos uno
	ld a,(0e93fh)		;b289   ; 0xE93F enemigos que quedan
	or a			;b28c   ; es cero?
	jp z,coloca_todos		;b28d   ; coloca_todos: Uno a uno
	ld hl,(0eca5h)		;b290   ; 0xECA5 la ficha del enemigo
	ld bc,00008h		;b293
	add hl,bc			;b296
	ld a,0ffh		;b297
	ld (hl),a			;b299
	ret			;b29a
que_campo:		; Que campo de batalla toca, segun lo que pisan los dos
	ld a,(0e114h)		;b29b   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;b29e   ; compara con 3
	jp nz,que_campo_mapa		;b2a0   ; que_campo_mapa: Fuera
	ld a,004h		;b2a3   ; 4: el calabozo
	ret			;b2a5
que_campo_mapa:		; Fuera
	call 07750h		;b2a6   ; b01 casilla_grupo: La casilla en que se esta
	push af			;b2a9
	ld a,(0e93dh)		;b2aa   ; 0xE93D Y del enemigo en el mapa
	ld e,a			;b2ad
	ld a,(0e93ch)		;b2ae   ; 0xE93C X del enemigo en el mapa
	call 0769fh		;b2b1   ; b01 casilla: Que hay en la casilla X = A, Y = E del mapa
	ld l,a			;b2b4
	pop af			;b2b5
	and 03fh		;b2b6   ; los seis bits bajos: de 0 a 63
	cp 028h		;b2b8
	jp c,que_campo_tierra		;b2ba   ; el grupo, en el agua
	ld a,l			;b2bd
	and 03fh		;b2be   ; los seis bits bajos: de 0 a 63
	cp 028h		;b2c0
	jp nc,que_campo_barco		;b2c2   ; que_campo_barco: En barco contra tierra
	ld a,008h		;b2c5
	ret			;b2c7
que_campo_barco:		; En barco contra tierra
	ld a,(0e93bh)		;b2c8   ; 0xE93B contra quien es la pelea
	cp 01ch		;b2cb   ; compara con 28
	jp z,que_campo_piratas		;b2cd   ; que_campo_piratas: Contra los piratas
	ld hl,00006h		;b2d0
	jp que_campo_fin_1		;b2d3   ; que_campo_fin_1: Ese
que_campo_piratas:		; Contra los piratas
	ld hl,00009h		;b2d6
que_campo_fin_1:		; Ese
	ld a,l			;b2d9
	ret			;b2da
que_campo_tierra:		; En tierra
	ld a,l			;b2db
	and 03fh		;b2dc   ; los seis bits bajos: de 0 a 63
	cp 028h		;b2de
	jp c,que_campo_hierba		;b2e0   ; que_campo_hierba: La hierba
	ld a,(0e93bh)		;b2e3   ; 0xE93B contra quien es la pelea
	cp 01ch		;b2e6   ; compara con 28
	jp z,que_campo_playa_piratas		;b2e8   ; que_campo_playa_piratas: Contra los piratas, desde la playa
	ld hl,00005h		;b2eb
	jp que_campo_fin_2		;b2ee   ; que_campo_fin_2: Ese
que_campo_playa_piratas:		; Contra los piratas, desde la playa
	ld hl,00007h		;b2f1
que_campo_fin_2:		; Ese
	ld a,l			;b2f4
	ret			;b2f5
que_campo_hierba:		; La hierba
	inc l			;b2f6   ; es cero?
	dec l			;b2f7
	jp nz,que_campo_monte		;b2f8   ; que_campo_monte: El monte
	xor a			;b2fb   ; devuelve 0
	ret			;b2fc
que_campo_monte:		; El monte
	ld a,l			;b2fd
	dec a			;b2fe   ; era 1?
	jp nz,que_campo_bosque		;b2ff   ; que_campo_bosque: El bosque
	ld a,001h		;b302   ; devuelve 1
	ret			;b304
que_campo_bosque:		; El bosque
	ld a,l			;b305
	cp 042h		;b306
	jp nz,que_campo_suelo		;b308   ; que_campo_suelo: El suelo 9
	ld a,002h		;b30b
	ret			;b30d
que_campo_suelo:		; El suelo 9
	ld a,l			;b30e
	cp 009h		;b30f
	jp nz,que_campo_otro		;b311   ; que_campo_otro: Lo demas
	ld a,003h		;b314
	ret			;b316
que_campo_otro:		; Lo demas
	ld a,004h		;b317
	ret			;b319
avisa:		; El mensaje A en la ventana de la pelea
	ld c,a			;b31a
	ld de,00c08h		;b31b
	ld hl,01410h		;b31e
	call 057fch		;b321   ; di_en: Lo mismo en la ventana que digan HL y DE
	ret			;b324
copia_campo:		; Pasa el campo a la pagina 2, con los personajes, para escribir encima
	ld bc,00300h		;b325
	ld de,0e2c5h		;b328   ; 0xE2C5 los nombres de la pantalla, preparados
	ld hl,01800h		;b32b
	call 043eah		;b32e   ; de_vram: BC bytes de la VRAM en HL a DE
	ld hl,0e2c3h		;b331   ; 0xE2C3 hay pantalla preparada
	ld (0ecb0h),hl		;b334   ; 0xECB0 puntero a los nombres
	ld hl,0fff0h		;b337
	ld (0ecadh),hl		;b33a   ; 0xECAD destino en la pagina 2
	xor a			;b33d
copia_campo_fila:		; Una fila
	cp 00ch		;b33e
	jp nc,copia_campo_fin		;b340   ; copia_campo_fin: Y la ensena
	push af			;b343
	rrca			;b344
	rrca			;b345
	and 03fh		;b346   ; los seis bits bajos: de 0 a 63
	ld (0ecafh),a		;b348   ; 0xECAF el tercio
	xor a			;b34b
copia_campo_letra:		; Una letra
	cp 00ah		;b34c
	jp nc,copia_campo_resto		;b34e   ; copia_campo_resto: Lo que queda
	ld e,00eh		;b351
	push af			;b353
	xor a			;b354
	call 0419ah		;b355   ; vdp_registro: A al registro E del VDP
	ld hl,(0ecafh)		;b358   ; 0xECAF el tercio
	ld h,000h		;b35b
	ld h,l			;b35d
	ld l,000h		;b35e
	add hl,hl			;b360   ; x2
	add hl,hl			;b361   ; x4
	add hl,hl			;b362   ; x8
	ex de,hl			;b363
	ld hl,(0ecb0h)		;b364   ; 0xECB0 puntero a los nombres
	inc hl			;b367
	inc hl			;b368
	ld (0ecb0h),hl		;b369   ; 0xECB0 puntero a los nombres
	ld a,(hl)			;b36c
	ld l,a			;b36d
	ld h,000h		;b36e   ; el indice, en 16 bits
	add hl,hl			;b370   ; x2
	add hl,hl			;b371   ; x4
	add hl,hl			;b372   ; x8
	add hl,de			;b373
	ld de,0e5c5h		;b374   ; 0xE5C5 los atributos de los sprites, preparados
	ld c,020h		;b377
	push hl			;b379
	call 043d9h		;b37a   ; de_vram_corto: C bytes de la VRAM en HL a DE
	pop hl			;b37d
	ld bc,02000h		;b37e
	add hl,bc			;b381
	ld de,0e5e5h		;b382   ; 0xE5E5 los colores de paso
	ld c,020h		;b385
	call 043d9h		;b387   ; de_vram_corto: C bytes de la VRAM en HL a DE
	ld e,00eh		;b38a
	ld a,002h		;b38c
	call 0419ah		;b38e   ; vdp_registro: A al registro E del VDP
	ld hl,(0ecadh)		;b391   ; 0xECAD destino en la pagina 2
	ld bc,00010h		;b394
	add hl,bc			;b397
	ld (0ecadh),hl		;b398   ; 0xECAD destino en la pagina 2
	ld e,l			;b39b   ; DE = HL
	ld d,h			;b39c
	push hl			;b39d
	ld c,010h		;b39e
	ld hl,0e5c5h		;b3a0   ; 0xE5C5 los atributos de los sprites, preparados
	call 04392h		;b3a3   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;b3a6
	push hl			;b3a7
	inc h			;b3a8
	ex de,hl			;b3a9
	ld c,010h		;b3aa
	ld hl,0e5d5h		;b3ac   ; 0xE5D5 los datos de paso, segundo trozo
	call 04392h		;b3af   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;b3b2
	push hl			;b3b3
	ld bc,02000h		;b3b4
	add hl,bc			;b3b7
	ex de,hl			;b3b8
	ld c,010h		;b3b9
	ld hl,0e5e5h		;b3bb   ; 0xE5E5 los colores de paso
	call 04392h		;b3be   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;b3c1
	ld bc,02100h		;b3c2
	add hl,bc			;b3c5
	ex de,hl			;b3c6
	ld c,010h		;b3c7
	ld hl,0e5f5h		;b3c9   ; 0xE5F5 los colores, segundo trozo
	call 04392h		;b3cc   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop af			;b3cf
	inc a			;b3d0
	jp copia_campo_letra		;b3d1   ; copia_campo_letra: Una letra
copia_campo_resto:		; Lo que queda
	ld e,00eh		;b3d4
	xor a			;b3d6
	call 0419ah		;b3d7   ; vdp_registro: A al registro E del VDP
	ld hl,(0ecadh)		;b3da   ; 0xECAD destino en la pagina 2
	ld bc,00010h		;b3dd
	add hl,bc			;b3e0
	ld de,0e5c5h		;b3e1   ; 0xE5C5 los atributos de los sprites, preparados
	ld c,060h		;b3e4
	push hl			;b3e6
	call 043d9h		;b3e7   ; de_vram_corto: C bytes de la VRAM en HL a DE
	pop hl			;b3ea
	push hl			;b3eb
	ld bc,02000h		;b3ec
	add hl,bc			;b3ef
	ld de,0e625h		;b3f0   ; 0xE625 los colores de paso
	ld c,060h		;b3f3
	call 043d9h		;b3f5   ; de_vram_corto: C bytes de la VRAM en HL a DE
	ld e,00eh		;b3f8
	ld a,002h		;b3fa
	call 0419ah		;b3fc   ; vdp_registro: A al registro E del VDP
	pop de			;b3ff
	ld c,060h		;b400
	ld hl,0e5c5h		;b402   ; 0xE5C5 los atributos de los sprites, preparados
	push de			;b405
	call 04392h		;b406   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop de			;b409
	ld hl,02000h		;b40a
	add hl,de			;b40d
	push de			;b40e
	ex de,hl			;b40f
	ld c,060h		;b410
	ld hl,0e625h		;b412   ; 0xE625 los colores de paso
	call 04392h		;b415   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;b418
	xor a			;b41a
	call 0419ah		;b41b   ; vdp_registro: A al registro E del VDP
	pop hl			;b41e
	inc h			;b41f
	ld de,0e5c5h		;b420   ; 0xE5C5 los atributos de los sprites, preparados
	ld c,060h		;b423
	push hl			;b425
	call 043d9h		;b426   ; de_vram_corto: C bytes de la VRAM en HL a DE
	pop hl			;b429
	push hl			;b42a
	ld bc,02000h		;b42b
	add hl,bc			;b42e
	ld de,0e625h		;b42f   ; 0xE625 los colores de paso
	ld c,060h		;b432
	call 043d9h		;b434   ; de_vram_corto: C bytes de la VRAM en HL a DE
	ld e,00eh		;b437
	ld a,002h		;b439
	call 0419ah		;b43b   ; vdp_registro: A al registro E del VDP
	pop de			;b43e
	ld c,060h		;b43f
	ld hl,0e5c5h		;b441   ; 0xE5C5 los atributos de los sprites, preparados
	push de			;b444
	call 04392h		;b445   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop de			;b448
	ld hl,02000h		;b449
	add hl,de			;b44c
	push de			;b44d
	ex de,hl			;b44e
	ld c,060h		;b44f
	ld hl,0e625h		;b451   ; 0xE625 los colores de paso
	call 04392h		;b454   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop de			;b457
	ld hl,00050h		;b458
	add hl,de			;b45b
	ld (0ecadh),hl		;b45c   ; 0xECAD destino en la pagina 2
	ld hl,(0ecb0h)		;b45f   ; 0xECB0 puntero a los nombres
	ld bc,0002ch		;b462   ; ficha +0x2C: cuerno de plata
	add hl,bc			;b465   ; donde esta ese dato
	ld (0ecb0h),hl		;b466   ; 0xECB0 puntero a los nombres
	pop af			;b469
	inc a			;b46a
	jp copia_campo_fila		;b46b   ; copia_campo_fila: Una fila
copia_campo_fin:		; Y la ensena
	ld a,002h		;b46e
	call 04feah		;b470   ; pagina: Se ve la pagina A de la VRAM
	ret			;b473
orden_magia:		; La orden de magia: quien la hace
	ld a,001h		;b474
	call 08238h		;b476   ; b02 quien: Quien lo hace? A = 1, que este vivo
	cp 0ffh		;b479   ; compara con 255
	jp nz,orden_magia_quien		;b47b   ; orden_magia_quien: Ese
	xor a			;b47e   ; devuelve 0
	ret			;b47f
orden_magia_quien:		; Ese
	ld l,a			;b480
	ld h,000h		;b481   ; el indice, en 16 bits
	ld c,l			;b483
	ld b,h			;b484
	add hl,hl			;b485   ; x2
	add hl,hl			;b486   ; x4
	add hl,hl			;b487   ; x8
	add hl,hl			;b488   ; x16
	add hl,hl			;b489   ; x32
	add hl,hl			;b48a   ; x64
	add hl,bc			;b48b   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b48c   ; 0xE12A personaje 1
	add hl,bc			;b48f   ; el que toca
	call hechizo		;b490   ; hechizo: Elige un hechizo, lo paga y lo hace
	ret			;b493

; ----------------------------------------------------------------------
; DATOS t_hechizos: Los 32 hechizos: 16 de fe (ほうりき) y 16 de magia (まりょく)
;   0xb494..0xb4d4  (64 bytes)
DATA_t_hechizos:
	defb 0c6h,0b7h	; b494
	defb 0ech,0b7h	; b496
	defb 01eh,0b8h	; b498
	defb 026h,0b8h	; b49a
	defb 02ah,0b8h	; b49c
	defb 02eh,0b8h	; b49e
	defb 032h,0b8h	; b4a0
	defb 042h,0b8h	; b4a2
	defb 081h,0b8h	; b4a4
	defb 08eh,0b8h	; b4a6
	defb 092h,0b8h	; b4a8
	defb 09ah,0b8h	; b4aa
	defb 0a4h,0b8h	; b4ac
	defb 0a8h,0b8h	; b4ae
	defb 000h,0b9h	; b4b0
	defb 004h,0b9h	; b4b2
	defb 041h,0b9h	; b4b4
	defb 065h,0b9h	; b4b6
	defb 074h,0b9h	; b4b8
	defb 07fh,0b9h	; b4ba
	defb 09eh,0b9h	; b4bc
	defb 0bdh,0b9h	; b4be
	defb 0c4h,0b9h	; b4c0
	defb 0cch,0b9h	; b4c2
	defb 0dah,0b9h	; b4c4
	defb 0e5h,0b9h	; b4c6
	defb 0edh,0b9h	; b4c8
	defb 0fah,0b9h	; b4ca
	defb 001h,0bah	; b4cc
	defb 00dh,0bah	; b4ce
	defb 021h,0bah	; b4d0
	defb 02eh,0bah	; b4d2

; ----------------------------------------------------------------------
; DATOS t_que_magia: Que sabe cada oficio: 0 nada, 1 fe, 2 magia, 3 las dos
;   0xb4d4..0xb4df  (11 bytes)
DATA_t_que_magia:
	defb 000h,001h,002h,000h,001h,000h,002h,001h,003h,002h,003h	; b4d4  ...........

; ======================================================================
; CODIGO 0xb4df..0xb699  (442 bytes)
; ======================================================================


hechizo:		; Elige un hechizo, lo paga y lo hace
	ld (0ecb2h),hl		;b4df   ; 0xECB2 quien hace el hechizo
	push hl			;b4e2
	ld bc,00007h		;b4e3
	add hl,bc			;b4e6
	ld l,(hl)			;b4e7
	ld h,000h		;b4e8   ; el indice, en 16 bits
	ld bc,0b4d4h		;b4ea   ; no sabe
	add hl,bc			;b4ed
	ld a,(hl)			;b4ee
	ld (0ecb4h),a		;b4ef   ; 0xECB4 que magias sabe
	pop hl			;b4f2
	or a			;b4f3
	jp z,hechizo_no		;b4f4   ; hechizo_no: No puede
	ld bc,0003bh		;b4f7   ; ficha +0x3B: magia maxima
	add hl,bc			;b4fa   ; donde esta ese dato
	ld a,(hl)			;b4fb   ; magia maxima
	or a			;b4fc   ; es cero?
	jp nz,hechizo_cual		;b4fd   ; hechizo_cual: Los que saben las dos eligen
hechizo_no:		; No puede
	ld e,025h		;b500   ; 25h: no puede hacer magia
	xor a			;b502
	call 08231h		;b503   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b506   ; devuelve 0
	ret			;b507
hechizo_cual:		; Los que saben las dos eligen
	ld a,(0ecb4h)		;b508   ; 0xECB4 que magias sabe
	cp 003h		;b50b   ; compara con 3
	jp nz,hechizo_lista		;b50d   ; hechizo_lista: Los que puede
	ld c,019h		;b510
	ld de,00806h		;b512
	ld hl,00a02h		;b515   ; 19h: fe o magia
	call 057fch		;b518   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld e,002h		;b51b
	ld hl,00b04h		;b51d
	call 08263h		;b520   ; b02 elige: Menu de E lineas en HL
	inc a			;b523   ; era FFh?
	jp nz,hechizo_lista		;b524   ; hechizo_lista: Los que puede
	xor a			;b527   ; devuelve 0
	ret			;b528
hechizo_lista:		; Los que puede: uno por cada cinco puntos de magia
	push af			;b529
	ld hl,(0ecb2h)		;b52a   ; 0xECB2 quien hace el hechizo
	ld bc,00032h		;b52d   ; ficha +0x32: magia
	add hl,bc			;b530   ; donde esta ese dato
	ld a,(hl)			;b531   ; magia
	ld b,005h		;b532
	call 065fdh		;b534   ; b01 divide_8: A entre B
	inc a			;b537
	cp 011h		;b538
	jp c,hechizo_elige		;b53a   ; 16 como mucho
	ld a,010h		;b53d
hechizo_elige:		; La lista
	ld e,a			;b53f
	pop af			;b540
	dec a			;b541
	call lista_hechizos		;b542   ; lista_hechizos: La lista, de ocho en ocho
	ld (0ecb5h),a		;b545   ; 0xECB5 hechizo
	cp 0ffh		;b548   ; compara con 255
	jp nz,hechizo_vale		;b54a   ; hechizo_vale: Si vale en este sitio
	xor a			;b54d   ; devuelve 0
	ret			;b54e
hechizo_vale:		; Si vale en este sitio: 0 no, 1 no y lo pierde, 2 si
	push af			;b54f
	call hechizo_donde		;b550   ; hechizo_donde: Si el hechizo A vale aqui
	pop hl			;b553
	ld l,h			;b554
	cp 002h		;b555
	jp nc,hechizo_hace		;b557   ; hechizo_hace: Lo hace
	dec a			;b55a   ; era 1?
	jp nz,hechizo_nada		;b55b   ; hechizo_nada: 17h
	ld a,(0ecb5h)		;b55e   ; 0xECB5 hechizo
	and 00fh		;b561   ; cinco puntos por el numero del hechizo
	ld b,a			;b563
	add a,a			;b564   ; x2
	add a,a			;b565   ; x4
	add a,b			;b566
	cpl			;b567   ; cambia de signo
	inc a			;b568
	ld e,a			;b569
	ld hl,(0ecb2h)		;b56a   ; 0xECB2 quien hace el hechizo
	call 072a3h		;b56d   ; b01 suma_magia: Suma E a la magia, entre 0 y la maxima
hechizo_nada:		; 17h: no ha hecho nada
	ld e,017h		;b570   ; mensaje 17: Pero la magia no ha hecho efecto.
	xor a			;b572
	call 08231h		;b573   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b576   ; devuelve 0
	ret			;b577
hechizo_hace:		; Lo hace
	ld a,l			;b578
	ld (0ecb5h),a		;b579   ; 0xECB5 hechizo
	push hl			;b57c
	ld hl,hechizo_vuelve		;b57d
	push hl			;b580
	ld hl,(0ecb5h)		;b581   ; 0xECB5 hechizo
	ld h,000h		;b584
	add hl,hl			;b586   ; x2: dos bytes por entrada
	ld bc,0b494h		;b587
	add hl,bc			;b58a
	ld c,(hl)			;b58b   ; la palabra, en BC
	inc hl			;b58c
	ld b,(hl)			;b58d
	push bc			;b58e
	ld hl,(0ecb2h)		;b58f   ; 0xECB2 quien hace el hechizo
	ret			;b592
hechizo_vuelve:		; FEh: se ha dejado
	pop hl			;b593
	cp 0feh		;b594
	jp nz,hechizo_paga		;b596   ; hechizo_paga: Lo paga
	xor a			;b599   ; devuelve 0
	ret			;b59a
hechizo_paga:		; Lo paga
	push af			;b59b
	ld a,l			;b59c
	and 00fh		;b59d
	ld b,a			;b59f
	add a,a			;b5a0   ; x2
	add a,a			;b5a1   ; x4
	add a,b			;b5a2
	cpl			;b5a3   ; cambia de signo
	inc a			;b5a4
	ld e,a			;b5a5
	ld hl,(0ecb2h)		;b5a6   ; 0xECB2 quien hace el hechizo
	call 072a3h		;b5a9   ; b01 suma_magia: Suma E a la magia, entre 0 y la maxima
	pop af			;b5ac
	cp 0ffh		;b5ad   ; FFh: no hay, o se acaba
	jp nz,hechizo_otra_vez		;b5af   ; hechizo_otra_vez: 80h
	ld e,017h		;b5b2   ; FFh: ha fallado
	xor a			;b5b4
	call 08231h		;b5b5   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b5b8   ; devuelve 0
	ret			;b5b9
hechizo_otra_vez:		; 80h: el hechizo que deja hacer uno de fe
	cp 080h		;b5ba
	ret nz			;b5bc
	ld a,001h		;b5bd
	jp hechizo_lista		;b5bf   ; hechizo_lista: Los que puede
lista_hechizos:		; La lista, de ocho en ocho: A que magia, E cuantos
	ld (0ecb6h),a		;b5c2   ; 0xECB6 lista de hechizos
	ld a,e			;b5c5
	ld (0ecb7h),a		;b5c6   ; 0xECB7 cuantos puede
	cp 009h		;b5c9   ; compara con 9
	jp c,lista_hechizos_1		;b5cb   ; lista_hechizos_1: Una pagina
	ld a,001h		;b5ce
	jp lista_hechizos_ya		;b5d0   ; lista_hechizos_ya: La apunta
lista_hechizos_1:		; Una pagina
	xor a			;b5d3
lista_hechizos_ya:		; La apunta
	ld (0ecbch),a		;b5d4   ; 0xECBC hay dos paginas
	xor a			;b5d7
	ld (0ecbah),a		;b5d8   ; 0xECBA pagina de la lista
lista_pagina:		; Pinta la pagina
	push af			;b5db
	or a			;b5dc
	jp z,lista_pagina_1		;b5dd   ; lista_pagina_1: La primera
	ld a,(0ecb7h)		;b5e0   ; 0xECB7 cuantos puede
	sub 008h		;b5e3
	jp lista_pagina_pon		;b5e5   ; lista_pagina_pon: La ventana
lista_pagina_1:		; La primera
	ld a,(0ecb7h)		;b5e8   ; 0xECB7 cuantos puede
	cp 009h		;b5eb   ; compara con 9
	jp c,lista_pagina_pon		;b5ed   ; lista_pagina_pon: La ventana
	ld a,008h		;b5f0
lista_pagina_pon:		; La ventana
	ld (0ecbbh),a		;b5f2   ; 0xECBB las lineas
	add a,a			;b5f5
	inc a			;b5f6
	inc a			;b5f7
	ld e,a			;b5f8
	ld d,000h		;b5f9
	ld a,d			;b5fb
	or 00ah		;b5fc
	ld d,a			;b5fe
	ld hl,00a02h		;b5ff
	call 054b5h		;b602   ; ventana: Dibuja una ventana
	ld a,(0ecb6h)		;b605   ; 0xECB6 lista de hechizos
	add a,a			;b608
	ld b,a			;b609
	ld a,005h		;b60a
	sub b			;b60c
	pop hl			;b60d
	ld l,h			;b60e
	add a,l			;b60f
	ld e,a			;b610
	xor a			;b611
lista_linea:		; Una linea
	ld hl,(0ecbbh)		;b612   ; 0xECBB las lineas
	cp l			;b615
	jp nc,lista_elige		;b616   ; lista_elige: Elige
	ld c,a			;b619
	push af			;b61a
	add a,a			;b61b
	inc a			;b61c
	inc a			;b61d
	ld l,a			;b61e
	ld h,000h		;b61f   ; el indice, en 16 bits
	ld a,h			;b621
	or 00ah		;b622
	ld h,a			;b624
	ld a,e			;b625
	ld (0ecb9h),a		;b626   ; 0xECB9 la columna
	call 05880h		;b629   ; escribe_linea: Solo la linea C del mensaje E
	pop af			;b62c
	inc a			;b62d
	ld hl,0ecb9h		;b62e   ; 0xECB9 la columna
	ld e,(hl)			;b631
	jp lista_linea		;b632   ; lista_linea: Una linea
lista_elige:		; Elige
	ld a,001h		;b635
lista_elige_otra:		; Otra vez
	ld (0ecb8h),a		;b637   ; 0xECB8 donde empieza el cursor
	ld a,(0ecbch)		;b63a   ; 0xECBC hay dos paginas
	ld b,a			;b63d
	ld c,000h		;b63e
	push bc			;b640
	ld a,(0ecb8h)		;b641   ; 0xECB8 donde empieza el cursor
	ld b,a			;b644
	ld c,000h		;b645
	ld a,c			;b647
	or 001h		;b648
	ld c,a			;b64a
	push bc			;b64b
	ld bc,00001h		;b64c
	push bc			;b64f
	ld c,000h		;b650
	push bc			;b652
	ld hl,(0ecbbh)		;b653   ; 0xECBB las lineas
	ld c,l			;b656
	ld e,l			;b657
	ld hl,00b04h		;b658
	call 074a0h		;b65b   ; b01 menu: Un menu con cursor
	pop bc			;b65e   ; suelta lo que se le ha pasado por la pila
	pop bc			;b65f
	pop bc			;b660
	pop bc			;b661
	ld l,a			;b662
	ld a,l			;b663
	and 080h		;b664
	jp nz,lista_deja		;b666   ; lista_deja: Se deja
	ld a,(0ecb6h)		;b669   ; 0xECB6 lista de hechizos
	add a,a			;b66c   ; x2
	add a,a			;b66d   ; x4
	add a,a			;b66e   ; x8
	add a,a			;b66f
	ld b,a			;b670
	ld a,(0ecbah)		;b671   ; 0xECBA pagina de la lista
	add a,a			;b674   ; x2
	add a,a			;b675   ; x4
	add a,a			;b676   ; x8
	add a,l			;b677
	add a,b			;b678
	ret			;b679
lista_deja:		; Se deja
	ld a,l			;b67a
	inc a			;b67b   ; era FFh?
	jp nz,lista_cambia		;b67c   ; lista_cambia: Cambia de pagina
	ld a,0ffh		;b67f
	ret			;b681
lista_cambia:		; Cambia de pagina
	ld a,l			;b682
	and 07fh		;b683
	ld hl,(0ecbah)		;b685   ; 0xECBA pagina de la lista
	cp l			;b688
	jp z,lista_misma		;b689   ; lista_misma: La misma
	ld a,l			;b68c
	xor 001h		;b68d
	ld (0ecbah),a		;b68f   ; 0xECBA pagina de la lista
	jp lista_pagina		;b692   ; lista_pagina: Pinta la pagina
lista_misma:		; La misma
	xor a			;b695
	jp lista_elige_otra		;b696   ; lista_elige_otra: Otra vez

; ----------------------------------------------------------------------
; DATOS t_donde_vale: Donde vale cada hechizo: 32 filas de ocho sitios (mundo,
;   barco, pueblo, castillo, calabozo, Ambrosia, Exodus y pelea)
;   0xb699..0xb799  (256 bytes)
DATA_t_donde_vale:
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b699  ........
	defb 002h,001h,002h,002h,002h,002h,002h,001h	; b6a1  ........
	defb 002h,002h,002h,002h,002h,002h,002h,002h	; b6a9  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b6b1  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b6b9  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b6c1  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b6c9  ........
	defb 002h,002h,002h,002h,002h,002h,002h,002h	; b6d1  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b6d9  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b6e1  ........
	defb 002h,002h,002h,002h,002h,002h,002h,002h	; b6e9  ........
	defb 002h,002h,000h,000h,002h,002h,000h,000h	; b6f1  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b6f9  ........
	defb 002h,002h,002h,002h,002h,002h,002h,000h	; b701  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b709  ........
	defb 002h,002h,002h,002h,002h,002h,002h,000h	; b711  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b719  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b721  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b729  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b731  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b739  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b741  ........
	defb 002h,000h,000h,000h,000h,002h,000h,000h	; b749  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b751  ........
	defb 001h,001h,001h,001h,002h,001h,001h,001h	; b759  ........
	defb 002h,002h,002h,002h,002h,002h,002h,002h	; b761  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b769  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b771  ........
	defb 002h,002h,002h,002h,002h,002h,000h,002h	; b779  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b781  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b789  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; b791  ........

; ======================================================================
; CODIGO 0xb799..0xbbe3  (1098 bytes)
; ======================================================================


hechizo_donde:		; Si el hechizo A vale aqui
	ld (0ecbdh),a		;b799   ; 0xECBD el hechizo
	push af			;b79c
	call 0879bh		;b79d   ; b02 clase_sitio: Que columna de las tablas de hechizos y objetos toca
	ld e,a			;b7a0
	ld d,000h		;b7a1
	pop hl			;b7a3
	ld l,h			;b7a4
	ld h,000h		;b7a5   ; el indice, en 16 bits
	add hl,hl			;b7a7   ; x2
	add hl,hl			;b7a8   ; x4
	add hl,hl			;b7a9   ; x8
	add hl,de			;b7aa
	ld bc,0b699h		;b7ab
	add hl,bc			;b7ae
	ld l,(hl)			;b7af
	ld a,(0e938h)		;b7b0   ; 0xE938 se esta en una pelea
	or a			;b7b3   ; es cero?
	jp z,hechizo_donde_fin		;b7b4   ; hechizo_donde_fin: 0, 1 o 2
	ld hl,(0ecbdh)		;b7b7   ; 0xECBD el hechizo
	ld h,000h		;b7ba   ; en la pelea, la ultima columna
	add hl,hl			;b7bc   ; x2
	add hl,hl			;b7bd   ; x4
	add hl,hl			;b7be   ; x8
	ld bc,0b6a0h		;b7bf
	add hl,bc			;b7c2
	ld l,(hl)			;b7c3
hechizo_donde_fin:		; 0, 1 o 2
	ld a,l			;b7c4
	ret			;b7c5
fe_0:		; 0: contra esqueletos y ghouls, la mitad de las veces
	ld a,063h		;b7c6
	push hl			;b7c8
	call 0878fh		;b7c9   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;b7cc
	cp 032h		;b7cd
	jp nc,fe_0_no		;b7cf   ; fe_0_no: No son esos
	ld a,(0e940h)		;b7d2   ; 0xE940 monstruo
	dec a			;b7d5
	dec a			;b7d6
	cp 002h		;b7d7
	jp c,fe_0_si		;b7d9   ; fe_0_si: A todos
fe_0_no:		; No son esos
	ld a,0ffh		;b7dc
	ret			;b7de
fe_0_si:		; A todos
	ld c,000h		;b7df
	push bc			;b7e1
	ld e,04bh		;b7e2
	ld c,0ffh		;b7e4
	call a_todos		;b7e6   ; a_todos: Dano a todos los enemigos
	pop bc			;b7e9
	xor a			;b7ea   ; devuelve 0
	ret			;b7eb
fe_1:		; 1: abre un cofre sin caer en la trampa, tres de cada cuatro veces
	xor a			;b7ec
	push hl			;b7ed
	call efecto		;b7ee   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld a,063h		;b7f1
	call 0878fh		;b7f3   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;b7f6
	cp 04bh		;b7f7
	jp c,fe_1_abre		;b7f9   ; fe_1_abre: Hay uno?
	ld e,0f6h		;b7fc   ; mensaje F6: Ha fallado.
	xor a			;b7fe
	call 08231h		;b7ff   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	jp fe_1_fin		;b802   ; fe_1_fin: Hecho
fe_1_abre:		; Hay uno?
	push hl			;b805
	call 077b0h		;b806   ; b01 hay_cofre: Si hay un cofre
	pop hl			;b809
	or a			;b80a
	jp z,fe_1_no		;b80b   ; fe_1_no: 0Fh
	ld e,064h		;b80e
	call 0789ah		;b810   ; b01 abre_cofre: Abre un cofre
	jp fe_1_fin		;b813   ; fe_1_fin: Hecho
fe_1_no:		; 0Fh: ahi no hay nada
	ld e,00fh		;b816   ; mensaje 0F: No hay nada.
	xor a			;b818
	call 08231h		;b819   ; b02 di_y_espera: Dice el mensaje E y espera un boton
fe_1_fin:		; Hecho
	xor a			;b81c   ; devuelve 0
	ret			;b81d
fe_2:		; 2: cura de 20 a 50
	ld e,01eh		;b81e
	ld a,014h		;b820
	call cura_con		;b822   ; cura_con: Cura a uno
	ret			;b825
fe_3:		; 3: luz, 70 pasos
	call conjuro_2		;b826   ; conjuro_2: 2
	ret			;b829
fe_4:		; 4: sube un piso
	call conjuro_4		;b82a   ; conjuro_4: 4
	ret			;b82d
fe_5:		; 5: baja un piso
	call conjuro_3		;b82e   ; conjuro_3: 3
	ret			;b831
fe_6:		; 6: lleva a otro sitio del mismo piso
	xor a			;b832
	call efecto		;b833   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	call piso_al_azar		;b836   ; piso_al_azar: Un sitio libre al azar en este piso
	ld e,01eh		;b839   ; mensaje 1E: Os trasladáis.
	xor a			;b83b
	call 08231h		;b83c   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,006h		;b83f
	ret			;b841
fe_7:		; 7: quita el veneno y el catarro
	ld a,001h		;b842
	call 08242h		;b844   ; b02 a_quien: A quien? A = 1, que este vivo
	cp 0ffh		;b847   ; compara con 255
	jp nz,fe_7_a		;b849   ; fe_7_a: A quien
	ld a,0feh		;b84c
	ret			;b84e
fe_7_a:		; A quien
	push af			;b84f
	ld a,001h		;b850
	call efecto		;b852   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	pop hl			;b855
	ld l,h			;b856
	ld h,000h		;b857   ; el indice, en 16 bits
	ld c,l			;b859
	ld b,h			;b85a
	add hl,hl			;b85b   ; x2
	add hl,hl			;b85c   ; x4
	add hl,hl			;b85d   ; x8
	add hl,hl			;b85e   ; x16
	add hl,hl			;b85f   ; x32
	add hl,hl			;b860   ; x64
	add hl,bc			;b861   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b862   ; 0xE12A personaje 1
	add hl,bc			;b865   ; el que toca
	push hl			;b866
	ld bc,0000ch		;b867
	add hl,bc			;b86a
	ld a,(hl)			;b86b
	dec a			;b86c
	pop hl			;b86d
	cp 002h		;b86e
	jp c,fe_7_cura		;b870   ; fe_7_cura: Le cura
	ld a,0ffh		;b873
	ret			;b875
fe_7_cura:		; Le cura
	call 0734fh		;b876   ; b01 limpia: Se cura de lo que tenga, menos de la muerte
	ld e,042h		;b879   ; mensaje 42: El veneno ha desaparecido del cuerpo de {nombre}.
	xor a			;b87b
	call 08231h		;b87c   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b87f   ; devuelve 0
	ret			;b880
fe_8:		; 8: sale del calabozo
	xor a			;b881
	call efecto		;b882   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld e,01fh		;b885   ; mensaje 1F: Volvéis a la superficie.
	xor a			;b887
	call 08231h		;b888   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,001h		;b88b   ; devuelve 1
	ret			;b88d
fe_9:		; 9: mucha luz, 230 pasos
	call conjuro_8		;b88e   ; conjuro_8: 8
	ret			;b891
fe_10:		; 10: cura de 50 a 120
	ld e,046h		;b892
	ld a,032h		;b894
	call cura_con		;b896   ; cura_con: Cura a uno
	ret			;b899
fe_11:		; 11: el mapa, como con una gema
	ld a,001h		;b89a
	call efecto		;b89c   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	call 07e03h		;b89f   ; b01 mira_gema: El mapa entero, con la gema
	xor a			;b8a2   ; devuelve 0
	ret			;b8a3
fe_12:		; 12: 255 de dano a uno
	call conjuro_11		;b8a4   ; conjuro_11: 11
	ret			;b8a7
fe_13:		; 13: devuelve la vida, tres de cada cuatro veces; si no, a cenizas
	xor a			;b8a8
	call 08242h		;b8a9   ; b02 a_quien: A quien? A = 1, que este vivo
	cp 0ffh		;b8ac   ; compara con 255
	jp nz,fe_13_a		;b8ae   ; fe_13_a: A quien
	ld a,0feh		;b8b1
	ret			;b8b3
fe_13_a:		; A quien
	push af			;b8b4
	ld a,001h		;b8b5
	call efecto		;b8b7   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	pop hl			;b8ba
	ld l,h			;b8bb
	ld h,000h		;b8bc   ; el indice, en 16 bits
	ld c,l			;b8be
	ld b,h			;b8bf
	add hl,hl			;b8c0   ; x2
	add hl,hl			;b8c1   ; x4
	add hl,hl			;b8c2   ; x8
	add hl,hl			;b8c3   ; x16
	add hl,hl			;b8c4   ; x32
	add hl,hl			;b8c5   ; x64
	add hl,bc			;b8c6   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b8c7   ; 0xE12A personaje 1
	add hl,bc			;b8ca   ; el que toca
	push hl			;b8cb
	ld bc,0000ch		;b8cc
	add hl,bc			;b8cf
	ld a,(hl)			;b8d0
	pop hl			;b8d1
	cp 003h		;b8d2
	jp z,fe_13_tira		;b8d4   ; fe_13_tira: Prueba
	ld a,0ffh		;b8d7
	ret			;b8d9
fe_13_tira:		; Prueba
	push hl			;b8da
	ld a,063h		;b8db
	call 0878fh		;b8dd   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;b8e0
	cp 04bh		;b8e1
	jp nc,fe_13_cenizas		;b8e3   ; fe_13_cenizas: A cenizas
	call 07386h		;b8e6   ; b01 resucita: Vuelve a la vida sin vida ni magia
	ld e,046h		;b8e9   ; mensaje 46: {nombre} ha vuelto a la vida.
	xor a			;b8eb
	call 08231h		;b8ec   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	jp fe_13_fin		;b8ef   ; fe_13_fin: Hecho
fe_13_cenizas:		; A cenizas
	ld bc,0000ch		;b8f2
	add hl,bc			;b8f5
	ld (hl),004h		;b8f6
	ld e,047h		;b8f8   ; mensaje 47: {nombre} se ha convertido en ceniza.
	xor a			;b8fa
	call 08231h		;b8fb   ; b02 di_y_espera: Dice el mensaje E y espera un boton
fe_13_fin:		; Hecho
	xor a			;b8fe   ; devuelve 0
	ret			;b8ff
fe_14:		; 14: 255 de dano a tres de cada cuatro, y tiembla la tierra
	call conjuro_15		;b900   ; conjuro_15: 15
	ret			;b903
fe_15:		; 15: devuelve la vida a unas cenizas
	xor a			;b904
	call 08242h		;b905   ; b02 a_quien: A quien? A = 1, que este vivo
	cp 0ffh		;b908   ; compara con 255
	jp nz,fe_15_a		;b90a   ; fe_15_a: A quien
	ld a,0feh		;b90d
	ret			;b90f
fe_15_a:		; A quien
	push af			;b910
	ld a,001h		;b911
	call efecto		;b913   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	pop hl			;b916
	ld l,h			;b917
	ld h,000h		;b918   ; el indice, en 16 bits
	ld c,l			;b91a
	ld b,h			;b91b
	add hl,hl			;b91c   ; x2
	add hl,hl			;b91d   ; x4
	add hl,hl			;b91e   ; x8
	add hl,hl			;b91f   ; x16
	add hl,hl			;b920   ; x32
	add hl,hl			;b921   ; x64
	add hl,bc			;b922   ; x65: la ficha de un personaje
	ld bc,0e12ah		;b923   ; 0xE12A personaje 1
	add hl,bc			;b926   ; el que toca
	push hl			;b927
	ld bc,0000ch		;b928
	add hl,bc			;b92b
	ld a,(hl)			;b92c
	pop hl			;b92d
	cp 004h		;b92e
	jp z,fe_15_si		;b930   ; fe_15_si: Vuelve
	ld a,0ffh		;b933
	ret			;b935
fe_15_si:		; Vuelve
	call 07386h		;b936   ; b01 resucita: Vuelve a la vida sin vida ni magia
	ld e,045h		;b939   ; mensaje 45: {nombre} ha renacido de sus cenizas.
	xor a			;b93b
	call 08231h		;b93c   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;b93f   ; devuelve 0
	ret			;b940
conjuro_0:		; 0: contra orcos y goblins, la mitad de las veces
	ld a,063h		;b941
	push hl			;b943
	call 0878fh		;b944   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;b947
	cp 032h		;b948
	jp nc,conjuro_0_no		;b94a   ; conjuro_0_no: No son esos
	ld a,(0e940h)		;b94d   ; 0xE940 monstruo
	cp 002h		;b950   ; compara con 2
	jp c,conjuro_0_si		;b952   ; conjuro_0_si: A todos
conjuro_0_no:		; No son esos
	ld a,0ffh		;b955
	ret			;b957
conjuro_0_si:		; A todos
	ld c,000h		;b958
	push bc			;b95a
	ld e,04bh		;b95b
	ld c,0ffh		;b95d
	call a_todos		;b95f   ; a_todos: Dano a todos los enemigos
	pop bc			;b962
	xor a			;b963   ; devuelve 0
	ret			;b964
conjuro_1:		; 1: de 16 a 64 de dano a uno
	ld a,030h		;b965
	push hl			;b967
	call 0878fh		;b968   ; b02 dado: Un numero al azar de 0 a A
	add a,010h		;b96b
	ld e,a			;b96d
	pop hl			;b96e
	call a_uno		;b96f   ; a_uno: E de dano al primero que haya en linea recta
	xor a			;b972   ; devuelve 0
	ret			;b973
conjuro_2:		; 2: luz, 70 pasos
	xor a			;b974
	call efecto		;b975   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld a,046h		;b978
	call 07a52h		;b97a   ; b01 enciende_luz: Luz para A pasos
	xor a			;b97d   ; devuelve 0
	ret			;b97e
conjuro_3:		; 3: baja un piso
	ld a,(0e7e3h)		;b97f   ; 0xE7E3 piso del calabozo
	cp 007h		;b982   ; compara con 7
	jp c,conjuro_3_baja		;b984   ; conjuro_3_baja: Al azar en el de abajo
	ld a,0ffh		;b987
	ret			;b989
conjuro_3_baja:		; Al azar en el de abajo
	xor a			;b98a
	call efecto		;b98b   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld hl,0e7e3h		;b98e   ; 0xE7E3 piso del calabozo
	inc (hl)			;b991
	call piso_al_azar		;b992   ; piso_al_azar: Un sitio libre al azar en este piso
	ld e,01bh		;b995   ; mensaje 1B: Bajáis un piso.
	xor a			;b997
	call 08231h		;b998   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,006h		;b99b
	ret			;b99d
conjuro_4:		; 4: sube un piso
	ld a,(0e7e3h)		;b99e   ; 0xE7E3 piso del calabozo
	or a			;b9a1   ; es cero?
	jp nz,conjuro_4_sube		;b9a2   ; conjuro_4_sube: Al azar en el de arriba
	call fe_8		;b9a5   ; fe_8: 8
	ret			;b9a8
conjuro_4_sube:		; Al azar en el de arriba
	xor a			;b9a9
	call efecto		;b9aa   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld hl,0e7e3h		;b9ad   ; 0xE7E3 piso del calabozo
	dec (hl)			;b9b0
	call piso_al_azar		;b9b1   ; piso_al_azar: Un sitio libre al azar en este piso
	ld e,01ch		;b9b4   ; mensaje 1C: Subís un piso.
	xor a			;b9b6
	call 08231h		;b9b7   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,006h		;b9ba
	ret			;b9bc
conjuro_5:		; 5: 75 de dano a uno
	ld e,04bh		;b9bd
	call a_uno		;b9bf   ; a_uno: E de dano al primero que haya en linea recta
	xor a			;b9c2   ; devuelve 0
	ret			;b9c3
conjuro_6:		; 6: lleva a otro sitio del mundo
	ld a,001h		;b9c4
	call efecto		;b9c6   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld a,005h		;b9c9
	ret			;b9cb
conjuro_7:		; 7: el doble de la inteligencia de dano a uno
	push hl			;b9cc
	ld bc,0000ah		;b9cd
	add hl,bc			;b9d0
	ld a,(hl)			;b9d1
	add a,a			;b9d2
	ld e,a			;b9d3
	pop hl			;b9d4
	call a_uno		;b9d5   ; a_uno: E de dano al primero que haya en linea recta
	xor a			;b9d8   ; devuelve 0
	ret			;b9d9
conjuro_8:		; 8: mucha luz, 230 pasos
	xor a			;b9da
	call efecto		;b9db   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld a,0e6h		;b9de
	call 07a52h		;b9e0   ; b01 enciende_luz: Luz para A pasos
	xor a			;b9e3   ; devuelve 0
	ret			;b9e4
conjuro_9:		; 9: deja hacer un hechizo de fe
	ld a,001h		;b9e5
	call efecto		;b9e7   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld a,080h		;b9ea
	ret			;b9ec
conjuro_10:		; 10: 75 de dano a tres de cada cuatro
	ld c,0ffh		;b9ed
	push bc			;b9ef
	ld e,04bh		;b9f0
	ld c,04bh		;b9f2
	call a_todos		;b9f4   ; a_todos: Dano a todos los enemigos
	pop bc			;b9f7
	xor a			;b9f8   ; devuelve 0
	ret			;b9f9
conjuro_11:		; 11: 255 de dano a uno
	ld e,0ffh		;b9fa
	call a_uno		;b9fc   ; a_uno: E de dano al primero que haya en linea recta
	xor a			;b9ff   ; devuelve 0
	ret			;ba00
conjuro_12:		; 12: para el tiempo
	ld a,004h		;ba01   ; sonido 4: abre, o para el tiempo
	ld (0c001h),a		;ba03   ; 0xC001 sonido que se pide
	ld a,014h		;ba06
	call 049e8h		;ba08   ; para_tiempo: El tiempo se para A cuadros del juego
	xor a			;ba0b   ; devuelve 0
	ret			;ba0c
conjuro_13:		; 13: el doble de la inteligencia a tres de cada cuatro
	ld c,0ffh		;ba0d
	push bc			;ba0f
	push hl			;ba10
	ld bc,0000ah		;ba11
	add hl,bc			;ba14
	ld a,(hl)			;ba15
	add a,a			;ba16
	ld c,a			;ba17
	pop hl			;ba18
	ld e,04bh		;ba19
	call a_todos		;ba1b   ; a_todos: Dano a todos los enemigos
	pop bc			;ba1e
	xor a			;ba1f   ; devuelve 0
	ret			;ba20
conjuro_14:		; 14: a todos les deja con menos de seis puntos de vida
	ld c,0ffh		;ba21
	push bc			;ba23
	ld e,064h		;ba24
	ld c,000h		;ba26
	call a_todos		;ba28   ; a_todos: Dano a todos los enemigos
	pop bc			;ba2b
	xor a			;ba2c   ; devuelve 0
	ret			;ba2d
conjuro_15:		; 15: 255 de dano a tres de cada cuatro, y tiembla la tierra
	ld a,001h		;ba2e
	ld (0e2c4h),a		;ba30   ; 0xE2C4 tiembla la tierra
	ld c,0ffh		;ba33
	push bc			;ba35
	ld e,04bh		;ba36
	ld c,0ffh		;ba38
	call a_todos		;ba3a   ; a_todos: Dano a todos los enemigos
	pop bc			;ba3d
	xor a			;ba3e
	ld (0e2c4h),a		;ba3f   ; 0xE2C4 tiembla la tierra
	call 04fe3h		;ba42   ; deja_de_temblar: R#18 a cero
	xor a			;ba45   ; devuelve 0
	ret			;ba46
cura_con:		; Cura a uno: A mas un numero de 0 a E
	push af			;ba47
	ld a,001h		;ba48
	push de			;ba4a
	call 08242h		;ba4b   ; b02 a_quien: A quien? A = 1, que este vivo
	pop de			;ba4e
	pop hl			;ba4f
	ld l,h			;ba50
	cp 0ffh		;ba51   ; FFh: no hay, o se acaba
	jp nz,cura_con_a		;ba53   ; cura_con_a: A quien
	ld a,0feh		;ba56
	ret			;ba58
cura_con_a:		; A quien
	push hl			;ba59
	push de			;ba5a
	ld (0ecbeh),a		;ba5b   ; 0xECBE a quien
	xor a			;ba5e
	call efecto		;ba5f   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	pop de			;ba62
	ld a,e			;ba63
	call 0878fh		;ba64   ; b02 dado: Un numero al azar de 0 a A
	pop hl			;ba67
	add a,l			;ba68
	ld e,a			;ba69
	ld d,000h		;ba6a
	ld hl,(0ecbeh)		;ba6c   ; 0xECBE a quien
	ld h,000h		;ba6f
	ld c,l			;ba71
	ld b,h			;ba72
	add hl,hl			;ba73   ; x2
	add hl,hl			;ba74   ; x4
	add hl,hl			;ba75   ; x8
	add hl,hl			;ba76   ; x16
	add hl,hl			;ba77   ; x32
	add hl,hl			;ba78   ; x64
	add hl,bc			;ba79   ; x65: la ficha de un personaje
	ld bc,0e12ah		;ba7a   ; 0xE12A personaje 1
	add hl,bc			;ba7d   ; el que toca
	call 0726ah		;ba7e   ; b01 cura: Suma DE a la vida y deja en F5h lo que de verdad ha subido
	ld e,05ah		;ba81   ; mensaje 5A: {nombre} ha recuperado {cosa} puntos de vida.
	xor a			;ba83
	call 08231h		;ba84   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	xor a			;ba87   ; devuelve 0
	ret			;ba88
efecto:		; El sonido y el destello de un hechizo, flojo o fuerte
	or a			;ba89
	jp z,efecto_flojo		;ba8a   ; efecto_flojo: El 6
	ld hl,00007h		;ba8d
	jp efecto_suena		;ba90   ; efecto_suena: Suena
efecto_flojo:		; El 6
	ld hl,00006h		;ba93
efecto_suena:		; Suena
	push af			;ba96
	ld a,l			;ba97
	ld (0c001h),a		;ba98   ; 0xC001 sonido que se pide
	pop af			;ba9b
	or a			;ba9c
	jp z,efecto_2		;ba9d   ; efecto_2: Dos destellos
	ld hl,00004h		;baa0
	jp efecto_destella		;baa3   ; efecto_destella: Destella
efecto_2:		; Dos destellos
	ld hl,00002h		;baa6
efecto_destella:		; Destella
	ld a,l			;baa9
	call 087dah		;baaa   ; b02 destello: La pantalla se pone blanca A veces
	ret			;baad
a_todos:		; Dano a todos los enemigos: E la probabilidad sobre 99 y C el dano (0, quitarles casi todo)
	ld a,e			;baae
	ld (0ecc1h),a		;baaf   ; 0xECC1 probabilidad
	ld (0ecbfh),hl		;bab2   ; 0xECBF el personaje
	ld hl,0ecc2h		;bab5   ; 0xECC2 dano
	ld (hl),c			;bab8
	call pelea_vuelve		;bab9   ; pelea_vuelve: Vuelve a la pantalla de la pelea
	ld hl,00002h		;babc   ; un sitio de la pila
	add hl,sp			;babf
	ld a,(hl)			;bac0   ; lo que hay guardado ahi
	inc a			;bac1   ; era FFh?
	jp nz,a_todos_empieza		;bac2   ; a_todos_empieza: El efecto
	ld a,001h		;bac5
	ld hl,00002h		;bac7   ; un sitio de la pila
	add hl,sp			;baca
	ld (hl),a			;bacb   ; lo guarda ahi
	call efecto		;bacc   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	ld a,014h		;bacf
	call 07bbdh		;bad1   ; b01 espera_cuadros: Espera A cuadros
a_todos_empieza:		; El efecto
	ld hl,00002h		;bad4   ; un sitio de la pila
	add hl,sp			;bad7
	ld a,(hl)			;bad8   ; lo que hay guardado ahi
	call efecto		;bad9   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	xor a			;badc
	ld (0ecc5h),a		;badd   ; 0xECC5 enemigos vistos
a_todos_vuelta:		; Vuelve a empezar por el primero
	ld hl,0e93bh		;bae0   ; 0xE93B contra quien es la pelea
a_todos_otro:		; Uno
	ld bc,00008h		;bae3
	add hl,bc			;bae6
	ld (0ecc3h),hl		;bae7   ; 0xECC3 el enemigo
	ld a,(hl)			;baea
	cp 0ffh		;baeb   ; FFh: no hay, o se acaba
	jp z,a_todos_vuelta		;baed   ; a_todos_vuelta: Vuelve a empezar por el primero
	push hl			;baf0
	or a			;baf1
	jp z,a_todos_sigue		;baf2   ; a_todos_sigue: Mira hasta ocho en total
	and 080h		;baf5
	jp nz,a_todos_sigue		;baf7   ; a_todos_sigue: Mira hasta ocho en total
	ld a,063h		;bafa
	call 0878fh		;bafc   ; b02 dado: Un numero al azar de 0 a A
	ld hl,(0ecc1h)		;baff   ; 0xECC1 probabilidad
	cp l			;bb02
	jp nc,a_todos_sigue		;bb03   ; el bit 7: a este ya le ha tocado
	ld hl,(0ecc3h)		;bb06   ; 0xECC3 el enemigo
	ld a,(hl)			;bb09
	or 080h		;bb0a
	ld (hl),a			;bb0c
	push hl			;bb0d
	ld a,(0ecc2h)		;bb0e   ; 0xECC2 dano
	or a			;bb11   ; es cero?
	jp nz,a_todos_da		;bb12   ; a_todos_da: Le da
	push hl			;bb15
	inc hl			;bb16
	inc hl			;bb17
	inc hl			;bb18
	ld a,(hl)			;bb19
	pop hl			;bb1a
	cp 006h		;bb1b
	jp nc,a_todos_casi		;bb1d   ; a_todos_casi: Le deja cinco
	ld a,001h		;bb20
	jp a_todos_da		;bb22   ; a_todos_da: Le da
a_todos_casi:		; Le deja cinco
	inc hl			;bb25
	inc hl			;bb26
	inc hl			;bb27
	ld a,(hl)			;bb28
	sub 005h		;bb29
a_todos_da:		; Le da
	ld c,a			;bb2b
	ld hl,(0ecbfh)		;bb2c   ; 0xECBF el personaje
	ex de,hl			;bb2f
	pop hl			;bb30
	call hiere_enemigo		;bb31   ; hiere_enemigo: Quita C de vida al enemigo HL
a_todos_sigue:		; Mira hasta ocho en total
	ld a,(0ecc5h)		;bb34   ; 0xECC5 enemigos vistos
	inc a			;bb37
	ld (0ecc5h),a		;bb38   ; 0xECC5 enemigos vistos
	pop hl			;bb3b
	cp 008h		;bb3c
	jp c,a_todos_otro		;bb3e   ; a_todos_otro: Uno
	ret			;bb41
a_uno:		; E de dano al primero que haya en linea recta
	ld (0ecc6h),hl		;bb42   ; 0xECC6 el personaje
	push de			;bb45
	push hl			;bb46
	call pelea_vuelve		;bb47   ; pelea_vuelve: Vuelve a la pantalla de la pelea
	ld hl,0e12ah		;bb4a   ; 0xE12A personaje 1
	pop de			;bb4d
	ld a,e			;bb4e   ; resta de dos parejas
	sub l			;bb4f
	ld l,a			;bb50   ; la parte baja
	ld a,d			;bb51
	sbc a,h			;bb52   ; la alta, con lo que se lleve
	ld h,a			;bb53
	ld de,00041h		;bb54
	call 06612h		;bb57   ; b01 divide_signo: HL = HL / DE, con signo
	ld a,l			;bb5a
	ld (0eccah),a		;bb5b   ; 0xECCA cual de los cuatro
	ld h,000h		;bb5e
	add hl,hl			;bb60   ; x2
	add hl,hl			;bb61   ; x4
	add hl,hl			;bb62   ; x8
	ld bc,0e98bh		;bb63   ; 0xE98B los cuatro del grupo en la pelea: fichas de ocho bytes
	add hl,bc			;bb66   ; el que toca
	push hl			;bb67
	call hacia_donde		;bb68   ; hacia_donde: Pide un rumbo
	pop hl			;bb6b   ; pide el rumbo
	pop de			;bb6c
	cp 0ffh		;bb6d   ; FFh: no hay, o se acaba
	ret z			;bb6f
	push de			;bb70
	ld (0ecc8h),hl		;bb71   ; 0xECC8 su ficha en la pelea
	ld bc,00005h		;bb74
	add hl,bc			;bb77
	ld (hl),a			;bb78
	ld hl,(0eccah)		;bb79   ; 0xECCA cual de los cuatro
	ld h,000h		;bb7c
	add hl,hl			;bb7e   ; x2
	add hl,hl			;bb7f   ; x4
	add hl,hl			;bb80   ; x8
	ld bc,0e234h		;bb81   ; 0xE234 rumbo
	add hl,bc			;bb84   ; el que toca
	ld (hl),a			;bb85
	call 04dc8h		;bb86   ; dibuja_grupo: El dibujo de los cuatro del grupo, si han cambiado de postura
	pop de			;bb89
	ld a,e			;bb8a
	cp 04ch		;bb8b
	jp c,a_uno_flojo		;bb8d   ; a_uno_flojo: El efecto flojo
	ld a,001h		;bb90
	jp a_uno_efecto		;bb92   ; a_uno_efecto: El efecto
a_uno_flojo:		; El efecto flojo
	xor a			;bb95
a_uno_efecto:		; El efecto
	ld d,e			;bb96
	push de			;bb97
	call efecto		;bb98   ; efecto: El sonido y el destello de un hechizo, flojo o fuerte
	pop af			;bb9b
	push af			;bb9c
	inc a			;bb9d   ; era FFh?
	jp nz,a_uno_chico		;bb9e   ; a_uno_chico: El tiro pequeno
	ld a,001h		;bba1
	jp a_uno_tira		;bba3   ; a_uno_tira: Tira
a_uno_chico:		; El tiro pequeno
	xor a			;bba6
a_uno_tira:		; Tira
	ld c,a			;bba7
	ld hl,(0ecc8h)		;bba8   ; 0xECC8 su ficha en la pelea
	ld de,0e943h		;bbab   ; 0xE943 los ocho enemigos: fichas de ocho bytes
	call tiro		;bbae   ; tiro: Un tiro en linea recta desde HL
	pop bc			;bbb1
	ld c,b			;bbb2
	ld a,l			;bbb3
	or h			;bbb4
	jp z,a_uno_fin		;bbb5   ; a_uno_fin: Medio segundo
	push hl			;bbb8
	ld hl,(0ecc6h)		;bbb9   ; 0xECC6 el personaje
	ex de,hl			;bbbc
	pop hl			;bbbd
	call hiere_enemigo		;bbbe   ; hiere_enemigo: Quita C de vida al enemigo HL
a_uno_fin:		; Medio segundo
	ld a,01eh		;bbc1
	call 07bbdh		;bbc3   ; b01 espera_cuadros: Espera A cuadros
	ret			;bbc6
piso_al_azar:		; Un sitio libre al azar en este piso
	ld a,00fh		;bbc7
	call 0878fh		;bbc9   ; b02 dado: Un numero al azar de 0 a A
	ld (0e7e6h),a		;bbcc   ; 0xE7E6 Y en el calabozo
	ld e,a			;bbcf
	push de			;bbd0
	ld a,00fh		;bbd1
	call 0878fh		;bbd3   ; b02 dado: Un numero al azar de 0 a A
	ld (0e7e5h),a		;bbd6   ; 0xE7E5 X en el calabozo
	pop de			;bbd9
	call 07645h		;bbda   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 00dh		;bbdd   ; compara con 13
	jp nz,piso_al_azar		;bbdf   ; piso_al_azar: Un sitio libre al azar en este piso
	ret			;bbe2

; ----------------------------------------------------------------------
; DATOS hueco_18: Ceros hasta el final del banco
;   0xbbe3..0xc000  (1053 bytes)
DATA_hueco_18:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbe3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bca3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bce3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bda3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bde3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bea3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bec3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bed3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bee3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bef3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfa3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfe3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bff3  .............
