; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 02
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8007  (7 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 2: siempre en 0x8000. Retratos, menus del grupo, turnos, monstruos del mapa y calabozos en 3-D =====
; ----------------------------------------------------------------------
plano_a_vram_sigue:		; Sigue 7FD5: la linea siguiente
	ld bc,00040h		;8000
	add hl,bc			;8003
	jp 07fe1h		;8004

; ----------------------------------------------------------------------
; DATOS t_retratos: Los once retratos: banco y numero
;   0x8007..0x801f  (24 bytes)
DATA_t_retratos:
	defb 00bh,000h,00bh,007h,00bh,001h,00bh,002h,00bh,008h,00bh,003h,00bh,009h,00ch,006h	; 8007  ................
	defb 00bh,004h,00bh,005h,00bh,006h,0ffh,0ffh	; 8017  ........

; ======================================================================
; CODIGO 0x801f..0x816c  (333 bytes)
; ======================================================================


carga_retratos:		; Al arrancar: los retratos de los oficios, a la VRAM
	xor a			;801f
	ld (0ea85h),a		;8020   ; 0xEA85 el retrato
	ld hl,08007h		;8023   ; tabla t_retratos
carga_retratos_otro:		; Uno
	ld a,(hl)			;8026   ; es FFh, el final?
	inc a			;8027   ; era FFh?
	jp z,carga_retratos_fin		;8028   ; carga_retratos_fin: Vuelve el banco
	ld a,(hl)			;802b
	ld (07800h),a		;802c
	push hl			;802f
	inc hl			;8030
	ld l,(hl)			;8031
	ld h,000h		;8032   ; el indice, en 16 bits
	add hl,hl			;8034   ; x2: dos bytes por entrada
	ld bc,0a000h		;8035
	add hl,bc			;8038
	ld a,(hl)			;8039   ; la palabra a la que apunta
	inc hl			;803a
	ld h,(hl)			;803b
	ld l,a			;803c   ; en HL
	call 0636ah		;803d   ; b01 abre_rachas: Empieza a leer rachas en HL
	ld hl,0c100h		;8040   ; 0xC100 el mapa: 64 x 64, por columnas
	ld (0ea86h),hl		;8043   ; 0xEA86 destino
	ld hl,00480h		;8046   ; 48 x 48 puntos a cuatro bits: 1.152 bytes
carga_retratos_byte:		; En rachas
	push hl			;8049
	call 06372h		;804a   ; b01 byte_racha: El byte siguiente
	ld hl,(0ea86h)		;804d   ; 0xEA86 destino
	ld (hl),a			;8050
	inc hl			;8051
	ld (0ea86h),hl		;8052   ; 0xEA86 destino
	pop hl			;8055
	dec hl			;8056
	ld a,l			;8057
	or h			;8058
	jp nz,carga_retratos_byte		;8059   ; carga_retratos_byte: En rachas
	ld a,(0ea85h)		;805c   ; 0xEA85 el retrato
	ld b,005h		;805f
	ld (0ea85h),a		;8061   ; cinco por fila
	call 065fdh		;8064   ; b01 divide_8: A entre B
	ld a,b			;8067
	add a,a			;8068   ; x2
	add a,a			;8069   ; x4
	add a,a			;806a   ; x8
	ld b,a			;806b
	add a,a			;806c
	add a,b			;806d
	ld e,a			;806e
	ld d,000h		;806f
	push de			;8071
	ld a,(0ea85h)		;8072   ; 0xEA85 el retrato
	ld b,005h		;8075
	ld (0ea85h),a		;8077   ; 0xEA85 el retrato
	call 065fdh		;807a   ; b01 divide_8: A entre B
	ld l,a			;807d
	ld h,000h		;807e   ; el indice, en 16 bits
	add hl,hl			;8080   ; x2
	add hl,hl			;8081   ; x4
	add hl,hl			;8082   ; x8
	add hl,hl			;8083   ; x16
	ld c,l			;8084   ; BC = HL
	ld b,h			;8085
	add hl,hl			;8086   ; x2: dos bytes por entrada
	add hl,bc			;8087
	add hl,hl			;8088   ; x2
	add hl,hl			;8089   ; x4
	add hl,hl			;808a   ; x8
	add hl,hl			;808b   ; x16
	add hl,hl			;808c   ; x32
	add hl,hl			;808d   ; x64
	add hl,hl			;808e   ; x2: dos bytes por entrada
	pop de			;808f
	add hl,de			;8090
	ld de,0c100h		;8091   ; 0xC100 el mapa: 64 x 64, por columnas
	call retrato_a_vram		;8094   ; retrato_a_vram: 48 lineas de 24 bytes
	pop hl			;8097
	inc hl			;8098
	inc hl			;8099
	ld a,(0ea85h)		;809a   ; 0xEA85 el retrato
	inc a			;809d
	ld (0ea85h),a		;809e   ; 0xEA85 el retrato
	jp carga_retratos_otro		;80a1   ; carga_retratos_otro: Uno
carga_retratos_fin:		; Vuelve el banco
	ld a,(0e2b6h)		;80a4   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;80a7
	ld e,00eh		;80aa
	xor a			;80ac
	call 0419ah		;80ad   ; vdp_registro: A al registro E del VDP
	ret			;80b0
retrato_a_vram:		; 48 lineas de 24 bytes
	ld (0ea88h),hl		;80b1   ; 0xEA88 destino en la VRAM
	push de			;80b4
	ld e,00eh		;80b5
	ld a,006h		;80b7
	call 0419ah		;80b9   ; vdp_registro: A al registro E del VDP
	xor a			;80bc
	pop hl			;80bd
retrato_linea:		; Una
	cp 030h		;80be
	ret nc			;80c0
	ld (0ea8ah),hl		;80c1   ; 0xEA8A origen
	ld hl,(0ea88h)		;80c4   ; 0xEA88 destino en la VRAM
	ld (0ea8ch),a		;80c7   ; 0xEA8C la linea
	ld a,h			;80ca
	cp 040h		;80cb
	jp c,retrato_linea_pon		;80cd   ; retrato_linea_pon: La copia
	ld e,00eh		;80d0
	ld a,007h		;80d2
	push hl			;80d4
	call 0419ah		;80d5   ; vdp_registro: A al registro E del VDP
	pop hl			;80d8
	ld c,l			;80d9
	ld a,h			;80da
	and 0bfh		;80db
	ld b,a			;80dd
	ld l,c			;80de   ; HL = BC
	ld h,b			;80df
retrato_linea_pon:		; La copia
	ld e,l			;80e0   ; DE = HL
	ld d,h			;80e1
	push hl			;80e2
	ld hl,(0ea8ah)		;80e3   ; 0xEA8A origen
	ld c,018h		;80e6
	ld (0ea8ah),hl		;80e8   ; 0xEA8A origen
	call 04392h		;80eb   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld a,(0ea8ch)		;80ee   ; 0xEA8C la linea
	inc a			;80f1
	pop hl			;80f2
	ld bc,00080h		;80f3
	add hl,bc			;80f6
	ld (0ea88h),hl		;80f7   ; 0xEA88 destino en la VRAM
	ld hl,(0ea8ah)		;80fa   ; 0xEA8A origen
	ld bc,00018h		;80fd
	add hl,bc			;8100
	jp retrato_linea		;8101   ; retrato_linea: Una
pon_retrato:		; Copia el retrato del oficio C a la pantalla
	ld (0ea8dh),a		;8104   ; 0xEA8D la X
	ld a,c			;8107
	ld b,005h		;8108
	ld (0ea8fh),a		;810a   ; 0xEA8F el oficio
	ld hl,0ea8eh		;810d   ; 0xEA8E la Y
	ld (hl),e			;8110
	call 065fdh		;8111   ; b01 divide_8: A entre B
	ld l,a			;8114
	ld h,000h		;8115   ; el indice, en 16 bits
	add hl,hl			;8117   ; x2
	add hl,hl			;8118   ; x4
	add hl,hl			;8119   ; x8
	add hl,hl			;811a   ; x16
	ld c,l			;811b   ; BC = HL
	ld b,h			;811c
	add hl,hl			;811d   ; x2: dos bytes por entrada
	add hl,bc			;811e
	inc h			;811f
	inc h			;8120
	inc h			;8121
	push hl			;8122
	ld a,(0ea8fh)		;8123   ; 0xEA8F el oficio
	ld b,005h		;8126
	call 065fdh		;8128   ; b01 divide_8: A entre B
	ld a,b			;812b
	add a,a			;812c   ; x2
	add a,a			;812d   ; x4
	add a,a			;812e   ; x8
	add a,a			;812f
	ld b,a			;8130
	add a,a			;8131
	add a,b			;8132
	ld l,a			;8133
	ld h,000h		;8134   ; el indice, en 16 bits
	ld a,(0ea8eh)		;8136   ; 0xEA8E la Y
	push af			;8139
	ld a,(0ea8dh)		;813a   ; 0xEA8D la X
	ld b,a			;813d
	pop af			;813e
	ld c,a			;813f
	pop de			;8140
	call 04569h		;8141   ; copia_retrato: El VDP copia
	ret			;8144
boton:		; El primer boton
	call 0413bh		;8145   ; boton_1: El primer boton
	ret			;8148
boton_estado:		; El segundo boton, solo al apretarlo: ventana de estado
	call 047a2h		;8149   ; boton_2: El segundo boton de cualquiera
	ld l,a			;814c
	inc l			;814d   ; es cero?
	dec l			;814e
	jp z,boton_estado_no		;814f   ; boton_estado_no: Sigue apretado, o no lo esta
	ld a,(0e2beh)		;8152   ; 0xE2BE el boton 2 sigue apretado
	or a			;8155   ; es cero?
	jp nz,boton_estado_no		;8156   ; boton_estado_no: Sigue apretado, o no lo esta
	ld a,001h		;8159
	ld (0e2beh),a		;815b   ; 0xE2BE el boton 2 sigue apretado
	ret			;815e
boton_estado_no:		; Sigue apretado, o no lo esta
	ld a,l			;815f
	ld (0e2beh),a		;8160   ; 0xE2BE el boton 2 sigue apretado
	xor a			;8163   ; devuelve 0
	ret			;8164
boton_no:		; El segundo boton: dejarlo
	call 047a2h		;8165   ; boton_2: El segundo boton de cualquiera
	ld (0e2beh),a		;8168   ; 0xE2BE el boton 2 sigue apretado
	ret			;816b

; ----------------------------------------------------------------------
; DATOS t_rumbo_recto: Los rumbos en diagonal no valen
;   0x816c..0x8175  (9 bytes)
DATA_t_rumbo_recto:
	defb 000h,001h,000h,003h,000h,005h,000h,007h,000h	; 816c  .........

; ======================================================================
; CODIGO 0x8175..0x819c  (39 bytes)
; ======================================================================


rumbo_recto:		; El rumbo del mando, sin diagonales
	call 04119h		;8175   ; rumbo: El rumbo
	ld l,a			;8178
	ld h,000h		;8179   ; el indice, en 16 bits
	ld bc,0816ch		;817b   ; tabla t_rumbo_recto
	add hl,bc			;817e   ; la entrada que toca
	ld a,(hl)			;817f   ; lo que pone la tabla
	ret			;8180
esta_muerto:		; Si HL esta muerto, lo dice
	push hl			;8181
	ld bc,0000ch		;8182
	add hl,bc			;8185
	ld a,(hl)			;8186
	pop hl			;8187
	cp 003h		;8188
	jp c,esta_muerto_no		;818a   ; esta_muerto_no: Vivo
	ld (0e91ah),hl		;818d   ; 0xE91A a que nombre apunta F3h
	add a,040h		;8190
	ld e,a			;8192
	xor a			;8193
	call di_y_espera		;8194   ; di_y_espera: Dice el mensaje E y espera un boton
	ld a,001h		;8197   ; devuelve 1
	ret			;8199
esta_muerto_no:		; Vivo
	xor a			;819a   ; devuelve 0
	ret			;819b

; ----------------------------------------------------------------------
; DATOS t_quien: "だれが?" (quien?)
;   0x819c..0x81a2  (6 bytes)
DATA_t_quien:
	defb 010h,0fbh,02ah,006h,0fbh,0ffh	; 819c

; ----------------------------------------------------------------------
; DATOS t_a_quien: "だれに" (a quien)
;   0x81a2..0x81a7  (5 bytes)
DATA_t_a_quien:
	defb 010h,0fbh,02ah,016h,0ffh	; 81a2

; ======================================================================
; CODIGO 0x81a7..0x8303  (348 bytes)
; ======================================================================


elige_uno:		; Menu para elegir a uno de los cuatro; C = 1, que este vivo. FFh, ninguno
	ld a,e			;81a7
	ld (0ea92h),a		;81a8   ; 0xEA92 quien o a quien
	ld de,0080ch		;81ab
	ld (0ea90h),hl		;81ae   ; 0xEA90 sitio de la ventana
	push bc			;81b1
	push hl			;81b2
	call 054b5h		;81b3   ; ventana: Dibuja una ventana
	ld c,0f1h		;81b6
	push bc			;81b8
	ld hl,(0ea90h)		;81b9   ; 0xEA90 sitio de la ventana
	ex de,hl			;81bc
	ld a,e			;81bd
	inc a			;81be
	inc a			;81bf
	ld c,a			;81c0
	ld e,d			;81c1
	inc e			;81c2
	inc e			;81c3
	push de			;81c4
	ld hl,0ea92h		;81c5   ; 0xEA92 quien o a quien
	ld e,(hl)			;81c8
	inc e			;81c9   ; es cero?
	dec e			;81ca
	jp z,elige_uno_quien		;81cb   ; elige_uno_quien: Quien
	ld hl,081a2h		;81ce   ; tabla t_a_quien
	jp elige_uno_escribe		;81d1   ; elige_uno_escribe: La pregunta y los nombres
elige_uno_quien:		; Quien
	ld hl,0819ch		;81d4   ; tabla t_quien
elige_uno_escribe:		; La pregunta y los nombres
	pop de			;81d7
	call 05b2ah		;81d8   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;81db
	pop hl			;81dc
	ld a,l			;81dd
	add a,004h		;81de
	ld e,a			;81e0
	ld a,h			;81e1
	inc a			;81e2
	inc a			;81e3
	push hl			;81e4
	call nombres_grupo		;81e5   ; nombres_grupo: Los cuatro nombres
	pop hl			;81e8
	ld bc,00104h		;81e9
	add hl,bc			;81ec
	ld e,004h		;81ed   ; 4 opciones
	call elige		;81ef   ; elige: Menu de E lineas en HL
	ld (0ea93h),a		;81f2   ; 0xEA93 el elegido
	pop bc			;81f5
	cp 0ffh		;81f6   ; FFh: no hay, o se acaba
	jp z,elige_uno_nadie		;81f8   ; elige_uno_nadie: Ninguno
	inc c			;81fb   ; es cero?
	dec c			;81fc
	jp z,elige_uno_nombre		;81fd   ; elige_uno_nombre: Su nombre sera F3h
	ld l,a			;8200
	ld h,000h		;8201   ; el indice, en 16 bits
	ld c,l			;8203
	ld b,h			;8204
	add hl,hl			;8205   ; x2
	add hl,hl			;8206   ; x4
	add hl,hl			;8207   ; x8
	add hl,hl			;8208   ; x16
	add hl,hl			;8209   ; x32
	add hl,hl			;820a   ; x64
	add hl,bc			;820b   ; x65: la ficha de un personaje
	ld bc,0e12ah		;820c   ; 0xE12A personaje 1
	add hl,bc			;820f   ; el que toca
	call esta_muerto		;8210   ; esta_muerto: Si HL esta muerto, lo dice
	or a			;8213   ; que ha dicho?
	jp z,elige_uno_nombre		;8214   ; elige_uno_nombre: Su nombre sera F3h
elige_uno_nadie:		; Ninguno
	ld a,0ffh		;8217
	ret			;8219
elige_uno_nombre:		; Su nombre sera F3h
	ld a,(0ea93h)		;821a   ; 0xEA93 el elegido
	ld l,a			;821d
	ld h,000h		;821e   ; el indice, en 16 bits
	ld c,l			;8220
	ld b,h			;8221
	add hl,hl			;8222   ; x2
	add hl,hl			;8223   ; x4
	add hl,hl			;8224   ; x8
	add hl,hl			;8225   ; x16
	add hl,hl			;8226   ; x32
	add hl,hl			;8227   ; x64
	add hl,bc			;8228   ; x65: la ficha de un personaje
	ld bc,0e12ah		;8229   ; 0xE12A personaje 1
	add hl,bc			;822c   ; el que toca
	ld (0e91ah),hl		;822d   ; 0xE91A a que nombre apunta F3h
	ret			;8230
di_y_espera:		; Dice el mensaje E y espera un boton
	call 057beh		;8231   ; dice: El mensaje E de la tabla A en la ventana de abajo
	call 0574ah		;8234   ; espera_boton: Espera a que se suelte todo y se apriete un boton o el mando
	ret			;8237
quien:		; Quien lo hace? A = 1, que este vivo
	ld c,a			;8238
	ld e,000h		;8239
	ld hl,00200h		;823b
	call elige_uno		;823e   ; elige_uno: Menu para elegir a uno de los cuatro
	ret			;8241
a_quien:		; A quien? A = 1, que este vivo
	ld c,a			;8242
	ld e,001h		;8243
	ld hl,0020ch		;8245
	call elige_uno		;8248   ; elige_uno: Menu para elegir a uno de los cuatro
	ret			;824b
elige_desde:		; Menu de E lineas en HL, con el cursor en la C
	ld b,000h		;824c
	push bc			;824e
	ld bc,00101h		;824f
	push bc			;8252
	ld bc,00001h		;8253
	push bc			;8256
	ld c,000h		;8257
	push bc			;8259
	ld c,e			;825a
	call 074a0h		;825b   ; b01 menu: Un menu con cursor
	pop bc			;825e   ; suelta lo que se le ha pasado por la pila
	pop bc			;825f
	pop bc			;8260
	pop bc			;8261
	ret			;8262
elige:		; Menu de E lineas en HL
	ld c,000h		;8263
	call elige_desde		;8265   ; elige_desde: Menu de E lineas en HL, con el cursor en la C
	ret			;8268
suma_comida:		; Suma DE a la comida de HL, entre 0 y 9999
	push hl			;8269
	ld bc,0002eh		;826a   ; ficha +0x2E: comida
	add hl,bc			;826d   ; donde esta ese dato
	ld a,(hl)			;826e   ; comida
	inc hl			;826f
	ld h,(hl)			;8270
	ld l,a			;8271   ; en HL
	add hl,de			;8272
	ex de,hl			;8273
	inc d			;8274   ; es cero?
	dec d			;8275
	jp p,suma_comida_tope		;8276   ; suma_comida_tope: 9999 como mucho
	ld de,00000h		;8279
	jp suma_comida_pon		;827c   ; suma_comida_pon: La deja
suma_comida_tope:		; 9999 como mucho
	ld a,e			;827f   ; compara la pareja con un numero
	sub 010h		;8280   ; 0x10, la parte baja
	ld a,d			;8282
	sbc a,027h		;8283   ; y la alta, 0x27
	jp c,suma_comida_pon		;8285   ; suma_comida_pon: La deja
	ld de,0270fh		;8288
suma_comida_pon:		; La deja
	pop hl			;828b
	ld bc,0002eh		;828c   ; ficha +0x2E: comida
	add hl,bc			;828f   ; donde esta ese dato
	ld (hl),e			;8290   ; pone: comida
	inc hl			;8291
	ld (hl),d			;8292
	ret			;8293
suma_dinero:		; Lo mismo con el dinero; deja la cifra para el mensaje
	ld (0ea94h),hl		;8294   ; 0xEA94 la ficha
	ld l,e			;8297   ; HL = DE
	ld h,d			;8298
	ld e,002h		;8299
	push hl			;829b
	call 072deh		;829c   ; b01 cifra_mensaje: Deja el numero HL como texto E de los mensajes
	ld hl,(0ea94h)		;829f   ; 0xEA94 la ficha
	ld c,l			;82a2   ; BC = HL
	ld b,h			;82a3
	ld hl,00033h		;82a4   ; ficha +0x33: dinero
	add hl,bc			;82a7   ; donde esta ese dato
	ld a,(hl)			;82a8   ; dinero
	inc hl			;82a9
	ld h,(hl)			;82aa
	ld l,a			;82ab   ; en HL
	pop de			;82ac
	add hl,de			;82ad
	ex de,hl			;82ae
	inc d			;82af   ; es cero?
	dec d			;82b0
	jp p,suma_dinero_tope		;82b1   ; suma_dinero_tope: Hasta 9999
	ld de,00000h		;82b4
	jp suma_dinero_pon		;82b7   ; suma_dinero_pon: Lo deja
suma_dinero_tope:		; Hasta 9999
	ld a,e			;82ba   ; compara la pareja con un numero
	sub 010h		;82bb   ; 0x10, la parte baja
	ld a,d			;82bd
	sbc a,027h		;82be   ; y la alta, 0x27
	jp c,suma_dinero_pon		;82c0   ; suma_dinero_pon: Lo deja
	ld de,0270fh		;82c3
suma_dinero_pon:		; Lo deja
	ld hl,00033h		;82c6   ; ficha +0x33: dinero
	add hl,bc			;82c9   ; donde esta ese dato
	ld (hl),e			;82ca   ; pone: dinero
	inc hl			;82cb
	ld (hl),d			;82cc
	ret			;82cd
suma_experiencia:		; Y con la experiencia
	push de			;82ce
	push hl			;82cf
	ld bc,0003ch		;82d0   ; ficha +0x3C: experiencia
	add hl,bc			;82d3   ; donde esta ese dato
	ex de,hl			;82d4   ; guarda DE, por HL
	ld (0ea96h),hl		;82d5   ; 0xEA96 lo que gana
	ex de,hl			;82d8
	ld e,(hl)			;82d9   ; la palabra, en DE
	inc hl			;82da
	ld d,(hl)			;82db
	push hl			;82dc
	ex de,hl			;82dd   ; dos cambios que se anulan: cosa del compilador
	ex de,hl			;82de
	ld hl,(0ea96h)		;82df   ; 0xEA96 lo que gana
	ex de,hl			;82e2
	add hl,de			;82e3
	ex de,hl			;82e4
	pop hl			;82e5
	ld (hl),d			;82e6
	dec hl			;82e7
	ld (hl),e			;82e8
	pop hl			;82e9
	ld a,e			;82ea   ; compara la pareja con un numero
	sub 010h		;82eb   ; 0x10, la parte baja
	ld a,d			;82ed
	sbc a,027h		;82ee   ; y la alta, 0x27
	jp c,suma_experiencia_cifra		;82f0   ; suma_experiencia_cifra: La cifra
	ld bc,0003ch		;82f3   ; ficha +0x3C: experiencia
	add hl,bc			;82f6   ; donde esta ese dato
	ld (hl),00fh		;82f7   ; pone: experiencia
	inc hl			;82f9
	ld (hl),027h		;82fa
suma_experiencia_cifra:		; La cifra
	pop hl			;82fc
	ld e,002h		;82fd
	call 072deh		;82ff   ; b01 cifra_mensaje: Deja el numero HL como texto E de los mensajes
	ret			;8302

; ----------------------------------------------------------------------
; DATOS t_ordenes: Las ordenes del menu: banco y rutina de cada una
;   0x8303..0x8321  (30 bytes)
DATA_t_ordenes:
	defb 01ah,000h,018h,001h,01ah,002h,01ah,003h,01ah,004h,01ah,005h,01ah,006h,01ah,007h	; 8303  ................
	defb 01ah,008h,01ah,009h,01ah,00ah,01ah,00bh,01ah,00ch,01ah,00dh,01ah,00eh	; 8313  ..............

; ======================================================================
; CODIGO 0x8321..0x8555  (564 bytes)
; ======================================================================


menu_ordenes:		; El menu de ordenes, y la que se elija
	xor a			;8321
	ld (0e935h),a		;8322   ; 0xE935 hay que volver a pintar el sitio
	call 05025h		;8325   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld c,00eh		;8328   ; las nueve ordenes
	ld e,008h		;832a
	ld hl,01600h		;832c
	call menu_en_paginas		;832f   ; menu_en_paginas: El menu de ordenes, con sus dos paginas
	ld l,a			;8332
	ld h,000h		;8333   ; dos bytes cada una
	add hl,hl			;8335   ; x2: dos bytes por entrada
	ld bc,08303h		;8336   ; tabla t_ordenes
	add hl,bc			;8339   ; la entrada que toca
	push hl			;833a   ; la llama
	inc hl			;833b
	ld e,(hl)			;833c
	pop hl			;833d
	ld a,(hl)			;833e
	ld bc,00000h		;833f
	call 044d5h		;8342   ; llama_banco: Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le
	cp 008h		;8345   ; 8: hay pelea
	jp nz,orden_hecha		;8347   ; orden_hecha: Lo que ha dicho la orden
	call pelea		;834a   ; pelea: La pelea, y la vuelta al mapa
	ret			;834d
orden_hecha:		; Lo que ha dicho la orden
	push af			;834e
	ld a,(0e114h)		;834f   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;8352   ; compara con 3
	jp nz,orden_mapa		;8354   ; orden_mapa: Fuera de los calabozos
	call 0501fh		;8357   ; pagina_2: La de los mensajes
	ld c,000h		;835a
	ld de,01800h		;835c
	ld hl,02000h		;835f
	call 040d4h		;8362   ; llena_vram: DE bytes de la VRAM desde HL con C
	call 0501ah		;8365   ; pagina_0: La de jugar
orden_mapa:		; Fuera de los calabozos
	pop af			;8368
	cp 007h		;8369   ; 7: han muerto todos
	jp nz,orden_repinta		;836b   ; orden_repinta: Si hay que volver a pintar el sitio
	call 0501ah		;836e   ; pagina_0: La de jugar
	ld a,007h		;8371
	ret			;8373
orden_repinta:		; Si hay que volver a pintar el sitio
	push af			;8374
	ld a,(0e935h)		;8375   ; 0xE935 hay que volver a pintar el sitio
	or a			;8378   ; es cero?
	jp z,orden_colores		;8379   ; orden_colores: Los colores
	ld a,(0e935h)		;837c   ; 0xE935 hay que volver a pintar el sitio
	dec a			;837f
	call repinta		;8380   ; repinta: Vuelve a pintar el sitio
	xor a			;8383
	ld (0e935h),a		;8384   ; 0xE935 hay que volver a pintar el sitio
orden_colores:		; Los colores
	call 0501ah		;8387   ; pagina_0: La de jugar
	ld a,001h		;838a
	call 07ba8h		;838c   ; b01 pon_colores: De golpe
orden_suelta:		; Que suelte el boton
	call boton		;838f   ; boton: El primer boton
	or a			;8392   ; que ha dicho?
	jp nz,orden_suelta		;8393   ; orden_suelta: Que suelte el boton
	pop af			;8396
	ret			;8397
repinta:		; Vuelve a pintar el sitio; con A, encendiendolo poco a poco
	push af			;8398
	xor a			;8399
	call 05a46h		;839a   ; vuelve_mapa: Vuelve a pintar el sitio donde se esta
	pop af			;839d
	or a			;839e
	ret z			;839f
	xor a			;83a0
	call 07ba8h		;83a1   ; b01 pon_colores: De golpe
	call 0501ah		;83a4   ; pagina_0: La de jugar
	ld a,001h		;83a7
	call 07af7h		;83a9   ; b01 enciende: Los colores, poco a poco
	ret			;83ac
pelea:		; La pelea, y la vuelta al mapa
	call 0501ah		;83ad   ; pagina_0: La de jugar
	ld bc,00000h		;83b0
	ld e,000h		;83b3
	ld a,018h		;83b5
	call 044d5h		;83b7   ; b18:A004
	push af			;83ba
	call 07c92h		;83bb   ; b01 coloca_grupo: Pone a los cuatro en el sitio del grupo, y cuenta los vivos
	ld a,00dh		;83be   ; musica 13: silencio
	ld (0c000h),a		;83c0   ; 0xC000 musica que se pide
	ld a,(0e114h)		;83c3   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;83c6   ; compara con 3
	jp nz,pelea_repinta		;83c8   ; pelea_repinta: Repinta
	call 0501fh		;83cb   ; pagina_2: La de los mensajes
	ld c,000h		;83ce
	ld de,01800h		;83d0
	ld hl,02000h		;83d3
	call 040d4h		;83d6   ; llena_vram: DE bytes de la VRAM desde HL con C
	call 0501ah		;83d9   ; pagina_0: La de jugar
pelea_repinta:		; Repinta
	pop af			;83dc
	cp 007h		;83dd
	jp nz,pelea_musica		;83df   ; pelea_musica: Y la musica del sitio
	ld a,007h		;83e2   ; siguen todos muertos
	ret			;83e4
pelea_musica:		; Y la musica del sitio
	push af			;83e5
	xor a			;83e6
	call repinta		;83e7   ; repinta: Vuelve a pintar el sitio
	ld a,001h		;83ea
	call 07ba8h		;83ec   ; b01 pon_colores: De golpe
	ld a,(0e113h)		;83ef   ; 0xE113 lugar
	call 062a9h		;83f2   ; b01 musica_de: La musica del lugar A
	ld (0c000h),a		;83f5   ; 0xC000 musica que se pide
	pop af			;83f8
	ret			;83f9
usa_objeto_pelea:		; Usar un objeto en la pelea: la rutina 15 del banco 1A, llamada desde el 18
	ld a,01ah		;83fa
	ld (0e2b6h),a		;83fc   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;83ff
	ld (0ea98h),hl		;8402   ; 0xEA98 quien lo usa
	ld hl,usa_objeto_vuelve		;8405
	push hl			;8408
	ld hl,(0a01eh)		;8409
	push hl			;840c
	ld hl,(0ea98h)		;840d   ; 0xEA98 quien lo usa
	ret			;8410
usa_objeto_vuelve:		; Vuelve el banco 18
	push af			;8411
	ld a,018h		;8412
	ld (0e2b6h),a		;8414   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;8417
	pop af			;841a
	ret			;841b
menu_en_paginas:		; El menu de ordenes, con sus dos paginas
	ld (0ea9ah),hl		;841c   ; 0xEA9A sitio del menu
	xor a			;841f
	ld (0ea9dh),a		;8420   ; 0xEA9D la pagina
menu_pagina_otra:		; Pinta la pagina
	ld e,a			;8423
	ld hl,(0ea9ah)		;8424   ; 0xEA9A sitio del menu
	call menu_pinta		;8427   ; menu_pinta: Pinta la pagina E
	ld e,a			;842a
	ld a,001h		;842b
menu_pagina_elige:		; Y elige
	ld bc,00100h		;842d
	push bc			;8430
	ld b,a			;8431
	ld c,000h		;8432
	ld a,c			;8434
	or 001h		;8435
	ld c,a			;8437
	push bc			;8438
	ld bc,00001h		;8439
	push bc			;843c
	ld c,000h		;843d
	push bc			;843f
	ld c,e			;8440
	ld hl,(0ea9ah)		;8441   ; 0xEA9A sitio del menu
	inc h			;8444
	inc hl			;8445
	inc hl			;8446
	ld a,e			;8447
	ld (0ea9ch),a		;8448   ; 0xEA9C las lineas
	call 074a0h		;844b   ; b01 menu: Un menu con cursor
	pop bc			;844e   ; suelta lo que se le ha pasado por la pila
	pop bc			;844f
	pop bc			;8450
	pop bc			;8451
	ld l,a			;8452
	ld a,l			;8453
	and 080h		;8454
	push af			;8456
	ld a,(0ea9ch)		;8457   ; 0xEA9C las lineas
	ld e,a			;845a
	pop af			;845b
	or a			;845c
	jp nz,menu_pagina_no		;845d   ; menu_pagina_no: Ninguna
	ld a,(0ea9dh)		;8460   ; 0xEA9D la pagina
	or a			;8463   ; es cero?
	jp z,menu_pagina_suma		;8464   ; menu_pagina_suma: Ocho por pagina
	ld a,l			;8467
	cp 004h		;8468   ; la ultima linea, "その他": la otra pagina
	jp nz,menu_pagina_suma		;846a   ; menu_pagina_suma: Ocho por pagina
	ld a,(0e10ch)		;846d   ; 0xE10C ordenes aprendidas: bit 0 regalar, bit 1 rezar
	cp 002h		;8470   ; compara con 2
	jp nz,menu_pagina_suma		;8472   ; menu_pagina_suma: Ocho por pagina
	ld a,00dh		;8475
	ret			;8477
menu_pagina_suma:		; Ocho por pagina
	ld a,(0ea9dh)		;8478   ; 0xEA9D la pagina
	add a,a			;847b   ; x2
	add a,a			;847c   ; x4
	add a,a			;847d   ; x8
	add a,l			;847e
	ret			;847f
menu_pagina_no:		; Ninguna
	ld a,l			;8480
	inc a			;8481   ; era FFh?
	jp nz,menu_pagina_cambia		;8482   ; menu_pagina_cambia: Ha llegado al borde
	ld a,00eh		;8485
	ret			;8487
menu_pagina_cambia:		; Ha llegado al borde
	ld a,l			;8488
	and 07fh		;8489
	ld hl,(0ea9dh)		;848b   ; 0xEA9D la pagina
	cp l			;848e
	jp z,menu_pagina_misma		;848f   ; menu_pagina_misma: La misma
	ld a,l			;8492
	xor 001h		;8493
	ld (0ea9dh),a		;8495   ; 0xEA9D la pagina
	jp menu_pagina_otra		;8498   ; menu_pagina_otra: Pinta la pagina
menu_pagina_misma:		; La misma
	xor a			;849b
	jp menu_pagina_elige		;849c   ; menu_pagina_elige: Y elige
menu_pinta:		; Pinta la pagina E
	ld (0ea9eh),hl		;849f   ; 0xEA9E sitio del menu
	inc e			;84a2   ; es cero?
	dec e			;84a3
	jp nz,menu_pinta_2		;84a4   ; menu_pinta_2: La segunda
	ld de,00a12h		;84a7
	ld c,0dfh		;84aa
	call 057fch		;84ac   ; di_en: Lo mismo en la ventana que digan HL y DE
	ld a,008h		;84af
	ret			;84b1
menu_pinta_2:		; La segunda: comida, dinero, caballos y orden
	ld de,00a12h		;84b2
	call 054b5h		;84b5   ; ventana: Dibuja una ventana
	xor a			;84b8
	ld (0eaa0h),a		;84b9   ; 0xEAA0 las lineas
menu_pinta_linea:		; Una linea
	cp 004h		;84bc   ; compara con 4
	jp nc,menu_pinta_regalo		;84be   ; menu_pinta_regalo: Regalar, si se ha aprendido
	ld c,a			;84c1
	push af			;84c2
	add a,a			;84c3
	ld l,a			;84c4
	ld h,000h		;84c5   ; el indice, en 16 bits
	ex de,hl			;84c7   ; trae DE, por HL
	ld hl,(0ea9eh)		;84c8   ; 0xEA9E sitio del menu
	ex de,hl			;84cb
	add hl,de			;84cc
	ld e,001h		;84cd
	call 05880h		;84cf   ; escribe_linea: Solo la linea C del mensaje E
	pop af			;84d2
	inc a			;84d3
	ld (0eaa0h),a		;84d4   ; 0xEAA0 las lineas
	jp menu_pinta_linea		;84d7   ; menu_pinta_linea: Una linea
menu_pinta_regalo:		; Regalar, si se ha aprendido
	ld a,(0e10ch)		;84da   ; 0xE10C ordenes aprendidas: bit 0 regalar, bit 1 rezar
	and 001h		;84dd
	jp z,menu_pinta_rezo		;84df   ; menu_pinta_rezo: Rezar, si se ha aprendido
	ld a,(0eaa0h)		;84e2   ; 0xEAA0 las lineas
	inc a			;84e5
	ld (0eaa0h),a		;84e6   ; 0xEAA0 las lineas
	dec a			;84e9
	add a,a			;84ea
	ld l,a			;84eb
	ld h,000h		;84ec   ; el indice, en 16 bits
	ex de,hl			;84ee   ; trae DE, por HL
	ld hl,(0ea9eh)		;84ef   ; 0xEA9E sitio del menu
	ex de,hl			;84f2
	add hl,de			;84f3
	ld e,001h		;84f4
	ld c,004h		;84f6
	call 05880h		;84f8   ; escribe_linea: Solo la linea C del mensaje E
menu_pinta_rezo:		; Rezar, si se ha aprendido
	ld a,(0e10ch)		;84fb   ; 0xE10C ordenes aprendidas: bit 0 regalar, bit 1 rezar
	and 002h		;84fe
	jp z,menu_pinta_fin		;8500   ; menu_pinta_fin: Cuantas hay
	ld a,(0eaa0h)		;8503   ; 0xEAA0 las lineas
	inc a			;8506
	ld (0eaa0h),a		;8507   ; 0xEAA0 las lineas
	dec a			;850a
	add a,a			;850b
	ld l,a			;850c
	ld h,000h		;850d   ; el indice, en 16 bits
	ex de,hl			;850f   ; trae DE, por HL
	ld hl,(0ea9eh)		;8510   ; 0xEA9E sitio del menu
	ex de,hl			;8513
	add hl,de			;8514
	ld e,001h		;8515
	ld c,005h		;8517
	call 05880h		;8519   ; escribe_linea: Solo la linea C del mensaje E
menu_pinta_fin:		; Cuantas hay
	ld a,(0eaa0h)		;851c   ; 0xEAA0 las lineas
	ret			;851f
nombres_grupo:		; Los cuatro nombres
	ld (0eaa1h),a		;8520   ; 0xEAA1 la fila
	xor a			;8523
nombres_grupo_uno:		; Uno
	cp 004h		;8524
	ret nc			;8526
	ld c,0f1h		;8527
	push af			;8529
	push bc			;852a
	ld l,a			;852b
	ld h,000h		;852c   ; el indice, en 16 bits
	ld c,l			;852e
	ld b,h			;852f
	add hl,hl			;8530   ; x2
	add hl,hl			;8531   ; x4
	add hl,hl			;8532   ; x8
	add hl,hl			;8533   ; x16
	add hl,hl			;8534   ; x32
	add hl,hl			;8535   ; x64
	add hl,bc			;8536   ; x65: la ficha de un personaje
	ld bc,0e12ah		;8537   ; 0xE12A personaje 1
	add hl,bc			;853a   ; el que toca
	push hl			;853b
	ld c,e			;853c
	ld hl,(0eaa1h)		;853d   ; 0xEAA1 la fila
	ld e,l			;8540
	pop hl			;8541
	ld a,c			;8542
	ld (0eaa2h),a		;8543   ; 0xEAA2 la columna
	call 05b2ah		;8546   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;8549
	pop af			;854a
	inc a			;854b
	ld hl,0eaa2h		;854c   ; 0xEAA2 la columna
	ld e,(hl)			;854f
	inc e			;8550
	inc e			;8551
	jp nombres_grupo_uno		;8552   ; nombres_grupo_uno: Uno

; ----------------------------------------------------------------------
; DATOS t_luz: La luz que hay en los ultimos diez pasos
;   0x8555..0x855f  (10 bytes)
DATA_t_luz:
	defb 000h,001h,002h,002h,003h,003h,004h,004h,005h,006h	; 8555  ..........

; ======================================================================
; CODIGO 0x855f..0x85a8  (73 bytes)
; ======================================================================


pasa_turno:		; Un turno: el tiempo parado, la luz, la comida, el veneno y la magia
	ld a,(0e272h)		;855f   ; los pasos con el tiempo parado
	or a			;8562   ; es cero?
	jp z,turno_luz		;8563   ; turno_luz: La luz
	ld hl,0e272h		;8566   ; 0xE272 pasos que quedan con el tiempo parado
	dec (hl)			;8569
turno_luz:		; La luz
	ld a,(0e7ech)		;856a   ; 0xE7EC pasos que queda de luz
	or a			;856d   ; es cero?
	jp z,turno_gente		;856e   ; turno_gente: Lo de los cuatro
	ld a,(0e938h)		;8571   ; la luz se gasta
	or a			;8574   ; es cero?
	jp nz,turno_gente		;8575   ; turno_gente: Lo de los cuatro
	ld a,(0e7ech)		;8578   ; 0xE7EC pasos que queda de luz
	dec a			;857b
	ld (0e7ech),a		;857c   ; 0xE7EC pasos que queda de luz
	cp 00ah		;857f   ; compara con 10
	jp nc,turno_gente		;8581   ; turno_gente: Lo de los cuatro
	ld l,a			;8584
	ld h,000h		;8585   ; el indice, en 16 bits
	ld bc,08555h		;8587   ; tabla t_luz
	add hl,bc			;858a   ; la entrada que toca
	ld a,(hl)			;858b   ; lo que pone la tabla
	call 07abbh		;858c   ; b01 luz: Los colores de la vista con A de luz
turno_gente:		; Lo de los cuatro
	ld a,(0e114h)		;858f   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	or a			;8592   ; es cero?
	jp z,turno_mundo		;8593   ; turno_mundo: En el mundo
	ld a,001h		;8596
	jp turno_cuenta		;8598   ; turno_cuenta: La cuenta de pasos
turno_mundo:		; En el mundo
	xor a			;859b
turno_cuenta:		; La cuenta de pasos
	ld e,a			;859c
	ld a,(0e937h)		;859d   ; 0xE937 cuenta de pasos
	inc a			;85a0
	ld (0e937h),a		;85a1   ; 0xE937 cuenta de pasos
	call turno		;85a4   ; turno: Mira que toca este paso, segun la cuenta A y si se esta en el mundo
	ret			;85a7

; ----------------------------------------------------------------------
; DATOS t_cada_veneno: Cada cuantos pasos quita vida el veneno: 1 en el mundo,
;   4 en los demas sitios (mascara)
;   0x85a8..0x85aa  (2 bytes)
DATA_t_cada_veneno:
	defb 000h,003h	; 85a8

; ----------------------------------------------------------------------
; DATOS t_cada_magia: Cada cuantos vuelve un punto de magia: 1 y 2
;   0x85aa..0x85ac  (2 bytes)
DATA_t_cada_magia:
	defb 000h,001h	; 85aa

; ----------------------------------------------------------------------
; DATOS t_cada_hambre: Cada cuantos quita vida el hambre: 4 y 16
;   0x85ac..0x85ae  (2 bytes)
DATA_t_cada_hambre:
	defb 003h,00fh	; 85ac

; ----------------------------------------------------------------------
; DATOS t_cada_comida: Cada cuantos se come: 10 y 40
;   0x85ae..0x85b0  (2 bytes)
DATA_t_cada_comida:
	defb 00ah,028h	; 85ae

; ======================================================================
; CODIGO 0x85b0..0x885e  (686 bytes)
; ======================================================================


turno:		; Mira que toca este paso, segun la cuenta A y si se esta en el mundo (E = 0)
	ld l,e			;85b0
	ld (0eaa3h),a		;85b1   ; 0xEAA3 la cuenta de pasos
	xor a			;85b4
	ld (0eaa4h),a		;85b5   ; 0xEAA4 lo que toca, un bit cada cosa
	push hl			;85b8
	push af			;85b9
	ld h,000h		;85ba
	ld bc,085aeh		;85bc   ; tabla t_cada_comida
	add hl,bc			;85bf   ; la entrada que toca
	ld b,(hl)			;85c0
	ld a,(0eaa3h)		;85c1   ; 0xEAA3 la cuenta de pasos
	ld (0eaa3h),a		;85c4   ; 0xEAA3 la cuenta de pasos
	call 065fdh		;85c7   ; b01 divide_8: A entre B
	pop af			;85ca
	inc b			;85cb   ; es cero?
	dec b			;85cc
	jp nz,turno_hambre		;85cd   ; turno_hambre: El hambre
	or 001h		;85d0
	ld (0eaa4h),a		;85d2   ; 0xEAA4 lo que toca, un bit cada cosa
turno_hambre:		; El hambre
	pop hl			;85d5
	ld h,000h		;85d6
	push hl			;85d8
	ld bc,085ach		;85d9   ; tabla t_cada_hambre
	add hl,bc			;85dc   ; la entrada que toca
	ld a,(0eaa3h)		;85dd   ; 0xEAA3 la cuenta de pasos
	ld e,a			;85e0
	ld a,e			;85e1
	and (hl)			;85e2
	jp nz,turno_veneno		;85e3   ; turno_veneno: El veneno
	ld a,(0eaa4h)		;85e6   ; 0xEAA4 lo que toca, un bit cada cosa
	or 002h		;85e9
	ld (0eaa4h),a		;85eb   ; 0xEAA4 lo que toca, un bit cada cosa
turno_veneno:		; El veneno
	pop hl			;85ee
	ld h,000h		;85ef
	push hl			;85f1
	ld bc,085a8h		;85f2   ; tabla t_cada_veneno
	add hl,bc			;85f5   ; la entrada que toca
	ld a,e			;85f6
	and (hl)			;85f7
	jp nz,turno_magia		;85f8   ; turno_magia: La magia
	ld a,(0eaa4h)		;85fb   ; 0xEAA4 lo que toca, un bit cada cosa
	or 004h		;85fe
	ld (0eaa4h),a		;8600   ; 0xEAA4 lo que toca, un bit cada cosa
turno_magia:		; La magia
	pop hl			;8603
	ld h,000h		;8604
	ld bc,085aah		;8606   ; tabla t_cada_magia
	add hl,bc			;8609   ; la entrada que toca
	ld a,e			;860a
	and (hl)			;860b
	jp nz,turno_aplica		;860c   ; turno_aplica: A cada uno
	ld a,(0eaa4h)		;860f   ; 0xEAA4 lo que toca, un bit cada cosa
	or 008h		;8612
	ld (0eaa4h),a		;8614   ; 0xEAA4 lo que toca, un bit cada cosa
turno_aplica:		; A cada uno
	ld a,(0eaa4h)		;8617   ; 0xEAA4 lo que toca, un bit cada cosa
	ld e,a			;861a
	ld hl,0e12ah		;861b   ; 0xE12A personaje 1
	push af			;861e
	call turno_uno		;861f   ; turno_uno: Lo que le toca al personaje HL
	pop de			;8622
	ld e,d			;8623
	ld hl,0e16bh		;8624   ; 0xE16B personaje 2
	push de			;8627
	call turno_uno		;8628   ; turno_uno: Lo que le toca al personaje HL
	pop de			;862b
	ld hl,0e1ach		;862c   ; 0xE1AC personaje 3
	push de			;862f
	call turno_uno		;8630   ; turno_uno: Lo que le toca al personaje HL
	pop de			;8633
	ld hl,0e1edh		;8634   ; 0xE1ED personaje 4
	call turno_uno		;8637   ; turno_uno: Lo que le toca al personaje HL
	ret			;863a
turno_uno:		; Lo que le toca al personaje HL
	ld a,e			;863b
	ld (0eaa5h),a		;863c   ; 0xEAA5 lo que toca
	push hl			;863f
	ld bc,0000ch		;8640
	add hl,bc			;8643
	ld a,(hl)			;8644
	pop hl			;8645
	cp 003h		;8646
	ret nc			;8648
	ld a,e			;8649
	and 001h		;864a
	push hl			;864c
	ld d,e			;864d
	push de			;864e
	or a			;864f
	jp z,turno_uno_magia		;8650   ; turno_uno_magia: La magia
	ld de,00001h		;8653
	push hl			;8656   ; bit 0: come una racion y gana un punto de vida
	call 07223h		;8657   ; b01 suma_vida: Suma DE a la vida de HL
	pop hl			;865a
	ld de,0ffffh		;865b   ; 0xFFFF
	call suma_comida		;865e   ; suma_comida: Suma DE a la comida de HL, entre 0 y 9999
turno_uno_magia:		; La magia
	pop af			;8661
	and 008h		;8662
	pop hl			;8664
	push hl			;8665
	or a			;8666
	jp z,turno_uno_hambre		;8667   ; turno_uno_hambre: El hambre
	ld e,001h		;866a
	call 072a3h		;866c   ; b01 suma_magia: Suma E a la magia, entre 0 y la maxima
turno_uno_hambre:		; El hambre
	pop de			;866f
	ld hl,0002eh		;8670   ; bit 3: un punto de magia
	add hl,de			;8673
	push de			;8674
	ld a,(hl)			;8675
	inc hl			;8676
	or (hl)			;8677
	jp nz,turno_uno_enfermo		;8678   ; turno_uno_enfermo: Enfermo
	ld a,(0e114h)		;867b   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;867e   ; compara con 3
	jp z,turno_uno_hambre_quita		;8680   ; turno_uno_hambre_quita: Quita
	ld a,(0e938h)		;8683   ; 0xE938 se esta en una pelea
	or a			;8686   ; bit 1: sin comida, cinco puntos de vida menos
	jp nz,turno_uno_hambre_quita		;8687   ; turno_uno_hambre_quita: Quita
	ld a,005h		;868a   ; sonido 5: un paso, o el veneno
	ld (0c001h),a		;868c   ; 0xC001 sonido que se pide
turno_uno_hambre_quita:		; Quita
	ld a,(0eaa5h)		;868f   ; 0xEAA5 lo que toca
	and 002h		;8692
	jp z,turno_uno_enfermo		;8694   ; turno_uno_enfermo: Enfermo
	ex de,hl			;8697
	ld de,00005h		;8698
	call quita_y_avisa		;869b   ; quita_y_avisa: Quita DE de vida, y si muere lo dice
turno_uno_enfermo:		; Enfermo
	pop de			;869e
	ld hl,0000ch		;869f
	add hl,de			;86a2
	ld a,(hl)			;86a3
	dec a			;86a4
	ex de,hl			;86a5   ; bit 2: enfermo
	push hl			;86a6
	cp 002h		;86a7
	jp nc,turno_uno_suelo		;86a9   ; turno_uno_suelo: Lo que pisa
	push hl			;86ac
	or a			;86ad
	jp z,turno_uno_sonido		;86ae   ; turno_uno_sonido: El sonido
	call 041a8h		;86b1   ; azar: Un byte al azar
	and 01fh		;86b4   ; el catarro se pega: uno de cada 32 pasos
	jp nz,turno_uno_sonido		;86b6   ; turno_uno_sonido: El sonido
	call 041a8h		;86b9   ; azar: Un byte al azar
	and 003h		;86bc
	ld l,a			;86be
	ld h,000h		;86bf   ; el indice, en 16 bits
	ld c,l			;86c1
	ld b,h			;86c2
	add hl,hl			;86c3   ; x2
	add hl,hl			;86c4   ; x4
	add hl,hl			;86c5   ; x8
	add hl,hl			;86c6   ; x16
	add hl,hl			;86c7   ; x32
	add hl,hl			;86c8   ; x64
	add hl,bc			;86c9   ; x65: la ficha de un personaje
	ld bc,0e136h		;86ca   ; 0xE136 estado
	add hl,bc			;86cd   ; el que toca
	ld a,(hl)			;86ce
	cp 002h		;86cf
	jp nc,turno_uno_sonido		;86d1   ; turno_uno_sonido: El sonido
	ld a,002h		;86d4
	ld (hl),a			;86d6
turno_uno_sonido:		; El sonido
	ld a,(0e114h)		;86d7   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;86da   ; compara con 3
	jp z,turno_uno_veneno		;86dc   ; turno_uno_veneno: El veneno
	ld a,(0e938h)		;86df   ; 0xE938 se esta en una pelea
	or a			;86e2   ; es cero?
	jp nz,turno_uno_veneno		;86e3   ; turno_uno_veneno: El veneno
	ld a,005h		;86e6   ; sonido 5: un paso, o el veneno
	ld (0c001h),a		;86e8   ; 0xC001 sonido que se pide
turno_uno_veneno:		; El veneno
	ld a,(0eaa5h)		;86eb   ; 0xEAA5 lo que toca
	and 004h		;86ee
	pop hl			;86f0
	or a			;86f1
	jp z,turno_uno_suelo		;86f2   ; un punto de vida menos
	ld de,00001h		;86f5
	call quita_y_avisa		;86f8   ; quita_y_avisa: Quita DE de vida, y si muere lo dice
turno_uno_suelo:		; Lo que pisa
	ld a,(0e114h)		;86fb   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	pop de			;86fe
	cp 003h		;86ff
	ret z			;8701
	ld a,(0e938h)		;8702   ; 0xE938 se esta en una pelea
	or a			;8705   ; es cero?
	ret nz			;8706
	ld hl,0e12ah		;8707   ; 0xE12A personaje 1
	ld a,e			;870a   ; que casilla pisa
	sub l			;870b
	ld l,a			;870c   ; la parte baja
	ld a,d			;870d
	sbc a,h			;870e   ; la alta, con lo que se lleve
	ld h,a			;870f
	push de			;8710
	ld de,00041h		;8711
	call 06612h		;8714   ; b01 divide_signo: HL = HL / DE, con signo
	add hl,hl			;8717   ; x2
	add hl,hl			;8718   ; x4
	add hl,hl			;8719   ; x8
	ld bc,0e22eh		;871a   ; 0xE22E el grupo en el mapa: cuatro fichas de ocho bytes
	add hl,bc			;871d   ; el que toca
	pop de			;871e
	call suelo_quema		;871f   ; suelo_quema: La lava y los rayos
	ret			;8722
suelo_quema:		; La lava y los rayos: quitan 100 y 10.000 puntos de vida a quien no lleve la marca
	push de			;8723
	ex de,hl			;8724
	ld hl,00003h		;8725
	add hl,de			;8728
	ld a,(hl)			;8729   ; la palabra a la que apunta
	inc hl			;872a
	ld h,(hl)			;872b
	ld l,a			;872c   ; en HL
	ld b,004h		;872d
	call 065e8h		;872f   ; b01 parte_2n_16: HL entre 2 elevado a B
	push hl			;8732
	ld hl,00001h		;8733
	add hl,de			;8736
	ld a,(hl)			;8737   ; la palabra a la que apunta
	inc hl			;8738
	ld h,(hl)			;8739
	ld l,a			;873a   ; en HL
	add hl,hl			;873b   ; x2
	add hl,hl			;873c   ; x4
	pop de			;873d
	add hl,de			;873e
	ld bc,0c100h		;873f   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;8742   ; el que toca
	ld c,(hl)			;8743
	ld a,c			;8744
	pop de			;8745
	cp 00ah		;8746
	jp nz,suelo_rayos		;8748   ; suelo_rayos: 1Ah
	ld hl,0003eh		;874b   ; 0Ah: la lava
	add hl,de			;874e
	ld a,(hl)			;874f
	and 002h		;8750
	jp nz,suelo_rayos		;8752   ; bit 1: la marca del fuego
	ld a,003h		;8755   ; sonido 3: se quema
	ld (0c001h),a		;8757   ; 0xC001 sonido que se pide
	ex de,hl			;875a
	ld de,00064h		;875b
	call quita_y_avisa		;875e   ; quita_y_avisa: Quita DE de vida, y si muere lo dice
	ret			;8761
suelo_rayos:		; 1Ah: los rayos
	ld a,c			;8762
	cp 01ah		;8763
	ret nz			;8765
	ld hl,0003eh		;8766   ; bit 0: la marca de la fuerza
	add hl,de			;8769
	ld a,(hl)			;876a
	and 001h		;876b
	ret nz			;876d
	ld a,003h		;876e   ; sonido 3: se quema
	ld (0c001h),a		;8770   ; 0xC001 sonido que se pide
	ex de,hl			;8773
	ld de,02710h		;8774
	call quita_y_avisa		;8777   ; quita_y_avisa: Quita DE de vida, y si muere lo dice
	ret			;877a
quita_y_avisa:		; Quita DE de vida, y si muere lo dice
	call 072f6h		;877b   ; b01 quita_vida: Quita DE a la vida de HL
	or a			;877e   ; que ha dicho?
	ret z			;877f
	call 05025h		;8780   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld c,03ch		;8783
	ld e,029h		;8785   ; mensaje 29: {nombre} ha muerto.
	xor a			;8787
	call 057b1h		;8788   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	call 0501ah		;878b   ; pagina_0: La de jugar
	ret			;878e
dado:		; Un numero al azar de 0 a A
	push af			;878f
	call 041a8h		;8790   ; azar: Un byte al azar
	ld l,a			;8793   ; repite hasta que cae dentro
	pop af			;8794
	cp l			;8795
	jp c,dado		;8796   ; dado: Un numero al azar de 0 a A
	ld a,l			;8799
	ret			;879a
clase_sitio:		; Que columna de las tablas de hechizos y objetos toca: 0 el mundo, 1 en barco, 2 pueblo, 3 castillo, 4 calabozo, 5 Ambrosia, 6 el castillo de Exodus
	ld a,(0e113h)		;879b   ; 0xE113 lugar
	or a			;879e   ; es cero?
	jp nz,clase_ambrosia		;879f   ; clase_ambrosia: Ambrosia
	ld a,006h		;87a2
	ret			;87a4
clase_ambrosia:		; Ambrosia
	ld a,(0e114h)		;87a5   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 001h		;87a8   ; compara con 1
	jp nz,clase_calabozo		;87aa   ; clase_calabozo: Los calabozos
	ld a,005h		;87ad
	ret			;87af
clase_calabozo:		; Los calabozos
	cp 003h		;87b0
	jp nz,clase_castillo		;87b2   ; clase_castillo: Los castillos
	ld a,004h		;87b5
	ret			;87b7
clase_castillo:		; Los castillos
	cp 002h		;87b8
	jp nz,clase_pueblo		;87ba   ; clase_pueblo: Los pueblos
	ld a,003h		;87bd
	ret			;87bf
clase_pueblo:		; Los pueblos
	cp 004h		;87c0
	jp nz,clase_mundo		;87c2   ; clase_mundo: El mundo
	ld a,002h		;87c5
	ret			;87c7
clase_mundo:		; El mundo
	ld a,(0e9b6h)		;87c8   ; 0xE9B6 van en barco
	or a			;87cb   ; es cero?
	jp z,clase_a_pie		;87cc   ; clase_a_pie: A pie
	ld hl,00001h		;87cf
	jp clase_pon		;87d2   ; clase_pon: La devuelve
clase_a_pie:		; A pie
	ld hl,00000h		;87d5
clase_pon:		; La devuelve
	ld a,l			;87d8
	ret			;87d9
destello:		; La pantalla se pone blanca A veces
	add a,a			;87da
	ld (0eaa6h),a		;87db   ; 0xEAA6 destellos que quedan
destello_otro:		; Otra
	ld a,(0eaa6h)		;87de   ; 0xEAA6 destellos que quedan
	dec a			;87e1
	ld (0eaa6h),a		;87e2   ; 0xEAA6 destellos que quedan
	inc a			;87e5   ; era FFh?
	ret z			;87e6
	ld de,00777h		;87e7
	ld a,001h		;87ea
	call 04446h		;87ec   ; pon_color: El color A de la paleta
	ld de,00777h		;87ef
	ld a,002h		;87f2
	call 04446h		;87f4   ; pon_color: El color A de la paleta
	ld de,00777h		;87f7
	ld a,004h		;87fa
	call 04446h		;87fc   ; pon_color: El color A de la paleta
	ld de,00777h		;87ff
	ld a,005h		;8802
	call 04446h		;8804   ; pon_color: El color A de la paleta
	ld de,00777h		;8807
	ld a,006h		;880a
	call 04446h		;880c   ; pon_color: El color A de la paleta
	ld a,004h		;880f
	call 07bbdh		;8811   ; b01 espera_cuadros: Espera A cuadros
	ld a,001h		;8814
	call 07ba8h		;8816   ; b01 pon_colores: De golpe
	ld a,004h		;8819
	call 07bbdh		;881b   ; b01 espera_cuadros: Espera A cuadros
	jp destello_otro		;881e   ; destello_otro: Otra
cuenta_no_cero:		; Cuantos de los E bytes de HL no son cero
	ld c,000h		;8821
cuenta_no_cero_otro:		; Otro
	ld a,(hl)			;8823
	inc hl			;8824
	or a			;8825
	jp z,cuenta_no_cero_sigue		;8826   ; cuenta_no_cero_sigue: Cero
	inc c			;8829   ; es cero?
cuenta_no_cero_sigue:		; Cero
	dec e			;882a
	jp nz,cuenta_no_cero_otro		;882b   ; cuenta_no_cero_otro: Otro
	ld a,c			;882e
	ret			;882f
cuenta_armas:		; Cuantas armas distintas lleva, desde la E
	ld c,l			;8830   ; BC = HL
	ld b,h			;8831
	ld l,e			;8832
	ld a,010h		;8833
	sub l			;8835
	ld e,a			;8836
	ld h,000h		;8837
	add hl,bc			;8839
	ld bc,0000dh		;883a   ; ficha +0x0D: armas que tiene
	add hl,bc			;883d   ; donde esta ese dato
	call cuenta_no_cero		;883e   ; cuenta_no_cero: Cuantos de los E bytes de HL no son cero
	ret			;8841
cuenta_armaduras:		; Y armaduras
	ld c,l			;8842   ; BC = HL
	ld b,h			;8843
	ld l,e			;8844
	ld a,008h		;8845
	sub l			;8847
	ld e,a			;8848
	ld h,000h		;8849
	add hl,bc			;884b
	ld bc,0001dh		;884c   ; ficha +0x1D: armaduras que tiene
	add hl,bc			;884f   ; donde esta ese dato
	call cuenta_no_cero		;8850   ; cuenta_no_cero: Cuantos de los E bytes de HL no son cero
	ret			;8853
cuenta_objetos:		; Y objetos
	ld bc,00025h		;8854   ; ficha +0x25: objetos
	add hl,bc			;8857   ; donde esta ese dato
	ld e,009h		;8858
	call cuenta_no_cero		;885a   ; cuenta_no_cero: Cuantos de los E bytes de HL no son cero
	ret			;885d

; ----------------------------------------------------------------------
; DATOS t_dx_mira: Lo que suma a la X cada rumbo
;   0x885e..0x8867  (9 bytes)
DATA_t_dx_mira:
	defb 000h,000h,000h,001h,000h,000h,000h,0ffh,000h	; 885e  .........

; ----------------------------------------------------------------------
; DATOS t_dy_mira: Y a la Y
;   0x8867..0x8870  (9 bytes)
DATA_t_dy_mira:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h	; 8867  .........

; ----------------------------------------------------------------------
; DATOS t_enfrente: El rumbo contrario
;   0x8870..0x8879  (9 bytes)
DATA_t_enfrente:
	defb 000h,005h,000h,007h,000h,001h,000h,003h,000h	; 8870  .........

; ======================================================================
; CODIGO 0x8879..0x8a3e  (453 bytes)
; ======================================================================


busca_delante:		; La ficha de quien hay delante, o detras de un mostrador; 0, nadie
	ld l,a			;8879
	ld a,l			;887a
	ld (0eaa7h),a		;887b   ; 0xEAA7 el rumbo
	ld h,000h		;887e
	push hl			;8880
	push hl			;8881
	ld l,c			;8882   ; HL = BC
	ld h,b			;8883
	ld (0eaa8h),hl		;8884   ; 0xEAA8 la Y
	pop hl			;8887
	ld bc,0885eh		;8888   ; tabla t_dx_mira
	add hl,bc			;888b   ; la entrada que toca
	push de			;888c
	ld e,(hl)			;888d
	ld hl,0eaabh		;888e   ; 0xEAAB lo que suma a la X
	ld (hl),e			;8891
	pop hl			;8892
	ld b,004h		;8893
	call 065e8h		;8895   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;8898
	add a,e			;8899
	and 03fh		;889a   ; los seis bits bajos: de 0 a 63
	pop hl			;889c
	ld h,000h		;889d
	ld bc,08867h		;889f   ; tabla t_dy_mira
	add hl,bc			;88a2   ; la entrada que toca
	ld e,(hl)			;88a3
	ld (0eaaah),a		;88a4   ; 0xEAAA la X de delante
	ld hl,(0eaa8h)		;88a7   ; 0xEAA8 la Y
	ld b,004h		;88aa
	call 065e8h		;88ac   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;88af
	add a,e			;88b0
	and 03fh		;88b1   ; los seis bits bajos: de 0 a 63
	push de			;88b3
	ld e,a			;88b4
	push af			;88b5
	ld a,(0eaaah)		;88b6   ; quien hay ahi
	call busca_en		;88b9   ; busca_en: La ficha de quien esta en X = A, Y = E
	pop de			;88bc
	ld e,d			;88bd
	pop bc			;88be
	ld a,l			;88bf
	or h			;88c0
	jp nz,busca_delante_si		;88c1   ; busca_delante_si: Lo hay
	push bc			;88c4
	ld a,(0eaaah)		;88c5   ; 0xEAAA la X de delante
	push de			;88c8
	call 0769fh		;88c9   ; b01 casilla: Que hay en la casilla X = A, Y = E del mapa
	pop de			;88cc
	pop bc			;88cd
	cp 08ch		;88ce
	jp nz,busca_delante_no		;88d0   ; el mostrador
	ld a,e			;88d3
	add a,c			;88d4
	ld e,a			;88d5
	ld a,(0eaaah)		;88d6   ; 0xEAAA la X de delante
	ld hl,(0eaabh)		;88d9   ; 0xEAAB lo que suma a la X
	add a,l			;88dc
	call busca_en		;88dd   ; busca_en: La ficha de quien esta en X = A, Y = E
	ld a,l			;88e0
	or h			;88e1
	jp z,busca_delante_no		;88e2   ; busca_delante_no: Nadie
busca_delante_si:		; Lo hay
	push hl			;88e5   ; se vuelve hacia el grupo
	ld hl,(0eaa7h)		;88e6   ; 0xEAA7 el rumbo
	ld h,000h		;88e9
	ld bc,08870h		;88eb   ; tabla t_enfrente
	add hl,bc			;88ee   ; la entrada que toca
	ld e,(hl)			;88ef
	pop hl			;88f0
	push hl			;88f1
	call vuelve_hacia		;88f2   ; vuelve_hacia: Lo pone mirando a E
	pop hl			;88f5
	ret			;88f6
busca_delante_no:		; Nadie
	ld hl,00000h		;88f7
	ret			;88fa
busca_en:		; La ficha de quien esta en X = A, Y = E
	ld c,a			;88fb
	ld hl,0eaach		;88fc   ; 0xEAAC la Y
	ld (hl),e			;88ff
	ld de,0e872h		;8900   ; 0xE872 los que hay a la vista: doce fichas de doce bytes
busca_en_otro:		; Otra
	ld hl,0000ch		;8903
	add hl,de			;8906
	ex de,hl			;8907
	ld a,(de)			;8908
	cp 0ffh		;8909   ; FFh: no hay, o se acaba
	jp z,busca_en_nadie		;890b   ; busca_en_nadie: Nadie
	or a			;890e
	jp z,busca_en_otro		;890f   ; busca_en_otro: Otra
	ld hl,00003h		;8912
	add hl,de			;8915
	ld a,c			;8916
	cp (hl)			;8917
	jp nz,busca_en_otro		;8918   ; busca_en_otro: Otra
	ld hl,00004h		;891b
	add hl,de			;891e
	ld a,(0eaach)		;891f   ; 0xEAAC la Y
	cp (hl)			;8922
	jp nz,busca_en_otro		;8923   ; busca_en_otro: Otra
	ex de,hl			;8926
	ret			;8927
busca_en_nadie:		; Nadie
	ld hl,00000h		;8928
	ret			;892b
enfada:		; Desde ahora todos persiguen al grupo, y salen guardias
	xor a			;892c
	ld (0e9b5h),a		;892d   ; 0xE9B5 cuadros de mas entre pasos de la gente
	ld a,001h		;8930
	ld (0e936h),a		;8932   ; 0xE936 los que se cargan persiguen al grupo
	call siembra		;8935   ; siembra: Reparte monstruos por el mapa
	ret			;8938
vacia_vista:		; Deja libres las fichas de los que se ven
	ld a,(0e113h)		;8939   ; 0xE113 lugar
	or a			;893c   ; es cero?
	jp nz,vacia_vista_dentro		;893d   ; vacia_vista_dentro: Dentro
	ld hl,00000h		;8940
	jp vacia_vista_pon		;8943   ; vacia_vista_pon: A cero
vacia_vista_dentro:		; Dentro
	ld a,(0e114h)		;8946   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 002h		;8949   ; compara con 2
	jp nc,vacia_vista_castillo		;894b   ; vacia_vista_castillo: En un castillo o pueblo, mas lentos
	ld hl,00001h		;894e
	jp vacia_vista_pon		;8951   ; vacia_vista_pon: A cero
vacia_vista_castillo:		; En un castillo o pueblo, mas lentos
	ld hl,00006h		;8954
vacia_vista_pon:		; A cero
	ld a,l			;8957
	ld (0e9b5h),a		;8958   ; 0xE9B5 cuadros de mas entre pasos de la gente
	ld c,000h		;895b   ; cuantas: seis en el mundo, doce dentro
	ld de,00090h		;895d
	ld hl,0e87eh		;8960   ; 0xE87E primera ficha de los que hay a la vista
	call 044c8h		;8963   ; borra_ram: DE bytes desde HL con C
	ld a,(0e114h)		;8966   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	or a			;8969   ; es cero?
	jp nz,vacia_vista_12		;896a   ; vacia_vista_12: Doce
	ld hl,00006h		;896d
	jp vacia_vista_fin		;8970   ; vacia_vista_fin: FFh acaba la lista
vacia_vista_12:		; Doce
	ld hl,0000ch		;8973
vacia_vista_fin:		; FFh acaba la lista
	add hl,hl			;8976   ; x2
	add hl,hl			;8977   ; x4
	ld c,l			;8978   ; BC = HL
	ld b,h			;8979
	add hl,hl			;897a   ; x2: dos bytes por entrada
	add hl,bc			;897b
	ld bc,0e87eh		;897c   ; 0xE87E primera ficha de los que hay a la vista
	add hl,bc			;897f
	ld (hl),0ffh		;8980
	ld a,(0e114h)		;8982   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 002h		;8985   ; compara con 2
	jp nc,vacia_vista_sin_barco		;8987   ; vacia_vista_sin_barco: Aqui no hay barco
	call trae_barco		;898a   ; trae_barco: La ficha del barco
	ret			;898d
vacia_vista_sin_barco:		; Aqui no hay barco
	ld a,0ffh		;898e
	ld (0e87ch),a		;8990   ; 0xE87C X del barco (FFh, no hay)
	ret			;8993
trae_barco:		; La ficha del barco
	ld a,085h		;8994
	ld (0e87ah),a		;8996   ; 0xE87A la ficha del barco
	ld a,(0e115h)		;8999   ; 0xE115 X del barco (FFh, no hay)
	ld (0e87ch),a		;899c   ; 0xE87C X del barco (FFh, no hay)
	ld a,(0e116h)		;899f   ; 0xE116 Y del barco
	ld (0e87dh),a		;89a2   ; 0xE87D Y del barco
	ret			;89a5
guarda_barco:		; Donde se queda
	ld a,(0e87ch)		;89a6   ; 0xE87C X del barco (FFh, no hay)
	ld (0e115h),a		;89a9   ; 0xE115 X del barco (FFh, no hay)
	ld a,(0e87dh)		;89ac   ; 0xE87D Y del barco
	ld (0e116h),a		;89af   ; 0xE116 Y del barco
	ret			;89b2
carga_vista:		; Los que entran en lo que se ve, a una ficha libre
	ld a,(0e87ch)		;89b3   ; 0xE87C X del barco (FFh, no hay)
	and 080h		;89b6
	jp nz,carga_vista_gente		;89b8   ; carga_vista_gente: La gente del lugar
	ld a,(0e87dh)		;89bb   ; 0xE87D Y del barco
	ld e,a			;89be
	ld a,(0e87ch)		;89bf   ; 0xE87C X del barco (FFh, no hay)
	call se_ve		;89c2   ; se_ve: Si la casilla X = A, Y = E esta en la pantalla
	or a			;89c5   ; que ha dicho?
	jp z,carga_vista_gente		;89c6   ; carga_vista_gente: La gente del lugar
	call mete_barco		;89c9   ; mete_barco: Mete el barco, echando a otro si hace falta
carga_vista_gente:		; La gente del lugar
	ld bc,0e7eah		;89cc   ; 0xE7EA paso adelante, en Y
carga_vista_otro:		; Otro
	inc bc			;89cf
	inc bc			;89d0
	inc bc			;89d1
	inc bc			;89d2
	ld a,(bc)			;89d3
	inc a			;89d4   ; era FFh?
	ret z			;89d5
	ld hl,00002h		;89d6
	add hl,bc			;89d9
	ld a,(hl)			;89da
	and 080h		;89db
	push bc			;89dd
	or a			;89de
	jp nz,carga_vista_sigue		;89df   ; carga_vista_sigue: El siguiente
	ld hl,00003h		;89e2
	add hl,bc			;89e5
	ld e,(hl)			;89e6
	ld hl,00002h		;89e7
	add hl,bc			;89ea
	ld a,(hl)			;89eb
	push bc			;89ec
	call se_ve		;89ed   ; se_ve: Si la casilla X = A, Y = E esta en la pantalla
	pop hl			;89f0
	or a			;89f1
	jp z,carga_vista_sigue		;89f2   ; carga_vista_sigue: El siguiente
	call mete_ficha		;89f5   ; mete_ficha: Mete a HL en una ficha libre
carga_vista_sigue:		; El siguiente
	pop bc			;89f8
	jp carga_vista_otro		;89f9   ; carga_vista_otro: Otro
se_ve:		; Si la casilla X = A, Y = E esta en la pantalla
	ld hl,0e260h		;89fc   ; 0xE260 columna del mapa que se ve la primera
	sub (hl)			;89ff
	ld (0eaadh),a		;8a00   ; 0xEAAD la X, desde el borde
	ld a,e			;8a03
	ld hl,0e261h		;8a04   ; 0xE261 fila del mapa que se ve la primera
	sub (hl)			;8a07
	ld e,a			;8a08
	ld a,(0e25bh)		;8a09   ; 0xE25B el mapa da la vuelta
	or a			;8a0c   ; es cero?
	jp z,se_ve_mira		;8a0d   ; se_ve_mira: 16 x 12
	ld a,(0eaadh)		;8a10   ; 0xEAAD la X, desde el borde
	and 03fh		;8a13   ; los seis bits bajos: de 0 a 63
	ld (0eaadh),a		;8a15   ; 0xEAAD la X, desde el borde
	ld a,e			;8a18
	and 03fh		;8a19   ; los seis bits bajos: de 0 a 63
	ld e,a			;8a1b
se_ve_mira:		; 16 x 12
	ld a,(0eaadh)		;8a1c   ; 0xEAAD la X, desde el borde
	cp 010h		;8a1f   ; compara con 16
	jp nc,se_ve_no		;8a21   ; se_ve_no: No
	ld a,e			;8a24
	cp 00ch		;8a25
	jp nc,se_ve_no		;8a27   ; se_ve_no: No
	ld a,001h		;8a2a   ; devuelve 1
	ret			;8a2c
se_ve_no:		; No
	xor a			;8a2d   ; devuelve 0
	ret			;8a2e
mete_barco:		; Mete el barco, echando a otro si hace falta
	ld hl,0e87ah		;8a2f   ; 0xE87A la ficha del barco
	call mete_ficha		;8a32   ; mete_ficha: Mete a HL en una ficha libre
	or a			;8a35   ; que ha dicho?
	ret nz			;8a36
	xor a			;8a37
	ld (0e87eh),a		;8a38   ; 0xE87E primera ficha de los que hay a la vista
	jp mete_barco		;8a3b   ; mete_barco: Mete el barco, echando a otro si hace falta

; ----------------------------------------------------------------------
; DATOS t_como_se_mueve: Que juego de posturas lleva cada uno: 0, dos; 1,
;   cuatro; 2, una
;   0x8a3e..0x8a5c  (30 bytes)
DATA_t_como_se_mueve:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a3e  ................
	defb 000h,001h,001h,000h,000h,000h,000h,000h,000h,002h,002h,001h,000h,000h	; 8a4e  ..............

; ======================================================================
; CODIGO 0x8a5c..0x8caa  (590 bytes)
; ======================================================================


mete_ficha:		; Mete a HL en una ficha libre: 1 si cabe
	ld c,l			;8a5c   ; BC = HL
	ld b,h			;8a5d
	ld de,0e872h		;8a5e   ; 0xE872 los que hay a la vista: doce fichas de doce bytes
mete_ficha_busca:		; Busca una libre
	ld hl,0000ch		;8a61
	add hl,de			;8a64
	ex de,hl			;8a65
	ld a,(de)			;8a66
	cp 0ffh		;8a67   ; FFh: no hay, o se acaba
	jp z,mete_ficha_no		;8a69   ; mete_ficha_no: No cabe
	or a			;8a6c
	jp nz,mete_ficha_busca		;8a6d   ; mete_ficha_busca: Busca una libre
	ld a,(bc)			;8a70
	push af			;8a71
	and 080h		;8a72   ; bit 7: se queda quieto
	inc a			;8a74
	ld (de),a			;8a75
	pop af			;8a76
	and 07fh		;8a77
	ld hl,00001h		;8a79
	add hl,de			;8a7c
	ld (hl),a			;8a7d
	ld l,a			;8a7e
	ld h,000h		;8a7f   ; el indice, en 16 bits
	push hl			;8a81
	ld l,c			;8a82   ; HL = BC
	ld h,b			;8a83
	ld (0eaaeh),hl		;8a84   ; 0xEAAE la ficha de la gente
	pop hl			;8a87
	ld bc,08a3eh		;8a88   ; tabla t_como_se_mueve
	add hl,bc			;8a8b   ; la entrada que toca
	ld b,(hl)			;8a8c
	ld hl,00008h		;8a8d
	add hl,de			;8a90
	ld (hl),b			;8a91
	push af			;8a92
	sub 015h		;8a93
	cp 008h		;8a95
	jp c,mete_ficha_persigue		;8a97   ; mete_ficha_persigue: Persigue
	ld a,(0e936h)		;8a9a   ; los monstruos persiguen siempre
	or a			;8a9d   ; es cero?
	jp z,mete_ficha_pasea		;8a9e   ; mete_ficha_pasea: Pasea
mete_ficha_persigue:		; Persigue
	ld a,001h		;8aa1
	jp mete_ficha_pon		;8aa3   ; mete_ficha_pon: La rellena
mete_ficha_pasea:		; Pasea
	xor a			;8aa6
mete_ficha_pon:		; La rellena
	ld hl,00009h		;8aa7
	add hl,de			;8aaa
	ld (hl),a			;8aab
	ld hl,(0eaaeh)		;8aac   ; 0xEAAE la ficha de la gente
	ld c,l			;8aaf   ; BC = HL
	ld b,h			;8ab0
	ld hl,00003h		;8ab1
	add hl,bc			;8ab4
	ld a,(hl)			;8ab5
	ld hl,00004h		;8ab6
	add hl,de			;8ab9
	ld (hl),a			;8aba
	ld hl,00002h		;8abb
	add hl,bc			;8abe
	ld a,(hl)			;8abf
	ld hl,00003h		;8ac0
	add hl,de			;8ac3
	ld (hl),a			;8ac4
	ld hl,00002h		;8ac5
	add hl,bc			;8ac8   ; ya esta dentro
	ld a,(hl)			;8ac9
	or 080h		;8aca
	ld (hl),a			;8acc
	ld hl,0000ah		;8acd
	add hl,de			;8ad0
	ld (hl),c			;8ad1   ; guarda BC
	inc hl			;8ad2
	ld (hl),b			;8ad3
	ld hl,00002h		;8ad4
	add hl,de			;8ad7
	ld (hl),000h		;8ad8
	ld l,e			;8ada   ; HL = DE
	ld h,d			;8adb
	push de			;8adc
	call rumbo_gente		;8add   ; rumbo_gente: Hacia donde quiere ir HL
	pop de			;8ae0
	ld hl,00005h		;8ae1
	add hl,de			;8ae4   ; hacia donde mira
	ld (hl),a			;8ae5
	ld hl,00006h		;8ae6
	add hl,de			;8ae9
	ld (hl),a			;8aea
	ld hl,0e87eh		;8aeb   ; 0xE87E primera ficha de los que hay a la vista
	ld a,e			;8aee   ; resta de dos parejas
	sub l			;8aef
	ld l,a			;8af0   ; la parte baja
	ld a,d			;8af1
	sbc a,h			;8af2   ; la alta, con lo que se lleve
	ld h,a			;8af3
	push de			;8af4
	ld de,0000ch		;8af5
	call 06612h		;8af8   ; b01 divide_signo: HL = HL / DE, con signo
	ld a,l			;8afb
	pop de			;8afc
	ld hl,00007h		;8afd
	add hl,de			;8b00
	ld (hl),a			;8b01
	pop de			;8b02
	ld e,d			;8b03
	push de			;8b04
	ld (0eab0h),a		;8b05   ; 0xEAB0 el hueco
	call 04938h		;8b08   ; color_personaje: Los colores de alguien del mapa
	pop de			;8b0b
	ld a,(0eab0h)		;8b0c   ; 0xEAB0 el hueco
	ld c,000h		;8b0f   ; sus colores
	call 04946h		;8b11   ; dibujo_personaje: Lleva a la VRAM el dibujo de alguien del mapa
	ld a,001h		;8b14   ; devuelve 1
	ret			;8b16
mete_ficha_no:		; No cabe
	xor a			;8b17   ; devuelve 0
	ret			;8b18   ; y su dibujo
mueve_gente:		; Mueve a los que se ven; 1 si alguno choca con el grupo
	ld hl,0e9b8h		;8b19   ; 0xE9B8 cuadros por paso
	ld a,(0e9b5h)		;8b1c   ; 0xE9B5 cuadros de mas entre pasos de la gente
	sub (hl)			;8b1f   ; cada cuantos pasos
	add a,003h		;8b20
	ld (0eab4h),a		;8b22   ; 0xEAB4 cada cuantos pasos
	xor a			;8b25
	ld (0eab3h),a		;8b26   ; 0xEAB3 ha habido choque
	ld hl,0e872h		;8b29   ; 0xE872 los que hay a la vista: doce fichas de doce bytes
mueve_gente_otro:		; Uno
	ld bc,0000ch		;8b2c
	add hl,bc			;8b2f
	ld (0eab1h),hl		;8b30   ; 0xEAB1 la ficha
	ld a,(hl)			;8b33
	cp 0ffh		;8b34   ; FFh: no hay, o se acaba
	jp z,mueve_gente_fin		;8b36   ; mueve_gente_fin: Hecho
	push hl			;8b39
	or a			;8b3a
	jp z,mueve_gente_sigue		;8b3b   ; el tiempo esta parado
	ld a,(0e272h)		;8b3e   ; 0xE272 pasos que quedan con el tiempo parado
	or a			;8b41   ; es cero?
	jp nz,mueve_gente_sale		;8b42   ; mueve_gente_sale: Si ha salido de la pantalla
	inc hl			;8b45
	inc hl			;8b46
	inc (hl)			;8b47
	ld a,(0eab4h)		;8b48   ; 0xEAB4 cada cuantos pasos
	cp (hl)			;8b4b
	jp nc,mueve_gente_sale		;8b4c   ; mueve_gente_sale: Si ha salido de la pantalla
	ld hl,(0eab1h)		;8b4f   ; 0xEAB1 la ficha
	push hl			;8b52
	call mueve_uno		;8b53   ; mueve_uno: Un paso de HL
	pop hl			;8b56
	cp 002h		;8b57   ; 2: ha chocado
	jp nz,mueve_gente_sale		;8b59   ; mueve_gente_sale: Si ha salido de la pantalla
	call apunta_enemigo		;8b5c   ; apunta_enemigo: Contra quien es la pelea, y donde esta
	ld a,001h		;8b5f
	ld (0eab3h),a		;8b61   ; 0xEAB3 ha habido choque
mueve_gente_sale:		; Si ha salido de la pantalla
	ld hl,(0eab1h)		;8b64   ; 0xEAB1 la ficha
	ld (0eab1h),hl		;8b67   ; 0xEAB1 la ficha
	push hl			;8b6a
	inc hl			;8b6b
	inc hl			;8b6c
	inc hl			;8b6d
	inc hl			;8b6e
	ld e,(hl)			;8b6f
	ld hl,(0eab1h)		;8b70   ; 0xEAB1 la ficha
	inc hl			;8b73
	inc hl			;8b74
	inc hl			;8b75
	ld a,(hl)			;8b76
	call se_ve		;8b77   ; se_ve: Si la casilla X = A, Y = E esta en la pantalla
	pop hl			;8b7a
	or a			;8b7b
	jp nz,mueve_gente_sigue		;8b7c   ; mueve_gente_sigue: El siguiente
	call quita_de_vista		;8b7f   ; quita_de_vista: Se ha salido
mueve_gente_sigue:		; El siguiente
	pop hl			;8b82
	jp mueve_gente_otro		;8b83   ; mueve_gente_otro: Uno
mueve_gente_fin:		; Hecho
	ld a,(0eab3h)		;8b86   ; 0xEAB3 ha habido choque
	ret			;8b89
apunta_enemigo:		; Contra quien es la pelea, y donde esta
	ex de,hl			;8b8a
	ld l,e			;8b8b   ; HL = DE
	ld h,d			;8b8c
	ld (0e9b3h),hl		;8b8d   ; 0xE9B3 ficha del que ha chocado
	ld hl,00001h		;8b90
	add hl,de			;8b93
	ld a,(hl)			;8b94
	ld (0e93bh),a		;8b95   ; 0xE93B contra quien es la pelea
	ld hl,00003h		;8b98
	add hl,de			;8b9b
	ld a,(hl)			;8b9c
	ld (0e93ch),a		;8b9d   ; 0xE93C X del enemigo en el mapa
	ld hl,00004h		;8ba0
	add hl,de			;8ba3
	ld a,(hl)			;8ba4
	ld (0e93dh),a		;8ba5   ; 0xE93D Y del enemigo en el mapa
	ret			;8ba8
pinta_gente:		; Los que se ven, en la pantalla
	ld hl,0e872h		;8ba9   ; 0xE872 los que hay a la vista: doce fichas de doce bytes
pinta_gente_otro:		; Uno
	ld bc,0000ch		;8bac
	add hl,bc			;8baf
	ex de,hl			;8bb0   ; dos cambios que se anulan: cosa del compilador
	ex de,hl			;8bb1
	ld (0eab5h),hl		;8bb2   ; 0xEAB5 la ficha
	ex de,hl			;8bb5
	ld a,(de)			;8bb6
	ex de,hl			;8bb7
	cp 0ffh		;8bb8   ; FFh: no hay, o se acaba
	ret z			;8bba
	push hl			;8bbb
	or a			;8bbc
	jp z,pinta_gente_sigue		;8bbd   ; pinta_gente_sigue: El siguiente
	ld hl,(0eab5h)		;8bc0   ; 0xEAB5 la ficha
	ex de,hl			;8bc3
	ld hl,00003h		;8bc4
	add hl,de			;8bc7
	ld a,(hl)			;8bc8
	ld hl,0e260h		;8bc9   ; 0xE260 columna del mapa que se ve la primera
	sub (hl)			;8bcc
	and 03fh		;8bcd   ; los seis bits bajos: de 0 a 63
	ld (0eab7h),a		;8bcf   ; 0xEAB7 la columna, en la pantalla
	ld c,a			;8bd2
	ld b,000h		;8bd3   ; en 16 bits
	ld hl,00004h		;8bd5
	add hl,de			;8bd8
	ld a,(hl)			;8bd9
	ld hl,0e261h		;8bda   ; 0xE261 fila del mapa que se ve la primera
	sub (hl)			;8bdd
	and 03fh		;8bde   ; los seis bits bajos: de 0 a 63
	ld (0eab8h),a		;8be0   ; 0xEAB8 la fila, en la pantalla
	ld l,a			;8be3
	ld h,000h		;8be4   ; el indice, en 16 bits
	add hl,hl			;8be6   ; x2
	add hl,hl			;8be7   ; x4
	add hl,hl			;8be8   ; x8
	add hl,hl			;8be9   ; x16
	add hl,bc			;8bea
	ld bc,0e6c5h		;8beb   ; 0xE6C5 las casillas que se ven
	add hl,bc			;8bee
	ld a,(hl)			;8bef   ; tapado
	cp 062h		;8bf0
	jp z,pinta_gente_tapa		;8bf2   ; pinta_gente_tapa: Fuera
	ld a,(0eab7h)		;8bf5   ; 0xEAB7 la columna, en la pantalla
	dec a			;8bf8
	dec a			;8bf9
	cp 003h		;8bfa   ; detras del recuadro de las lunas
	jp nc,pinta_gente_pon		;8bfc   ; pinta_gente_pon: En su sitio
	ld a,(0eab8h)		;8bff   ; 0xEAB8 la fila, en la pantalla
	cp 002h		;8c02   ; compara con 2
	jp nc,pinta_gente_pon		;8c04   ; pinta_gente_pon: En su sitio
pinta_gente_tapa:		; Fuera
	ld hl,00007h		;8c07
	add hl,de			;8c0a
	ld a,(hl)			;8c0b
	ld e,000h		;8c0c
	ld c,0d4h		;8c0e
	call 04d70h		;8c10   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	jp pinta_gente_sigue		;8c13   ; pinta_gente_sigue: El siguiente
pinta_gente_pon:		; En su sitio
	ld hl,00004h		;8c16
	add hl,de			;8c19
	ld l,(hl)			;8c1a
	ld h,000h		;8c1b   ; el indice, en 16 bits
	add hl,hl			;8c1d   ; x2
	add hl,hl			;8c1e   ; x4
	add hl,hl			;8c1f   ; x8
	add hl,hl			;8c20   ; x16
	push hl			;8c21
	ld hl,(0e231h)		;8c22   ; 0xE231 Y del grupo, en puntos
	ex de,hl			;8c25   ; guarda DE, por HL
	ld (0eab5h),hl		;8c26   ; 0xEAB5 la ficha
	ex de,hl			;8c29
	pop de			;8c2a
	ld a,e			;8c2b   ; resta de dos parejas
	sub l			;8c2c
	ld l,a			;8c2d   ; la parte baja
	ld a,d			;8c2e
	sbc a,h			;8c2f   ; la alta, con lo que se lleve
	ld h,a			;8c30
	ld a,(0e263h)		;8c31   ; 0xE263 puntos sueltos arriba y abajo
	ld e,a			;8c34
	ld d,000h		;8c35
	add hl,de			;8c37
	ld bc,00050h		;8c38
	add hl,bc			;8c3b
	push hl			;8c3c
	ld hl,(0eab5h)		;8c3d   ; 0xEAB5 la ficha
	ex de,hl			;8c40
	ld hl,00003h		;8c41
	add hl,de			;8c44
	ld l,(hl)			;8c45
	ld h,000h		;8c46   ; el indice, en 16 bits
	add hl,hl			;8c48   ; x2
	add hl,hl			;8c49   ; x4
	add hl,hl			;8c4a   ; x8
	add hl,hl			;8c4b   ; x16
	push hl			;8c4c
	ld hl,(0e22fh)		;8c4d   ; 0xE22F X del grupo, en puntos
	ex de,hl			;8c50   ; guarda DE, por HL
	ld (0eab5h),hl		;8c51   ; 0xEAB5 la ficha
	ex de,hl			;8c54
	pop de			;8c55
	ld a,e			;8c56   ; resta de dos parejas
	sub l			;8c57
	ld l,a			;8c58   ; la parte baja
	ld a,d			;8c59
	sbc a,h			;8c5a   ; la alta, con lo que se lleve
	ld h,a			;8c5b
	ld a,(0e262h)		;8c5c   ; 0xE262 puntos sueltos a los lados
	ld e,a			;8c5f
	ld d,000h		;8c60
	add hl,de			;8c62
	ld bc,00070h		;8c63
	add hl,bc			;8c66
	push hl			;8c67
	ld hl,(0eab5h)		;8c68   ; 0xEAB5 la ficha
	ex de,hl			;8c6b
	ld hl,00007h		;8c6c
	add hl,de			;8c6f
	ld a,(hl)			;8c70
	pop de			;8c71
	pop bc			;8c72
	call 04d70h		;8c73   ; pon_personaje: Uno del mapa en las dos tablas de atributos
pinta_gente_sigue:		; El siguiente
	pop hl			;8c76
	jp pinta_gente_otro		;8c77   ; pinta_gente_otro: Uno
mueve_uno:		; Un paso de HL: tres de cada cuatro sigue recto
	push hl			;8c7a
	inc hl			;8c7b
	inc hl			;8c7c
	ld (hl),000h		;8c7d
	call 041a8h		;8c7f   ; azar: Un byte al azar
	and 003h		;8c82
	pop hl			;8c84
	push hl			;8c85
	or a			;8c86
	jp z,mueve_uno_da		;8c87   ; mueve_uno_da: Da el paso
	push hl			;8c8a
	call rumbo_gente		;8c8b   ; rumbo_gente: Hacia donde quiere ir HL
	pop hl			;8c8e
	push hl			;8c8f
	ld bc,00005h		;8c90
	add hl,bc			;8c93
	ld (hl),a			;8c94
	ld e,a			;8c95
	pop hl			;8c96
	call vuelve_hacia		;8c97   ; vuelve_hacia: Lo pone mirando a E
mueve_uno_da:		; Da el paso
	pop hl			;8c9a
	ld a,(hl)			;8c9b
	and 080h		;8c9c
	ret nz			;8c9e
	push hl			;8c9f
	ld bc,00005h		;8ca0
	add hl,bc			;8ca3
	ld e,(hl)			;8ca4
	pop hl			;8ca5
	call paso_gente		;8ca6   ; paso_gente: Intenta moverlo hacia E
	ret			;8ca9

; ----------------------------------------------------------------------
; DATOS t_dx_gente: Lo que suma a la X cada rumbo
;   0x8caa..0x8cb3  (9 bytes)
DATA_t_dx_gente:
	defb 000h,000h,000h,001h,000h,000h,000h,0ffh,000h	; 8caa  .........

; ----------------------------------------------------------------------
; DATOS t_dy_gente: Y a la Y
;   0x8cb3..0x8cbc  (9 bytes)
DATA_t_dy_gente:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h	; 8cb3  .........

; ======================================================================
; CODIGO 0x8cbc..0x8dd6  (282 bytes)
; ======================================================================


paso_gente:		; Intenta moverlo hacia E: 1 no puede, 2 choca con el grupo
	ld a,e			;8cbc
	ld (0eabbh),a		;8cbd   ; 0xEABB el rumbo
	ex de,hl			;8cc0   ; dos cambios que se anulan: cosa del compilador
	ex de,hl			;8cc1
	ld (0eab9h),hl		;8cc2   ; 0xEAB9 la ficha
	ex de,hl			;8cc5
	ld hl,00004h		;8cc6
	add hl,de			;8cc9
	ld a,(hl)			;8cca
	ld c,a			;8ccb
	ld b,000h		;8ccc   ; en 16 bits
	ld (0eabdh),a		;8cce   ; 0xEABD la Y
	ld hl,00003h		;8cd1
	add hl,de			;8cd4
	ld a,(hl)			;8cd5
	ld l,a			;8cd6
	ld h,000h		;8cd7   ; el indice, en 16 bits
	add hl,hl			;8cd9   ; x2
	add hl,hl			;8cda   ; x4
	add hl,hl			;8cdb   ; x8
	add hl,hl			;8cdc   ; x16
	add hl,hl			;8cdd   ; x32
	add hl,hl			;8cde   ; x64
	add hl,bc			;8cdf   ; 64 por columna: la casilla
	ld bc,0c100h		;8ce0   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;8ce3   ; el que toca
	push af			;8ce4
	ld a,(hl)			;8ce5
	ld (0eabeh),a		;8ce6   ; 0xEABE la casilla en que esta
	ld hl,0eabbh		;8ce9   ; 0xEABB el rumbo
	ld e,(hl)			;8cec
	ld l,e			;8ced
	ld h,000h		;8cee   ; el indice, en 16 bits
	ld bc,08caah		;8cf0   ; tabla t_dx_gente
	add hl,bc			;8cf3   ; la entrada que toca
	pop af			;8cf4
	add a,(hl)			;8cf5
	ld (0eabch),a		;8cf6   ; 0xEABC la X de delante
	push af			;8cf9
	ld l,e			;8cfa
	ld h,000h		;8cfb   ; el indice, en 16 bits
	ld bc,08cb3h		;8cfd   ; tabla t_dy_gente
	add hl,bc			;8d00   ; la entrada que toca
	ld a,(0eabdh)		;8d01   ; 0xEABD la Y
	add a,(hl)			;8d04
	ld e,a			;8d05
	ld a,(0e25bh)		;8d06   ; 0xE25B el mapa da la vuelta
	pop hl			;8d09
	ld l,h			;8d0a
	or a			;8d0b
	jp z,paso_gente_borde		;8d0c   ; paso_gente_borde: El mapa no da la vuelta
	ld a,(0eabch)		;8d0f   ; 0xEABC la X de delante
	and 03fh		;8d12   ; los seis bits bajos: de 0 a 63
	ld l,a			;8d14
	ld a,l			;8d15
	ld (0eabch),a		;8d16   ; 0xEABC la X de delante
	ld a,e			;8d19
	and 03fh		;8d1a   ; los seis bits bajos: de 0 a 63
	ld e,a			;8d1c
	jp paso_gente_grupo		;8d1d   ; paso_gente_grupo: Choca con el grupo?
paso_gente_borde:		; El mapa no da la vuelta
	ld a,l			;8d20
	or e			;8d21
	and 0c0h		;8d22   ; bits 7 y 6: si se pasa de 63
	jp z,paso_gente_grupo		;8d24   ; paso_gente_grupo: Choca con el grupo?
	ld a,001h		;8d27   ; devuelve 1
	ret			;8d29
paso_gente_grupo:		; Choca con el grupo?
	ld a,l			;8d2a
	push hl			;8d2b
	push de			;8d2c
	call es_del_grupo		;8d2d   ; es_del_grupo: Si alguno del grupo esta en X = A, Y = E
	pop de			;8d30
	pop hl			;8d31
	or a			;8d32
	jp z,paso_gente_suelo		;8d33   ; paso_gente_suelo: Que hay delante
	ld hl,(0eab9h)		;8d36   ; 0xEAB9 la ficha
	ld bc,00009h		;8d39
	add hl,bc			;8d3c
	ld a,(hl)			;8d3d   ; es FFh, el final?
	inc a			;8d3e
	ret			;8d3f
paso_gente_suelo:		; Que hay delante
	ld c,e			;8d40
	ld b,000h		;8d41   ; en 16 bits
	ld h,000h		;8d43
	add hl,hl			;8d45   ; x2
	add hl,hl			;8d46   ; x4
	add hl,hl			;8d47   ; x8
	add hl,hl			;8d48   ; x16
	add hl,hl			;8d49   ; x32
	add hl,hl			;8d4a   ; x64
	add hl,bc			;8d4b   ; 64 por columna: la casilla
	ld bc,0c100h		;8d4c   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;8d4f   ; el que toca
	ld l,(hl)			;8d50
	ld a,(0eabeh)		;8d51   ; 0xEABE la casilla en que esta
	and 03fh		;8d54   ; los seis bits bajos: de 0 a 63
	cp 023h		;8d56
	jp c,paso_gente_tierra		;8d58   ; paso_gente_tierra: Y los de tierra no entran
	ld a,l			;8d5b   ; los del agua no salen de ella
	and 03fh		;8d5c   ; los seis bits bajos: de 0 a 63
	cp 028h		;8d5e
	jp nc,paso_gente_otro		;8d60   ; paso_gente_otro: Ni donde hay otro
	ld a,001h		;8d63   ; devuelve 1
	ret			;8d65
paso_gente_tierra:		; Y los de tierra no entran
	ld a,l			;8d66
	and 080h		;8d67
	jp z,paso_gente_otro		;8d69   ; paso_gente_otro: Ni donde hay otro
	ld a,001h		;8d6c   ; devuelve 1
	ret			;8d6e
paso_gente_otro:		; Ni donde hay otro
	ld a,(0eabch)		;8d6f   ; 0xEABC la X de delante
	push af			;8d72
	push de			;8d73
	call busca_en		;8d74   ; busca_en: La ficha de quien esta en X = A, Y = E
	pop de			;8d77
	pop bc			;8d78
	ld c,b			;8d79
	ld a,l			;8d7a
	or h			;8d7b
	jp z,paso_gente_pon		;8d7c   ; paso_gente_pon: Se mueve
	ld a,001h		;8d7f   ; devuelve 1
	ret			;8d81
paso_gente_pon:		; Se mueve
	push de			;8d82
	ld hl,(0eab9h)		;8d83   ; 0xEAB9 la ficha
	ex de,hl			;8d86
	ld hl,00003h		;8d87
	add hl,de			;8d8a
	ld (hl),c			;8d8b
	ld hl,00004h		;8d8c
	add hl,de			;8d8f
	pop de			;8d90
	ld (hl),e			;8d91
	xor a			;8d92   ; devuelve 0
	ret			;8d93
es_del_grupo:		; Si alguno del grupo esta en X = A, Y = E
	ld c,a			;8d94
	ld hl,0eabfh		;8d95   ; 0xEABF la Y
	ld (hl),e			;8d98
	ld de,0e226h		;8d99   ; 0xE226 una ficha antes de la primera del grupo
es_del_grupo_otro:		; Uno
	ld hl,00008h		;8d9c
	add hl,de			;8d9f
	ex de,hl			;8da0
	ld a,(de)			;8da1
	or a			;8da2   ; es cero?
	jp z,es_del_grupo_no		;8da3   ; es_del_grupo_no: Ninguno
	push bc			;8da6
	ld hl,00001h		;8da7
	add hl,de			;8daa
	ld a,(hl)			;8dab   ; la palabra a la que apunta
	inc hl			;8dac
	ld h,(hl)			;8dad
	ld l,a			;8dae   ; en HL
	ld b,004h		;8daf
	call 065e8h		;8db1   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;8db4
	pop bc			;8db5
	cp c			;8db6
	jp nz,es_del_grupo_otro		;8db7   ; es_del_grupo_otro: Uno
	ld hl,00003h		;8dba
	add hl,de			;8dbd
	ld a,(hl)			;8dbe   ; la palabra a la que apunta
	inc hl			;8dbf
	ld h,(hl)			;8dc0
	ld l,a			;8dc1   ; en HL
	ld b,004h		;8dc2
	push bc			;8dc4
	call 065e8h		;8dc5   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,l			;8dc8
	ld hl,(0eabfh)		;8dc9   ; 0xEABF la Y
	pop bc			;8dcc
	cp l			;8dcd
	jp nz,es_del_grupo_otro		;8dce   ; es_del_grupo_otro: Uno
	ld a,001h		;8dd1   ; devuelve 1
	ret			;8dd3
es_del_grupo_no:		; Ninguno
	xor a			;8dd4   ; devuelve 0
	ret			;8dd5

; ----------------------------------------------------------------------
; DATOS t_postura_gente: Que dibujo toca por juego de posturas y rumbo
;   0x8dd6..0x8df6  (32 bytes)
DATA_t_postura_gente:
	defb 000h,002h,000h,004h,000h,000h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h	; 8dd6  ................
	defb 000h,000h,000h,000h,000h,002h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h	; 8de6  ................

; ======================================================================
; CODIGO 0x8df6..0x8ef1  (251 bytes)
; ======================================================================


vuelve_hacia:		; Lo pone mirando a E
	ld a,e			;8df6
	ex de,hl			;8df7
	ld hl,00006h		;8df8
	add hl,de			;8dfb
	cp (hl)			;8dfc
	ret z			;8dfd
	ld hl,00006h		;8dfe
	add hl,de			;8e01
	ld (hl),a			;8e02
	ld c,a			;8e03
	ld b,000h		;8e04   ; en 16 bits
	ld hl,00008h		;8e06
	add hl,de			;8e09
	ld l,(hl)			;8e0a
	ld h,000h		;8e0b   ; el indice, en 16 bits
	add hl,hl			;8e0d   ; x2
	add hl,hl			;8e0e   ; x4
	add hl,hl			;8e0f   ; x8
	add hl,bc			;8e10
	ld bc,08dd6h		;8e11   ; tabla t_postura_gente
	add hl,bc			;8e14   ; la entrada que toca
	ld c,(hl)			;8e15
	push bc			;8e16
	ld hl,00001h		;8e17
	add hl,de			;8e1a
	ld c,e			;8e1b   ; BC = DE
	ld b,d			;8e1c
	ld e,(hl)			;8e1d
	ld hl,00007h		;8e1e
	add hl,bc			;8e21
	ld a,(hl)			;8e22
	pop bc			;8e23
	call 04946h		;8e24   ; dibujo_personaje: Lleva a la VRAM el dibujo de alguien del mapa
	ret			;8e27
quita_de_vista:		; Se ha salido: suelta su ficha
	xor a			;8e28
	ld (hl),a			;8e29
	push hl			;8e2a
	ld bc,0000ah		;8e2b
	add hl,bc			;8e2e
	ld a,(hl)			;8e2f   ; la palabra a la que apunta
	inc hl			;8e30
	ld h,(hl)			;8e31
	ld l,a			;8e32   ; en HL
	inc hl			;8e33
	inc hl			;8e34
	ld a,(hl)			;8e35
	and 07fh		;8e36
	ld (hl),a			;8e38
	pop hl			;8e39
	ld bc,00007h		;8e3a
	add hl,bc			;8e3d
	ld a,(hl)			;8e3e
	ld e,000h		;8e3f
	ld c,0d4h		;8e41
	call 04d70h		;8e43   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	ret			;8e46
borra_ficha:		; Lo borra del todo
	xor a			;8e47
	ld (hl),a			;8e48
	ld bc,00007h		;8e49
	add hl,bc			;8e4c
	ld a,(hl)			;8e4d
	ld e,000h		;8e4e
	ld c,0d4h		;8e50
	call 04d70h		;8e52   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	ret			;8e55
siembra:		; Reparte monstruos por el mapa: 24 en el mundo, 32 guardias si les han descubierto
	ld (0eac0h),a		;8e56   ; 0xEAC0 monstruos o guardias
	ld hl,0e7eah		;8e59   ; 0xE7EA paso adelante, en Y
	ld (0eac1h),hl		;8e5c   ; 0xEAC1 puntero a la ficha
	or a			;8e5f
	jp z,siembra_24		;8e60   ; siembra_24: 24
	ld hl,00020h		;8e63
	jp siembra_otro		;8e66   ; siembra_otro: Uno
siembra_24:		; 24
	ld hl,00018h		;8e69
siembra_otro:		; Uno
	dec l			;8e6c
	ld a,l			;8e6d
	inc a			;8e6e   ; era FFh?
	jp z,siembra_fin		;8e6f   ; siembra_fin: FFh acaba la lista
	push hl			;8e72
	ld a,(0eac0h)		;8e73   ; 0xEAC0 monstruos o guardias
	or a			;8e76   ; es cero?
	jp z,siembra_monstruo		;8e77   ; siembra_monstruo: El que toque por el nivel
	ld a,00eh		;8e7a   ; 0Eh: un guardia
	jp siembra_pon		;8e7c   ; siembra_pon: Lo pone
siembra_monstruo:		; El que toque por el nivel
	call elige_monstruo		;8e7f   ; elige_monstruo: Que monstruo sale
siembra_pon:		; Lo pone
	ld hl,(0eac1h)		;8e82   ; 0xEAC1 puntero a la ficha
	inc hl			;8e85
	inc hl			;8e86
	inc hl			;8e87
	inc hl			;8e88
	ld (0eac1h),hl		;8e89   ; 0xEAC1 puntero a la ficha
	ld (hl),a			;8e8c
	push hl			;8e8d
	inc hl			;8e8e
	ld (hl),000h		;8e8f
	pop hl			;8e91
	ld a,(hl)			;8e92
	ld e,a			;8e93
	call siembra_sitio		;8e94   ; siembra_sitio: Le busca sitio al azar
	pop hl			;8e97
	jp siembra_otro		;8e98   ; siembra_otro: Uno
siembra_fin:		; FFh acaba la lista
	ld a,0ffh		;8e9b
	ld (0e84eh),a		;8e9d   ; 0xE84E la ultima ficha de la gente
	ret			;8ea0
siembra_sitio:		; Le busca sitio al azar
	push hl			;8ea1
siembra_tira:		; Prueba
	ld a,03fh		;8ea2   ; de 0 a 63
	push de			;8ea4
	call dado		;8ea5   ; dado: Un numero al azar de 0 a A
	ld (0eac4h),a		;8ea8   ; 0xEAC4 la Y
	ld e,a			;8eab
	push de			;8eac
	ld a,03fh		;8ead   ; de 0 a 63
	call dado		;8eaf   ; dado: Un numero al azar de 0 a A
	ld (0eac3h),a		;8eb2   ; 0xEAC3 la X
	pop de			;8eb5
	call 0769fh		;8eb6   ; b01 casilla: Que hay en la casilla X = A, Y = E del mapa
	ld l,a			;8eb9
	pop de			;8eba
	ld a,e			;8ebb
	sub 015h		;8ebc
	cp 004h		;8ebe
	jp z,siembra_agua		;8ec0   ; siembra_agua: Los del mar, en el agua
	ld a,e			;8ec3
	sub 01bh		;8ec4
	cp 002h		;8ec6
	jp nc,siembra_tierra		;8ec8   ; siembra_tierra: Los de tierra, donde se pueda andar
siembra_agua:		; Los del mar, en el agua
	ld a,l			;8ecb
	and 03fh		;8ecc   ; los seis bits bajos: de 0 a 63
	cp 028h		;8ece
	jp nc,siembra_vale		;8ed0   ; siembra_vale: Ahi se queda
	jp siembra_tira		;8ed3   ; siembra_tira: Prueba
siembra_tierra:		; Los de tierra, donde se pueda andar
	ld a,l			;8ed6
	and 080h		;8ed7
	jp z,siembra_vale		;8ed9   ; siembra_vale: Ahi se queda
	jp siembra_tira		;8edc   ; siembra_tira: Prueba
siembra_vale:		; Ahi se queda
	pop de			;8edf
	ld hl,00002h		;8ee0
	add hl,de			;8ee3
	ld a,(0eac3h)		;8ee4   ; 0xEAC3 la X
	ld (hl),a			;8ee7
	ld hl,00003h		;8ee8
	add hl,de			;8eeb
	ld a,(0eac4h)		;8eec   ; 0xEAC4 la Y
	ld (hl),a			;8eef
	ret			;8ef0

; ----------------------------------------------------------------------
; DATOS t_monstruos_nivel: Que monstruos salen en el mundo, por nivel (de dos
;   en dos): un numero de 1 a 13 cae en el primero que no sea menor
;   0x8ef1..0x8f21  (48 bytes)
DATA_t_monstruos_nivel:
	defb 00dh,000h,000h,000h,000h,000h,000h,000h	; 8ef1  ........
	defb 00ah,00dh,000h,000h,000h,000h,000h,000h	; 8ef9  ........
	defb 003h,008h,00ah,000h,00bh,000h,00ch,00dh	; 8f01  ........
	defb 001h,004h,009h,00ah,00bh,000h,00ch,00dh	; 8f09  ........
	defb 001h,003h,007h,00ah,00bh,000h,00ch,00dh	; 8f11  ........
	defb 001h,003h,006h,008h,009h,00bh,00ch,00dh	; 8f19  ........

; ======================================================================
; CODIGO 0x8f21..0x8f70  (79 bytes)
; ======================================================================


elige_monstruo:		; Que monstruo sale: por el nivel, o por el piso en un calabozo
	ld a,(0e114h)		;8f21   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;8f24   ; compara con 3
	jp nz,elige_por_nivel		;8f26   ; elige_por_nivel: Por el nivel
	call elige_por_piso		;8f29   ; elige_por_piso: Por el piso
	ret			;8f2c
elige_por_nivel:		; Por el nivel
	call nivel_mayor		;8f2d   ; nivel_mayor: El nivel mas alto de los cuatro, hasta 11
	dec a			;8f30
	rrca			;8f31
	and 07fh		;8f32
	ld l,a			;8f34
	ld h,000h		;8f35   ; el indice, en 16 bits
	add hl,hl			;8f37   ; x2
	add hl,hl			;8f38   ; x4
	add hl,hl			;8f39   ; x8
	ld bc,08ef1h		;8f3a   ; tabla t_monstruos_nivel
	add hl,bc			;8f3d   ; la entrada que toca
	ld (0eac6h),hl		;8f3e   ; 0xEAC6 la fila de la tabla
	ld a,00ch		;8f41   ; de 0 a 12
	call dado		;8f43   ; dado: Un numero al azar de 0 a A
	inc a			;8f46
	ld c,a			;8f47
	ld e,000h		;8f48
	ld hl,0eac5h		;8f4a   ; 0xEAC5 el puesto
	ld (hl),e			;8f4d
elige_por_nivel_otro:		; El primero que no sea menor
	ld l,e			;8f4e
	ld h,000h		;8f4f   ; el indice, en 16 bits
	ex de,hl			;8f51   ; trae DE, por HL
	ld hl,(0eac6h)		;8f52   ; 0xEAC6 la fila de la tabla
	ex de,hl			;8f55
	add hl,de			;8f56
	ld a,(hl)			;8f57
	cp c			;8f58
	jp nc,elige_por_nivel_fin		;8f59   ; elige_por_nivel_fin: Desde el 15h
	ld hl,0eac5h		;8f5c   ; 0xEAC5 el puesto
	ld e,(hl)			;8f5f
	inc e			;8f60
	ld hl,0eac5h		;8f61   ; 0xEAC5 el puesto
	ld (hl),e			;8f64
	jp elige_por_nivel_otro		;8f65   ; elige_por_nivel_otro: El primero que no sea menor
elige_por_nivel_fin:		; Desde el 15h
	ld hl,0eac5h		;8f68   ; 0xEAC5 el puesto
	ld e,(hl)			;8f6b
	ld a,e			;8f6c
	add a,015h		;8f6d
	ret			;8f6f

; ----------------------------------------------------------------------
; DATOS t_monstruos_piso: Lo mismo por piso del calabozo, con un numero de 1 a
;   10
;   0x8f70..0x8fa0  (48 bytes)
DATA_t_monstruos_piso:
	defb 005h,009h,00ah,000h,000h,000h	; 8f70
	defb 004h,009h,00ah,000h,000h,000h	; 8f76
	defb 002h,005h,008h,00ah,000h,000h	; 8f7c
	defb 002h,005h,008h,00ah,000h,000h	; 8f82
	defb 001h,004h,007h,00ah,000h,000h	; 8f88
	defb 001h,004h,007h,00ah,000h,000h	; 8f8e
	defb 001h,003h,006h,009h,000h,00ah	; 8f94
	defb 000h,001h,005h,008h,000h,00ah	; 8f9a

; ======================================================================
; CODIGO 0x8fa0..0x90d0  (304 bytes)
; ======================================================================


elige_por_piso:		; Por el piso
	ld hl,0e7e3h		;8fa0   ; 0xE7E3 piso del calabozo
	ld l,(hl)			;8fa3
	ld h,000h		;8fa4   ; el indice, en 16 bits
	add hl,hl			;8fa6   ; x2: dos bytes por entrada
	ld c,l			;8fa7   ; BC = HL
	ld b,h			;8fa8
	add hl,hl			;8fa9   ; x2: dos bytes por entrada
	add hl,bc			;8faa
	ld bc,08f70h		;8fab   ; tabla t_monstruos_piso
	add hl,bc			;8fae   ; la entrada que toca
	ld (0eac9h),hl		;8faf   ; 0xEAC9 la fila de la tabla
	ld a,009h		;8fb2   ; de 0 a 9
	call dado		;8fb4   ; dado: Un numero al azar de 0 a A
	inc a			;8fb7
	ld c,a			;8fb8
	ld e,000h		;8fb9
	ld hl,0eac8h		;8fbb   ; 0xEAC8 el puesto
	ld (hl),e			;8fbe
elige_por_piso_otro:		; El primero que no sea menor
	ld l,e			;8fbf
	ld h,000h		;8fc0   ; el indice, en 16 bits
	ex de,hl			;8fc2   ; trae DE, por HL
	ld hl,(0eac9h)		;8fc3   ; 0xEAC9 la fila de la tabla
	ex de,hl			;8fc6
	add hl,de			;8fc7
	ld a,(hl)			;8fc8
	cp c			;8fc9
	jp nc,elige_por_piso_fin		;8fca   ; elige_por_piso_fin: Desde el 15h
	ld hl,0eac8h		;8fcd   ; 0xEAC8 el puesto
	ld e,(hl)			;8fd0
	inc e			;8fd1
	ld hl,0eac8h		;8fd2   ; 0xEAC8 el puesto
	ld (hl),e			;8fd5
	jp elige_por_piso_otro		;8fd6   ; elige_por_piso_otro: El primero que no sea menor
elige_por_piso_fin:		; Desde el 15h
	ld hl,0eac8h		;8fd9   ; 0xEAC8 el puesto
	ld e,(hl)			;8fdc
	ld a,e			;8fdd
	add a,015h		;8fde
	ret			;8fe0
nivel_mayor:		; El nivel mas alto de los cuatro, hasta 11
	ld e,000h		;8fe1
	ld a,e			;8fe3
nivel_mayor_otro:		; Otro
	cp 004h		;8fe4
	jp nc,nivel_mayor_tope		;8fe6   ; nivel_mayor_tope: Hasta 11
	ld l,a			;8fe9
	ld h,000h		;8fea   ; el indice, en 16 bits
	ld c,l			;8fec
	ld b,h			;8fed
	add hl,hl			;8fee   ; x2
	add hl,hl			;8fef   ; x4
	add hl,hl			;8ff0   ; x8
	add hl,hl			;8ff1   ; x16
	add hl,hl			;8ff2   ; x32
	add hl,hl			;8ff3   ; x64
	add hl,bc			;8ff4   ; x65: la ficha de un personaje
	ld bc,0e160h		;8ff5   ; 0xE160 nivel
	add hl,bc			;8ff8   ; el que toca
	push af			;8ff9
	ld l,(hl)			;8ffa
	ld a,e			;8ffb
	cp l			;8ffc
	jp nc,nivel_mayor_sigue		;8ffd   ; nivel_mayor_sigue: No es mayor
	ld e,l			;9000
nivel_mayor_sigue:		; No es mayor
	pop af			;9001
	inc a			;9002
	jp nivel_mayor_otro		;9003   ; nivel_mayor_otro: Otro
nivel_mayor_tope:		; Hasta 11
	ld a,e			;9006
	cp 00bh		;9007
	jp c,nivel_mayor_fin		;9009   ; nivel_mayor_fin: Ese
	ld e,00bh		;900c
nivel_mayor_fin:		; Ese
	ld a,e			;900e
	ret			;900f
rumbo_gente:		; Hacia donde quiere ir HL: al azar, o hacia el grupo si le persigue
	ex de,hl			;9010
	ld hl,00009h		;9011
	add hl,de			;9014
	ld a,(hl)			;9015
	or a			;9016   ; es cero?
	jp nz,rumbo_persigue		;9017   ; rumbo_persigue: Hacia el grupo
	call 041a8h		;901a   ; azar: Un byte al azar
	and 003h		;901d
	add a,a			;901f
	inc a			;9020
	ret			;9021
rumbo_persigue:		; Hacia el grupo
	ld hl,00003h		;9022
	add hl,de			;9025
	push de			;9026
	ld e,(hl)			;9027
	ld d,000h		;9028
	ld hl,(0e22fh)		;902a   ; 0xE22F X del grupo, en puntos
	ld b,004h		;902d
	call 065e8h		;902f   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,e			;9032   ; resta de dos parejas
	sub l			;9033
	ld c,a			;9034   ; la parte baja
	ld a,d			;9035
	sbc a,h			;9036   ; la alta, con lo que se lleve
	ld b,a			;9037
	ld hl,0eacbh		;9038   ; 0xEACB la distancia a los lados
	ld (hl),c			;903b
	pop de			;903c
	ld hl,00004h		;903d
	add hl,de			;9040
	ld e,(hl)			;9041
	ld d,000h		;9042
	ld hl,(0e231h)		;9044   ; 0xE231 Y del grupo, en puntos
	ld b,004h		;9047
	call 065e8h		;9049   ; b01 parte_2n_16: HL entre 2 elevado a B
	ld a,e			;904c   ; resta de dos parejas
	sub l			;904d
	ld c,a			;904e   ; la parte baja
	ld a,d			;904f   ; si no le queda distancia a los lados, arriba o abajo
	sbc a,h			;9050   ; la alta, con lo que se lleve
	ld b,a			;9051
	inc c			;9052   ; es cero?
	dec c			;9053
	jp z,rumbo_lados		;9054   ; rumbo_lados: A los lados
	push bc			;9057
	call 041a8h		;9058   ; azar: Un byte al azar
	and 003h		;905b
	pop bc			;905d
	or a			;905e
	jp z,rumbo_lados		;905f   ; rumbo_lados: A los lados
	ld a,c			;9062
	and 020h		;9063
	jp z,rumbo_arriba		;9065   ; rumbo_arriba: Arriba
	ld hl,00005h		;9068
	jp rumbo_gente_fin		;906b   ; rumbo_gente_fin: Ese
rumbo_arriba:		; Arriba
	ld hl,00001h		;906e
	jp rumbo_gente_fin		;9071   ; rumbo_gente_fin: Ese
rumbo_lados:		; A los lados
	ld a,(0eacbh)		;9074   ; 0xEACB la distancia a los lados
	and 020h		;9077
	jp z,rumbo_izquierda		;9079   ; rumbo_izquierda: A la izquierda
	ld hl,00003h		;907c
	jp rumbo_gente_fin		;907f   ; rumbo_gente_fin: Ese
rumbo_izquierda:		; A la izquierda
	ld hl,00007h		;9082
rumbo_gente_fin:		; Ese
	ld a,l			;9085
	ret			;9086
entra_calabozo:		; Entra: piso 1, en X = 1, Y = 1, mirando al este
	ld a,003h		;9087
	ld (0e7e7h),a		;9089   ; 0xE7E7 hacia donde se mira
	xor a			;908c
	ld (0e7e3h),a		;908d   ; 0xE7E3 piso del calabozo
	ld a,001h		;9090
	ld (0e7e6h),a		;9092   ; 0xE7E6 Y en el calabozo
	ld (0e7e5h),a		;9095   ; 0xE7E5 X en el calabozo
	ld c,000h		;9098
	ld de,00020h		;909a
	ld hl,0e296h		;909d   ; 0xE296 la paleta puesta
	call 044c8h		;90a0   ; borra_ram: DE bytes desde HL con C
	ld hl,00777h		;90a3   ; el blanco
	ld (0e2b4h),hl		;90a6   ; 0xE2B4 color 15
	ret			;90a9
pinta_calabozo:		; La vista del calabozo y su rotulo
	ld c,0e2h		;90aa
	ld de,00300h		;90ac
	ld hl,01800h		;90af
	call 040d4h		;90b2   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld c,000h		;90b5
	ld a,(0e7e6h)		;90b7   ; 0xE7E6 Y en el calabozo
	ld e,a			;90ba
	ld a,(0e7e5h)		;90bb   ; 0xE7E5 X en el calabozo
	call casilla_que_hace		;90be   ; casilla_que_hace: Pinta la casilla en que se esta y lo que pasa en ella
	ld a,(0e7e7h)		;90c1   ; 0xE7E7 hacia donde se mira
	ld c,a			;90c4
	ld a,(0e7e6h)		;90c5   ; 0xE7E6 Y en el calabozo
	ld e,a			;90c8
	ld a,(0e7e5h)		;90c9   ; 0xE7E5 X en el calabozo
	call rotulo_calabozo		;90cc   ; rotulo_calabozo: El rotulo
	ret			;90cf

; ----------------------------------------------------------------------
; DATOS t_gira_derecha: El rumbo que queda al girar a la derecha
;   0x90d0..0x90d9  (9 bytes)
DATA_t_gira_derecha:
	defb 000h,003h,000h,005h,000h,007h,000h,001h,000h	; 90d0  .........

; ----------------------------------------------------------------------
; DATOS t_gira_izquierda: Y a la izquierda
;   0x90d9..0x90e2  (9 bytes)
DATA_t_gira_izquierda:
	defb 000h,007h,000h,001h,000h,003h,000h,005h,000h	; 90d9  .........

; ======================================================================
; CODIGO 0x90e2..0x928c  (426 bytes)
; ======================================================================


calabozo:		; El bucle de un calabozo
	ld e,00eh		;90e2
	ld a,002h		;90e4
	call 0419ah		;90e6   ; vdp_registro: A al registro E del VDP
	call 05388h		;90e9   ; borra_letras: Los dibujos y los colores de las letras, a cero
	ld e,00eh		;90ec
	xor a			;90ee
	call 0419ah		;90ef   ; vdp_registro: A al registro E del VDP
	call entra_calabozo		;90f2   ; entra_calabozo: Entra
	ld a,(0e7e7h)		;90f5   ; 0xE7E7 hacia donde se mira
	call mira_a		;90f8   ; mira_a: Prepara los pasos adelante y a la izquierda del rumbo A
	ld a,(0e114h)		;90fb   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	call 07a3ch		;90fe   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld a,001h		;9101
	call 05a46h		;9103   ; vuelve_mapa: Vuelve a pintar el sitio donde se esta
	ld a,001h		;9106   ; musica 1: la de la portada y los calabozos
	ld (0c000h),a		;9108   ; 0xC000 musica que se pide
calabozo_repinta:		; Pinta los numeros y la vista
	call 06ee9h		;910b   ; b01 numeros_grupo: Los numeros de los cuatro en su ventana
	ld c,000h		;910e
	ld a,(0e7e6h)		;9110   ; 0xE7E6 Y en el calabozo
	ld e,a			;9113
	ld a,(0e7e5h)		;9114   ; 0xE7E5 X en el calabozo
	call casilla_que_hace		;9117   ; casilla_que_hace: Pinta la casilla en que se esta y lo que pasa en ella
	ld a,(0e7e7h)		;911a   ; 0xE7E7 hacia donde se mira
	ld c,a			;911d
	ld a,(0e7e6h)		;911e   ; 0xE7E6 Y en el calabozo
	ld e,a			;9121
	ld a,(0e7e5h)		;9122   ; 0xE7E5 X en el calabozo
	call rotulo_calabozo		;9125   ; rotulo_calabozo: El rotulo
calabozo_vuelta:		; Una vuelta: botones y mando
	xor a			;9128
	ld (0ed4ch),a		;9129   ; 0xED4C ha dado un paso
	ld bc,00000h		;912c   ; b19:B6EB, que no hace nada
	ld e,001h		;912f
	ld a,019h		;9131
	call 044d5h		;9133   ; llama_banco: Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le
	or a			;9136   ; que ha dicho?
	ret nz			;9137
	call boton		;9138   ; boton: El primer boton
	or a			;913b   ; que ha dicho?
	jp z,calabozo_mando		;913c   ; el menu
	call menu_ordenes		;913f   ; menu_ordenes: El menu de ordenes, y la que se elija
	or a			;9142   ; que ha dicho?
	jp z,calabozo_sigue		;9143   ; calabozo_sigue: Los numeros
	cp 006h		;9146
	ret nz			;9148
	jp calabozo_repinta		;9149   ; calabozo_repinta: Pinta los numeros y la vista
calabozo_sigue:		; Los numeros
	call 06ee9h		;914c   ; b01 numeros_grupo: Los numeros de los cuatro en su ventana
	jp calabozo_vuelta		;914f   ; calabozo_vuelta: Una vuelta
calabozo_mando:		; El mando
	call rumbo_recto		;9152   ; rumbo_recto: El rumbo del mando, sin diagonales
	ld (0ed4dh),a		;9155   ; 0xED4D rumbo del mando
	or a			;9158
	jp z,calabozo_vuelta		;9159   ; calabozo_vuelta: Una vuelta
	cp 001h		;915c   ; adelante
	jp nz,calabozo_atras		;915e   ; calabozo_atras: Atras
	xor a			;9161
	call paso_calabozo		;9162   ; paso_calabozo: Un paso adelante
	ld (0ed4ch),a		;9165   ; atras
	jp calabozo_paso		;9168   ; calabozo_paso: Un paso
calabozo_atras:		; Atras
	cp 005h		;916b
	jp nz,calabozo_derecha		;916d   ; calabozo_derecha: A la derecha
	ld a,001h		;9170
	call paso_calabozo		;9172   ; paso_calabozo: Un paso adelante
	ld (0ed4ch),a		;9175   ; gira a la derecha
	jp calabozo_paso		;9178   ; calabozo_paso: Un paso
calabozo_derecha:		; A la derecha
	cp 003h		;917b
	jp nz,calabozo_izquierda		;917d   ; calabozo_izquierda: A la izquierda
	ld hl,0e7e7h		;9180   ; 0xE7E7 hacia donde se mira
	ld c,(hl)			;9183
	ld b,000h		;9184   ; en 16 bits
	ld hl,090d0h		;9186   ; tabla t_gira_derecha
	add hl,bc			;9189   ; la entrada que toca
	ld a,(hl)			;918a   ; lo que pone la tabla
	ld (0e7e7h),a		;918b   ; 0xE7E7 hacia donde se mira
	call mira_a		;918e   ; gira a la izquierda
	jp calabozo_paso		;9191   ; calabozo_paso: Un paso
calabozo_izquierda:		; A la izquierda
	cp 007h		;9194
	jp nz,calabozo_paso		;9196   ; calabozo_paso: Un paso
	ld hl,0e7e7h		;9199   ; 0xE7E7 hacia donde se mira
	ld c,(hl)			;919c
	ld b,000h		;919d   ; en 16 bits
	ld hl,090d9h		;919f   ; tabla t_gira_izquierda
	add hl,bc			;91a2   ; la entrada que toca
	ld a,(hl)			;91a3   ; lo que pone la tabla
	ld (0e7e7h),a		;91a4   ; 0xE7E7 hacia donde se mira
	call mira_a		;91a7   ; mira_a: Prepara los pasos adelante y a la izquierda del rumbo A
calabozo_paso:		; Un paso
	ld a,(0ed4ch)		;91aa   ; 0xED4C ha dado un paso
	push af			;91ad
	or a			;91ae
	jp nz,calabozo_paso_si		;91af   ; calabozo_paso_si: Ha podido
	ld a,(0ed4dh)		;91b2   ; 0xED4D rumbo del mando
	cp 003h		;91b5   ; compara con 3
	jp z,calabozo_paso_si		;91b7   ; calabozo_paso_si: Ha podido
	cp 007h		;91ba
	jp nz,calabozo_paso_no		;91bc   ; calabozo_paso_no: Hay pared
calabozo_paso_si:		; Ha podido
	ld hl,00005h		;91bf
	jp calabozo_pinta		;91c2   ; calabozo_pinta: Lo que se ve ahora
calabozo_paso_no:		; Hay pared
	ld hl,00001h		;91c5
calabozo_pinta:		; Lo que se ve ahora
	ld a,l			;91c8
	ld (0c001h),a		;91c9   ; 0xC001 sonido que se pide
	ld a,(0e7e6h)		;91cc   ; 0xE7E6 Y en el calabozo
	and 00fh		;91cf
	ld (0e7e6h),a		;91d1   ; 0xE7E6 Y en el calabozo
	ld e,a			;91d4
	ld a,(0e7e5h)		;91d5   ; 0xE7E5 X en el calabozo
	and 00fh		;91d8
	ld (0e7e5h),a		;91da   ; 0xE7E5 X en el calabozo
	call 07645h		;91dd   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	ld (0e7e4h),a		;91e0   ; 0xE7E4 casilla del calabozo
	ld a,(0e7e7h)		;91e3   ; 0xE7E7 hacia donde se mira
	ld c,a			;91e6
	ld a,(0e7e6h)		;91e7   ; 0xE7E6 Y en el calabozo
	ld e,a			;91ea
	ld a,(0e7e5h)		;91eb   ; 0xE7E5 X en el calabozo
	call rotulo_calabozo		;91ee   ; rotulo_calabozo: El rotulo
	pop bc			;91f1
	ld c,b			;91f2
	ld a,(0e7e6h)		;91f3   ; 0xE7E6 Y en el calabozo
	ld e,a			;91f6
	ld a,(0e7e5h)		;91f7   ; 0xE7E5 X en el calabozo
	call casilla_que_hace		;91fa   ; casilla_que_hace: Pinta la casilla en que se esta y lo que pasa en ella
	ld a,(0e7e4h)		;91fd   ; 0xE7E4 casilla del calabozo
	cp 00dh		;9200   ; en el suelo vacio, uno de cada 64 pasos hay pelea
	jp nz,calabozo_turno		;9202   ; calabozo_turno: Si se ha movido, pasa un turno
	ld a,03fh		;9205   ; de 0 a 63
	call dado		;9207   ; dado: Un numero al azar de 0 a A
	or a			;920a   ; que ha dicho?
	jp nz,calabozo_turno		;920b   ; calabozo_turno: Si se ha movido, pasa un turno
	call pelea_calabozo		;920e   ; pelea_calabozo: Una pelea con lo que toque
	or a			;9211   ; que ha dicho?
	ret nz			;9212
calabozo_turno:		; Si se ha movido, pasa un turno
	ld a,(0ed4ch)		;9213   ; 0xED4C ha dado un paso
	or a			;9216   ; es cero?
	jp nz,calabozo_turno_ya		;9217   ; calabozo_turno_ya: Pasa
	ld a,(0ed4dh)		;921a   ; 0xED4D rumbo del mando
	cp 003h		;921d   ; compara con 3
	jp z,calabozo_turno_ya		;921f   ; calabozo_turno_ya: Pasa
	cp 007h		;9222
	jp nz,calabozo_muertos		;9224   ; calabozo_muertos: Los muertos, al final de la fila
calabozo_turno_ya:		; Pasa
	call pasa_turno		;9227   ; pasa_turno: Un turno
calabozo_muertos:		; Los muertos, al final de la fila
	call 06ee9h		;922a   ; b01 numeros_grupo: Los numeros de los cuatro en su ventana
	ld a,(0e934h)		;922d   ; 0xE934 ha muerto o resucitado alguien
	or a			;9230   ; es cero?
	jp z,calabozo_quedan		;9231   ; calabozo_quedan: Si queda alguno
	call 0b11ah		;9234   ; b03 ordena_muertos: Los muertos van al final de la fila
calabozo_quedan:		; Si queda alguno
	ld a,(0e933h)		;9237   ; 0xE933 cuantos quedan vivos
	or a			;923a   ; es cero?
	jp nz,calabozo_espera		;923b   ; calabozo_espera: Espera 20 cuadros, o a que suelte
	ld a,007h		;923e
	ret			;9240
calabozo_espera:		; Espera 20 cuadros, o a que suelte
	xor a			;9241
	ld (0e2b8h),a		;9242   ; 0xE2B8 cuadros pasados
calabozo_espera_mas:		; Mas
	ld a,(0e2b8h)		;9245   ; 0xE2B8 cuadros pasados
	cp 014h		;9248   ; compara con 20
	jp nc,calabozo_vuelta		;924a   ; calabozo_vuelta: Una vuelta
	call rumbo_recto		;924d   ; rumbo_recto: El rumbo del mando, sin diagonales
	or a			;9250   ; que ha dicho?
	jp nz,calabozo_espera_mas		;9251   ; calabozo_espera_mas: Mas
	call boton		;9254   ; boton: El primer boton
	or a			;9257   ; que ha dicho?
	jp nz,calabozo_espera_mas		;9258   ; calabozo_espera_mas: Mas
	jp calabozo_vuelta		;925b   ; calabozo_vuelta: Una vuelta
pelea_calabozo:		; Una pelea con lo que toque
	call elige_monstruo		;925e   ; elige_monstruo: Que monstruo sale
	ld (0e93bh),a		;9261   ; 0xE93B contra quien es la pelea
	call pelea		;9264   ; pelea: La pelea, y la vuelta al mapa
	ret			;9267
vuelve_vista:		; Borra la pagina de los mensajes y ensena la vista
	ld c,000h		;9268
	ld de,01800h		;926a
	ld hl,00000h		;926d
	call 040d4h		;9270   ; llena_vram: DE bytes de la VRAM desde HL con C
	call 0501ah		;9273   ; pagina_0: La de jugar
	ret			;9276
vista_y_rotulo:		; La vista a la otra pagina, con el rotulo y los numeros
	call 0510ah		;9277   ; vista_a_pagina_2: Lo mismo para la vista del calabozo, de 16 x 16 letras
	ld a,(0e7e7h)		;927a   ; 0xE7E7 hacia donde se mira
	ld c,a			;927d
	ld a,(0e7e6h)		;927e   ; 0xE7E6 Y en el calabozo
	ld e,a			;9281
	ld a,(0e7e5h)		;9282   ; 0xE7E5 X en el calabozo
	call rotulo_calabozo		;9285   ; rotulo_calabozo: El rotulo
	call 06ee9h		;9288   ; b01 numeros_grupo: Los numeros de los cuatro en su ventana
	ret			;928b

; ----------------------------------------------------------------------
; DATOS t_adelante_x: Adelante, en X, por rumbo
;   0x928c..0x9295  (9 bytes)
DATA_t_adelante_x:
	defb 000h,000h,000h,001h,000h,000h,000h,0ffh,000h	; 928c  .........

; ----------------------------------------------------------------------
; DATOS t_adelante_y: Adelante, en Y
;   0x9295..0x929e  (9 bytes)
DATA_t_adelante_y:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h	; 9295  .........

; ----------------------------------------------------------------------
; DATOS t_izquierda_x: A la izquierda, en X
;   0x929e..0x92a7  (9 bytes)
DATA_t_izquierda_x:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h	; 929e  .........

; ----------------------------------------------------------------------
; DATOS t_izquierda_y: A la izquierda, en Y
;   0x92a7..0x92b0  (9 bytes)
DATA_t_izquierda_y:
	defb 000h,000h,000h,0ffh,000h,000h,000h,001h,000h	; 92a7  .........

; ======================================================================
; CODIGO 0x92b0..0x92de  (46 bytes)
; ======================================================================


mira_a:		; Prepara los pasos adelante y a la izquierda del rumbo A
	ld e,a			;92b0
	ld l,e			;92b1
	ld h,000h		;92b2   ; el indice, en 16 bits
	ld bc,0928ch		;92b4   ; tabla t_adelante_x
	add hl,bc			;92b7   ; la entrada que toca
	ld a,(hl)			;92b8   ; lo que pone la tabla
	ld (0e7e8h),a		;92b9   ; 0xE7E8 paso adelante, en X
	ld l,e			;92bc
	ld h,000h		;92bd   ; el indice, en 16 bits
	ld bc,09295h		;92bf   ; tabla t_adelante_y
	add hl,bc			;92c2   ; la entrada que toca
	ld a,(hl)			;92c3   ; lo que pone la tabla
	ld (0e7eah),a		;92c4   ; 0xE7EA paso adelante, en Y
	ld l,e			;92c7
	ld h,000h		;92c8   ; el indice, en 16 bits
	ld bc,0929eh		;92ca   ; tabla t_izquierda_x
	add hl,bc			;92cd   ; la entrada que toca
	ld a,(hl)			;92ce   ; lo que pone la tabla
	ld (0e7e9h),a		;92cf   ; 0xE7E9 a la izquierda, en X
	ld l,e			;92d2
	ld h,000h		;92d3   ; el indice, en 16 bits
	ld bc,092a7h		;92d5   ; tabla t_izquierda_y
	add hl,bc			;92d8   ; la entrada que toca
	ld a,(hl)			;92d9   ; lo que pone la tabla
	ld (0e7ebh),a		;92da   ; 0xE7EB a la izquierda, en Y
	ret			;92dd

; ----------------------------------------------------------------------
; DATOS t_rotulo: "LEVEL" y "ほうこう" (direccion)
;   0x92de..0x92ec  (14 bytes)
DATA_t_rotulo:
	defb 095h,08eh,09fh,08eh,095h,000h,000h,000h,000h,01eh,003h,00ah,003h,0ffh	; 92de  ..............

; ----------------------------------------------------------------------
; DATOS t_puntos: N, E, S y W, por rumbo
;   0x92ec..0x92fe  (18 bytes)
DATA_t_puntos:
	defb 000h,0ffh,097h,0ffh,000h,0ffh,08eh,0ffh,000h,0ffh,09ch,0ffh,000h,0ffh,0a0h,0ffh	; 92ec  ................
	defb 000h,0ffh	; 92fc

; ======================================================================
; CODIGO 0x92fe..0x948e  (400 bytes)
; ======================================================================


rotulo_calabozo:		; El rotulo: piso y hacia donde se mira
	ld hl,0ed4eh		;92fe   ; 0xED4E el rumbo
	ld (hl),c			;9301
	ld c,0f1h		;9302
	push bc			;9304
	ld c,000h		;9305
	ld e,004h		;9307
	ld hl,092deh		;9309   ; tabla t_rotulo
	call 05b2ah		;930c   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;930f
	ld c,0f1h		;9310
	push bc			;9312
	ld c,000h		;9313
	push bc			;9315
	ld c,00ah		;9316
	ld e,001h		;9318
	ld a,(0e7e3h)		;931a   ; 0xE7E3 piso del calabozo
	inc a			;931d
	ld l,a			;931e
	ld h,000h		;931f   ; el indice, en 16 bits
	call 05d6bh		;9321   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;9324
	pop bc			;9325
	ld c,0f1h		;9326
	push bc			;9328
	ld a,(0ed4eh)		;9329   ; 0xED4E el rumbo
	add a,a			;932c
	ld c,a			;932d
	ld b,000h		;932e   ; en 16 bits
	ld hl,092ech		;9330   ; tabla t_puntos
	add hl,bc			;9333   ; la entrada que toca
	ld e,012h		;9334
	ld c,000h		;9336
	call 05b2ah		;9338   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;933b
	ret			;933c
paso_calabozo:		; Un paso adelante (A = 0) o atras: 1 si no hay pared
	or a			;933d
	jp z,paso_adelante		;933e   ; paso_adelante: Adelante
	ld hl,0e7eah		;9341   ; 0xE7EA paso adelante, en Y
	ld a,(0e7e6h)		;9344   ; 0xE7E6 Y en el calabozo
	sub (hl)			;9347
	ld (0ed50h),a		;9348   ; 0xED50 la Y
	ld e,a			;934b
	ld hl,0e7e8h		;934c   ; 0xE7E8 paso adelante, en X
	ld a,(0e7e5h)		;934f   ; 0xE7E5 X en el calabozo
	sub (hl)			;9352
	ld (0ed4fh),a		;9353   ; 0xED4F la X
	call 07645h		;9356   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	or a			;9359   ; que ha dicho?
	jp nz,paso_calabozo_si		;935a   ; paso_calabozo_si: Se mueve
	xor a			;935d   ; devuelve 0
	ret			;935e
paso_adelante:		; Adelante
	ld hl,0e7eah		;935f   ; 0xE7EA paso adelante, en Y
	ld a,(0e7e6h)		;9362   ; 0xE7E6 Y en el calabozo
	add a,(hl)			;9365
	ld (0ed50h),a		;9366   ; 0xED50 la Y
	ld e,a			;9369
	ld hl,0e7e8h		;936a   ; 0xE7E8 paso adelante, en X
	ld a,(0e7e5h)		;936d   ; 0xE7E5 X en el calabozo
	add a,(hl)			;9370
	ld (0ed4fh),a		;9371   ; 0xED4F la X
	call 07645h		;9374   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	or a			;9377   ; que ha dicho?
	jp nz,paso_calabozo_si		;9378   ; paso_calabozo_si: Se mueve
	xor a			;937b   ; devuelve 0
	ret			;937c
paso_calabozo_si:		; Se mueve
	ld a,(0ed4fh)		;937d   ; 0xED4F la X
	ld (0e7e5h),a		;9380   ; 0xE7E5 X en el calabozo
	ld a,(0ed50h)		;9383   ; 0xED50 la Y
	ld (0e7e6h),a		;9386   ; 0xE7E6 Y en el calabozo
	ld a,001h		;9389   ; devuelve 1
	ret			;938b
casilla_que_hace:		; Pinta la casilla en que se esta y lo que pasa en ella
	ld (0ed51h),a		;938c   ; 0xED51 la X
	ld hl,0ed52h		;938f   ; 0xED52 la Y
	ld (hl),e			;9392
	push bc			;9393
	call 07645h		;9394   ; 7: una fuente
	ld (0ed53h),a		;9397   ; 0xED53 la casilla
	pop bc			;939a
	cp 007h		;939b
	jp nz,que_hace_marca		;939d   ; que_hace_marca: Una marca
	ld a,c			;93a0   ; 6: una marca
	call fuente		;93a1   ; fuente: Una fuente
	ret			;93a4
que_hace_marca:		; Una marca
	cp 006h		;93a5
	jp nz,que_hace_tiempo		;93a7   ; que_hace_tiempo: El Rey del Tiempo
	ld a,c			;93aa
	call marca_calabozo		;93ab   ; marca_calabozo: Una marca
	ret			;93ae
que_hace_tiempo:		; El Rey del Tiempo: calabozo 1Ah, piso 8, X = 1, Y = 1
	ld a,(0e113h)		;93af   ; 0xE113 lugar
	cp 01ah		;93b2   ; compara con 26
	jp nz,que_hace_vista		;93b4   ; que_hace_vista: La vista normal
	ld a,(0e7e3h)		;93b7   ; 0xE7E3 piso del calabozo
	cp 007h		;93ba   ; compara con 7
	jp nz,que_hace_vista		;93bc   ; que_hace_vista: La vista normal
	ld a,(0e7e5h)		;93bf   ; 0xE7E5 X en el calabozo
	dec a			;93c2   ; era 1?
	jp nz,que_hace_vista		;93c3   ; que_hace_vista: La vista normal
	ld a,(0e7e6h)		;93c6   ; 0xE7E6 Y en el calabozo
	dec a			;93c9   ; era 1?
	jp nz,que_hace_vista		;93ca   ; que_hace_vista: La vista normal
	ld a,c			;93cd
	call rey_del_tiempo		;93ce   ; rey_del_tiempo: El Rey del Tiempo dice el orden de las tablillas
	ret			;93d1
que_hace_vista:		; La vista normal
	ld a,003h		;93d2
	push bc			;93d4
	call 07a3ch		;93d5   ; b01 pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld a,001h		;93d8
	call 07ba8h		;93da   ; b01 pon_colores: De golpe
	ld c,0e2h		;93dd
	ld de,00100h		;93df   ; a oscuras
	ld hl,0e6c5h		;93e2   ; 0xE6C5 las casillas que se ven
	call 044c8h		;93e5   ; borra_ram: DE bytes desde HL con C
	ld a,(0ed52h)		;93e8   ; 0xED52 la Y
	ld e,a			;93eb
	push af			;93ec
	ld a,(0ed51h)		;93ed   ; 0xED51 la X
	ld (0ed51h),a		;93f0   ; 0xED51 la X
	call lado_izq_1		;93f3   ; lo de los lados, del fondo hacia aqui
	pop de			;93f6
	ld e,d			;93f7
	ld a,(0ed51h)		;93f8   ; 0xED51 la X
	push de			;93fb
	ld (0ed51h),a		;93fc   ; 0xED51 la X
	call lado_der_1		;93ff   ; lado_der_1: El derecho, a una
	pop de			;9402
	ld a,(0ed51h)		;9403   ; 0xED51 la X
	push de			;9406
	ld (0ed51h),a		;9407   ; 0xED51 la X
	call pinta_frente		;940a   ; pinta_frente: Lo de enfrente
	pop de			;940d
	ld a,(0ed51h)		;940e   ; 0xED51 la X
	call pinta_escaleras		;9411   ; las escaleras y los cofres
	ld a,003h		;9414
	call 05fa6h		;9416   ; pon_letras: Pone el juego de letras del sitio A, si no estaba
	call saca_vista		;9419   ; saca_vista: Las 16 x 16 letras de la vista, a la pantalla
	dec sp			;941c   ; a la pantalla
	pop af			;941d   ; recupera un solo byte
	inc sp			;941e
	or a			;941f
	ret z			;9420
	ld a,(0ed53h)		;9421   ; 0xED53 la casilla
	cp 008h		;9424   ; compara con 8
	jp c,que_hace_lee		;9426   ; que_hace_lee: C
	cp 00bh		;9429   ; si se acaba de llegar
	jp c,que_hace_ya		;942b   ; que_hace_ya: Lo que pasa
que_hace_lee:		; C: tambien
	cp 00ch		;942e
	ret nz			;9430
que_hace_ya:		; Lo que pasa
	push af			;9431
	call vista_y_rotulo		;9432   ; vista_y_rotulo: La vista a la otra pagina, con el rotulo y los numeros
	pop af			;9435
	cp 008h		;9436
	jp nz,que_hace_viento		;9438   ; que_hace_viento: El viento
	call 05771h		;943b   ; 8: un letrero
	jp que_hace_fin		;943e   ; que_hace_fin: Vuelve la vista
que_hace_viento:		; El viento
	cp 009h		;9441
	jp nz,que_hace_gremlins		;9443   ; que_hace_gremlins: Los gremlins
	call viento		;9446   ; 9: el viento
	jp que_hace_fin		;9449   ; que_hace_fin: Vuelve la vista
que_hace_gremlins:		; Los gremlins
	cp 00ah		;944c
	jp nz,que_hace_trampa		;944e   ; que_hace_trampa: La trampa
	call gremlins		;9451   ; 0Ah: los gremlins
	jp que_hace_fin		;9454   ; que_hace_fin: Vuelve la vista
que_hace_trampa:		; La trampa
	cp 00ch		;9457
	jp nz,que_hace_fin		;9459   ; que_hace_fin: Vuelve la vista
	ld hl,0e12ah		;945c   ; 0Ch: una trampa
	call 073edh		;945f   ; b01 trampa: Cae en una trampa
	call 07692h		;9462   ; b01 vacia_calabozo: La que se pisa, a 0Dh
que_hace_fin:		; Vuelve la vista
	call vuelve_vista		;9465   ; vuelve_vista: Borra la pagina de los mensajes y ensena la vista
	ret			;9468
saca_vista:		; Las 16 x 16 letras de la vista, a la pantalla
	ld hl,01803h		;9469
	xor a			;946c
saca_vista_fila:		; Una fila
	cp 010h		;946d
	ret nc			;946f
	ld bc,00020h		;9470
	add hl,bc			;9473
	ld e,l			;9474   ; DE = HL
	ld d,h			;9475
	push hl			;9476
	ld l,a			;9477
	ld h,000h		;9478   ; el indice, en 16 bits
	add hl,hl			;947a   ; x2
	add hl,hl			;947b   ; x4
	add hl,hl			;947c   ; x8
	add hl,hl			;947d   ; x16
	ld bc,0e6c5h		;947e   ; 0xE6C5 las casillas que se ven
	add hl,bc			;9481
	ld c,010h		;9482
	push af			;9484
	call 04392h		;9485   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop af			;9488
	inc a			;9489
	pop hl			;948a
	jp saca_vista_fila		;948b   ; saca_vista_fila: Una fila

; ----------------------------------------------------------------------
; DATOS t_fuentes: Las cuatro fuentes: mensaje y rutina de b01
;   0x948e..0x949a  (12 bytes)
DATA_t_fuentes:
	defb 03ah,0d7h,072h	; 948e
	defb 03dh,04fh,073h	; 9491
	defb 03ch,02ch,073h	; 9494
	defb 03bh,060h,073h	; 9497

; ======================================================================
; CODIGO 0x949a..0x9501  (103 bytes)
; ======================================================================


fuente:		; Una fuente: quien bebe, y que le pasa
	push af			;949a
	ld a,009h		;949b
	call 05fa6h		;949d   ; pon_letras: Pone el juego de letras del sitio A, si no estaba
	call 05e44h		;94a0   ; trae_escena_fuente: Las de una fuente
	call saca_vista		;94a3   ; saca_vista: Las 16 x 16 letras de la vista, a la pantalla
	call paleta_vista		;94a6   ; paleta_vista: La paleta de la vista, con toda la luz
	pop af			;94a9
	or a			;94aa
	ret z			;94ab
	ld a,001h		;94ac
	call 07ba8h		;94ae   ; b01 pon_colores: De golpe
	call vista_y_rotulo		;94b1   ; vista_y_rotulo: La vista a la otra pagina, con el rotulo y los numeros
	ld e,039h		;94b4   ; mensaje 39: Aquí hay una fuente. ¿Quién bebe?
	xor a			;94b6
	call 057beh		;94b7   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld a,001h		;94ba
	call quien		;94bc   ; quien: Quien lo hace? A = 1, que este vivo
	cp 0ffh		;94bf   ; compara con 255
	jp z,fuente_fin		;94c1   ; fuente_fin: Vuelve la vista
	ld (0ed56h),a		;94c4   ; 0xED56 quien bebe
	call 0a2cdh		;94c7   ; b03 que_fuente: Cual de las cuatro fuentes es esta
	ld l,a			;94ca
	ld h,000h		;94cb   ; el indice, en 16 bits
	ld c,l			;94cd   ; BC = HL
	ld b,h			;94ce
	add hl,hl			;94cf   ; x2: dos bytes por entrada
	add hl,bc			;94d0
	ld bc,0948eh		;94d1   ; tabla t_fuentes
	add hl,bc			;94d4   ; la entrada que toca
	ld a,(hl)			;94d5   ; lo que pone la tabla
	ld e,a			;94d6
	xor a			;94d7
	ld (0ed54h),hl		;94d8   ; 0xED54 la fuente
	call di_y_espera		;94db   ; di_y_espera: Dice el mensaje E y espera un boton
	ld hl,fuente_fin		;94de
	push hl			;94e1
	ld hl,(0ed54h)		;94e2   ; 0xED54 la fuente
	inc hl			;94e5
	ld c,(hl)			;94e6   ; la palabra, en BC
	inc hl			;94e7
	ld b,(hl)			;94e8
	push bc			;94e9
	ld hl,(0ed56h)		;94ea   ; 0xED56 quien bebe
	ld h,000h		;94ed
	ld c,l			;94ef
	ld b,h			;94f0
	add hl,hl			;94f1   ; x2
	add hl,hl			;94f2   ; x4
	add hl,hl			;94f3   ; x8
	add hl,hl			;94f4   ; x16
	add hl,hl			;94f5   ; x32
	add hl,hl			;94f6   ; x64
	add hl,bc			;94f7   ; x65: la ficha de un personaje
	ld bc,0e12ah		;94f8   ; 0xE12A personaje 1
	add hl,bc			;94fb   ; el que toca
	ret			;94fc
fuente_fin:		; Vuelve la vista
	call vuelve_vista		;94fd   ; vuelve_vista: Borra la pagina de los mensajes y ensena la vista
	ret			;9500

; ----------------------------------------------------------------------
; DATOS t_marcas_calabozo: Las cuatro marcas: letra del dibujo, mensaje y su
;   bit
;   0x9501..0x950d  (12 bytes)
DATA_t_marcas_calabozo:
	defb 028h,040h,008h	; 9501
	defb 032h,041h,002h	; 9504
	defb 024h,03fh,001h	; 9507
	defb 020h,037h,004h	; 950a

; ======================================================================
; CODIGO 0x950d..0x99e3  (1238 bytes)
; ======================================================================


marca_calabozo:		; Una marca: quien pone el brazo, 50 puntos de vida menos y su bit
	push af			;950d
	ld a,008h		;950e
	call 05fa6h		;9510   ; pon_letras: Pone el juego de letras del sitio A, si no estaba
	call 05e2ch		;9513   ; trae_escena_marca: Las 256 letras de la vista de una marca
	call 0a2b1h		;9516   ; b03 que_marca: Cual de las cuatro marcas es esta
	ld l,a			;9519
	ld h,000h		;951a   ; el indice, en 16 bits
	ld c,l			;951c   ; BC = HL
	ld b,h			;951d
	add hl,hl			;951e   ; x2: dos bytes por entrada
	add hl,bc			;951f
	ld bc,09501h		;9520   ; tabla t_marcas_calabozo
	add hl,bc			;9523   ; la entrada que toca
	ld (0ed57h),hl		;9524   ; 0xED57 la marca
	ld a,(hl)			;9527
	ld (0e76ch),a		;9528   ; 0xE76C la vista: fila 10, columna 7
	inc a			;952b
	ld (0e76dh),a		;952c   ; 0xE76D la vista: fila 10, columna 8
	inc a			;952f
	ld (0e77ch),a		;9530   ; 0xE77C la vista: fila 11, columna 7
	inc a			;9533
	ld (0e77dh),a		;9534   ; 0xE77D la vista: fila 11, columna 8
	call saca_vista		;9537   ; el dibujo de esa marca
	call paleta_vista		;953a   ; paleta_vista: La paleta de la vista, con toda la luz
	pop af			;953d
	or a			;953e
	ret z			;953f
	ld a,001h		;9540
	call 07ba8h		;9542   ; b01 pon_colores: De golpe
	call vista_y_rotulo		;9545   ; vista_y_rotulo: La vista a la otra pagina, con el rotulo y los numeros
	ld hl,(0ed57h)		;9548   ; 0xED57 la marca
	push hl			;954b
	inc hl			;954c
	ld e,(hl)			;954d
	xor a			;954e
	call 057beh		;954f   ; dice: El mensaje E de la tabla A en la ventana de abajo
	ld a,001h		;9552
	call quien		;9554   ; quien: Quien lo hace? A = 1, que este vivo
	pop bc			;9557
	cp 0ffh		;9558   ; FFh: no hay, o se acaba
	jp z,marca_fin		;955a   ; marca_fin: Vuelve la vista
	push hl			;955d
	ld l,c			;955e   ; HL = BC
	ld h,b			;955f
	ld (0ed57h),hl		;9560   ; 0xED57 la marca
	pop hl			;9563
	ld e,038h		;9564   ; mensaje 38: Al apretar el brazo contra la marca, la señal se ha quedado grabada en él.
	push af			;9566
	xor a			;9567
	call di_y_espera		;9568   ; di_y_espera: Dice el mensaje E y espera un boton
	pop hl			;956b
	ld l,h			;956c
	ld h,000h		;956d   ; el indice, en 16 bits
	ld c,l			;956f
	ld b,h			;9570
	add hl,hl			;9571   ; x2
	add hl,hl			;9572   ; x4
	add hl,hl			;9573   ; x8
	add hl,hl			;9574   ; x16
	add hl,hl			;9575   ; x32
	add hl,hl			;9576   ; x64
	add hl,bc			;9577   ; x65: la ficha de un personaje
	ld bc,0e12ah		;9578   ; 0xE12A personaje 1
	add hl,bc			;957b   ; el que toca
	push hl			;957c
	ld bc,0003eh		;957d   ; ficha +0x3E: marcas
	add hl,bc			;9580   ; donde esta ese dato
	push hl			;9581
	ld a,(hl)			;9582
	ld hl,(0ed57h)		;9583   ; 0xED57 la marca
	ld c,l			;9586   ; BC = HL
	ld b,h			;9587
	ld hl,00002h		;9588
	add hl,bc			;958b
	or (hl)			;958c
	pop hl			;958d
	ld (hl),a			;958e
	pop hl			;958f
	ld de,00032h		;9590
	call 072f6h		;9593   ; b01 quita_vida: Quita DE a la vida de HL
	ld e,022h		;9596   ; mensaje 22: {nombre} ha recibido {cosa} de daño.
	push af			;9598
	xor a			;9599
	call di_y_espera		;959a   ; di_y_espera: Dice el mensaje E y espera un boton
	pop af			;959d
	or a			;959e
	jp z,marca_fin		;959f   ; marca_fin: Vuelve la vista
	ld e,029h		;95a2   ; mensaje 29: {nombre} ha muerto.
	xor a			;95a4   ; la tiene, si no se muere
	call di_y_espera		;95a5   ; di_y_espera: Dice el mensaje E y espera un boton
marca_fin:		; Vuelve la vista
	call vuelve_vista		;95a8   ; vuelve_vista: Borra la pagina de los mensajes y ensena la vista
	ret			;95ab
rey_del_tiempo:		; El Rey del Tiempo dice el orden de las tablillas
	push af			;95ac
	ld a,00ah		;95ad
	call 05fa6h		;95af   ; pon_letras: Pone el juego de letras del sitio A, si no estaba
	call 05e5ch		;95b2   ; trae_escena_tiempo: Las del Rey del Tiempo
	call saca_vista		;95b5   ; saca_vista: Las 16 x 16 letras de la vista, a la pantalla
	call paleta_vista		;95b8   ; paleta_vista: La paleta de la vista, con toda la luz
	pop af			;95bb
	or a			;95bc
	ret z			;95bd
	ld a,001h		;95be
	call 07ba8h		;95c0   ; b01 pon_colores: De golpe
	ld a,002h		;95c3   ; 2 veces
	call destello		;95c5   ; destello: La pantalla se pone blanca A veces
	call vista_y_rotulo		;95c8   ; vista_y_rotulo: La vista a la otra pagina, con el rotulo y los numeros
	ld e,059h		;95cb   ; mensaje 59: Ha aparecido el Rey del Tiempo. «¡Valientes! Bien habéis hecho en llegar hasta aquí. En honor a vues
	xor a			;95cd
	call di_y_espera		;95ce   ; di_y_espera: Dice el mensaje E y espera un boton
	call vuelve_vista		;95d1   ; vuelve_vista: Borra la pagina de los mensajes y ensena la vista
	ret			;95d4
paleta_vista:		; La paleta de la vista, con toda la luz
	ld bc,00020h		;95d5
	ld de,0e276h		;95d8   ; 0xE276 la paleta del sitio
	ld hl,07a9bh		;95db   ; tabla pal_vista
	call 044aeh		;95de   ; copia: LDIR
	ret			;95e1
viento:		; El viento apaga la luz
	xor a			;95e2
	call 07abbh		;95e3   ; b01 luz: Los colores de la vista con A de luz
	xor a			;95e6
	ld (0e7ech),a		;95e7   ; 0xE7EC pasos que queda de luz
	ld e,033h		;95ea   ; mensaje 33: Un viento tibio os ha acariciado la cara.
	xor a			;95ec
	call di_y_espera		;95ed   ; di_y_espera: Dice el mensaje E y espera un boton
	ret			;95f0
gremlins:		; Los gremlins le roban 100 raciones a uno, y se van
	call 041a8h		;95f1   ; azar: Un byte al azar
	and 003h		;95f4
	ld l,a			;95f6
	ld h,000h		;95f7   ; el indice, en 16 bits
	ld c,l			;95f9
	ld b,h			;95fa
	add hl,hl			;95fb   ; x2
	add hl,hl			;95fc   ; x4
	add hl,hl			;95fd   ; x8
	add hl,hl			;95fe   ; x16
	add hl,hl			;95ff   ; x32
	add hl,hl			;9600   ; x64
	add hl,bc			;9601   ; x65: la ficha de un personaje
	ld bc,0e12ah		;9602   ; 0xE12A personaje 1
	add hl,bc			;9605   ; el que toca
	ld (0e91ah),hl		;9606   ; 0xE91A a que nombre apunta F3h
	ld de,0ff9ch		;9609   ; 0xFF9C
	call suma_comida		;960c   ; suma_comida: Suma DE a la comida de HL, entre 0 y 9999
	call 07692h		;960f   ; b01 vacia_calabozo: La que se pisa, a 0Dh
	ld e,036h		;9612   ; mensaje 36: ¡Un gremlin! Le ha robado la comida a {nombre}.
	xor a			;9614
	call di_y_espera		;9615   ; di_y_espera: Dice el mensaje E y espera un boton
	ret			;9618
pinta_escaleras:		; Las escaleras y los cofres que se ven
	ld (0ed59h),a		;9619   ; 0xED59 X en el calabozo
	push af			;961c
	ld a,e			;961d
	ld (0ed5ah),a		;961e   ; lo que hay aqui
	pop af			;9621
	push af			;9622
	push de			;9623
	call 07645h		;9624   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	push af			;9627
	cp 003h		;9628
	jp nc,escaleras_cofre		;962a   ; pared
	call 0a05dh		;962d   ; b03 dib_pared_encima: Se esta dentro de una pared
	jp escaleras_aqui		;9630   ; escaleras_aqui: Aqui
escaleras_cofre:		; Un cofre
	cp 00bh		;9633
	jp nz,escaleras_aqui		;9635   ; escaleras_aqui: Aqui
	call 0a07dh		;9638   ; un cofre
escaleras_aqui:		; Aqui
	pop hl			;963b
	ld l,h			;963c
	ld a,l			;963d
	sub 003h		;963e
	pop de			;9640
	pop bc			;9641
	ld c,b			;9642   ; 3, 4 y 5: escaleras
	cp 003h		;9643
	jp nc,escaleras_1		;9645   ; escaleras_1: Una casilla mas alla
	ld a,l			;9648
	and 001h		;9649
	push bc			;964b
	push de			;964c
	ld h,l			;964d
	push hl			;964e
	or a			;964f
	jp z,escaleras_baja		;9650   ; escaleras_baja: La que baja
	ld a,(0e7eah)		;9653   ; 0xE7EA paso adelante, en Y
	add a,e			;9656
	ld e,a			;9657
	ld a,(0e7e8h)		;9658   ; 0xE7E8 paso adelante, en X
	add a,c			;965b
	call 07645h		;965c   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;965f   ; compara con 3
	jp nc,escaleras_no_1		;9661   ; escaleras_no_1: No tapa
	ld a,001h		;9664
	jp escaleras_sube		;9666   ; escaleras_sube: La que sube
escaleras_no_1:		; No tapa
	xor a			;9669
escaleras_sube:		; La que sube
	call 0a0a2h		;966a   ; b03 dib_sube_0: La escalera que sube, en esta casilla
escaleras_baja:		; La que baja
	pop af			;966d
	pop de			;966e
	pop bc			;966f
	cp 004h		;9670
	jp c,escaleras_2		;9672   ; escaleras_2: Dos casillas mas alla
	ld a,(0e7eah)		;9675   ; 0xE7EA paso adelante, en Y
	add a,e			;9678
	ld e,a			;9679
	ld a,(0e7e8h)		;967a   ; 0xE7E8 paso adelante, en X
	add a,c			;967d
	call 07645h		;967e   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;9681   ; compara con 3
	jp nc,escaleras_no_2		;9683   ; escaleras_no_2: No tapa
	ld a,001h		;9686   ; y una casilla mas alla
	jp escaleras_baja_pon		;9688   ; escaleras_baja_pon: La pinta
escaleras_no_2:		; No tapa
	xor a			;968b
escaleras_baja_pon:		; La pinta
	call 0a122h		;968c   ; b03 dib_baja_0: La que baja, en esta casilla
	jp escaleras_2		;968f   ; escaleras_2: Dos casillas mas alla
escaleras_1:		; Una casilla mas alla
	ld a,(0e7eah)		;9692   ; 0xE7EA paso adelante, en Y
	add a,e			;9695
	ld e,a			;9696
	ld hl,0ed5ah		;9697   ; 0xED5A Y en el calabozo
	ld (hl),e			;969a
	ld a,(0e7e8h)		;969b   ; 0xE7E8 paso adelante, en X
	add a,c			;969e
	ld (0ed59h),a		;969f   ; 0xED59 X en el calabozo
	push af			;96a2
	push de			;96a3
	call 07645h		;96a4   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	ld l,a			;96a7
	ld a,l			;96a8
	sub 003h		;96a9
	pop de			;96ab
	pop bc			;96ac
	ld c,b			;96ad
	cp 003h		;96ae
	jp nc,escaleras_1_pared		;96b0   ; escaleras_1_pared: Pared
	ld a,l			;96b3
	and 001h		;96b4
	push bc			;96b6
	push de			;96b7
	ld h,l			;96b8
	push hl			;96b9
	or a			;96ba
	jp z,escaleras_1_baja		;96bb   ; escaleras_1_baja: La que baja
	ld a,(0e7eah)		;96be   ; 0xE7EA paso adelante, en Y
	add a,e			;96c1
	ld e,a			;96c2
	ld a,(0e7e8h)		;96c3   ; 0xE7E8 paso adelante, en X
	add a,c			;96c6
	call 07645h		;96c7   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;96ca   ; compara con 3
	jp nc,escaleras_no_3		;96cc   ; escaleras_no_3: No tapa
	ld a,001h		;96cf
	jp escaleras_1_sube		;96d1   ; escaleras_1_sube: La que sube
escaleras_no_3:		; No tapa
	xor a			;96d4
escaleras_1_sube:		; La que sube
	call 0a1a2h		;96d5   ; b03 dib_sube_1: La que sube, a una casilla
escaleras_1_baja:		; La que baja
	pop af			;96d8
	pop de			;96d9
	pop bc			;96da
	cp 004h		;96db
	jp c,escaleras_2		;96dd   ; escaleras_2: Dos casillas mas alla
	ld a,(0e7eah)		;96e0   ; 0xE7EA paso adelante, en Y
	add a,e			;96e3
	ld e,a			;96e4
	ld a,(0e7e8h)		;96e5   ; 0xE7E8 paso adelante, en X
	add a,c			;96e8
	call 07645h		;96e9   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;96ec   ; compara con 3
	jp nc,escaleras_no_4		;96ee   ; escaleras_no_4: No tapa
	ld a,001h		;96f1
	jp escaleras_1_baja_pon		;96f3   ; escaleras_1_baja_pon: La pinta
escaleras_no_4:		; No tapa
	xor a			;96f6
escaleras_1_baja_pon:		; La pinta
	call 0a1dch		;96f7   ; b03 dib_baja_1: La que baja, a una casilla
	jp escaleras_2		;96fa   ; escaleras_2: Dos casillas mas alla
escaleras_1_pared:		; Pared
	ld a,l			;96fd
	cp 003h		;96fe
	ret c			;9700
escaleras_2:		; Dos casillas mas alla
	ld a,(0e7eah)		;9701   ; 0xE7EA paso adelante, en Y
	ld hl,(0ed5ah)		;9704   ; 0xED5A Y en el calabozo
	add a,l			;9707
	ld e,a			;9708
	ld a,(0e7e8h)		;9709   ; 0xE7E8 paso adelante, en X
	ld hl,(0ed59h)		;970c   ; 0xED59 X en el calabozo
	add a,l			;970f
	call 07645h		;9710   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	ld (0ed5bh),a		;9713   ; 0xED5B la casilla
	sub 003h		;9716
	cp 003h		;9718
	ret nc			;971a
	ld a,(0ed5bh)		;971b   ; 0xED5B la casilla
	push af			;971e
	and 001h		;971f
	jp z,escaleras_2_baja		;9721   ; escaleras_2_baja: La que baja
	call 0a216h		;9724   ; b03 dib_sube_2: La que sube, a dos casillas
escaleras_2_baja:		; La que baja
	pop af			;9727
	cp 004h		;9728
	ret c			;972a
	call 0a227h		;972b   ; b03 dib_baja_2: La que baja, a dos casillas
	ret			;972e
pinta_frente:		; Lo de enfrente: a una casilla, a dos y a tres
	ld l,a			;972f
	ld a,(0e7eah)		;9730   ; 0xE7EA paso adelante, en Y
	add a,e			;9733
	ld e,a			;9734
	ld a,(0e7e8h)		;9735   ; 0xE7E8 paso adelante, en X
	add a,l			;9738
	ld (0ed5ch),a		;9739   ; 0xED5C la X
	push de			;973c
	call 07645h		;973d   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop de			;9740
	cp 001h		;9741
	jp nz,frente_pared		;9743   ; 1: una puerta
	call dib_puerta_1		;9746   ; dib_puerta_1: Puerta de frente, pegada
	ret			;9749
frente_pared:		; Pared
	cp 003h		;974a
	jp nc,frente_2		;974c   ; frente_2: A dos casillas, con los lados
	call dib_pared_1		;974f   ; dib_pared_1: Pared de frente, pegada
	ret			;9752
frente_2:		; A dos casillas, con los lados
	ld a,(0ed5ch)		;9753   ; 0xED5C la X
	push de			;9756
	ld (0ed5ch),a		;9757   ; 0xED5C la X
	call lado_izq_2		;975a   ; lado_izq_2: El lado izquierdo, a dos casillas
	pop de			;975d
	ld a,(0ed5ch)		;975e   ; 0xED5C la X
	push de			;9761
	ld (0ed5ch),a		;9762   ; 0xED5C la X
	call lado_der_2		;9765   ; lado_der_2: El derecho, a dos casillas
	ld a,(0e7eah)		;9768   ; 0xE7EA paso adelante, en Y
	pop de			;976b
	add a,e			;976c
	ld e,a			;976d
	ld a,(0e7e8h)		;976e   ; 0xE7E8 paso adelante, en X
	ld hl,(0ed5ch)		;9771   ; 0xED5C la X
	add a,l			;9774
	ld (0ed5ch),a		;9775   ; 0xED5C la X
	push de			;9778
	call 07645h		;9779   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop de			;977c
	cp 001h		;977d
	jp nz,frente_2_pared		;977f   ; frente_2_pared: Pared
	call dib_puerta_2		;9782   ; dib_puerta_2: Puerta de frente, a dos casillas
	ret			;9785
frente_2_pared:		; Pared
	cp 003h		;9786
	jp nc,frente_3		;9788   ; frente_3: A tres
	call dib_pared_2		;978b   ; dib_pared_2: Pared de frente, a dos casillas
	ret			;978e
frente_3:		; A tres
	ld a,(0ed5ch)		;978f   ; 0xED5C la X
	push de			;9792
	ld (0ed5ch),a		;9793   ; 0xED5C la X
	call lado_izq_3		;9796   ; lado_izq_3: El izquierdo, a tres
	pop de			;9799
	ld a,(0ed5ch)		;979a   ; 0xED5C la X
	call lado_der_3		;979d   ; lado_der_3: El derecho, a tres
	ret			;97a0
lado_izq_2:		; El lado izquierdo, a dos casillas
	ld l,a			;97a1
	ld a,(0e7ebh)		;97a2   ; 0xE7EB a la izquierda, en Y
	add a,e			;97a5
	ld e,a			;97a6
	ld a,(0e7e9h)		;97a7   ; 0xE7E9 a la izquierda, en X
	add a,l			;97aa
	push af			;97ab
	push de			;97ac
	call 07645h		;97ad   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop de			;97b0
	pop hl			;97b1
	ld l,h			;97b2
	cp 001h		;97b3
	jp nz,lado_izq_2_pared		;97b5   ; lado_izq_2_pared: Pared
	call dib_puerta_izq_2		;97b8   ; dib_puerta_izq_2: Puerta a la izquierda, a dos casillas
	ret			;97bb
lado_izq_2_pared:		; Pared
	cp 003h		;97bc
	jp nc,lado_izq_2_hueco		;97be   ; lado_izq_2_hueco: Hueco
	call dib_lado_izq_2		;97c1   ; dib_lado_izq_2: Pared izquierda, a dos casillas
	ret			;97c4
lado_izq_2_hueco:		; Hueco: lo que se ve detras
	ld a,(0e7eah)		;97c5   ; 0xE7EA paso adelante, en Y
	add a,e			;97c8
	ld e,a			;97c9
	ld a,(0e7e8h)		;97ca   ; 0xE7E8 paso adelante, en X
	add a,l			;97cd
	push af			;97ce
	push de			;97cf
	call 07645h		;97d0   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop de			;97d3
	pop hl			;97d4
	ld l,h			;97d5
	cp 003h		;97d6
	jp nc,lado_izq_2_fondo		;97d8   ; lado_izq_2_fondo: Mas al fondo
	call dib_hueco_izq_2		;97db   ; dib_hueco_izq_2: Pasillo a la izquierda, a dos casillas
	ret			;97de
lado_izq_2_fondo:		; Mas al fondo
	ld a,(0e7ebh)		;97df   ; 0xE7EB a la izquierda, en Y
	add a,e			;97e2
	ld e,a			;97e3
	ld a,(0e7e9h)		;97e4   ; 0xE7E9 a la izquierda, en X
	add a,l			;97e7
	call 07645h		;97e8   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;97eb   ; compara con 3
	ret nc			;97ed
	call dib_fondo_izq_2		;97ee   ; dib_fondo_izq_2: Lo que se ve al fondo por la izquierda
	ret			;97f1
lado_der_2:		; El derecho, a dos casillas
	ld (0ed5dh),a		;97f2   ; 0xED5D la X
	ld a,e			;97f5
	ld hl,0e7ebh		;97f6   ; 0xE7EB a la izquierda, en Y
	sub (hl)			;97f9
	ld e,a			;97fa
	push af			;97fb
	ld a,(0ed5dh)		;97fc   ; 0xED5D la X
	ld hl,0e7e9h		;97ff   ; 0xE7E9 a la izquierda, en X
	sub (hl)			;9802
	ld (0ed5dh),a		;9803   ; 0xED5D la X
	call 07645h		;9806   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop hl			;9809
	ld l,h			;980a
	push af			;980b
	ld a,(0ed5dh)		;980c   ; 0xED5D la X
	ld e,a			;980f
	pop af			;9810
	cp 001h		;9811
	jp nz,lado_der_2_pared		;9813   ; lado_der_2_pared: Pared
	call dib_puerta_der_2		;9816   ; dib_puerta_der_2: Puerta a la derecha, a dos casillas
	ret			;9819
lado_der_2_pared:		; Pared
	cp 003h		;981a
	jp nc,lado_der_2_hueco		;981c   ; lado_der_2_hueco: Hueco
	call dib_lado_der_2		;981f   ; dib_lado_der_2: Pared derecha, a dos casillas
	ret			;9822
lado_der_2_hueco:		; Hueco
	ld a,e			;9823
	ld (0ed5dh),a		;9824   ; 0xED5D la X
	ld a,(0e7eah)		;9827   ; 0xE7EA paso adelante, en Y
	add a,l			;982a
	ld (0ed5eh),a		;982b   ; 0xED5E la Y
	ld e,a			;982e
	push de			;982f
	ld a,(0e7e8h)		;9830   ; 0xE7E8 paso adelante, en X
	ld hl,0ed5dh		;9833   ; 0xED5D la X
	ld e,(hl)			;9836
	add a,e			;9837
	ld (0ed5dh),a		;9838   ; 0xED5D la X
	pop de			;983b
	call 07645h		;983c   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;983f   ; compara con 3
	jp nc,lado_der_2_fondo		;9841   ; lado_der_2_fondo: Mas al fondo
	call dib_hueco_der_2		;9844   ; dib_hueco_der_2: Pasillo a la derecha
	ret			;9847
lado_der_2_fondo:		; Mas al fondo
	ld a,(0ed5eh)		;9848   ; 0xED5E la Y
	ld hl,0e7ebh		;984b   ; 0xE7EB a la izquierda, en Y
	sub (hl)			;984e
	ld e,a			;984f
	ld a,(0ed5dh)		;9850   ; 0xED5D la X
	ld hl,0e7e9h		;9853   ; 0xE7E9 a la izquierda, en X
	sub (hl)			;9856
	call 07645h		;9857   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;985a   ; compara con 3
	ret nc			;985c
	call dib_fondo_der_2		;985d   ; dib_fondo_der_2: Y por la derecha
	ret			;9860
lado_izq_3:		; El izquierdo, a tres
	ld l,a			;9861
	ld a,(0e7ebh)		;9862   ; 0xE7EB a la izquierda, en Y
	add a,e			;9865
	ld e,a			;9866
	ld a,(0e7e9h)		;9867   ; 0xE7E9 a la izquierda, en X
	add a,l			;986a
	push af			;986b
	push de			;986c
	call 07645h		;986d   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop de			;9870
	pop hl			;9871
	ld l,h			;9872
	cp 001h		;9873
	jp nz,lado_izq_3_pared		;9875   ; lado_izq_3_pared: Pared
	call dib_puerta_izq_3		;9878   ; dib_puerta_izq_3: Puerta a la izquierda, a tres
	ret			;987b
lado_izq_3_pared:		; Pared
	cp 003h		;987c
	jp nc,lado_izq_3_hueco		;987e   ; lado_izq_3_hueco: Hueco
	call dib_lado_izq_3		;9881   ; dib_lado_izq_3: Pared izquierda, a tres casillas
	ret			;9884
lado_izq_3_hueco:		; Hueco
	ld a,(0e7ebh)		;9885   ; 0xE7EB a la izquierda, en Y
	add a,e			;9888
	ld e,a			;9889
	ld a,(0e7e9h)		;988a   ; 0xE7E9 a la izquierda, en X
	add a,l			;988d
	call 07645h		;988e   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;9891   ; compara con 3
	ret nc			;9893
	call 0a033h		;9894   ; b03 dib_fondo_izq_3: Lo ultimo que se ve al fondo por la izquierda
	ret			;9897
lado_der_3:		; El derecho, a tres
	push af			;9898
	ld a,e			;9899
	ld hl,0e7ebh		;989a   ; 0xE7EB a la izquierda, en Y
	sub (hl)			;989d
	ld (0ed60h),a		;989e   ; 0xED60 la Y
	ld e,a			;98a1
	pop af			;98a2
	ld hl,0e7e9h		;98a3   ; 0xE7E9 a la izquierda, en X
	sub (hl)			;98a6
	ld (0ed5fh),a		;98a7   ; 0xED5F la X
	call 07645h		;98aa   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 001h		;98ad   ; compara con 1
	jp nz,lado_der_3_pared		;98af   ; lado_der_3_pared: Pared
	call 0a000h		;98b2   ; b03 dib_puerta_der_3: Puerta a la derecha, a tres casillas
	ret			;98b5
lado_der_3_pared:		; Pared
	cp 003h		;98b6
	jp nc,lado_der_3_hueco		;98b8   ; lado_der_3_hueco: Hueco
	call dib_lado_der_3		;98bb   ; dib_lado_der_3: Pared derecha, a tres
	ret			;98be
lado_der_3_hueco:		; Hueco
	ld a,(0ed60h)		;98bf   ; 0xED60 la Y
	ld hl,0e7ebh		;98c2   ; 0xE7EB a la izquierda, en Y
	sub (hl)			;98c5
	ld e,a			;98c6
	ld a,(0ed5fh)		;98c7   ; 0xED5F la X
	ld hl,0e7e9h		;98ca   ; 0xE7E9 a la izquierda, en X
	sub (hl)			;98cd
	call 07645h		;98ce   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;98d1   ; compara con 3
	ret nc			;98d3
	call 0a048h		;98d4   ; b03 dib_fondo_der_3: Y por la derecha
	ret			;98d7
lado_izq_1:		; El izquierdo, a una
	ld l,a			;98d8
	ld a,(0e7ebh)		;98d9   ; 0xE7EB a la izquierda, en Y
	add a,e			;98dc
	ld e,a			;98dd
	ld a,(0e7e9h)		;98de   ; 0xE7E9 a la izquierda, en X
	add a,l			;98e1
	push af			;98e2
	push de			;98e3
	call 07645h		;98e4   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop de			;98e7
	pop hl			;98e8
	ld l,h			;98e9
	cp 001h		;98ea
	jp nz,lado_izq_1_pared		;98ec   ; lado_izq_1_pared: Pared
	call dib_puerta_izq_1		;98ef   ; dib_puerta_izq_1: Puerta a la izquierda
	ret			;98f2
lado_izq_1_pared:		; Pared
	cp 003h		;98f3
	jp nc,lado_izq_1_hueco		;98f5   ; lado_izq_1_hueco: Hueco
	call dib_lado_izq_1		;98f8   ; dib_lado_izq_1: Pared izquierda, a una casilla
	ret			;98fb
lado_izq_1_hueco:		; Hueco
	ld a,(0e7eah)		;98fc   ; 0xE7EA paso adelante, en Y
	add a,e			;98ff
	ld e,a			;9900
	ld a,(0e7e8h)		;9901   ; 0xE7E8 paso adelante, en X
	add a,l			;9904
	push af			;9905
	push de			;9906
	call 07645h		;9907   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop de			;990a
	pop hl			;990b
	ld l,h			;990c
	cp 003h		;990d
	jp nc,lado_izq_1_fondo		;990f   ; lado_izq_1_fondo: Mas alla
	xor a			;9912
	call dib_borde_1		;9913   ; dib_borde_1: El canto de la pared de al lado
	ret			;9916
lado_izq_1_fondo:		; Mas alla
	ld a,(0e7ebh)		;9917   ; 0xE7EB a la izquierda, en Y
	add a,e			;991a
	ld e,a			;991b
	ld a,(0e7e9h)		;991c   ; 0xE7E9 a la izquierda, en X
	add a,l			;991f
	push af			;9920
	push de			;9921
	call 07645h		;9922   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop de			;9925
	pop hl			;9926
	ld l,h			;9927
	cp 003h		;9928
	jp nc,lado_izq_1_lejos		;992a   ; lado_izq_1_lejos: Y al fondo
	call dib_hueco_izq_1		;992d   ; dib_hueco_izq_1: El pasillo de la izquierda
	ret			;9930
lado_izq_1_lejos:		; Y al fondo
	ld a,(0e7eah)		;9931   ; 0xE7EA paso adelante, en Y
	add a,e			;9934
	ld e,a			;9935
	ld a,(0e7e8h)		;9936   ; 0xE7E8 paso adelante, en X
	add a,l			;9939
	call 07645h		;993a   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;993d   ; compara con 3
	ret nc			;993f
	xor a			;9940
	call dib_borde_2		;9941   ; dib_borde_2: Lo mismo a dos casillas
	ret			;9944
lado_der_1:		; El derecho, a una
	ld (0ed61h),a		;9945   ; 0xED61 la X
	ld a,e			;9948
	ld hl,0e7ebh		;9949   ; 0xE7EB a la izquierda, en Y
	sub (hl)			;994c
	ld e,a			;994d
	push af			;994e
	ld a,(0ed61h)		;994f   ; 0xED61 la X
	ld hl,0e7e9h		;9952   ; 0xE7E9 a la izquierda, en X
	sub (hl)			;9955
	ld (0ed61h),a		;9956   ; 0xED61 la X
	call 07645h		;9959   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop hl			;995c
	ld l,h			;995d
	push af			;995e
	ld a,(0ed61h)		;995f   ; 0xED61 la X
	ld e,a			;9962
	pop af			;9963
	cp 001h		;9964
	jp nz,lado_der_1_pared		;9966   ; lado_der_1_pared: Pared
	call dib_puerta_der_1		;9969   ; dib_puerta_der_1: Puerta a la derecha
	ret			;996c
lado_der_1_pared:		; Pared
	cp 003h		;996d
	jp nc,lado_der_1_hueco		;996f   ; lado_der_1_hueco: Hueco
	call dib_lado_der_1		;9972   ; dib_lado_der_1: Pared derecha, a una casilla
	ret			;9975
lado_der_1_hueco:		; Hueco
	ld a,e			;9976
	ld (0ed61h),a		;9977   ; 0xED61 la X
	ld a,(0e7eah)		;997a   ; 0xE7EA paso adelante, en Y
	add a,l			;997d
	ld (0ed62h),a		;997e   ; 0xED62 la Y
	ld e,a			;9981
	push de			;9982
	ld a,(0e7e8h)		;9983   ; 0xE7E8 paso adelante, en X
	ld hl,0ed61h		;9986   ; 0xED61 la X
	ld e,(hl)			;9989
	add a,e			;998a
	ld (0ed61h),a		;998b   ; 0xED61 la X
	pop de			;998e
	call 07645h		;998f   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;9992   ; compara con 3
	jp nc,lado_der_1_fondo		;9994   ; lado_der_1_fondo: Mas alla
	ld a,001h		;9997
	call dib_borde_1		;9999   ; dib_borde_1: El canto de la pared de al lado
	ret			;999c
lado_der_1_fondo:		; Mas alla
	ld a,(0ed62h)		;999d   ; 0xED62 la Y
	ld hl,0e7ebh		;99a0   ; 0xE7EB a la izquierda, en Y
	sub (hl)			;99a3
	ld e,a			;99a4
	push af			;99a5
	ld a,(0ed61h)		;99a6   ; 0xED61 la X
	ld hl,0e7e9h		;99a9   ; 0xE7E9 a la izquierda, en X
	sub (hl)			;99ac
	ld (0ed61h),a		;99ad   ; 0xED61 la X
	call 07645h		;99b0   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	pop hl			;99b3
	ld l,h			;99b4
	push af			;99b5
	ld a,(0ed61h)		;99b6   ; 0xED61 la X
	ld e,a			;99b9
	pop af			;99ba
	cp 003h		;99bb
	jp nc,lado_der_1_lejos		;99bd   ; lado_der_1_lejos: Y al fondo
	call dib_hueco_der_1		;99c0   ; dib_hueco_der_1: El de la derecha
	ret			;99c3
lado_der_1_lejos:		; Y al fondo
	ld a,e			;99c4
	ld (0ed61h),a		;99c5   ; 0xED61 la X
	ld a,(0e7eah)		;99c8   ; 0xE7EA paso adelante, en Y
	add a,l			;99cb
	ld e,a			;99cc
	push de			;99cd
	ld a,(0e7e8h)		;99ce   ; 0xE7E8 paso adelante, en X
	ld hl,0ed61h		;99d1   ; 0xED61 la X
	ld e,(hl)			;99d4
	add a,e			;99d5
	pop de			;99d6
	call 07645h		;99d7   ; b01 casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 003h		;99da   ; compara con 3
	ret nc			;99dc
	ld a,001h		;99dd
	call dib_borde_2		;99df   ; dib_borde_2: Lo mismo a dos casillas
	ret			;99e2

; ----------------------------------------------------------------------
; DATOS t_ladrillo_12: Dos filas de ladrillo, de doce letras
;   0x99e3..0x99fb  (24 bytes)
DATA_t_ladrillo_12:
	defb 02bh,02ch,02bh,02ch,02bh,02ch,02bh,02ch,02bh,02ch,02bh,02ch,02dh,02eh,02dh,02eh	; 99e3  +,+,+,+,+,+,-.-.
	defb 02dh,02eh,02dh,02eh,02dh,02eh,02dh,02eh	; 99f3  -.-.-.-.

; ======================================================================
; CODIGO 0x99fb..0x9a2f  (52 bytes)
; ======================================================================


dib_pared_1:		; Pared de frente, pegada: 12 x 12 letras
	ld hl,0e6d7h		;99fb   ; 0xE6D7 la vista: fila 1, columna 2
	ld (0ed63h),hl		;99fe   ; 0xED63 destino
	ld a,006h		;9a01
dib_pared_1_fila:		; Dos filas
	ld hl,(0ed63h)		;9a03   ; 0xED63 destino
	ld bc,00010h		;9a06
	add hl,bc			;9a09
	ld e,l			;9a0a   ; DE = HL
	ld d,h			;9a0b
	push af			;9a0c
	push hl			;9a0d
	ld bc,0000ch		;9a0e
	ld hl,099e3h		;9a11   ; tabla t_ladrillo_12
	call 044aeh		;9a14   ; copia: LDIR
	pop hl			;9a17
	ld bc,00010h		;9a18
	add hl,bc			;9a1b
	ld (0ed63h),hl		;9a1c   ; 0xED63 destino
	ex de,hl			;9a1f
	ld bc,0000ch		;9a20
	ld hl,099efh		;9a23
	call 044aeh		;9a26   ; copia: LDIR
	pop af			;9a29
	dec a			;9a2a   ; era 1?
	jp nz,dib_pared_1_fila		;9a2b   ; dib_pared_1_fila: Dos filas
	ret			;9a2e

; ----------------------------------------------------------------------
; DATOS t_puerta_12: Las mismas con el hueco de la puerta
;   0x9a2f..0x9a47  (24 bytes)
DATA_t_puerta_12:
	defb 02bh,02ch,089h,089h,089h,089h,089h,089h,089h,089h,02bh,02ch,02dh,02eh,089h,089h	; 9a2f  +,........+,-...
	defb 089h,089h,089h,089h,089h,089h,02dh,02eh	; 9a3f  ......-.

; ======================================================================
; CODIGO 0x9a47..0x9a98  (81 bytes)
; ======================================================================


dib_puerta_1:		; Puerta de frente, pegada
	ld bc,0000ch		;9a47
	ld de,0e6e7h		;9a4a   ; 0xE6E7 la vista: fila 2, columna 2
	ld hl,099e3h		;9a4d   ; tabla t_ladrillo_12
	call 044aeh		;9a50   ; copia: LDIR
	ld bc,0000ch		;9a53
	ld de,0e6f7h		;9a56   ; 0xE6F7 la vista: fila 3, columna 2
	ld hl,099efh		;9a59
	call 044aeh		;9a5c   ; copia: LDIR
	ld hl,0e6f7h		;9a5f   ; 0xE6F7 la vista: fila 3, columna 2
	ld (0ed65h),hl		;9a62   ; 0xED65 destino
	ld a,005h		;9a65
dib_puerta_1_fila:		; Dos filas
	ld hl,(0ed65h)		;9a67   ; 0xED65 destino
	ld bc,00010h		;9a6a
	add hl,bc			;9a6d
	ld e,l			;9a6e   ; DE = HL
	ld d,h			;9a6f
	push af			;9a70
	push hl			;9a71
	ld bc,0000ch		;9a72
	ld hl,09a2fh		;9a75   ; tabla t_puerta_12
	call 044aeh		;9a78   ; copia: LDIR
	pop hl			;9a7b
	ld bc,00010h		;9a7c
	add hl,bc			;9a7f
	ld (0ed65h),hl		;9a80   ; 0xED65 destino
	ex de,hl			;9a83
	ld bc,0000ch		;9a84
	ld hl,09a3bh		;9a87
	call 044aeh		;9a8a   ; copia: LDIR
	pop af			;9a8d
	dec a			;9a8e   ; era 1?
	jp nz,dib_puerta_1_fila		;9a8f   ; dib_puerta_1_fila: Dos filas
	ld a,087h		;9a92
	ld (0e74fh),a		;9a94   ; 0xE74F la vista: fila 8, columna 10
	ret			;9a97

; ----------------------------------------------------------------------
; DATOS t_ladrillo_6: Ladrillo de seis letras
;   0x9a98..0x9aa4  (12 bytes)
DATA_t_ladrillo_6:
	defb 04eh,04fh,04eh,04fh,04eh,04fh,050h,051h,050h,051h,050h,051h	; 9a98  NONONOPQPQPQ

; ======================================================================
; CODIGO 0x9aa4..0x9ad8  (52 bytes)
; ======================================================================


dib_pared_2:		; Pared de frente, a dos casillas: 6 x 6
	ld hl,0e70ah		;9aa4   ; 0xE70A la vista: fila 4, columna 5
	ld (0ed67h),hl		;9aa7   ; 0xED67 destino
	ld a,003h		;9aaa
dib_pared_2_fila:		; Dos filas
	ld hl,(0ed67h)		;9aac   ; 0xED67 destino
	ld bc,00010h		;9aaf
	add hl,bc			;9ab2
	ld e,l			;9ab3   ; DE = HL
	ld d,h			;9ab4
	push af			;9ab5
	push hl			;9ab6
	ld bc,00006h		;9ab7
	ld hl,09a98h		;9aba   ; tabla t_ladrillo_6
	call 044aeh		;9abd   ; copia: LDIR
	pop hl			;9ac0
	ld bc,00010h		;9ac1
	add hl,bc			;9ac4
	ld (0ed67h),hl		;9ac5   ; 0xED67 destino
	ex de,hl			;9ac8
	ld bc,00006h		;9ac9
	ld hl,09a9eh		;9acc
	call 044aeh		;9acf   ; copia: LDIR
	pop af			;9ad2
	dec a			;9ad3   ; era 1?
	jp nz,dib_pared_2_fila		;9ad4   ; dib_pared_2_fila: Dos filas
	ret			;9ad7

; ----------------------------------------------------------------------
; DATOS t_puerta_6: Con el hueco de la puerta
;   0x9ad8..0x9ae4  (12 bytes)
DATA_t_puerta_6:
	defb 050h,089h,089h,089h,089h,051h,04eh,089h,089h,089h,089h,04fh	; 9ad8  P....QN....O

; ======================================================================
; CODIGO 0x9ae4..0xa000  (1308 bytes)
; ======================================================================


dib_puerta_2:		; Puerta de frente, a dos casillas
	ld hl,0e70ah		;9ae4   ; 0xE70A la vista: fila 4, columna 5
	ld (0ed69h),hl		;9ae7   ; 0xED69 destino
	ld a,003h		;9aea
dib_puerta_2_fila:		; Dos filas
	ld hl,(0ed69h)		;9aec   ; 0xED69 destino
	ld bc,00010h		;9aef
	add hl,bc			;9af2
	ld e,l			;9af3   ; DE = HL
	ld d,h			;9af4
	push af			;9af5
	push hl			;9af6
	ld bc,00006h		;9af7
	ld hl,09ad8h		;9afa   ; tabla t_puerta_6
	call 044aeh		;9afd   ; copia: LDIR
	pop hl			;9b00
	ld bc,00010h		;9b01
	add hl,bc			;9b04
	ld (0ed69h),hl		;9b05   ; 0xED69 destino
	ex de,hl			;9b08
	ld bc,00006h		;9b09
	ld hl,09adeh		;9b0c
	call 044aeh		;9b0f   ; copia: LDIR
	pop af			;9b12
	dec a			;9b13   ; era 1?
	jp nz,dib_puerta_2_fila		;9b14   ; dib_puerta_2_fila: Dos filas
	ld bc,00006h		;9b17
	ld de,0e71ah		;9b1a   ; 0xE71A la vista: fila 5, columna 5
	ld hl,09a98h		;9b1d   ; tabla t_ladrillo_6
	call 044aeh		;9b20   ; copia: LDIR
	ld a,088h		;9b23
	ld (0e74eh),a		;9b25   ; 0xE74E la vista: fila 8, columna 9
	ret			;9b28
dib_borde_1:		; El canto de la pared de al lado (A, que lado)
	or a			;9b29
	jp z,dib_borde_1_izq		;9b2a   ; dib_borde_1_izq: El izquierdo
	ld hl,0e6f3h		;9b2d   ; 0xE6F3 la vista: fila 2, columna 14
	jp dib_borde_1_pon		;9b30   ; dib_borde_1_pon: Seis veces
dib_borde_1_izq:		; El izquierdo
	ld hl,0e6e5h		;9b33   ; 0xE6E5 la vista: fila 2, columna 0
dib_borde_1_pon:		; Seis veces
	ld e,006h		;9b36
dib_borde_1_fila:		; Dos filas
	ld a,02bh		;9b38
	ld (hl),a			;9b3a
	inc hl			;9b3b
	ld a,02ch		;9b3c
	ld (hl),a			;9b3e
	ld bc,0000fh		;9b3f
	add hl,bc			;9b42
	ld a,02dh		;9b43
	ld (hl),a			;9b45
	inc hl			;9b46
	ld a,02eh		;9b47
	ld (hl),a			;9b49
	ld bc,0000fh		;9b4a
	add hl,bc			;9b4d
	dec e			;9b4e
	jp nz,dib_borde_1_fila		;9b4f   ; dib_borde_1_fila: Dos filas
	ret			;9b52
dib_borde_2:		; Lo mismo a dos casillas
	or a			;9b53
	jp z,dib_borde_2_izq		;9b54   ; dib_borde_2_izq: El izquierdo
	ld hl,0e723h		;9b57   ; 0xE723 la vista: fila 5, columna 14
	jp dib_borde_2_pon		;9b5a   ; dib_borde_2_pon: Tres veces
dib_borde_2_izq:		; El izquierdo
	ld hl,0e715h		;9b5d   ; 0xE715 la vista: fila 5, columna 0
dib_borde_2_pon:		; Tres veces
	ld e,003h		;9b60
dib_borde_2_fila:		; Dos filas
	ld a,04fh		;9b62
	ld (hl),a			;9b64
	inc hl			;9b65
	ld a,04eh		;9b66
	ld (hl),a			;9b68
	ld bc,0000fh		;9b69
	add hl,bc			;9b6c
	ld a,051h		;9b6d
	ld (hl),a			;9b6f
	inc hl			;9b70
	ld a,050h		;9b71
	ld (hl),a			;9b73
	ld bc,0000fh		;9b74
	add hl,bc			;9b77
	dec e			;9b78
	jp nz,dib_borde_2_fila		;9b79   ; dib_borde_2_fila: Dos filas
	ret			;9b7c
dib_lado_der_1:		; Pared derecha, a una casilla
	ld hl,0e6f3h		;9b7d   ; 0xE6F3 la vista: fila 2, columna 14
	ld e,006h		;9b80
dib_lado_der_1_fila:		; Dos filas
	ld a,02fh		;9b82
	ld (hl),a			;9b84
	inc hl			;9b85
	ld a,030h		;9b86
	ld (hl),a			;9b88
	ld bc,0000fh		;9b89
	add hl,bc			;9b8c
	ld a,031h		;9b8d
	ld (hl),a			;9b8f
	inc hl			;9b90
	ld a,032h		;9b91
	ld (hl),a			;9b93
	ld bc,0000fh		;9b94
	add hl,bc			;9b97
	dec e			;9b98
	jp nz,dib_lado_der_1_fila		;9b99   ; dib_lado_der_1_fila: Dos filas
	ld a,024h		;9b9c
	ld (0e6d4h),a		;9b9e   ; 0xE6D4 la vista: fila 0, columna 15
	ld a,025h		;9ba1
	ld (0e6e3h),a		;9ba3   ; 0xE6E3 la vista: fila 1, columna 14
	ld a,026h		;9ba6
	ld (0e6e4h),a		;9ba8   ; 0xE6E4 la vista: fila 1, columna 15
	ld a,041h		;9bab
	ld (0e7b3h),a		;9bad   ; 0xE7B3 la vista: fila 14, columna 14
	ld a,042h		;9bb0
	ld (0e7b4h),a		;9bb2   ; 0xE7B4 la vista: fila 14, columna 15
	ld a,043h		;9bb5
	ld (0e7c4h),a		;9bb7   ; 0xE7C4 la vista: fila 15, columna 15
	ret			;9bba
dib_lado_izq_1:		; Pared izquierda, a una casilla
	ld hl,0e6e5h		;9bbb   ; 0xE6E5 la vista: fila 2, columna 0
	ld e,006h		;9bbe
dib_lado_izq_1_fila:		; Dos filas
	ld a,027h		;9bc0
	ld (hl),a			;9bc2
	inc hl			;9bc3
	ld a,028h		;9bc4
	ld (hl),a			;9bc6
	ld bc,0000fh		;9bc7
	add hl,bc			;9bca
	ld a,029h		;9bcb
	ld (hl),a			;9bcd
	inc hl			;9bce
	ld a,02ah		;9bcf
	ld (hl),a			;9bd1
	ld bc,0000fh		;9bd2
	add hl,bc			;9bd5
	dec e			;9bd6
	jp nz,dib_lado_izq_1_fila		;9bd7   ; dib_lado_izq_1_fila: Dos filas
	ld a,020h		;9bda
	ld (0e6c5h),a		;9bdc   ; 0xE6C5 las casillas que se ven
	ld a,022h		;9bdf
	ld (0e6d5h),a		;9be1   ; 0xE6D5 la vista: fila 1, columna 0
	ld a,023h		;9be4
	ld (0e6d6h),a		;9be6   ; 0xE6D6 la vista: fila 1, columna 1
	ld a,033h		;9be9
	ld (0e7a5h),a		;9beb   ; 0xE7A5 la vista: fila 14, columna 0
	ld a,034h		;9bee
	ld (0e7a6h),a		;9bf0   ; 0xE7A6 la vista: fila 14, columna 1
	ld a,040h		;9bf3
	ld (0e7b5h),a		;9bf5   ; 0xE7B5 la vista: fila 15, columna 0
	ret			;9bf8
dib_puerta_der_1:		; Puerta a la derecha
	ld hl,0e6f3h		;9bf9   ; 0xE6F3 la vista: fila 2, columna 14
	ld e,006h		;9bfc
dib_puerta_der_1_fila:		; Dos filas
	ld a,02fh		;9bfe
	ld (hl),a			;9c00
	inc hl			;9c01
	ld a,089h		;9c02
	ld (hl),a			;9c04
	ld bc,0000fh		;9c05
	add hl,bc			;9c08
	ld a,031h		;9c09
	ld (hl),a			;9c0b
	inc hl			;9c0c
	ld a,089h		;9c0d
	ld (hl),a			;9c0f
	ld bc,0000fh		;9c10
	add hl,bc			;9c13
	dec e			;9c14
	jp nz,dib_puerta_der_1_fila		;9c15   ; dib_puerta_der_1_fila: Dos filas
	ld a,024h		;9c18
	ld (0e6d4h),a		;9c1a   ; 0xE6D4 la vista: fila 0, columna 15
	ld a,025h		;9c1d
	ld (0e6e3h),a		;9c1f   ; 0xE6E3 la vista: fila 1, columna 14
	ld a,08ah		;9c22
	ld (0e6e4h),a		;9c24   ; 0xE6E4 la vista: fila 1, columna 15
	ld a,041h		;9c27
	ld (0e7b3h),a		;9c29   ; 0xE7B3 la vista: fila 14, columna 14
	ld a,089h		;9c2c
	ld (0e7b4h),a		;9c2e   ; 0xE7B4 la vista: fila 14, columna 15
	ld a,08ch		;9c31
	ld (0e7c4h),a		;9c33   ; 0xE7C4 la vista: fila 15, columna 15
	ret			;9c36
dib_puerta_izq_1:		; Puerta a la izquierda
	ld hl,0e6e5h		;9c37   ; 0xE6E5 la vista: fila 2, columna 0
	ld e,006h		;9c3a
dib_puerta_izq_1_fila:		; Dos filas
	ld a,089h		;9c3c
	ld (hl),a			;9c3e
	inc hl			;9c3f
	ld a,028h		;9c40
	ld (hl),a			;9c42
	ld bc,0000fh		;9c43
	add hl,bc			;9c46
	ld a,089h		;9c47
	ld (hl),a			;9c49
	inc hl			;9c4a
	ld a,02ah		;9c4b
	ld (hl),a			;9c4d
	ld bc,0000fh		;9c4e
	add hl,bc			;9c51
	dec e			;9c52
	jp nz,dib_puerta_izq_1_fila		;9c53   ; dib_puerta_izq_1_fila: Dos filas
	ld a,020h		;9c56
	ld (0e6c5h),a		;9c58   ; 0xE6C5 las casillas que se ven
	ld a,086h		;9c5b
	ld (0e6d5h),a		;9c5d   ; 0xE6D5 la vista: fila 1, columna 0
	ld a,023h		;9c60
	ld (0e6d6h),a		;9c62   ; 0xE6D6 la vista: fila 1, columna 1
	ld a,089h		;9c65
	ld (0e7a5h),a		;9c67   ; 0xE7A5 la vista: fila 14, columna 0
	ld a,034h		;9c6a
	ld (0e7a6h),a		;9c6c   ; 0xE7A6 la vista: fila 14, columna 1
	ld a,08bh		;9c6f
	ld (0e7b5h),a		;9c71   ; 0xE7B5 la vista: fila 15, columna 0
	ret			;9c74
dib_hueco_izq_1:		; El pasillo de la izquierda
	ld hl,0e715h		;9c75   ; 0xE715 la vista: fila 5, columna 0
	ld e,003h		;9c78
dib_hueco_izq_1_fila:		; Dos filas
	ld a,04ah		;9c7a
	ld (hl),a			;9c7c
	inc hl			;9c7d
	ld a,04bh		;9c7e
	ld (hl),a			;9c80
	ld bc,0000fh		;9c81
	add hl,bc			;9c84
	ld a,04ch		;9c85
	ld (hl),a			;9c87
	inc hl			;9c88
	ld a,04dh		;9c89
	ld (hl),a			;9c8b
	ld bc,0000fh		;9c8c
	add hl,bc			;9c8f
	dec e			;9c90
	jp nz,dib_hueco_izq_1_fila		;9c91   ; dib_hueco_izq_1_fila: Dos filas
	ld a,0b3h		;9c94
	ld (0e705h),a		;9c96   ; 0xE705 la vista: fila 4, columna 0
	ld a,0b4h		;9c99
	ld (0e706h),a		;9c9b   ; 0xE706 la vista: fila 4, columna 1
	ld a,0c0h		;9c9e
	ld (0e775h),a		;9ca0   ; 0xE775 la vista: fila 11, columna 0
	ld a,0c1h		;9ca3
	ld (0e776h),a		;9ca5   ; 0xE776 la vista: fila 11, columna 1
	ret			;9ca8
dib_hueco_der_1:		; El de la derecha
	ld hl,0e723h		;9ca9   ; 0xE723 la vista: fila 5, columna 14
	ld e,003h		;9cac
dib_hueco_der_1_fila:		; Dos filas
	ld a,052h		;9cae
	ld (hl),a			;9cb0
	inc hl			;9cb1
	ld a,053h		;9cb2
	ld (hl),a			;9cb4
	ld bc,0000fh		;9cb5
	add hl,bc			;9cb8
	ld a,054h		;9cb9
	ld (hl),a			;9cbb
	inc hl			;9cbc
	ld a,060h		;9cbd
	ld (hl),a			;9cbf
	ld bc,0000fh		;9cc0
	add hl,bc			;9cc3
	dec e			;9cc4
	jp nz,dib_hueco_der_1_fila		;9cc5   ; dib_hueco_der_1_fila: Dos filas
	ld a,0c2h		;9cc8
	ld (0e713h),a		;9cca   ; 0xE713 la vista: fila 4, columna 14
	ld a,0c3h		;9ccd
	ld (0e714h),a		;9ccf   ; 0xE714 la vista: fila 4, columna 15
	ld a,0c4h		;9cd2
	ld (0e783h),a		;9cd4   ; 0xE783 la vista: fila 11, columna 14
	ld a,0c5h		;9cd7
	ld (0e784h),a		;9cd9   ; 0xE784 la vista: fila 11, columna 15
	ret			;9cdc
dib_lado_izq_2:		; Pared izquierda, a dos casillas
	ld hl,0e717h		;9cdd   ; 0xE717 la vista: fila 5, columna 2
	ld e,002h		;9ce0
dib_lado_izq_2_fila:		; Tres filas
	ld a,04ch		;9ce2
	ld (hl),a			;9ce4
	inc hl			;9ce5
	ld a,04dh		;9ce6
	ld (hl),a			;9ce8
	inc hl			;9ce9
	ld a,04ch		;9cea
	ld (hl),a			;9cec
	ld bc,0000eh		;9ced
	add hl,bc			;9cf0
	ld a,04ah		;9cf1
	ld (hl),a			;9cf3
	inc hl			;9cf4
	ld a,04dh		;9cf5
	ld (hl),a			;9cf7
	inc hl			;9cf8
	ld a,04ah		;9cf9
	ld (hl),a			;9cfb
	ld bc,0000eh		;9cfc
	add hl,bc			;9cff
	ld a,04ch		;9d00
	ld (hl),a			;9d02
	inc hl			;9d03
	ld a,04bh		;9d04
	ld (hl),a			;9d06
	inc hl			;9d07
	ld a,04ch		;9d08
	ld (hl),a			;9d0a
	ld bc,0000eh		;9d0b
	add hl,bc			;9d0e
	dec e			;9d0f
	jp nz,dib_lado_izq_2_fila		;9d10   ; dib_lado_izq_2_fila: Tres filas
	ld a,044h		;9d13
	ld (0e6e7h),a		;9d15   ; 0xE6E7 la vista: fila 2, columna 2
	ld a,045h		;9d18
	ld (0e6f7h),a		;9d1a   ; 0xE6F7 la vista: fila 3, columna 2
	ld a,046h		;9d1d
	ld (0e6f8h),a		;9d1f   ; 0xE6F8 la vista: fila 3, columna 3
	ld a,04ah		;9d22
	ld (0e707h),a		;9d24   ; 0xE707 la vista: fila 4, columna 2
	ld a,04bh		;9d27
	ld (0e708h),a		;9d29   ; 0xE708 la vista: fila 4, columna 3
	ld a,044h		;9d2c
	ld (0e709h),a		;9d2e   ; 0xE709 la vista: fila 4, columna 4
	ld a,04ah		;9d31
	ld (0e777h),a		;9d33   ; 0xE777 la vista: fila 11, columna 2
	ld a,04bh		;9d36
	ld (0e778h),a		;9d38   ; 0xE778 la vista: fila 11, columna 3
	ld a,063h		;9d3b
	ld (0e779h),a		;9d3d   ; 0xE779 la vista: fila 11, columna 4
	ld a,061h		;9d40
	ld (0e787h),a		;9d42   ; 0xE787 la vista: fila 12, columna 2
	ld a,062h		;9d45
	ld (0e788h),a		;9d47   ; 0xE788 la vista: fila 12, columna 3
	ld a,063h		;9d4a
	ld (0e797h),a		;9d4c   ; 0xE797 la vista: fila 13, columna 2
	ret			;9d4f
dib_lado_der_2:		; Pared derecha, a dos casillas
	ld hl,0e720h		;9d50   ; 0xE720 la vista: fila 5, columna 11
	ld e,002h		;9d53
dib_lado_der_2_fila:		; Tres filas
	ld a,04ch		;9d55
	ld (hl),a			;9d57
	inc hl			;9d58
	ld a,054h		;9d59
	ld (hl),a			;9d5b
	inc hl			;9d5c
	ld a,060h		;9d5d
	ld (hl),a			;9d5f
	ld bc,0000eh		;9d60
	add hl,bc			;9d63
	ld a,04ah		;9d64
	ld (hl),a			;9d66
	inc hl			;9d67
	ld a,04dh		;9d68
	ld (hl),a			;9d6a
	inc hl			;9d6b
	ld a,04ah		;9d6c
	ld (hl),a			;9d6e
	ld bc,0000eh		;9d6f
	add hl,bc			;9d72
	ld a,04ch		;9d73
	ld (hl),a			;9d75
	inc hl			;9d76
	ld a,04bh		;9d77
	ld (hl),a			;9d79
	inc hl			;9d7a
	ld a,04ch		;9d7b
	ld (hl),a			;9d7d
	ld bc,0000eh		;9d7e
	add hl,bc			;9d81
	dec e			;9d82
	jp nz,dib_lado_der_2_fila		;9d83   ; dib_lado_der_2_fila: Tres filas
	ld a,047h		;9d86
	ld (0e6f2h),a		;9d88   ; 0xE6F2 la vista: fila 2, columna 13
	ld a,048h		;9d8b
	ld (0e701h),a		;9d8d   ; 0xE701 la vista: fila 3, columna 12
	ld a,049h		;9d90
	ld (0e702h),a		;9d92   ; 0xE702 la vista: fila 3, columna 13
	ld a,047h		;9d95
	ld (0e710h),a		;9d97   ; 0xE710 la vista: fila 4, columna 11
	ld a,052h		;9d9a
	ld (0e711h),a		;9d9c   ; 0xE711 la vista: fila 4, columna 12
	ld a,053h		;9d9f
	ld (0e712h),a		;9da1   ; 0xE712 la vista: fila 4, columna 13
	ld a,066h		;9da4
	ld (0e780h),a		;9da6   ; 0xE780 la vista: fila 11, columna 11
	ld a,052h		;9da9
	ld (0e781h),a		;9dab   ; 0xE781 la vista: fila 11, columna 12
	ld a,053h		;9dae
	ld (0e782h),a		;9db0   ; 0xE782 la vista: fila 11, columna 13
	ld a,064h		;9db3
	ld (0e791h),a		;9db5   ; 0xE791 la vista: fila 12, columna 12
	ld a,065h		;9db8
	ld (0e792h),a		;9dba   ; 0xE792 la vista: fila 12, columna 13
	ld a,066h		;9dbd
	ld (0e7a2h),a		;9dbf   ; 0xE7A2 la vista: fila 13, columna 13
	ret			;9dc2
dib_puerta_izq_2:		; Puerta a la izquierda, a dos casillas
	ld hl,0e717h		;9dc3   ; 0xE717 la vista: fila 5, columna 2
	ld e,003h		;9dc6
dib_puerta_izq_2_fila:		; Dos filas
	ld a,089h		;9dc8
	ld (hl),a			;9dca
	inc hl			;9dcb
	ld a,089h		;9dcc
	ld (hl),a			;9dce
	inc hl			;9dcf
	ld a,04ch		;9dd0
	ld (hl),a			;9dd2
	ld bc,0000eh		;9dd3
	add hl,bc			;9dd6
	ld a,089h		;9dd7
	ld (hl),a			;9dd9
	inc hl			;9dda
	ld a,089h		;9ddb
	ld (hl),a			;9ddd
	inc hl			;9dde
	ld a,04ah		;9ddf
	ld (hl),a			;9de1
	ld bc,0000eh		;9de2
	add hl,bc			;9de5
	dec e			;9de6
	jp nz,dib_puerta_izq_2_fila		;9de7   ; dib_puerta_izq_2_fila: Dos filas
	ld a,044h		;9dea
	ld (0e6e7h),a		;9dec   ; 0xE6E7 la vista: fila 2, columna 2
	ld a,08dh		;9def
	ld (0e6f7h),a		;9df1   ; 0xE6F7 la vista: fila 3, columna 2
	ld a,046h		;9df4
	ld (0e6f8h),a		;9df6   ; 0xE6F8 la vista: fila 3, columna 3
	ld a,089h		;9df9
	ld (0e707h),a		;9dfb   ; 0xE707 la vista: fila 4, columna 2
	ld a,08fh		;9dfe
	ld (0e708h),a		;9e00   ; 0xE708 la vista: fila 4, columna 3
	ld a,044h		;9e03
	ld (0e709h),a		;9e05   ; 0xE709 la vista: fila 4, columna 4
	ld a,089h		;9e08
	ld (0e777h),a		;9e0a   ; 0xE777 la vista: fila 11, columna 2
	ld a,089h		;9e0d
	ld (0e778h),a		;9e0f   ; 0xE778 la vista: fila 11, columna 3
	ld a,063h		;9e12
	ld (0e779h),a		;9e14   ; 0xE779 la vista: fila 11, columna 4
	ld a,089h		;9e17
	ld (0e787h),a		;9e19   ; 0xE787 la vista: fila 12, columna 2
	ld a,08bh		;9e1c
	ld (0e788h),a		;9e1e   ; 0xE788 la vista: fila 12, columna 3
	ld a,08bh		;9e21
	ld (0e797h),a		;9e23   ; 0xE797 la vista: fila 13, columna 2
	ld a,088h		;9e26
	ld (0e748h),a		;9e28   ; 0xE748 la vista: fila 8, columna 3
	ret			;9e2b
dib_puerta_der_2:		; Puerta a la derecha, a dos casillas
	ld hl,0e720h		;9e2c   ; 0xE720 la vista: fila 5, columna 11
	ld e,003h		;9e2f
dib_puerta_der_2_fila:		; Dos filas
	ld a,04ch		;9e31
	ld (hl),a			;9e33
	inc hl			;9e34
	ld a,089h		;9e35
	ld (hl),a			;9e37
	inc hl			;9e38
	ld a,089h		;9e39
	ld (hl),a			;9e3b
	ld bc,0000eh		;9e3c
	add hl,bc			;9e3f
	ld a,04ah		;9e40
	ld (hl),a			;9e42
	inc hl			;9e43
	ld a,089h		;9e44
	ld (hl),a			;9e46
	inc hl			;9e47
	ld a,089h		;9e48
	ld (hl),a			;9e4a
	ld bc,0000eh		;9e4b
	add hl,bc			;9e4e
	dec e			;9e4f
	jp nz,dib_puerta_der_2_fila		;9e50   ; dib_puerta_der_2_fila: Dos filas
	ld a,047h		;9e53
	ld (0e6f2h),a		;9e55   ; 0xE6F2 la vista: fila 2, columna 13
	ld a,048h		;9e58
	ld (0e701h),a		;9e5a   ; 0xE701 la vista: fila 3, columna 12
	ld a,08eh		;9e5d
	ld (0e702h),a		;9e5f   ; 0xE702 la vista: fila 3, columna 13
	ld a,047h		;9e62
	ld (0e710h),a		;9e64   ; 0xE710 la vista: fila 4, columna 11
	ld a,090h		;9e67
	ld (0e711h),a		;9e69   ; 0xE711 la vista: fila 4, columna 12
	ld a,089h		;9e6c
	ld (0e712h),a		;9e6e   ; 0xE712 la vista: fila 4, columna 13
	ld a,066h		;9e71
	ld (0e780h),a		;9e73   ; 0xE780 la vista: fila 11, columna 11
	ld a,089h		;9e76
	ld (0e781h),a		;9e78   ; 0xE781 la vista: fila 11, columna 12
	ld a,089h		;9e7b
	ld (0e782h),a		;9e7d   ; 0xE782 la vista: fila 11, columna 13
	ld a,08ch		;9e80
	ld (0e791h),a		;9e82   ; 0xE791 la vista: fila 12, columna 12
	ld a,089h		;9e85
	ld (0e792h),a		;9e87   ; 0xE792 la vista: fila 12, columna 13
	ld a,08ch		;9e8a
	ld (0e7a2h),a		;9e8c   ; 0xE7A2 la vista: fila 13, columna 13
	ld a,088h		;9e8f
	ld (0e752h),a		;9e91   ; 0xE752 la vista: fila 8, columna 13
	ret			;9e94
dib_hueco_izq_2:		; Pasillo a la izquierda, a dos casillas
	ld hl,0e717h		;9e95   ; 0xE717 la vista: fila 5, columna 2
	ld e,003h		;9e98
dib_hueco_izq_2_fila:		; Dos filas
	ld a,04fh		;9e9a
	ld (hl),a			;9e9c
	inc hl			;9e9d
	ld a,04eh		;9e9e
	ld (hl),a			;9ea0
	inc hl			;9ea1
	ld a,04fh		;9ea2
	ld (hl),a			;9ea4
	ld bc,0000eh		;9ea5
	add hl,bc			;9ea8
	ld a,051h		;9ea9
	ld (hl),a			;9eab
	inc hl			;9eac
	ld a,050h		;9ead
	ld (hl),a			;9eaf
	inc hl			;9eb0
	ld a,051h		;9eb1
	ld (hl),a			;9eb3
	ld bc,0000eh		;9eb4
	add hl,bc			;9eb7
	dec e			;9eb8
	jp nz,dib_hueco_izq_2_fila		;9eb9   ; dib_hueco_izq_2_fila: Dos filas
	ret			;9ebc
dib_hueco_der_2:		; Pasillo a la derecha
	ld hl,0e720h		;9ebd   ; 0xE720 la vista: fila 5, columna 11
	ld e,003h		;9ec0
dib_hueco_der_2_fila:		; Dos filas
	ld a,04eh		;9ec2
	ld (hl),a			;9ec4
	inc hl			;9ec5
	ld a,04fh		;9ec6
	ld (hl),a			;9ec8
	inc hl			;9ec9
	ld a,04eh		;9eca
	ld (hl),a			;9ecc
	ld bc,0000eh		;9ecd
	add hl,bc			;9ed0
	ld a,050h		;9ed1
	ld (hl),a			;9ed3
	inc hl			;9ed4
	ld a,051h		;9ed5
	ld (hl),a			;9ed7
	inc hl			;9ed8
	ld a,050h		;9ed9
	ld (hl),a			;9edb
	ld bc,0000eh		;9edc
	add hl,bc			;9edf
	dec e			;9ee0
	jp nz,dib_hueco_der_2_fila		;9ee1   ; dib_hueco_der_2_fila: Dos filas
	ret			;9ee4
dib_fondo_izq_2:		; Lo que se ve al fondo por la izquierda
	ld a,0c6h		;9ee5
	ld (0e729h),a		;9ee7   ; 0xE729 la vista: fila 6, columna 4
	ld (0e717h),a		;9eea   ; 0xE717 la vista: fila 5, columna 2
	ld a,0c7h		;9eed
	ld (0e718h),a		;9eef   ; 0xE718 la vista: fila 5, columna 3
	ld a,06dh		;9ef2
	ld (0e749h),a		;9ef4   ; 0xE749 la vista: fila 8, columna 4
	ld (0e747h),a		;9ef7   ; 0xE747 la vista: fila 8, columna 2
	ld (0e727h),a		;9efa   ; 0xE727 la vista: fila 6, columna 2
	ld a,06eh		;9efd
	ld (0e748h),a		;9eff   ; 0xE748 la vista: fila 8, columna 3
	ld (0e728h),a		;9f02   ; 0xE728 la vista: fila 6, columna 3
	ld a,06fh		;9f05
	ld (0e739h),a		;9f07   ; 0xE739 la vista: fila 7, columna 4
	ld (0e757h),a		;9f0a   ; 0xE757 la vista: fila 9, columna 2
	ld (0e737h),a		;9f0d   ; 0xE737 la vista: fila 7, columna 2
	ld a,070h		;9f10
	ld (0e758h),a		;9f12   ; 0xE758 la vista: fila 9, columna 3
	ld (0e738h),a		;9f15   ; 0xE738 la vista: fila 7, columna 3
	ld a,0c8h		;9f18
	ld (0e759h),a		;9f1a   ; 0xE759 la vista: fila 9, columna 4
	ld (0e767h),a		;9f1d   ; 0xE767 la vista: fila 10, columna 2
	ld a,0c9h		;9f20
	ld (0e768h),a		;9f22   ; 0xE768 la vista: fila 10, columna 3
	ret			;9f25
dib_fondo_der_2:		; Y por la derecha
	ld a,0cah		;9f26
	ld (0e721h),a		;9f28   ; 0xE721 la vista: fila 5, columna 12
	ld a,0cbh		;9f2b
	ld (0e730h),a		;9f2d   ; 0xE730 la vista: fila 6, columna 11
	ld (0e722h),a		;9f30   ; 0xE722 la vista: fila 5, columna 13
	ld a,071h		;9f33
	ld (0e751h),a		;9f35   ; 0xE751 la vista: fila 8, columna 12
	ld (0e731h),a		;9f38   ; 0xE731 la vista: fila 6, columna 12
	ld a,072h		;9f3b
	ld (0e750h),a		;9f3d   ; 0xE750 la vista: fila 8, columna 11
	ld (0e752h),a		;9f40   ; 0xE752 la vista: fila 8, columna 13
	ld (0e732h),a		;9f43   ; 0xE732 la vista: fila 6, columna 13
	ld a,073h		;9f46
	ld (0e761h),a		;9f48   ; 0xE761 la vista: fila 9, columna 12
	ld (0e741h),a		;9f4b   ; 0xE741 la vista: fila 7, columna 12
	ld a,072h		;9f4e
	ld (0e762h),a		;9f50   ; 0xE762 la vista: fila 9, columna 13
	ld (0e740h),a		;9f53   ; 0xE740 la vista: fila 7, columna 11
	ld (0e742h),a		;9f56   ; 0xE742 la vista: fila 7, columna 13
	ld a,0cch		;9f59
	ld (0e771h),a		;9f5b   ; 0xE771 la vista: fila 10, columna 12
	ld a,0cdh		;9f5e
	ld (0e760h),a		;9f60   ; 0xE760 la vista: fila 9, columna 11
	ld (0e772h),a		;9f63   ; 0xE772 la vista: fila 10, columna 13
	ret			;9f66
dib_lado_izq_3:		; Pared izquierda, a tres casillas
	ld a,067h		;9f67
	ld (0e71ah),a		;9f69   ; 0xE71A la vista: fila 5, columna 5
	ld a,068h		;9f6c
	ld (0e72ah),a		;9f6e   ; 0xE72A la vista: fila 6, columna 5
	ld a,069h		;9f71
	ld (0e72bh),a		;9f73   ; 0xE72B la vista: fila 6, columna 6
	ld a,06dh		;9f76
	ld (0e73ah),a		;9f78   ; 0xE73A la vista: fila 7, columna 5
	ld a,06eh		;9f7b
	ld (0e73bh),a		;9f7d   ; 0xE73B la vista: fila 7, columna 6
	ld a,06fh		;9f80
	ld (0e74ah),a		;9f82   ; 0xE74A la vista: fila 8, columna 5
	ld a,070h		;9f85
	ld (0e74bh),a		;9f87   ; 0xE74B la vista: fila 8, columna 6
	ld a,080h		;9f8a
	ld (0e75ah),a		;9f8c   ; 0xE75A la vista: fila 9, columna 5
	ld a,081h		;9f8f
	ld (0e75bh),a		;9f91   ; 0xE75B la vista: fila 9, columna 6
	ld a,082h		;9f94
	ld (0e76ah),a		;9f96   ; 0xE76A la vista: fila 10, columna 5
	ret			;9f99
dib_lado_der_3:		; Pared derecha, a tres
	ld a,06ah		;9f9a
	ld (0e71fh),a		;9f9c   ; 0xE71F la vista: fila 5, columna 10
	ld a,06bh		;9f9f
	ld (0e72eh),a		;9fa1   ; 0xE72E la vista: fila 6, columna 9
	ld a,06ch		;9fa4
	ld (0e72fh),a		;9fa6   ; 0xE72F la vista: fila 6, columna 10
	ld a,071h		;9fa9
	ld (0e73eh),a		;9fab   ; 0xE73E la vista: fila 7, columna 9
	ld a,072h		;9fae
	ld (0e73fh),a		;9fb0   ; 0xE73F la vista: fila 7, columna 10
	ld a,073h		;9fb3
	ld (0e74eh),a		;9fb5   ; 0xE74E la vista: fila 8, columna 9
	ld a,074h		;9fb8
	ld (0e74fh),a		;9fba   ; 0xE74F la vista: fila 8, columna 10
	ld a,083h		;9fbd
	ld (0e75eh),a		;9fbf   ; 0xE75E la vista: fila 9, columna 9
	ld a,084h		;9fc2
	ld (0e75fh),a		;9fc4   ; 0xE75F la vista: fila 9, columna 10
	ld a,085h		;9fc7
	ld (0e76fh),a		;9fc9   ; 0xE76F la vista: fila 10, columna 10
	ret			;9fcc
dib_puerta_izq_3:		; Puerta a la izquierda, a tres
	ld a,067h		;9fcd
	ld (0e71ah),a		;9fcf   ; 0xE71A la vista: fila 5, columna 5
	ld a,091h		;9fd2
	ld (0e72ah),a		;9fd4   ; 0xE72A la vista: fila 6, columna 5
	ld a,069h		;9fd7
	ld (0e72bh),a		;9fd9   ; 0xE72B la vista: fila 6, columna 6
	ld a,089h		;9fdc
	ld (0e73ah),a		;9fde   ; 0xE73A la vista: fila 7, columna 5
	ld a,06eh		;9fe1
	ld (0e73bh),a		;9fe3   ; 0xE73B la vista: fila 7, columna 6
	ld a,088h		;9fe6
	ld (0e74ah),a		;9fe8   ; 0xE74A la vista: fila 8, columna 5
	ld a,070h		;9feb
	ld (0e74bh),a		;9fed   ; 0xE74B la vista: fila 8, columna 6
	ld a,089h		;9ff0
	ld (0e75ah),a		;9ff2   ; 0xE75A la vista: fila 9, columna 5
	ld a,081h		;9ff5
	ld (0e75bh),a		;9ff7   ; 0xE75B la vista: fila 9, columna 6
	ld a,08bh		;9ffa
	ld (0e76ah),a		;9ffc   ; 0xE76A la vista: fila 10, columna 5
	ret			;9fff
