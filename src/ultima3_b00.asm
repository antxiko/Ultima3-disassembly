; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 00
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Cabecera del cartucho: "AB", INIT = 0x4010 y lo demas a cero
;   0x4000..0x4010  (16 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0: siempre en 0x4000. Arranque, BIOS, VDP, llamadas entre bancos, dibujos, letras y mensajes =====
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 041h,042h,010h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  AB.@............

; ======================================================================
; CODIGO 0x4010..0x483f  (2095 bytes)
; ======================================================================


init:		; Lo primero que corre: sin interrupciones, la pila en 0xF380
	di			;4010
	ld sp,0f380h		;4011   ; 0xF380 la pila
	jp init_sigue		;4014   ; y no vuelve
init_sigue:		; Prepara el cartucho y entra en el juego (b03:A332)
	call prepara		;4017   ; prepara: Pone el cartucho en 0x8000, el gancho de la interrupcion y los bancos
	jp 0a332h		;401a   ; el banco 3 ya esta en 0xA000
prepara:		; Pone el cartucho en 0x8000, el gancho de la interrupcion y los bancos 1, 2 y 3
	di			;401d
	call 00138h		;401e   ; BIOS RSLREG - Reads the primary slot register | que ranura hay en cada pagina
	rrca			;4021   ; la de la pagina 1: donde esta el cartucho
	rrca			;4022
	and 003h		;4023
	ld c,a			;4025
	ld b,000h		;4026   ; en 16 bits
	ld hl,0fcc1h		;4028   ; 0xFCC1 EXPTBL
	add hl,bc			;402b   ; su byte de EXPTBL
	or (hl)			;402c   ; bit 7: ranura ampliada
	jp p,prepara_ranura		;402d   ; prepara_ranura: Ya sabe su ranura
	ld c,a			;4030   ; la subranura esta cuatro bytes mas alla
	inc hl			;4031
	inc hl			;4032
	inc hl			;4033
	inc hl			;4034
	ld a,(hl)			;4035   ; los bits 2 y 3, los de la pagina 1
	and 00ch		;4036
	or c			;4038   ; ranura y subranura
prepara_ranura:		; Ya sabe su ranura
	ld (0e9bdh),a		;4039   ; la guarda
	push af			;403c
	ld hl,08000h		;403d   ; el cartucho, tambien en 0x8000
	call 00024h		;4040   ; BIOS ENASLT - Switches to specified slot and page definitively | pagina 2
	ld a,000h		;4043   ; y apuntado
	ld (0e9bfh),a		;4045   ; 0xE9BF que ranura hay en 0x8000: 0, este
	ld hl,0fd9fh		;4048   ; 0xFD9F H.TIMI
	ld a,0f7h		;404b   ; `rst 30h`: llamada entre ranuras
	di			;404d
	ld (hl),a			;404e
	pop af			;404f
	inc hl			;4050   ; la ranura
	ld (hl),a			;4051
	ld de,gancho		;4052   ; a donde: 4184
	inc hl			;4055
	ld (hl),e			;4056   ; guarda DE
	inc hl			;4057
	ld (hl),d			;4058
	inc hl			;4059   ; y `ret`
	ld a,0c9h		;405a
	ld (hl),a			;405c
	ld a,001h		;405d   ; banco 1 en 0x6000
	ld (06800h),a		;405f
	inc a			;4062   ; 2 en 0x8000
	ld (07000h),a		;4063
	inc a			;4066   ; 3 en 0xA000
	ld (07800h),a		;4067
	ei			;406a
	ret			;406b
respiro:		; Espera a que el VDP este listo
	ex (sp),hl			;406c   ; espera
	ex (sp),hl			;406d   ; al VDP
	ret			;406e
colores_graficos:		; Colores de letra, fondo y borde (A, E, C) y SCREEN 2
	ld hl,0f3e9h		;406f   ; 0xF3E9 FORCLR
	ld (hl),a			;4072
	ld a,e			;4073
	ld hl,0f3eah		;4074   ; 0xF3EA BAKCLR
	ld (hl),a			;4077
	ld a,c			;4078
	ld hl,0f3ebh		;4079   ; 0xF3EB BDRCLR
	ld (hl),a			;407c
	ld a,002h		;407d
	call 00062h		;407f   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	call pantalla_2		;4082   ; pantalla_2: SCREEN 2 limpia
	ret			;4085
colores_8:		; Lo mismo para la SCREEN 8. No la llama nadie
	ld hl,0f3e9h		;4086   ; 0xF3E9 FORCLR
	ld (hl),a			;4089
	ld a,e			;408a
	ld hl,0f3eah		;408b   ; 0xF3EA BAKCLR
	ld (hl),a			;408e
	ld a,c			;408f
	ld hl,0f3ebh		;4090   ; 0xF3EB BDRCLR
	ld (hl),a			;4093
	ld a,008h		;4094
	call 00062h		;4096   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	ret			;4099
pantalla_2:		; SCREEN 2 limpia
	call 0003bh		;409a   ; BIOS INITIO - Initialises the device | INITIO
	ld hl,0fcafh		;409d   ; SCRMOD = 2
	ld a,002h		;40a0
	ld (hl),a			;40a2
	call 00069h		;40a3   ; BIOS CLRSPR - Initialises all sprites | CLRSPR
	ld a,002h		;40a6
	call 0005fh		;40a8   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD
	call 00072h		;40ab   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | INIGRP
	call 0007eh		;40ae   ; BIOS SETGRP - Switches VDP to SCREEN 2 mode | SETGRP
	call 000c3h		;40b1   ; BIOS CLS - Clears the screen | CLS
	ret			;40b4
lee_vram:		; Un byte de la VRAM (HL) en A. No la llama nadie
	di			;40b5
	ld a,l			;40b6
	out (099h),a		;40b7   ; al VDP: direccion o registro
	ld a,h			;40b9
	out (099h),a		;40ba   ; al VDP: direccion o registro
	call respiro		;40bc   ; respiro: Espera a que el VDP este listo
	in a,(098h)		;40bf   ; de la VRAM
	ei			;40c1
	ret			;40c2
pon_vram:		; Escribe E en la VRAM, en HL
	di			;40c3
	ld a,l			;40c4
	out (099h),a		;40c5   ; al VDP: direccion o registro
	ld a,h			;40c7
	add a,040h		;40c8   ; bit 6: escribir
	out (099h),a		;40ca   ; al VDP: direccion o registro
	call respiro		;40cc   ; respiro: Espera a que el VDP este listo
	ld a,e			;40cf
	out (098h),a		;40d0   ; a la VRAM
	ei			;40d2
	ret			;40d3
llena_vram:		; DE bytes de la VRAM desde HL con C
	di			;40d4
	ld a,l			;40d5
	out (099h),a		;40d6   ; al VDP: direccion o registro
	ld a,h			;40d8
	add a,040h		;40d9   ; bit 6: escribir
	out (099h),a		;40db   ; al VDP: direccion o registro
	call respiro		;40dd   ; respiro: Espera a que el VDP este listo
llena_vram_byte:		; Uno mas
	ld a,c			;40e0
	out (098h),a		;40e1   ; a la VRAM
	dec de			;40e3
	ld a,d			;40e4
	or e			;40e5
	jp nz,llena_vram_byte		;40e6   ; llena_vram_byte: Uno mas
	ei			;40e9
	ret			;40ea
a_vram_lenta:		; Copia BC bytes de HL a la VRAM en DE, uno a uno. No la llama nadie
	di			;40eb
	ld a,e			;40ec
	out (099h),a		;40ed   ; al VDP: direccion o registro
	ld a,d			;40ef
	add a,040h		;40f0
	out (099h),a		;40f2   ; al VDP: direccion o registro
	call respiro		;40f4   ; respiro: Espera a que el VDP este listo
a_vram_lenta_byte:		; Uno mas
	ld a,(hl)			;40f7
	out (098h),a		;40f8   ; a la VRAM
	inc hl			;40fa
	dec bc			;40fb
	ld a,b			;40fc
	or c			;40fd
	jp nz,a_vram_lenta_byte		;40fe   ; a_vram_lenta_byte: Uno mas
	ei			;4101
	ret			;4102
de_vram_lenta:		; Copia BC bytes de la VRAM en HL a DE, uno a uno. No la llama nadie
	di			;4103
	ld a,l			;4104
	out (099h),a		;4105   ; al VDP: direccion o registro
	ld a,h			;4107
	out (099h),a		;4108   ; al VDP: direccion o registro
	call respiro		;410a   ; respiro: Espera a que el VDP este listo
de_vram_lenta_byte:		; Uno mas
	in a,(098h)		;410d   ; de la VRAM
	ld (de),a			;410f
	inc de			;4110
	dec bc			;4111
	ld a,b			;4112
	or c			;4113
	jp nz,de_vram_lenta_byte		;4114   ; de_vram_lenta_byte: Uno mas
	ei			;4117
	ret			;4118
rumbo:		; El rumbo (0 a 8) del primero que se mueva: mando 2, mando 1 o cursores
	ld a,002h		;4119   ; mando 2
	call 000d5h		;411b   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	or a			;411e   ; que ha dicho?
	ret nz			;411f   ; se mueve: ese vale
	ld a,001h		;4120   ; mando 1
	call 000d5h		;4122   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	or a			;4125   ; que ha dicho?
	ret nz			;4126
	ld a,000h		;4127   ; los cursores
	call 000d5h		;4129   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	ret			;412c
rumbo_bucle:		; Lo mismo en un bucle. No la llama nadie
	ld b,002h		;412d
rumbo_bucle_uno:		; Un mando
	ld a,b			;412f
	push bc			;4130
	call 000d5h		;4131   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	pop bc			;4134
	or a			;4135
	ret nz			;4136
	dec b			;4137
	ret c			;4138
	jr rumbo_bucle_uno		;4139   ; rumbo_bucle_uno: Un mando
boton_1:		; El primer boton: mando 2, mando 1 o la barra
	ld a,002h		;413b   ; mando 2
	call 000d8h		;413d   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	or a			;4140   ; que ha dicho?
	ret nz			;4141   ; apretado
	ld a,001h		;4142   ; mando 1
	call 000d8h		;4144   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	or a			;4147   ; que ha dicho?
	ret nz			;4148
	ld a,000h		;4149   ; la barra
	call 000d8h		;414b   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	ret			;414e
boton_1_bucle:		; Lo mismo en un bucle. No la llama nadie
	ld b,002h		;414f
boton_1_bucle_uno:		; Un boton
	ld a,b			;4151
	push bc			;4152
	call 000d8h		;4153   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	pop bc			;4156
	or a			;4157
	ret nz			;4158
	dec b			;4159
	ret c			;415a
	jr boton_1_bucle_uno		;415b   ; boton_1_bucle_uno: Un boton
calla:		; GICINI: el PSG, a cero
	jp 00090h		;415d   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | GICINI
escribe_psg:		; WRTPSG: E en el registro A
	jp 00093h		;4160   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
lee_psg:		; RDPSG. No la llama nadie
	jp 00096h		;4163   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
lee_mando_psg:		; Escribe E en el registro A y lee el registro C: asi se elige puerto en el 15 y se lee en el 14
	di			;4166
	push bc			;4167
	call 00093h		;4168   ; BIOS WRTPSG - Writes data to PSG-register | el puerto
	di			;416b
	pop bc			;416c
	ld a,c			;416d   ; lo que hay en el registro
	call 00096h		;416e   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	ei			;4171
	ret			;4172
mira_teclas:		; SNSMAT: la fila A del teclado
	jp 00141h		;4173   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
ultima_tecla:		; Vacia la cola del teclado y devuelve la ultima. No la llama nadie
	xor a			;4176
ultima_tecla_otra:		; Mientras quede alguna
	ld e,a			;4177
	call 0009ch		;4178   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	ld a,e			;417b
	ret z			;417c
	call 0009fh		;417d   ; BIOS CHGET - One character input (waiting) | CHGET
	jr ultima_tecla_otra		;4180   ; ultima_tecla_otra: Mientras quede alguna
vacia_1:		; Un `ret`
	ret			;4182
vacia_2:		; Otro `ret`
	ret			;4183
gancho:		; El gancho H.TIMI entra aqui, 60 veces por segundo
	jp interrupcion		;4184   ; interrupcion: Lo de cada cuadro
interrupciones_si:		; EI. No la llama nadie
	ei			;4187
	ret			;4188
interrupciones_no:		; DI. No la llama nadie
	di			;4189
	ret			;418a
pon_color_1:		; El color A de la paleta: E (rojo y azul) y C (verde). No la llama nadie
	di			;418b
	out (099h),a		;418c   ; al VDP: direccion o registro
	ld a,090h		;418e   ; R#16: que color
	out (099h),a		;4190   ; al VDP: direccion o registro
	ld a,e			;4192
	out (09ah),a		;4193   ; a la paleta
	ld a,c			;4195
	out (09ah),a		;4196   ; a la paleta
	ei			;4198
	ret			;4199
vdp_registro:		; A al registro E del VDP
	di			;419a
	out (099h),a		;419b   ; al VDP: direccion o registro
	ld a,e			;419d
	add a,080h		;419e
	out (099h),a		;41a0   ; al VDP: direccion o registro
	ei			;41a2
	ret			;41a3
cambia_pantalla:		; CHGMOD: SCREEN A
	call 0005fh		;41a4   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD
	ret			;41a7
azar:		; Un byte al azar: la semilla mas el registro R
	ld bc,(0e9c1h)		;41a8   ; la semilla
	ld a,r		;41ac   ; el registro de refresco
	add a,c			;41ae
	add a,b			;41af
	ld c,b			;41b0
	ld b,a			;41b1
	ld (0e9c1h),bc		;41b2   ; 0xE9C1 semilla del azar
	ret			;41b6
ranura_otra:		; Pone otra ranura en 0x8000. No la llama nadie
	ld a,001h		;41b7
	ld (0e9bfh),a		;41b9   ; 0xE9BF que ranura hay en 0x8000: 0, este
	ld a,(0e9beh)		;41bc   ; 0xE9BE la ranura de otro cartucho
	ld hl,08000h		;41bf
	jp 00024h		;41c2   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
ranura_cartucho:		; Vuelve a poner el cartucho en 0x8000. No la llama nadie
	ld a,(0e9bdh)		;41c5   ; 0xE9BD ranura del cartucho
	ld hl,08000h		;41c8
	call 00024h		;41cb   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ld a,000h		;41ce
	ld (0e9bfh),a		;41d0   ; 0xE9BF que ranura hay en 0x8000: 0, este
	ei			;41d3
	ret			;41d4
ranura_8000:		; ENASLT sobre 0x8000. No la llama nadie
	ld hl,08000h		;41d5
	jp 00024h		;41d8   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
lee_ranura:		; RDSLT. No la llama nadie
	ex de,hl			;41db
	jp 0000ch		;41dc   ; BIOS RDSLT - Reads the value of an address in another slot
escribe_ranura:		; WRSLT. No la llama nadie
	ex de,hl			;41df
	ld e,c			;41e0
	jp 00014h		;41e1   ; BIOS WRSLT - Writes a value to an address in another slot
pon_dos_sprites:		; Dos sprites seguidos en la tabla de atributos (HL): el mismo sitio (E la Y, D la X), dibujos C y C + 4
	di			;41e4
	ld a,l			;41e5
	out (099h),a		;41e6   ; al VDP: direccion o registro
	ld a,h			;41e8
	add a,040h		;41e9
	out (099h),a		;41eb   ; al VDP: direccion o registro
	ex (sp),hl			;41ed   ; espera
	ex (sp),hl			;41ee   ; al VDP
	ld b,c			;41ef
	ld c,098h		;41f0
	out (c),e		;41f2   ; la Y
	inc a			;41f4   ; respiro para el VDP
	dec a			;41f5
	out (c),d		;41f6   ; la X
	inc a			;41f8   ; respiro
	dec a			;41f9
	out (c),b		;41fa   ; el dibujo
	inc a			;41fc   ; respiro
	dec a			;41fd
	out (c),a		;41fe   ; un cero
	inc a			;4200   ; respiro
	dec a			;4201
	out (c),e		;4202   ; el segundo, encima del primero: otra vez la Y
	inc a			;4204   ; respiro
	dec a			;4205
	out (c),d		;4206   ; la X
	ld a,b			;4208
	add a,004h		;4209   ; el dibujo siguiente
	out (c),a		;420b
	ei			;420d
	ret			;420e
pon_un_sprite:		; Uno solo. No la llama nadie
	di			;420f
	ld a,l			;4210
	out (099h),a		;4211   ; al VDP: direccion o registro
	ld a,h			;4213
	add a,040h		;4214
	out (099h),a		;4216   ; al VDP: direccion o registro
	ex (sp),hl			;4218   ; espera
	ex (sp),hl			;4219   ; al VDP
	ld b,c			;421a
	ld c,098h		;421b
	out (c),e		;421d
	inc a			;421f   ; es cero?
	dec a			;4220
	out (c),d		;4221
	inc a			;4223   ; es cero?
	dec a			;4224
	out (c),b		;4225
	ei			;4227
	ret			;4228
atributos:		; Los atributos de una figura: HL la lista de piezas (dx, dy, dibujo), B la X, C la Y y E932 el primer dibujo
	di			;4229
	ld a,e			;422a
	out (099h),a		;422b   ; al VDP: direccion o registro
	ld a,d			;422d
	add a,040h		;422e
	out (099h),a		;4230   ; al VDP: direccion o registro
	ex (sp),hl			;4232   ; espera
	ex (sp),hl			;4233   ; al VDP
	ld a,(0e932h)		;4234   ; 0xE932 primer dibujo de la figura
	ld e,a			;4237
atributos_pieza:		; Otra pieza
	ld a,(hl)			;4238   ; x de la pieza; FFh acaba
	inc a			;4239
	jr z,atributos_fin		;423a   ; atributos_fin: Ya estan todas
	inc hl			;423c
	dec a			;423d
	jp m,atributos_atras		;423e   ; con signo
	add a,b			;4241
	jp atributos_x		;4242   ; atributos_x: Si se sale por un lado
atributos_atras:		; Hacia la izquierda
	neg		;4245
	ld d,a			;4247
	ld a,b			;4248
	sub d			;4249
atributos_x:		; Si se sale por un lado
	jr nc,atributos_dentro		;424a   ; atributos_dentro: Dentro
	ld a,0bfh		;424c   ; se ha salido: fuera de la pantalla
	out (098h),a		;424e   ; a la VRAM
	ld (0e9c3h),a		;4250   ; 0xE9C3 la Y, para el segundo sprite
	jp atributos_resto		;4253   ; atributos_resto: La X, el dibujo y un cero
atributos_dentro:		; Dentro
	ld d,a			;4256
	ld a,c			;4257
	add a,(hl)			;4258
	out (098h),a		;4259   ; la Y: la guarda, para el segundo sprite
	ld (0e9c3h),a		;425b   ; 0xE9C3 la Y, para el segundo sprite
	ld a,d			;425e
atributos_resto:		; La X, el dibujo y un cero; y otra vez lo mismo con el dibujo siguiente, para el segundo color
	out (098h),a		;425f   ; a la VRAM
	ld (0e9c4h),a		;4261   ; 0xE9C4 la X, para el segundo sprite
	ld a,e			;4264
	inc hl			;4265
	add a,(hl)			;4266
	out (098h),a		;4267   ; a la VRAM
	add a,004h		;4269
	ld d,a			;426b
	out (098h),a		;426c   ; a la VRAM
	ld a,(0e9c3h)		;426e   ; 0xE9C3 la Y, para el segundo sprite
	out (098h),a		;4271   ; a la VRAM
	ld a,(0e9c4h)		;4273   ; 0xE9C4 la X, para el segundo sprite
	out (098h),a		;4276   ; a la VRAM
	ld a,d			;4278
	add a,000h		;4279
	out (098h),a		;427b   ; a la VRAM
	inc hl			;427d
	add a,000h		;427e
	out (098h),a		;4280   ; a la VRAM
	jp atributos_pieza		;4282   ; atributos_pieza: Otra pieza
atributos_fin:		; Ya estan todas
	ei			;4285
	ret			;4286
atributos_espejo:		; Lo mismo del reves. No la llama nadie
	di			;4287
	ld a,e			;4288
	out (099h),a		;4289   ; al VDP: direccion o registro
	ld a,d			;428b
	add a,040h		;428c
	out (099h),a		;428e   ; al VDP: direccion o registro
	ex (sp),hl			;4290   ; espera
	ex (sp),hl			;4291   ; al VDP
	ld a,(0e932h)		;4292   ; 0xE932 primer dibujo de la figura
	ld e,a			;4295
atributos_espejo_pieza:		; Una pieza
	ld a,(hl)			;4296   ; es FFh, el final?
	inc a			;4297
	jr z,atributos_fin		;4298   ; atributos_fin: Ya estan todas
	inc hl			;429a
	dec a			;429b
	jp m,atributos_espejo_atras		;429c   ; atributos_espejo_atras: Hacia el otro lado
	ld d,a			;429f
	ld a,b			;42a0
	sub d			;42a1
	jp atributos_espejo_x		;42a2   ; atributos_espejo_x: Si se sale
atributos_espejo_atras:		; Hacia el otro lado
	neg		;42a5
	add a,b			;42a7
atributos_espejo_x:		; Si se sale
	jr nc,atributos_espejo_dentro		;42a8   ; atributos_espejo_dentro: Dentro
	ld a,0bfh		;42aa
	out (098h),a		;42ac   ; a la VRAM
	ld (0e9c3h),a		;42ae   ; 0xE9C3 la Y, para el segundo sprite
	jp atributos_espejo_resto		;42b1   ; atributos_espejo_resto: Lo demas
atributos_espejo_dentro:		; Dentro
	ld d,a			;42b4
	ld a,c			;42b5
	add a,(hl)			;42b6
	out (098h),a		;42b7   ; a la VRAM
	ld (0e9c3h),a		;42b9   ; 0xE9C3 la Y, para el segundo sprite
	ld a,d			;42bc
atributos_espejo_resto:		; Lo demas
	out (098h),a		;42bd   ; a la VRAM
	ld (0e9c4h),a		;42bf   ; 0xE9C4 la X, para el segundo sprite
	ld a,e			;42c2
	inc hl			;42c3
	add a,(hl)			;42c4
	out (098h),a		;42c5   ; a la VRAM
	add a,004h		;42c7
	ld d,a			;42c9
	out (098h),a		;42ca   ; a la VRAM
	ld a,(0e9c3h)		;42cc   ; 0xE9C3 la Y, para el segundo sprite
	out (098h),a		;42cf   ; a la VRAM
	ld a,(0e9c4h)		;42d1   ; 0xE9C4 la X, para el segundo sprite
	out (098h),a		;42d4   ; a la VRAM
	ld a,d			;42d6
	add a,000h		;42d7
	out (098h),a		;42d9   ; a la VRAM
	inc hl			;42db
	add a,000h		;42dc
	out (098h),a		;42de   ; a la VRAM
	jp atributos_espejo_pieza		;42e0   ; atributos_espejo_pieza: Una pieza
atributos_simple:		; Con un sprite por pieza. No la llama nadie
	di			;42e3
	ld a,e			;42e4
	out (099h),a		;42e5   ; al VDP: direccion o registro
	ld a,d			;42e7
	add a,040h		;42e8
	out (099h),a		;42ea   ; al VDP: direccion o registro
	ex (sp),hl			;42ec   ; espera
	ex (sp),hl			;42ed   ; al VDP
	ld a,(0e932h)		;42ee   ; 0xE932 primer dibujo de la figura
	ld e,a			;42f1
L_42F2:
	ld a,(hl)			;42f2   ; es FFh, el final?
	inc a			;42f3
	jr z,L_4324		;42f4
	inc hl			;42f6
	dec a			;42f7
	jp m,L_42FF		;42f8
	add a,b			;42fb
	jp L_4304		;42fc
L_42FF:
	neg		;42ff
	ld d,a			;4301
	ld a,b			;4302
	sub d			;4303
L_4304:
	jr nc,L_430D		;4304
	ld a,0bfh		;4306
	out (098h),a		;4308   ; a la VRAM
	jp L_4315		;430a
L_430D:
	ld d,a			;430d
	ld a,c			;430e
	add a,(hl)			;430f
	out (098h),a		;4310   ; a la VRAM
	ld a,d			;4312
	or a			;4313
	or a			;4314
L_4315:
	out (098h),a		;4315   ; a la VRAM
	ld a,e			;4317
	inc hl			;4318
	add a,(hl)			;4319
	out (098h),a		;431a   ; a la VRAM
	inc hl			;431c
	or a			;431d
	or a			;431e
	out (098h),a		;431f   ; a la VRAM
	jp L_42F2		;4321
L_4324:
	ei			;4324
	ret			;4325
atributos_simple_espejo:		; Con un sprite por pieza, del reves. No la llama nadie
	di			;4326
	ld a,e			;4327
	out (099h),a		;4328   ; al VDP: direccion o registro
	ld a,d			;432a
	add a,040h		;432b
	out (099h),a		;432d   ; al VDP: direccion o registro
	ex (sp),hl			;432f   ; espera
	ex (sp),hl			;4330   ; al VDP
	ld a,(0e932h)		;4331   ; 0xE932 primer dibujo de la figura
	ld e,a			;4334
L_4335:
	ld a,(hl)			;4335   ; es FFh, el final?
	inc a			;4336
	jr z,L_4324		;4337
	inc hl			;4339
	dec a			;433a
	jp m,L_4344		;433b
	ld d,a			;433e
	ld a,b			;433f
	sub d			;4340
	jp L_4347		;4341
L_4344:
	neg		;4344
	add a,b			;4346
L_4347:
	jr nc,L_4350		;4347
	ld a,05bh		;4349
	out (098h),a		;434b   ; a la VRAM
	jp L_4358		;434d
L_4350:
	ld d,a			;4350
	ld a,c			;4351
	add a,(hl)			;4352
	out (098h),a		;4353   ; a la VRAM
	ld a,d			;4355
	or a			;4356
	or a			;4357
L_4358:
	out (098h),a		;4358   ; a la VRAM
	ld a,e			;435a
	inc hl			;435b
	add a,(hl)			;435c
	out (098h),a		;435d   ; a la VRAM
	inc hl			;435f
	or a			;4360
	or a			;4361
	out (098h),a		;4362   ; a la VRAM
	jp L_4335		;4364
lee_nombres:		; Tres veces C bytes de la VRAM en HL a la RAM en DE (con C = 0, los 768 nombres de la pantalla)
	di			;4367
	ld a,l			;4368
	out (099h),a		;4369   ; al VDP: direccion o registro
	ld a,h			;436b
	out (099h),a		;436c   ; al VDP: direccion o registro
	ex (sp),hl			;436e   ; espera
	ex (sp),hl			;436f   ; al VDP
	ex de,hl			;4370
	ld b,c			;4371
	ld c,098h		;4372
	inir		;4374   ; C = 0: 256 bytes cada vez
	inir		;4376   ; de la VRAM, B bytes
	inir		;4378   ; de la VRAM, B bytes
	ei			;437a
	ret			;437b
escribe_nombres:		; Y al reves, de HL a la VRAM en DE
	di			;437c
	ld a,e			;437d
	out (099h),a		;437e   ; al VDP: direccion o registro
	ld a,d			;4380
	add a,040h		;4381
	out (099h),a		;4383   ; al VDP: direccion o registro
	ex (sp),hl			;4385   ; espera
	ex (sp),hl			;4386   ; al VDP
	ld b,c			;4387
	ld c,098h		;4388
	otir		;438a   ; a la VRAM, B bytes
	otir		;438c   ; a la VRAM, B bytes
	otir		;438e   ; a la VRAM, B bytes
	ei			;4390
	ret			;4391
a_vram_corto:		; C bytes de HL a la VRAM en DE (C = 0: 256)
	di			;4392
	ld a,e			;4393
	out (099h),a		;4394   ; al VDP: direccion o registro
	ld a,d			;4396
	add a,040h		;4397
	out (099h),a		;4399   ; al VDP: direccion o registro
	ex (sp),hl			;439b   ; espera
	ex (sp),hl			;439c   ; al VDP
	ld b,c			;439d
	ld c,098h		;439e
	otir		;43a0   ; a la VRAM, B bytes
	ei			;43a2
	ret			;43a3
a_vram:		; BC bytes de HL a la VRAM en DE
	di			;43a4
	ld a,e			;43a5
	out (099h),a		;43a6   ; al VDP: direccion o registro
	ld a,d			;43a8
	add a,040h		;43a9
	out (099h),a		;43ab   ; al VDP: direccion o registro
	ex (sp),hl			;43ad   ; espera
	ex (sp),hl			;43ae   ; al VDP
	ld a,b			;43af
	ld b,c			;43b0   ; la cuenta de paginas, en A
	ld c,098h		;43b1
	inc b			;43b3   ; es cero?
	dec b			;43b4   ; no hay resto
	jr z,a_vram_paginas		;43b5   ; a_vram_paginas: Las paginas de 256 enteras
	otir		;43b7   ; a la VRAM, B bytes
	or a			;43b9
	jr z,a_vram_fin		;43ba   ; a_vram_fin: Ya estan
a_vram_paginas:		; Las paginas de 256 enteras
	otir		;43bc   ; a la VRAM, B bytes
	dec a			;43be
	jr nz,a_vram_paginas		;43bf   ; a_vram_paginas: Las paginas de 256 enteras
a_vram_fin:		; Ya estan
	ei			;43c1
	ret			;43c2
llena_vram_b:		; DE bytes con B. No la llama nadie
	ld a,l			;43c3
	out (099h),a		;43c4   ; al VDP: direccion o registro
	ld a,h			;43c6
	add a,040h		;43c7
	out (099h),a		;43c9   ; al VDP: direccion o registro
	ex (sp),hl			;43cb   ; espera
	ex (sp),hl			;43cc   ; al VDP
	ld b,c			;43cd
	ld c,098h		;43ce
L_43D0:
	out (c),b		;43d0
	dec de			;43d2
	ld a,d			;43d3
	or e			;43d4
	jp nz,L_43D0		;43d5
	ret			;43d8
de_vram_corto:		; C bytes de la VRAM en HL a DE
	di			;43d9
	ld a,l			;43da
	out (099h),a		;43db   ; al VDP: direccion o registro
	ld a,h			;43dd
	out (099h),a		;43de   ; al VDP: direccion o registro
	ex (sp),hl			;43e0   ; espera
	ex (sp),hl			;43e1   ; al VDP
	ex de,hl			;43e2
	ld b,c			;43e3
	ld c,098h		;43e4
	inir		;43e6   ; de la VRAM, B bytes
	ei			;43e8
	ret			;43e9
de_vram:		; BC bytes de la VRAM en HL a DE
	di			;43ea
	ld a,l			;43eb
	out (099h),a		;43ec   ; al VDP: direccion o registro
	ld a,h			;43ee
	out (099h),a		;43ef   ; al VDP: direccion o registro
	ex (sp),hl			;43f1   ; espera
	ex (sp),hl			;43f2   ; al VDP
	ex de,hl			;43f3
	ld a,b			;43f4
	ld b,c			;43f5
	ld c,098h		;43f6
	inc b			;43f8   ; es cero?
	dec b			;43f9
	jr z,de_vram_paginas		;43fa   ; no hay resto
	inir		;43fc   ; de la VRAM, B bytes
	or a			;43fe
	jr z,L_4406		;43ff
de_vram_paginas:		; Las paginas enteras
	inir		;4401   ; de la VRAM, B bytes
	dec a			;4403
	jr nz,de_vram_paginas		;4404   ; de_vram_paginas: Las paginas enteras
L_4406:
	ei			;4406
	ret			;4407
pon_casilla:		; Cuatro letras seguidas desde E en la tabla de nombres, en HL: una casilla de 16 x 16
	ld a,h			;4408
	add a,040h		;4409
	ld h,a			;440b
	di			;440c
	ld c,099h		;440d
	out (c),l		;440f
	out (c),h		;4411
	ex (sp),hl			;4413   ; arriba a la izquierda
	ld c,098h		;4414
	out (c),e		;4416
	ex (sp),hl			;4418   ; y a la derecha
	inc e			;4419
	out (c),e		;441a
	ei			;441c
	inc e			;441d
	ld bc,00020h		;441e   ; 32 mas alla: la fila de abajo
	add hl,bc			;4421
	di			;4422
	ld c,099h		;4423
	out (c),l		;4425
	out (c),h		;4427
	ex (sp),hl			;4429   ; espera
	ex (sp),hl			;442a   ; al VDP
	ld c,098h		;442b   ; abajo
	out (c),e		;442d
	inc e			;442f
	out (c),e		;4430
	ei			;4432
	ret			;4433
pon_paleta:		; C colores desde el E, sacados de HL
	di			;4434
	ld a,c			;4435
	ld c,099h		;4436
	out (c),e		;4438   ; R#16: el primero
	ld e,090h		;443a
	out (c),e		;443c   ; dos bytes por color
	ld c,09ah		;443e
	add a,a			;4440
	ld b,a			;4441
	otir		;4442   ; a la VRAM, B bytes
	ei			;4444
	ret			;4445
pon_color:		; El color A de la paleta: E (rojo y azul) y D (verde)
	di			;4446
	ld c,099h		;4447
	out (c),a		;4449
	ld a,090h		;444b
	out (c),a		;444d
	ld c,09ah		;444f
	out (c),e		;4451
	out (c),d		;4453
	ei			;4455
	ret			;4456
bit_de:		; 1 desplazado C veces. No la llama nadie
	ld c,a			;4457
	ld a,001h		;4458
L_445A:
	rr c		;445a
	rla			;445c
	jp nc,L_445A		;445d
	ret			;4460
descomprime_vram:		; BC bytes comprimidos en HL a la VRAM en DE
	di			;4461
	ld a,e			;4462
	out (099h),a		;4463   ; al VDP: direccion o registro
	ld a,d			;4465
	add a,040h		;4466
	out (099h),a		;4468   ; al VDP: direccion o registro
	ex (sp),hl			;446a   ; espera
	ex (sp),hl			;446b   ; al VDP
	ld d,b			;446c
	ld e,c			;446d
	ld c,098h		;446e
descomprime_racha:		; Otra racha
	ld a,d			;4470
	or e			;4471
	jr z,L_4491		;4472
	ld b,(hl)			;4474   ; la cuenta
	inc hl			;4475
	dec de			;4476
	ld a,b			;4477   ; bit 7: repetido
	rlca			;4478
	jr nc,descomprime_suelto		;4479   ; descomprime_suelto: Tal cual
	rra			;447b   ; mas tres
	add a,083h		;447c
	ld b,a			;447e
	ld a,(hl)			;447f
	inc hl			;4480
	dec de			;4481
L_4482:
	out (c),a		;4482   ; siempre el mismo
	djnz L_4482		;4484
	jr descomprime_racha		;4486   ; descomprime_racha: Otra racha
descomprime_suelto:		; Tal cual
	ld a,(hl)			;4488
	inc hl			;4489
	dec de			;448a
	out (c),a		;448b
	djnz descomprime_suelto		;448d   ; descomprime_suelto: Tal cual
	jr descomprime_racha		;448f   ; descomprime_racha: Otra racha
L_4491:
	ei			;4491
	ret			;4492
numera_tercio:		; Escribe 0, 1, 2... 255 en la VRAM desde HL
	di			;4493
	ld a,l			;4494
	out (099h),a		;4495   ; al VDP: direccion o registro
	ld a,h			;4497
	add a,040h		;4498
	out (099h),a		;449a   ; al VDP: direccion o registro
	ex (sp),hl			;449c   ; espera
	ex (sp),hl			;449d   ; al VDP
	ld c,098h		;449e
L_44A0:
	out (c),l		;44a0
	inc l			;44a2
	jr nz,L_44A0		;44a3
	ei			;44a5
	ret			;44a6
bdos:		; Llama a 0x0005: en un cartucho no hay nada ahi. Biblioteca de C a la que no llama nadie
	ld h,b			;44a7
	ld l,c			;44a8
	ld c,a			;44a9
	call 00005h		;44aa
	ret			;44ad
copia:		; LDIR
	ldir		;44ae
	ret			;44b0
copia_atras:		; LDDR. No la llama nadie
	lddr		;44b1
	ret			;44b3
salta_lineas:		; HL avanza hasta detras del E-esimo byte igual a C: asi se busca la linea E de un texto
	dec e			;44b4
	inc e			;44b5
	ret z			;44b6   ; E = 0: la primera
	ld a,c			;44b7
	ld bc,02000h		;44b8
L_44BB:
	cpir		;44bb   ; la siguiente marca
	dec e			;44bd
	jr nz,L_44BB		;44be
	ret			;44c0
busca_byte:		; HL avanza hasta detras del primer byte E
	ld a,e			;44c1
	ld bc,02000h		;44c2
	cpir		;44c5
	ret			;44c7
borra_ram:		; DE bytes desde HL con C
	ld (hl),c			;44c8
	ld b,d			;44c9
	ld c,e			;44ca
	ld e,l			;44cb   ; DE = HL
	ld d,h			;44cc
	inc de			;44cd
	dec bc			;44ce
	ld a,c			;44cf   ; el primero, y los demas copiados del anterior
	or b			;44d0
	ret z			;44d1
	ldir		;44d2
	ret			;44d4
llama_banco:		; Llama a la rutina E de la tabla del banco A, que pone en 0xA000. BC le llega en HL
	ld (07800h),a		;44d5   ; el banco, en 0xA000
	ld d,a			;44d8
	ld a,(0e2b6h)		;44d9   ; el que habia
	ld (0e9c5h),a		;44dc   ; 0xE9C5 el banco que habia
	ld a,d			;44df   ; apuntado el nuevo
	ld (0e2b6h),a		;44e0   ; 0xE2B6 banco puesto en 0xA000
	ld hl,vuelve_banco		;44e3   ; volvera a 44F3
	push hl			;44e6
	ld a,e			;44e7   ; dos bytes por entrada
	add a,a			;44e8
	ld l,a			;44e9
	ld h,0a0h		;44ea   ; la tabla esta en 0xA000
	ld e,(hl)			;44ec   ; la direccion
	inc hl			;44ed
	ld d,(hl)			;44ee
	push de			;44ef   ; a ella
	ld h,b			;44f0   ; lo que le pasan
	ld l,c			;44f1
	ret			;44f2
vuelve_banco:		; Vuelve a poner el banco que habia, y devuelve A
	ld e,a			;44f3
	ld a,(0e9c5h)		;44f4   ; 0xE9C5 el banco que habia
	ld (0e2b6h),a		;44f7   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;44fa
	ld a,e			;44fd
	ret			;44fe
llama_banco_0B:		; Lo mismo para el banco 0B, que en este cartucho son datos. No la llama nadie
	ld hl,vuelve_banco		;44ff
	push hl			;4502
	add a,a			;4503
	ld l,a			;4504
	ld a,00bh		;4505
	ld (07800h),a		;4507
	ld h,0a0h		;450a
	ld a,(hl)			;450c   ; la palabra a la que apunta
	inc hl			;450d
	ld h,(hl)			;450e
	ld l,a			;450f   ; en HL
	push hl			;4510
	ld hl,0e2b8h		;4511   ; 0xE2B8 cuadros pasados
	ret			;4514
llama_banco_12:		; Llama a la rutina A de la tabla del banco 12, puesto un momento en 0x6000
	di			;4515
	ld hl,vuelve_banco_1		;4516   ; volvera a 452A
	push hl			;4519
	add a,a			;451a
	ld l,a			;451b   ; la tabla esta en 0x6000
	ld h,060h		;451c   ; el banco de la musica
	ld a,012h		;451e
	ld (06800h),a		;4520
	ld c,(hl)			;4523   ; la palabra, en BC
	inc hl			;4524
	ld b,(hl)			;4525
	push bc			;4526
	ld h,d			;4527
	ld l,e			;4528
	ret			;4529
vuelve_banco_1:		; Vuelve a poner el banco 1 en 0x6000
	ld a,001h		;452a
	ld (06800h),a		;452c
	ei			;452f
	ret			;4530
toca:		; La rutina 0 del banco 12: un paso de la musica
	ld a,012h		;4531
	ld (0e9c6h),a		;4533   ; marca que se esta dentro
	ld (06800h),a		;4536
	ld hl,toca_vuelve		;4539   ; volvera a 4545
	push hl			;453c
	ld hl,06000h		;453d   ; la primera de la tabla
	ld c,(hl)			;4540   ; la palabra, en BC
	inc hl			;4541
	ld b,(hl)			;4542
	push bc			;4543
	ret			;4544
toca_vuelve:		; Vuelve el banco 1, y quita la marca
	ld a,001h		;4545
	ld (06800h),a		;4547
	dec a			;454a
	ld (0e9c6h),a		;454b   ; 0xE9C6 la musica esta a medias
	ret			;454e
columna_vram:		; Escribe E en 32 sitios de la VRAM, de ocho en ocho. No la llama nadie
	ld d,008h		;454f
	ld c,098h		;4551
	ld b,020h		;4553
	di			;4555
L_4556:
	ld a,l			;4556
	out (099h),a		;4557   ; al VDP: direccion o registro
	ld a,h			;4559
	add a,040h		;455a
	out (099h),a		;455c   ; al VDP: direccion o registro
	ex (sp),hl			;455e   ; espera
	ex (sp),hl			;455f   ; al VDP
	out (c),e		;4560
	ld a,l			;4562
	add a,d			;4563
	ld l,a			;4564
	djnz L_4556		;4565
	ei			;4567
	ret			;4568
copia_retrato:		; El VDP copia (HMMM) 48 x 48 puntos: L la X y H la pagina de donde sale; E, D, B, C a donde
	di			;4569
	push bc			;456a
	call espera_vdp		;456b   ; a que acabe la anterior
	ld c,098h		;456e
	inc c			;4570   ; R#32
	ld a,020h		;4571   ; R#32: primer registro de la orden
	out (c),a		;4573
	ld a,091h		;4575   ; R#17: seguidos
	out (c),a		;4577
	inc c			;4579
	inc c			;457a
	out (c),l		;457b   ; R#32: X de origen
	out (c),h		;457d   ; R#33: X de origen (alto)
	out (c),e		;457f   ; X e Y de origen
	out (c),d		;4581   ; R#35: Y de origen (pagina)
	xor a			;4583
	pop de			;4584
	out (c),d		;4585   ; R#36: X de destino
	out (c),a		;4587   ; R#37: X de destino (alto)
	out (c),e		;4589   ; R#38: Y de destino
	ld a,002h		;458b   ; X de destino
	out (c),a		;458d   ; R#39: Y de destino (pagina)
	xor a			;458f   ; Y de destino
	ld de,00030h		;4590   ; pagina 2: la que se ve
	out (c),e		;4593   ; R#40: puntos de ancho
	out (c),d		;4595   ; 48 puntos
	out (c),e		;4597   ; R#42: lineas de alto
	out (c),d		;4599   ; y 48 lineas
	out (c),a		;459b   ; R#44: color
	out (c),a		;459d   ; R#45: hacia donde y a que memoria
	ld a,0d0h		;459f   ; la orden HMMM
	out (c),a		;45a1   ; R#46: la orden
	ei			;45a3
	ret			;45a4
copia_mapa:		; Lo mismo con 128 x 128 puntos: el mapa de ver con la gema
	di			;45a5
	push bc			;45a6
	call espera_vdp		;45a7   ; espera_vdp: Espera a que el VDP acabe la orden
	ld c,098h		;45aa
	inc c			;45ac
	ld a,020h		;45ad   ; R#32: primer registro de la orden
	out (c),a		;45af
	ld a,091h		;45b1   ; R#17: seguidos
	out (c),a		;45b3
	inc c			;45b5
	inc c			;45b6
	out (c),l		;45b7   ; R#32: X de origen
	out (c),h		;45b9   ; R#33: X de origen (alto)
	out (c),e		;45bb   ; R#34: Y de origen
	out (c),d		;45bd   ; R#35: Y de origen (pagina)
	xor a			;45bf
	pop de			;45c0
	out (c),d		;45c1   ; R#36: X de destino
	out (c),a		;45c3   ; R#37: X de destino (alto)
	out (c),e		;45c5   ; R#38: Y de destino
	ld a,002h		;45c7
	out (c),a		;45c9   ; R#39: Y de destino (pagina)
	xor a			;45cb
	ld de,00080h		;45cc
	out (c),e		;45cf   ; R#40: puntos de ancho
	out (c),d		;45d1   ; 128 puntos
	out (c),e		;45d3   ; R#42: lineas de alto
	out (c),d		;45d5   ; R#43: alto (alto)
	out (c),a		;45d7   ; R#44: color
	out (c),a		;45d9   ; R#45: hacia donde y a que memoria
	ld a,0d0h		;45db   ; la orden HMMM
	out (c),a		;45dd   ; R#46: la orden
	ei			;45df
	ret			;45e0
rellena:		; El VDP rellena (HMMV) el rectangulo de L, H a E, D con C, en la pagina 2
	di			;45e1
	call espera_vdp		;45e2   ; espera_vdp: Espera a que el VDP acabe la orden
	ld b,c			;45e5
	ld c,098h		;45e6
	inc c			;45e8
	ld a,024h		;45e9   ; R#36: primer registro de la orden
	out (c),a		;45eb
	ld a,091h		;45ed   ; R#36
	out (c),a		;45ef
	inc c			;45f1
	inc c			;45f2
	xor a			;45f3
	out (c),h		;45f4   ; R#36: X de destino
	out (c),a		;45f6   ; la X
	ld a,002h		;45f8
	out (c),l		;45fa   ; la Y
	out (c),a		;45fc   ; pagina 2
	ld a,e			;45fe
	sub l			;45ff   ; el ancho
	ld l,a			;4600
	ld a,d			;4601
	sub h			;4602   ; y el alto
	ld e,a			;4603
	xor a			;4604
	ld d,a			;4605
	inc de			;4606
	out (c),e		;4607   ; R#40: puntos de ancho
	out (c),d		;4609   ; R#41: ancho (alto)
	out (c),l		;460b   ; R#42: lineas de alto
	out (c),a		;460d   ; R#43: alto (alto)
	out (c),b		;460f   ; el color
	xor a			;4611
	out (c),a		;4612   ; R#45: hacia donde y a que memoria
	ld a,0c0h		;4614   ; la orden HMMV
	out (c),a		;4616   ; R#46: la orden
	ei			;4618
	ret			;4619
espera_vdp:		; Espera a que el VDP acabe la orden
	ld a,002h		;461a
	call lee_estado		;461c   ; lee_estado: Lee el registro de estado A del VDP
	and 001h		;461f   ; bit 0 del S#2: ocupado
	jp nz,espera_vdp		;4621   ; espera_vdp: Espera a que el VDP acabe la orden
	xor a			;4624
	call lee_estado		;4625   ; y vuelve a poner el S#0
	ret			;4628
lee_estado:		; Lee el registro de estado A del VDP
	push bc			;4629
	ld c,098h		;462a
	inc c			;462c
	out (c),a		;462d
	ld a,08fh		;462f   ; R#15
	out (c),a		;4631
	in a,(c)		;4633
	pop bc			;4635
	ret			;4636
espera_vdp_sola:		; La misma espera, suelta. No la llama nadie
	di			;4637
	call espera_vdp		;4638   ; espera_vdp: Espera a que el VDP acabe la orden
	ei			;463b
	ret			;463c
letra_a_puntos:		; Pasa una fila de una letra (A) a cuatro bytes de SCREEN 5 en DE: C la tinta sobre 0
	ex de,hl			;463d
	ld b,a			;463e
	ld a,c			;463f
	sla a		;4640
	sla a		;4642
	sla a		;4644
	sla a		;4646
	ld d,a			;4648
	or c			;4649   ; la tinta en los dos puntos
	ld e,a			;464a
	ld a,b			;464b
	ld b,004h		;464c   ; cuatro parejas
L_464E:
	rla			;464e
	jp nc,letra_no_izquierda		;464f   ; el punto de la izquierda
	rla			;4652
	jp nc,letra_izquierda		;4653   ; y el de la derecha
	ld (hl),e			;4656   ; los dos
	jp L_4668		;4657
letra_izquierda:		; Solo el de la izquierda
	ld (hl),d			;465a
	jp L_4668		;465b
letra_no_izquierda:		; El de la izquierda no
	rla			;465e
	jp nc,letra_ninguno		;465f   ; letra_ninguno: Ninguno
	ld (hl),c			;4662   ; solo el de la derecha
	jp L_4668		;4663
letra_ninguno:		; Ninguno
	ld (hl),000h		;4666
L_4668:
	inc hl			;4668
	djnz L_464E		;4669
	ret			;466b
pon_letra_5:		; Copia (HMMM) la letra A, 8 x 8, a la X = E, Y = C de la SCREEN 5
	di			;466c
	ld d,a			;466d
	ld h,c			;466e
	call espera_vdp		;466f   ; espera_vdp: Espera a que el VDP acabe la orden
	ld c,098h		;4672
	inc c			;4674
	ld a,020h		;4675   ; R#32: primer registro de la orden
	out (c),a		;4677   ; R#32
	ld a,091h		;4679   ; R#17: seguidos
	out (c),a		;467b
	inc c			;467d
	inc c			;467e
	ld a,d			;467f
	and 01fh		;4680
	add a,a			;4682   ; 32 letras por fila: la X
	add a,a			;4683   ; x4
	add a,a			;4684   ; x8
	out (c),a		;4685   ; R#32: X de origen
	xor a			;4687
	out (c),a		;4688   ; R#33: X de origen (alto)
	ld a,d			;468a
	rlca			;468b
	rlca			;468c
	rlca			;468d
	and 007h		;468e
	add a,a			;4690   ; la fila
	add a,a			;4691   ; x4
	add a,a			;4692   ; x8
	add a,080h		;4693   ; desde la linea 128 de la pagina 3
	out (c),a		;4695   ; R#34: Y de origen
	xor a			;4697
	out (c),a		;4698   ; R#35: Y de origen (pagina)
	xor a			;469a
	out (c),e		;469b   ; R#36: X de destino
	out (c),a		;469d   ; R#37: X de destino (alto)
	out (c),h		;469f   ; R#38: Y de destino
	ld a,002h		;46a1
	out (c),a		;46a3   ; R#39: Y de destino (pagina)
	ld de,00008h		;46a5
	out (c),e		;46a8   ; R#40: puntos de ancho
	out (c),d		;46aa   ; ocho puntos por lado
	out (c),e		;46ac   ; R#42: lineas de alto
	out (c),d		;46ae   ; R#43: alto (alto)
	xor a			;46b0
	out (c),a		;46b1   ; R#44: color
	out (c),a		;46b3   ; R#45: hacia donde y a que memoria
	ld a,0d0h		;46b5   ; la orden HMMM
	out (c),a		;46b7   ; R#46: la orden
	ei			;46b9
	ret			;46ba
interrupcion:		; Lo de cada cuadro: pantalla nueva, temblor, musica, relojes y cambio de sprites
	ld a,(0e2c3h)		;46bb   ; hay pantalla preparada
	or a			;46be   ; es cero?
	jp z,int_temblor		;46bf   ; int_temblor: Si no la hay
	call saca_pantalla		;46c2   ; la saca a la VRAM
	xor a			;46c5
	ld (0e2c3h),a		;46c6   ; 0xE2C3 hay pantalla preparada
	jp int_musica		;46c9   ; int_musica: La musica
int_temblor:		; Si no la hay
	ld a,(0e2c4h)		;46cc   ; tiembla la tierra
	or a			;46cf   ; es cero?
	jp z,int_musica		;46d0   ; int_musica: La musica
	call tiembla		;46d3   ; tiembla: Un cuadro del terremoto
int_musica:		; La musica
	ld a,(0e9c6h)		;46d6   ; 0xE9C6 la musica esta a medias
	or a			;46d9   ; si no se ha quedado a medias
	jp nz,int_relojes		;46da   ; int_relojes: Los relojes
	call toca		;46dd   ; toca: La rutina 0 del banco 12
int_relojes:		; Los relojes: suben todos uno
	ld hl,0e2b8h		;46e0   ; 0xE2B8 cuadros pasados
	inc (hl)			;46e3
	ld hl,0e2b9h		;46e4   ; 0xE2B9 cuadros con la misma tecla
	inc (hl)			;46e7
	ld hl,0e7c6h		;46e8   ; 0xE7C6 cuadros del cursor
	inc (hl)			;46eb
	ld hl,0e9b9h		;46ec   ; 0xE9B9 cuadros del terremoto
	inc (hl)			;46ef
	ld hl,0e2c0h		;46f0   ; 0xE2C0 cuenta hasta el siguiente cuadro
	inc (hl)			;46f3
	ld a,(0e2c1h)		;46f4   ; 0xE2C1 cuenta de 22 cuadros
	inc a			;46f7
	ld (0e2c1h),a		;46f8   ; 0xE2C1 cuenta de 22 cuadros
	cp 016h		;46fb   ; compara con 22
	jp c,int_ajuste		;46fd   ; int_ajuste: Cambia de tabla de sprites en cada cuadro
	xor a			;4700
	ld (0e2c1h),a		;4701   ; 0xE2C1 cuenta de 22 cuadros
	ld e,006h		;4704   ; cada 22 cuadros
	ld a,(0e2c2h)		;4706   ; 0xE2C2 tabla de dibujos de sprite que se ve
	xor 001h		;4709
	ld (0e2c2h),a		;470b   ; 0xE2C2 tabla de dibujos de sprite que se ve
	call vdp_registro		;470e   ; vdp_registro: A al registro E del VDP
int_ajuste:		; Cambia de tabla de sprites en cada cuadro
	ld e,00bh		;4711   ; (R#6) la otra mitad de los dibujos: los personajes mueven los pies
	ld a,(0e2b7h)		;4713   ; y (R#11)
	xor 001h		;4716
	ld (0e2b7h),a		;4718   ; 0xE2B7 tabla de sprites que se ve
	call vdp_registro		;471b   ; la otra tabla de atributos: asi se ven 64 sprites en dos veces
	ret			;471e
prepara_juego:		; La musica, los relojes y el PSG
	ld a,003h		;471f
	ld (0e2b6h),a		;4721   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;4724   ; el banco 3
	call prepara_sonido		;4727   ; prepara_sonido: La rutina 3 del banco 12 y el PSG
	xor a			;472a
	ld (0e2b7h),a		;472b   ; 0xE2B7 tabla de sprites que se ve
	ld (0e9c6h),a		;472e   ; 0xE9C6 la musica esta a medias
	ld (0e2c4h),a		;4731   ; sin el clic de las teclas
	ld (0f3dbh),a		;4734   ; 0xF3DB CLIKSW
	xor a			;4737
	ld (0e2bfh),a		;4738   ; 0xE2BF cuadro de las letras que se mueven
	ld (0e2c0h),a		;473b   ; 0xE2C0 cuenta hasta el siguiente cuadro
	xor a			;473e
	ld (0e2c1h),a		;473f   ; 0xE2C1 cuenta de 22 cuadros
	ld a,00eh		;4742   ; dibujos de sprite en 0x7000
	ld (0e2c2h),a		;4744   ; 0xE2C2 tabla de dibujos de sprite que se ve
	call vacia_1		;4747   ; vacia_1: Un `ret`
	ret			;474a
prepara_sonido:		; La rutina 3 del banco 12 y el PSG
	ld de,00000h		;474b
	ld a,003h		;474e
	call llama_banco_12		;4750   ; llama_banco_12: Llama a la rutina A de la tabla del banco 12, puesto un momento en 0x6
	call calla		;4753   ; calla: GICINI
	ld e,0b8h		;4756   ; (registro 7) tres canales de tono
	ld a,007h		;4758   ; registro 7
	call escribe_psg		;475a   ; escribe_psg: WRTPSG
	ret			;475d
calla_todo:		; Calla el PSG. No la llama nadie
	call vacia_2		;475e   ; vacia_2: Otro `ret`
	call calla		;4761   ; calla: GICINI
	ret			;4764
espera_paso:		; Espera a que pasen los cuadros de un paso (E9B8), y pone el reloj a cero
	ld hl,0e9b8h		;4765   ; 0xE9B8 cuadros por paso
	ld a,(0e2b8h)		;4768   ; 0xE2B8 cuadros pasados
	cp (hl)			;476b
	jp c,espera_paso		;476c   ; espera_paso: Espera a que pasen los cuadros de un paso
	xor a			;476f
	ld (0e2b8h),a		;4770   ; 0xE2B8 cuadros pasados
	ret			;4773
boton_2_a:		; El segundo boton del mando A: 0 la tecla GRAPH, 1 y 2 los mandos
	or a			;4774
	jp nz,boton_2_puerto		;4775   ; boton_2_puerto: Los puertos
	ld a,006h		;4778   ; la fila 6 del teclado
	call mira_teclas		;477a   ; mira_teclas: SNSMAT
	and 004h		;477d   ; bit 2: GRAPH
	jp nz,boton_2_no		;477f   ; boton_2_no: No
	ld a,001h		;4782   ; devuelve 1
	ret			;4784
boton_2_no:		; No
	xor a			;4785   ; devuelve 0
	ret			;4786
boton_2_puerto:		; Los puertos: el bit 5 del registro 14
	dec a			;4787
	add a,a			;4788   ; x2
	add a,a			;4789   ; x4
	add a,a			;478a   ; x8
	add a,a			;478b   ; x2
	add a,a			;478c   ; x4
	add a,a			;478d   ; x8
	sub 071h		;478e   ; el puerto 1 o el 2
	ld e,a			;4790
	ld c,00eh		;4791
	ld a,00fh		;4793   ; los registros 15 y 14
	call lee_mando_psg		;4795   ; lee_mando_psg: Escribe E en el registro A y lee el registro C
	and 020h		;4798
	jp nz,boton_2_no_puerto		;479a   ; boton_2_no_puerto: No
	ld a,001h		;479d   ; devuelve 1
	ret			;479f
boton_2_no_puerto:		; No
	xor a			;47a0   ; devuelve 0
	ret			;47a1
boton_2:		; El segundo boton de cualquiera: GRAPH o el boton 2 de los mandos
	xor a			;47a2
	call boton_2_a		;47a3   ; boton_2_a: El segundo boton del mando A
	or a			;47a6   ; que ha dicho?
	jp nz,boton_2_si		;47a7   ; boton_2_si: Si
	ld a,001h		;47aa
	call boton_2_a		;47ac   ; boton_2_a: El segundo boton del mando A
	or a			;47af   ; que ha dicho?
	jp nz,boton_2_si		;47b0   ; boton_2_si: Si
	ld a,002h		;47b3
	call boton_2_a		;47b5   ; boton_2_a: El segundo boton del mando A
	or a			;47b8   ; que ha dicho?
	jp z,boton_2_nadie		;47b9   ; boton_2_nadie: Ninguno
boton_2_si:		; Si
	ld a,001h		;47bc   ; devuelve 1
	ret			;47be
boton_2_nadie:		; Ninguno
	xor a			;47bf   ; devuelve 0
	ret			;47c0
portada:		; Monta la portada: SCREEN 5, la imagen de los bancos 10 y 11 y su paleta
	call 07c51h		;47c1   ; b01 a_screen_5: Pasa a SCREEN 5
	xor a			;47c4   ; a oscuras
	call 07ba8h		;47c5   ; b01 pon_colores: De golpe
	ld a,010h		;47c8   ; la imagen, en 0x8000
	ld (07000h),a		;47ca
	ld a,011h		;47cd   ; y 0xA000
	ld (07800h),a		;47cf
	ld e,00eh		;47d2   ; R#14
	ld a,004h		;47d4   ; la pagina 2 de la VRAM
	call vdp_registro		;47d6   ; vdp_registro: A al registro E del VDP
	ld bc,03d50h		;47d9   ; 0x3D50 bytes comprimidos
	ld de,00000h		;47dc   ; a la VRAM 0x0000
	ld hl,08000h		;47df
	call descomprime_vram		;47e2   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	ld e,00eh		;47e5   ; R#14
	xor a			;47e7
	call vdp_registro		;47e8   ; la paleta 6
	ld a,006h		;47eb
	call 07a3ch		;47ed   ; el banco 2 otra vez
	ld a,002h		;47f0
	ld (07000h),a		;47f2   ; y el que hubiera
	ld a,(0e2b6h)		;47f5   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;47f8   ; se enciende poco a poco
	ld a,001h		;47fb
	call 07af7h		;47fd   ; b01 enciende: Los colores, poco a poco
	ret			;4800
colores_grupo:		; Los colores de los cuatro del grupo
	xor a			;4801
colores_grupo_uno:		; Otro
	cp 004h		;4802
	ret nc			;4804
	ld l,a			;4805
	ld h,000h		;4806   ; el indice, en 16 bits
	add hl,hl			;4808   ; x2
	add hl,hl			;4809   ; x4
	add hl,hl			;480a   ; x8
	ld bc,0e233h		;480b   ; 0xE233 oficio con que se pinta
	add hl,bc			;480e   ; el que toca
	ld e,(hl)			;480f
	ld c,001h		;4810
	push af			;4812   ; su oficio
	call color_figura		;4813   ; color_figura: Pone los colores de una figura de 16 x 16
	pop af			;4816
	inc a			;4817
	jp colores_grupo_uno		;4818   ; colores_grupo_uno: Otro
color_marcado:		; Los sprites del que elige, en blanco: C 2Fh en sus 32 lineas
	ld e,00eh		;481b   ; R#14
	push af			;481d
	ld a,002h		;481e   ; valor 0x02
	call vdp_registro		;4820   ; vdp_registro: A al registro E del VDP
	pop hl			;4823
	ld l,h			;4824
	ld h,000h		;4825   ; el indice, en 16 bits
	add hl,hl			;4827   ; x2
	add hl,hl			;4828   ; x4
	add hl,hl			;4829   ; x8
	add hl,hl			;482a   ; x16
	add hl,hl			;482b   ; x32
	ld bc,01c00h		;482c
	add hl,bc			;482f
	ld de,00020h		;4830   ; 0x0020 bytes
	ld c,02fh		;4833   ; con 0x2F
	call llena_vram		;4835   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld e,00eh		;4838   ; R#14
	xor a			;483a
	call vdp_registro		;483b   ; vdp_registro: A al registro E del VDP
	ret			;483e

; ----------------------------------------------------------------------
; DATOS t_color_gente: Que juego de colores lleva cada uno: los once oficios,
;   los 19 personajes y los monstruos pequenos
;   0x483f..0x4868  (41 bytes)
DATA_t_color_gente:
	defb 000h,002h,000h,001h,002h,001h,001h,002h,000h,000h,001h,000h,000h,000h,000h,001h	; 483f  ................
	defb 001h,000h,002h,000h,000h,000h,002h,002h,002h,001h,002h,000h,000h,002h,000h,000h	; 484f  ................
	defb 003h,003h,003h,003h,003h,003h,003h,004h,002h	; 485f  .........

; ----------------------------------------------------------------------
; DATOS t_color_1: Color de cada linea del sprite primero, por juego
;   0x4868..0x486d  (5 bytes)
DATA_t_color_1:
	defb 024h,022h,025h,02dh,021h	; 4868

; ----------------------------------------------------------------------
; DATOS t_color_2: Color de cada linea del segundo sprite (el bit 6 los suma),
;   por juego
;   0x486d..0x4872  (5 bytes)
DATA_t_color_2:
	defb 06bh,06ch,06ah,021h,021h	; 486d

; ======================================================================
; CODIGO 0x4872..0x4d1a  (1192 bytes)
; ======================================================================


color_figura:		; Pone los colores de una figura de 16 x 16: A el hueco, E quien es, C si es del grupo
	push de			;4872
	ld e,00eh		;4873
	ld (0e9c7h),a		;4875   ; 0xE9C7 el hueco
	ld a,002h		;4878   ; valor 0x02
	ld hl,0e9c8h		;487a   ; 0xE9C8 si es del grupo
	ld (hl),c			;487d
	call vdp_registro		;487e   ; vdp_registro: A al registro E del VDP
	pop hl			;4881
	ld h,000h		;4882
	ld bc,0483fh		;4884   ; tabla t_color_gente
	add hl,bc			;4887   ; la entrada que toca
	ld l,(hl)			;4888
	ld h,000h		;4889   ; el indice, en 16 bits
	push hl			;488b
	ld bc,04868h		;488c   ; el del primer sprite
	add hl,bc			;488f
	ld c,(hl)			;4890
	push bc			;4891
	ld hl,(0e9c7h)		;4892   ; 0xE9C7 el hueco
	ld h,000h		;4895
	add hl,hl			;4897   ; x2
	add hl,hl			;4898   ; x4
	add hl,hl			;4899   ; x8
	add hl,hl			;489a   ; x16
	add hl,hl			;489b   ; x32
	ld bc,01c00h		;489c
	add hl,bc			;489f
	ld de,00010h		;48a0
	pop bc			;48a3
	ld (0e9c9h),hl		;48a4   ; 0xE9C9 sitio de los colores en la VRAM
	ld a,c			;48a7
	ld (0e9cbh),a		;48a8   ; 0xE9CB el color
	call llena_vram		;48ab   ; llena_vram: DE bytes de la VRAM desde HL con C
	pop hl			;48ae   ; la primera pareja de sprites
	ld h,000h		;48af
	ld bc,0486dh		;48b1   ; tabla t_color_2
	add hl,bc			;48b4   ; el del segundo
	ld c,(hl)			;48b5
	push bc			;48b6
	ld hl,(0e9c9h)		;48b7   ; 0xE9C9 sitio de los colores en la VRAM
	ld bc,00010h		;48ba
	add hl,bc			;48bd
	ld de,00010h		;48be   ; 0x0010 bytes
	pop bc			;48c1
	push bc			;48c2
	call llena_vram		;48c3   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld e,00eh		;48c6   ; R#14
	xor a			;48c8
	call vdp_registro		;48c9   ; vdp_registro: A al registro E del VDP
	ld hl,0e9c8h		;48cc   ; en la otra tabla
	ld c,(hl)			;48cf
	inc c			;48d0   ; los del grupo van al final
	dec c			;48d1
	jp z,color_figura_grupo		;48d2   ; color_figura_grupo: Los del grupo
	ld hl,(0e9c7h)		;48d5   ; 0xE9C7 el hueco
	ld h,000h		;48d8
	add hl,hl			;48da   ; x2
	add hl,hl			;48db   ; x4
	add hl,hl			;48dc   ; x8
	add hl,hl			;48dd   ; x16
	add hl,hl			;48de   ; x32
	ld bc,01d80h		;48df
	add hl,bc			;48e2
	jp color_figura_otra		;48e3   ; color_figura_otra: En la otra tabla
color_figura_grupo:		; Los del grupo
	ld hl,(0e9c7h)		;48e6   ; 0xE9C7 el hueco
	ld h,000h		;48e9
	add hl,hl			;48eb   ; x2
	add hl,hl			;48ec   ; x4
	add hl,hl			;48ed   ; x8
	add hl,hl			;48ee   ; x16
	add hl,hl			;48ef   ; x32
	ld bc,01de0h		;48f0
	ld a,c			;48f3   ; resta de dos parejas
	sub l			;48f4
	ld l,a			;48f5   ; la parte baja
	ld a,b			;48f6
	sbc a,h			;48f7   ; la alta, con lo que se lleve
	ld h,a			;48f8
color_figura_otra:		; En la otra tabla
	ld a,(0e9cbh)		;48f9   ; 0xE9CB el color
	ld c,a			;48fc
	ld de,00010h		;48fd   ; 0x0010 bytes
	ld (0e9c9h),hl		;4900   ; 0xE9C9 sitio de los colores en la VRAM
	call llena_vram		;4903   ; llena_vram: DE bytes de la VRAM desde HL con C
	pop bc			;4906
	push bc			;4907
	ld hl,(0e9c9h)		;4908   ; 0xE9C9 sitio de los colores en la VRAM
	ld bc,00010h		;490b
	add hl,bc			;490e
	ld de,00010h		;490f   ; 0x0010 bytes
	pop bc			;4912
	call llena_vram		;4913   ; llena_vram: DE bytes de la VRAM desde HL con C
	ret			;4916
carga_gente:		; Trae a la RAM la gente del lugar A: 34 fichas de cuatro bytes
	ld l,a			;4917
	ld a,00ah		;4918   ; el banco 0A
	ld (07800h),a		;491a
	ld h,000h		;491d
	add hl,hl			;491f   ; x2: dos bytes por entrada
	ld bc,0a014h		;4920
	add hl,bc			;4923
	ld a,(hl)			;4924   ; su lista
	inc hl			;4925   ; 34 fichas
	ld h,(hl)			;4926
	ld l,a			;4927   ; en HL
	ld de,0e7eeh		;4928   ; a 0xE7EE
	ld bc,00088h		;492b   ; 0x0088 bytes
	call copia		;492e   ; copia: LDIR
	ld a,(0e2b6h)		;4931   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;4934
	ret			;4937
color_personaje:		; Los colores de alguien del mapa: el hueco A y quien es E
	push af			;4938
	ld a,e			;4939
	add a,00bh		;493a   ; detras de los once oficios
	ld e,a			;493c
	pop af			;493d
	add a,004h		;493e   ; detras de los cuatro del grupo
	ld c,000h		;4940
	call color_figura		;4942   ; color_figura: Pone los colores de una figura de 16 x 16
	ret			;4945
dibujo_personaje:		; Lleva a la VRAM el dibujo de alguien del mapa: A el hueco, E quien es, C hacia donde mira
	ld l,a			;4946
	ld a,e			;4947
	cp 013h		;4948
	jp c,dibujo_personaje_09		;494a   ; los de 13h en adelante estan en otro banco
dibujo_personaje_17:		; Los monstruos, en el banco 17
	ld a,017h		;494d
	ld (07800h),a		;494f
	ld a,e			;4952
	sub 013h		;4953
	ld e,a			;4955
	ld a,e			;4956
	cp 009h		;4957   ; el 9 de ese banco mide el doble
	jp nz,dibujo_personaje_pon		;4959   ; dibujo_personaje_pon: Los dos pasos, 64 bytes cada uno
	ld a,l			;495c
	add a,004h		;495d
	call dibujo_con_colores		;495f   ; dibujo_con_colores: Un dibujo que lleva sus colores detras
	ret			;4962
dibujo_personaje_09:		; La gente, en el banco 9
	ld a,009h		;4963
	ld (07800h),a		;4965
	ld a,e			;4968
	cp 005h		;4969   ; el 5 de ese banco mide el doble
	jp nz,dibujo_personaje_pon		;496b   ; dibujo_personaje_pon: Los dos pasos, 64 bytes cada uno
	ld a,l			;496e
	add a,004h		;496f
	call dibujo_con_colores		;4971   ; dibujo_con_colores: Un dibujo que lleva sus colores detras
	ret			;4974
dibujo_personaje_pon:		; Los dos pasos, 64 bytes cada uno
	ld a,e			;4975
	ld (0e9cch),a		;4976   ; 0xE9CC el dibujo
	ld e,00eh		;4979
	ld a,001h		;497b   ; valor 0x01
	push hl			;497d
	ld hl,0e9cdh		;497e   ; 0xE9CD la postura
	ld (hl),c			;4981
	call vdp_registro		;4982   ; vdp_registro: A al registro E del VDP
	pop hl			;4985
	ld a,l			;4986
	add a,004h		;4987
	ld h,l			;4989
	push hl			;498a
	ld l,a			;498b
	ld h,000h		;498c   ; a 0x7800
	add hl,hl			;498e   ; x2
	add hl,hl			;498f   ; x4
	add hl,hl			;4990   ; x8
	add hl,hl			;4991   ; x16
	add hl,hl			;4992   ; x32
	add hl,hl			;4993   ; x64
	ld bc,03800h		;4994
	add hl,bc			;4997
	ex de,hl			;4998
	ld hl,(0e9cch)		;4999   ; 0xE9CC el dibujo
	ld h,000h		;499c
	add hl,hl			;499e   ; x2: dos bytes por entrada
	ld bc,0a000h		;499f
	add hl,bc			;49a2
	ld c,(hl)			;49a3   ; la palabra, en BC
	inc hl			;49a4
	ld b,(hl)			;49a5
	push bc			;49a6   ; su direccion en la tabla del banco
	ld hl,0e9cdh		;49a7   ; 0xE9CD la postura
	ld c,(hl)			;49aa
	ld l,c			;49ab
	ld h,000h		;49ac   ; el indice, en 16 bits
	add hl,hl			;49ae   ; x2
	add hl,hl			;49af   ; x4
	add hl,hl			;49b0   ; 128 bytes por rumbo
	add hl,hl			;49b1   ; x16
	add hl,hl			;49b2   ; x32
	add hl,hl			;49b3   ; x64
	pop bc			;49b4
	add hl,bc			;49b5
	ld c,040h		;49b6   ; 64 bytes
	ld (0e9ceh),hl		;49b8   ; 0xE9CE puntero al dibujo
	call a_vram_corto		;49bb   ; el primer paso
	pop af			;49be
	add a,004h		;49bf
	ld l,a			;49c1
	ld h,000h		;49c2   ; el indice, en 16 bits
	add hl,hl			;49c4   ; a 0x7000
	add hl,hl			;49c5   ; x4
	add hl,hl			;49c6   ; x8
	add hl,hl			;49c7   ; x16
	add hl,hl			;49c8   ; x32
	add hl,hl			;49c9   ; x64
	ld bc,03000h		;49ca
	add hl,bc			;49cd
	ex de,hl			;49ce
	ld hl,(0e9ceh)		;49cf   ; 0xE9CE puntero al dibujo
	ld bc,00040h		;49d2   ; y el segundo
	add hl,bc			;49d5
	ld c,040h		;49d6   ; 64 bytes
	call a_vram_corto		;49d8   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;49db   ; R#14
	xor a			;49dd
	call vdp_registro		;49de   ; vdp_registro: A al registro E del VDP
	ld a,(0e2b6h)		;49e1   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;49e4
	ret			;49e7
para_tiempo:		; El tiempo se para A cuadros del juego
	ld e,00eh		;49e8   ; R#14
	push af			;49ea
	ld a,001h		;49eb   ; valor 0x01
	call vdp_registro		;49ed   ; vdp_registro: A al registro E del VDP
	ld bc,00300h		;49f0   ; una copia de los nombres de la pantalla
	ld de,0e2c5h		;49f3   ; 0xE2C5 los nombres de la pantalla, preparados
	ld hl,03900h		;49f6   ; de la VRAM 0x3900
	call de_vram		;49f9   ; de_vram: BC bytes de la VRAM en HL a DE
	ld bc,00300h		;49fc   ; 0x0300 bytes
	ld de,03100h		;49ff   ; a la VRAM 0x3100
	ld hl,0e2c5h		;4a02   ; 0xE2C5 los nombres de la pantalla, preparados
	call a_vram		;4a05   ; a_vram: BC bytes de HL a la VRAM en DE
	ld e,00eh		;4a08   ; R#14
	ld a,(0e274h)		;4a0a   ; en la que se ve
	call vdp_registro		;4a0d   ; vdp_registro: A al registro E del VDP
	pop af			;4a10
	ld (0e272h),a		;4a11   ; 0xE272 pasos que quedan con el tiempo parado
	ld a,004h		;4a14   ; sonido 4: abre, o para el tiempo
	ld (0c001h),a		;4a16   ; el sonido 4
	ld e,032h		;4a19   ; mensaje 32: El tiempo se ha parado.
	xor a			;4a1b
	call 08231h		;4a1c   ; mensaje 32: el tiempo se ha parado
	ret			;4a1f
carga_exodus:		; Los dibujos de los cuatro altares de Exodus, y el del ankh
	ld l,004h		;4a20
carga_exodus_otro:		; De los huecos 4 a 7
	ld a,l			;4a22
	cp 009h		;4a23
	ret nc			;4a25
	ld a,017h		;4a26
	ld (07800h),a		;4a28
	ld a,l			;4a2b
	cp 008h		;4a2c
	jp nz,carga_exodus_igual		;4a2e   ; el quinto es el ankh
	ld a,001h		;4a31
	jp carga_exodus_pon		;4a33   ; carga_exodus_pon: A la VRAM
carga_exodus_igual:		; Los demas
	xor a			;4a36
carga_exodus_pon:		; A la VRAM
	add a,00bh		;4a37
	ld e,a			;4a39
	ld a,l			;4a3a
	ld c,000h		;4a3b
	push hl			;4a3d
	call dibujo_con_colores		;4a3e   ; dibujo_con_colores: Un dibujo que lleva sus colores detras
	pop hl			;4a41
	inc l			;4a42
	jp carga_exodus_otro		;4a43   ; carga_exodus_otro: De los huecos 4 a 7
dibujo_con_colores:		; Un dibujo que lleva sus colores detras: A el hueco, E el dibujo, C la postura
	push af			;4a46
	ld a,e			;4a47
	ld (0e9d0h),a		;4a48   ; 0xE9D0 el dibujo
	pop af			;4a4b
	ld e,00eh		;4a4c
	push af			;4a4e
	ld a,001h		;4a4f
	push af			;4a51
	ld a,c			;4a52
	ld (0e9d1h),a		;4a53   ; 0xE9D1 la postura
	pop af			;4a56
	call vdp_registro		;4a57   ; vdp_registro: A al registro E del VDP
	pop hl			;4a5a
	ld l,h			;4a5b
	ld h,000h		;4a5c   ; el indice, en 16 bits
	push hl			;4a5e
	add hl,hl			;4a5f   ; x2
	add hl,hl			;4a60   ; x4
	add hl,hl			;4a61   ; x8
	add hl,hl			;4a62   ; x16
	add hl,hl			;4a63   ; x32
	add hl,hl			;4a64   ; x64
	ld bc,03800h		;4a65
	add hl,bc			;4a68
	push hl			;4a69
	ld hl,(0e9d0h)		;4a6a   ; 0xE9D0 el dibujo
	ld h,000h		;4a6d
	add hl,hl			;4a6f   ; x2: dos bytes por entrada
	ld bc,0a000h		;4a70
	add hl,bc			;4a73
	ld e,(hl)			;4a74   ; la palabra, en DE
	inc hl			;4a75
	ld d,(hl)			;4a76
	ld hl,(0e9d1h)		;4a77   ; 0xE9D1 la postura
	ld h,000h		;4a7a
	add hl,hl			;4a7c   ; 96 bytes por postura
	add hl,hl			;4a7d   ; x4
	add hl,hl			;4a7e   ; x8
	add hl,hl			;4a7f   ; x16
	add hl,hl			;4a80   ; x32
	ld c,l			;4a81   ; BC = HL
	ld b,h			;4a82
	add hl,hl			;4a83   ; x2: dos bytes por entrada
	add hl,bc			;4a84
	add hl,de			;4a85
	ld c,040h		;4a86   ; 64 bytes
	pop de			;4a88   ; 64 de dibujo y 32 de color
	ld (0e9d2h),hl		;4a89   ; 0xE9D2 puntero al dibujo
	call a_vram_corto		;4a8c   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;4a8f
	ld h,000h		;4a90
	push hl			;4a92
	add hl,hl			;4a93   ; x2
	add hl,hl			;4a94   ; x4
	add hl,hl			;4a95   ; x8
	add hl,hl			;4a96   ; x16
	add hl,hl			;4a97   ; x32
	add hl,hl			;4a98   ; x64
	ld bc,03000h		;4a99
	add hl,bc			;4a9c
	ex de,hl			;4a9d
	ld hl,(0e9d2h)		;4a9e   ; 0xE9D2 puntero al dibujo
	ld (0e9d2h),hl		;4aa1   ; 0xE9D2 puntero al dibujo
	ld bc,00060h		;4aa4
	add hl,bc			;4aa7
	ld c,040h		;4aa8   ; 64 bytes
	call a_vram_corto		;4aaa   ; el segundo paso, 96 mas alla
	ld e,00eh		;4aad   ; R#14
	ld a,002h		;4aaf   ; valor 0x02
	call vdp_registro		;4ab1   ; vdp_registro: A al registro E del VDP
	pop hl			;4ab4
	ld h,000h		;4ab5
	push hl			;4ab7
	add hl,hl			;4ab8   ; x2
	add hl,hl			;4ab9   ; x4
	add hl,hl			;4aba   ; x8
	add hl,hl			;4abb   ; x16
	add hl,hl			;4abc   ; x32
	ld bc,01c00h		;4abd
	add hl,bc			;4ac0
	ex de,hl			;4ac1
	ld hl,(0e9d2h)		;4ac2   ; 0xE9D2 puntero al dibujo
	ld bc,00040h		;4ac5
	add hl,bc			;4ac8
	ld c,020h		;4ac9   ; 32 bytes
	ld (0e9d2h),hl		;4acb   ; los colores
	call a_vram_corto		;4ace   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;4ad1   ; R#14
	xor a			;4ad3
	call vdp_registro		;4ad4   ; vdp_registro: A al registro E del VDP
	pop hl			;4ad7
	ld h,000h		;4ad8
	add hl,hl			;4ada   ; x2
	add hl,hl			;4adb   ; x4
	add hl,hl			;4adc   ; x8
	add hl,hl			;4add   ; x16
	add hl,hl			;4ade   ; x32
	ld de,01de0h		;4adf
	ld a,e			;4ae2   ; resta de dos parejas
	sub l			;4ae3
	ld e,a			;4ae4   ; la parte baja
	ld a,d			;4ae5
	sbc a,h			;4ae6   ; la alta, con lo que se lleve
	ld d,a			;4ae7
	ld hl,(0e9d2h)		;4ae8   ; 0xE9D2 puntero al dibujo
	ld c,020h		;4aeb   ; y en la otra tabla, los mismos: el segundo paso no usa los suyos
	call a_vram_corto		;4aed   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld a,(0e2b6h)		;4af0   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;4af3
	ret			;4af6
dibujo_combate:		; Lleva a la VRAM el dibujo de un enemigo de la pelea
	ld (0e9d4h),a		;4af7   ; 0xE9D4 el hueco
	ld hl,00002h		;4afa   ; un sitio de la pila
	add hl,sp			;4afd
	ld a,(hl)			;4afe   ; lo que hay guardado ahi
	or a			;4aff   ; es cero?
	jp z,dibujo_combate_chico		;4b00   ; es de los grandes
	ld a,(0e9d4h)		;4b03   ; 0xE9D4 el hueco
	call dibujo_combate_grande		;4b06   ; dibujo_combate_grande: Uno de 32 x 32
	ret			;4b09
dibujo_combate_chico:		; De los pequenos
	ld a,e			;4b0a
	cp 01eh		;4b0b   ; los de 1Eh en adelante son los personajes del mapa
	jp c,dibujo_combate_15		;4b0d   ; dibujo_combate_15: Los pequenos, en el banco 15, con sus colores
	ld a,e			;4b10
	sub 01eh		;4b11
	ld e,a			;4b13
	ld a,(0e9d4h)		;4b14   ; 0xE9D4 el hueco
	push de			;4b17
	ld (0e9d4h),a		;4b18   ; 0xE9D4 el hueco
	call color_personaje		;4b1b   ; color_personaje: Los colores de alguien del mapa
	pop de			;4b1e
	ld a,(0e9d4h)		;4b1f   ; 0xE9D4 el hueco
	ld c,000h		;4b22
	call dibujo_personaje		;4b24   ; dibujo_personaje: Lleva a la VRAM el dibujo de alguien del mapa
	ret			;4b27
dibujo_combate_15:		; Los pequenos, en el banco 15, con sus colores
	ld a,015h		;4b28
	ld (07800h),a		;4b2a
	ld hl,0e9d5h		;4b2d   ; 0xE9D5 el dibujo
	ld (hl),e			;4b30
	ld e,00eh		;4b31   ; R#14
	ld a,001h		;4b33   ; valor 0x01
	ld hl,0e9d6h		;4b35   ; 0xE9D6 la postura
	ld (hl),c			;4b38
	call vdp_registro		;4b39   ; vdp_registro: A al registro E del VDP
	ld hl,(0e9d4h)		;4b3c   ; 0xE9D4 el hueco
	ld h,000h		;4b3f
	push hl			;4b41
	add hl,hl			;4b42   ; x2
	add hl,hl			;4b43   ; x4
	add hl,hl			;4b44   ; x8
	add hl,hl			;4b45   ; x16
	add hl,hl			;4b46   ; x32
	add hl,hl			;4b47   ; x64
	ld bc,03900h		;4b48
	add hl,bc			;4b4b
	push hl			;4b4c
	ld hl,(0e9d5h)		;4b4d   ; 0xE9D5 el dibujo
	ld h,000h		;4b50
	add hl,hl			;4b52   ; x2: dos bytes por entrada
	ld bc,0a000h		;4b53
	add hl,bc			;4b56
	ld e,(hl)			;4b57   ; la palabra, en DE
	inc hl			;4b58
	ld d,(hl)			;4b59
	ld hl,0e9d6h		;4b5a   ; 0xE9D6 la postura
	ld c,(hl)			;4b5d
	ld l,c			;4b5e
	ld h,000h		;4b5f   ; el indice, en 16 bits
	add hl,hl			;4b61   ; x2
	add hl,hl			;4b62   ; x4
	add hl,hl			;4b63   ; x8
	add hl,hl			;4b64   ; x16
	add hl,hl			;4b65   ; x32
	ld c,l			;4b66   ; BC = HL
	ld b,h			;4b67
	add hl,hl			;4b68   ; x2: dos bytes por entrada
	add hl,bc			;4b69
	add hl,de			;4b6a
	ld c,040h		;4b6b   ; 64 bytes
	pop de			;4b6d
	ld (0e9d7h),hl		;4b6e   ; 0xE9D7 puntero al dibujo
	call a_vram_corto		;4b71   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;4b74
	ld h,000h		;4b75
	push hl			;4b77
	add hl,hl			;4b78   ; x2
	add hl,hl			;4b79   ; x4
	add hl,hl			;4b7a   ; x8
	add hl,hl			;4b7b   ; x16
	add hl,hl			;4b7c   ; x32
	add hl,hl			;4b7d   ; x64
	ld bc,03100h		;4b7e
	add hl,bc			;4b81
	ex de,hl			;4b82
	ld hl,(0e9d7h)		;4b83   ; 0xE9D7 puntero al dibujo
	ld c,040h		;4b86   ; 64 bytes
	ld (0e9d7h),hl		;4b88   ; 0xE9D7 puntero al dibujo
	call a_vram_corto		;4b8b   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;4b8e   ; R#14
	ld a,002h		;4b90   ; valor 0x02
	call vdp_registro		;4b92   ; vdp_registro: A al registro E del VDP
	pop hl			;4b95
	ld h,000h		;4b96
	push hl			;4b98
	add hl,hl			;4b99   ; x2
	add hl,hl			;4b9a   ; x4
	add hl,hl			;4b9b   ; x8
	add hl,hl			;4b9c   ; x16
	add hl,hl			;4b9d   ; x32
	ld bc,01c80h		;4b9e
	add hl,bc			;4ba1
	ex de,hl			;4ba2
	ld hl,(0e9d7h)		;4ba3   ; 0xE9D7 puntero al dibujo
	ld bc,00040h		;4ba6
	add hl,bc			;4ba9
	ld c,020h		;4baa   ; 32 bytes
	ld (0e9d7h),hl		;4bac   ; 0xE9D7 puntero al dibujo
	call a_vram_corto		;4baf   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;4bb2   ; R#14
	xor a			;4bb4
	call vdp_registro		;4bb5   ; vdp_registro: A al registro E del VDP
	pop hl			;4bb8
	ld h,000h		;4bb9
	add hl,hl			;4bbb   ; x2
	add hl,hl			;4bbc   ; x4
	add hl,hl			;4bbd   ; x8
	add hl,hl			;4bbe   ; x16
	add hl,hl			;4bbf   ; x32
	ld de,01d60h		;4bc0
	ld a,e			;4bc3   ; resta de dos parejas
	sub l			;4bc4
	ld e,a			;4bc5   ; la parte baja
	ld a,d			;4bc6
	sbc a,h			;4bc7   ; la alta, con lo que se lleve
	ld d,a			;4bc8
	ld hl,(0e9d7h)		;4bc9   ; 0xE9D7 puntero al dibujo
	ld c,020h		;4bcc   ; 32 bytes
	call a_vram_corto		;4bce   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld a,(0e2b6h)		;4bd1   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;4bd4
	ret			;4bd7
dibujo_combate_grande:		; Uno de 32 x 32: cuatro sprites dobles, 384 bytes por postura
	push af			;4bd8
	ld a,015h		;4bd9
	ld (07800h),a		;4bdb
	ld hl,0e9d9h		;4bde   ; 0xE9D9 el dibujo
	ld (hl),e			;4be1
	ld e,00eh		;4be2   ; R#14
	ld a,001h		;4be4   ; valor 0x01
	ld hl,0e9dah		;4be6   ; 0xE9DA la postura
	ld (hl),c			;4be9
	call vdp_registro		;4bea   ; vdp_registro: A al registro E del VDP
	pop af			;4bed
	ld b,a			;4bee
	ld c,000h		;4bef
	ld hl,03900h		;4bf1   ; a 0x7900
	add hl,bc			;4bf4
	push af			;4bf5
	push hl			;4bf6
	ld hl,(0e9d9h)		;4bf7   ; 0xE9D9 el dibujo
	ld h,000h		;4bfa
	add hl,hl			;4bfc   ; x2: dos bytes por entrada
	ld bc,0a000h		;4bfd
	add hl,bc			;4c00
	ld e,(hl)			;4c01   ; la palabra, en DE
	inc hl			;4c02
	ld d,(hl)			;4c03
	ld hl,(0e9dah)		;4c04   ; 0xE9DA la postura
	ld h,000h		;4c07
	add hl,hl			;4c09   ; x2
	add hl,hl			;4c0a   ; x4
	add hl,hl			;4c0b   ; x8
	add hl,hl			;4c0c   ; x16
	add hl,hl			;4c0d   ; x32
	add hl,hl			;4c0e   ; x64
	add hl,hl			;4c0f   ; x2: dos bytes por entrada
	ld c,l			;4c10   ; BC = HL
	ld b,h			;4c11
	add hl,hl			;4c12   ; x2: dos bytes por entrada
	add hl,bc			;4c13
	add hl,de			;4c14   ; 256 de dibujo y 128 de color
	ld c,000h		;4c15   ; 0 bytes
	pop de			;4c17
	ld (0e9dbh),hl		;4c18   ; 0xE9DB puntero al dibujo
	call a_vram_corto		;4c1b   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop af			;4c1e
	ld b,a			;4c1f
	ld c,000h		;4c20
	ld hl,03100h		;4c22   ; a 0x7100
	add hl,bc			;4c25
	ex de,hl			;4c26
	ld hl,(0e9dbh)		;4c27   ; 0xE9DB puntero al dibujo
	ld c,000h		;4c2a   ; 0 bytes
	ld (0e9dbh),hl		;4c2c   ; 0xE9DB puntero al dibujo
	push af			;4c2f
	call a_vram_corto		;4c30   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;4c33   ; R#14
	ld a,002h		;4c35   ; valor 0x02
	call vdp_registro		;4c37   ; vdp_registro: A al registro E del VDP
	pop hl			;4c3a
	ld l,h			;4c3b
	ld h,000h		;4c3c   ; el indice, en 16 bits
	push hl			;4c3e
	add hl,hl			;4c3f   ; x2
	add hl,hl			;4c40   ; x4
	add hl,hl			;4c41   ; x8
	add hl,hl			;4c42   ; x16
	add hl,hl			;4c43   ; x32
	add hl,hl			;4c44   ; x64
	add hl,hl			;4c45   ; x2: dos bytes por entrada
	ld bc,01c80h		;4c46
	add hl,bc			;4c49
	ex de,hl			;4c4a   ; los colores
	ld hl,(0e9dbh)		;4c4b   ; 0xE9DB puntero al dibujo
	inc h			;4c4e
	ld c,080h		;4c4f   ; 128 bytes
	ld (0e9dbh),hl		;4c51   ; 0xE9DB puntero al dibujo
	call a_vram_corto		;4c54   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;4c57   ; R#14
	xor a			;4c59
	call vdp_registro		;4c5a   ; en la otra tabla, del reves, para que tapen los del grupo
	pop hl			;4c5d
	ld h,000h		;4c5e
	push hl			;4c60
	add hl,hl			;4c61   ; x2
	add hl,hl			;4c62   ; x4
	add hl,hl			;4c63   ; x8
	add hl,hl			;4c64   ; x16
	add hl,hl			;4c65   ; x32
	add hl,hl			;4c66   ; x64
	add hl,hl			;4c67   ; x2: dos bytes por entrada
	ld de,01d00h		;4c68
	ld a,e			;4c6b   ; resta de dos parejas
	sub l			;4c6c
	ld e,a			;4c6d   ; la parte baja
	ld a,d			;4c6e
	sbc a,h			;4c6f   ; la alta, con lo que se lleve
	ld d,a			;4c70
	ld hl,(0e9dbh)		;4c71   ; 0xE9DB puntero al dibujo
	ld (0e9dbh),hl		;4c74   ; 0xE9DB puntero al dibujo
	ld bc,00060h		;4c77
	add hl,bc			;4c7a
	ld c,020h		;4c7b   ; 32 bytes
	call a_vram_corto		;4c7d   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;4c80
	ld h,000h		;4c81
	push hl			;4c83
	add hl,hl			;4c84   ; x2
	add hl,hl			;4c85   ; x4
	add hl,hl			;4c86   ; x8
	add hl,hl			;4c87   ; x16
	add hl,hl			;4c88   ; x32
	add hl,hl			;4c89   ; x64
	add hl,hl			;4c8a   ; x2: dos bytes por entrada
	ld bc,01d00h		;4c8b
	ld a,c			;4c8e   ; resta de dos parejas
	sub l			;4c8f
	ld c,a			;4c90   ; la parte baja
	ld a,b			;4c91
	sbc a,h			;4c92   ; la alta, con lo que se lleve
	ld b,a			;4c93
	ld hl,00020h		;4c94
	add hl,bc			;4c97
	ex de,hl			;4c98
	ld hl,(0e9dbh)		;4c99   ; 0xE9DB puntero al dibujo
	ld (0e9dbh),hl		;4c9c   ; 0xE9DB puntero al dibujo
	ld bc,00040h		;4c9f
	add hl,bc			;4ca2
	ld c,020h		;4ca3   ; 32 bytes
	call a_vram_corto		;4ca5   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;4ca8
	ld h,000h		;4ca9
	push hl			;4cab
	add hl,hl			;4cac   ; x2
	add hl,hl			;4cad   ; x4
	add hl,hl			;4cae   ; x8
	add hl,hl			;4caf   ; x16
	add hl,hl			;4cb0   ; x32
	add hl,hl			;4cb1   ; x64
	add hl,hl			;4cb2   ; x2: dos bytes por entrada
	ld bc,01d00h		;4cb3
	ld a,c			;4cb6   ; resta de dos parejas
	sub l			;4cb7
	ld c,a			;4cb8   ; la parte baja
	ld a,b			;4cb9
	sbc a,h			;4cba   ; la alta, con lo que se lleve
	ld b,a			;4cbb
	ld hl,00040h		;4cbc
	add hl,bc			;4cbf
	ex de,hl			;4cc0
	ld hl,(0e9dbh)		;4cc1   ; 0xE9DB puntero al dibujo
	ld (0e9dbh),hl		;4cc4   ; 0xE9DB puntero al dibujo
	ld bc,00020h		;4cc7
	add hl,bc			;4cca
	ld c,020h		;4ccb   ; 32 bytes
	call a_vram_corto		;4ccd   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;4cd0
	ld h,000h		;4cd1
	add hl,hl			;4cd3   ; x2
	add hl,hl			;4cd4   ; x4
	add hl,hl			;4cd5   ; x8
	add hl,hl			;4cd6   ; x16
	add hl,hl			;4cd7   ; x32
	add hl,hl			;4cd8   ; x64
	add hl,hl			;4cd9   ; x2: dos bytes por entrada
	ld bc,01d00h		;4cda
	ld a,c			;4cdd   ; resta de dos parejas
	sub l			;4cde
	ld c,a			;4cdf   ; la parte baja
	ld a,b			;4ce0
	sbc a,h			;4ce1   ; la alta, con lo que se lleve
	ld b,a			;4ce2
	ld hl,00060h		;4ce3
	add hl,bc			;4ce6
	ex de,hl			;4ce7
	ld hl,(0e9dbh)		;4ce8   ; 0xE9DB puntero al dibujo
	ld c,020h		;4ceb   ; 32 bytes
	call a_vram_corto		;4ced   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld a,(0e2b6h)		;4cf0   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;4cf3
	ret			;4cf6
pon_enemigo:		; Un enemigo de la pelea en la pantalla: A el hueco, E la X, C la Y
	ld (0e9ddh),a		;4cf7   ; 0xE9DD el hueco
	ld hl,00002h		;4cfa   ; un sitio de la pila
	add hl,sp			;4cfd
	ld a,(hl)			;4cfe   ; lo que hay guardado ahi
	or a			;4cff   ; es cero?
	jp z,pon_enemigo_chico		;4d00   ; es de los grandes
	dec c			;4d03
	ld a,c			;4d04
	ld d,e			;4d05
	ld e,a			;4d06
	ld a,(0e9ddh)		;4d07   ; 0xE9DD el hueco
	add a,a			;4d0a   ; x2
	add a,a			;4d0b   ; x4
	add a,a			;4d0c   ; x8
	add a,008h		;4d0d
	call pon_grande		;4d0f   ; 32 dibujos por enemigo
	ret			;4d12
pon_enemigo_chico:		; De los pequenos
	ld a,(0e9ddh)		;4d13   ; 0xE9DD el hueco
	call pon_personaje		;4d16   ; pon_personaje: Uno del mapa en las dos tablas de atributos
	ret			;4d19

; ----------------------------------------------------------------------
; DATOS t_grande: Las cuatro piezas de una figura de 32 x 32 (dx, dy, dibujo)
;   0x4d1a..0x4d27  (13 bytes)
DATA_t_grande:
	defb 000h,000h,000h,010h,000h,008h,000h,010h,010h,010h,010h,018h,0ffh	; 4d1a  .............

; ----------------------------------------------------------------------
; DATOS t_grande_reves: Las mismas, en el orden contrario
;   0x4d27..0x4d34  (13 bytes)
DATA_t_grande_reves:
	defb 010h,010h,018h,000h,010h,010h,010h,000h,008h,000h,000h,000h,0ffh	; 4d27  .............

; ======================================================================
; CODIGO 0x4d34..0x4e23  (239 bytes)
; ======================================================================


pon_grande:		; Pone una figura de 32 x 32 en las dos tablas de atributos
	add a,a			;4d34   ; x2
	add a,a			;4d35   ; x4
	ld (0e932h),a		;4d36   ; 0xE932 primer dibujo de la figura
	push de			;4d39
	ld e,00eh		;4d3a   ; R#14
	ld (0e9deh),a		;4d3c   ; 0xE9DE el hueco por 32
	ld a,002h		;4d3f   ; valor 0x02
	call vdp_registro		;4d41   ; vdp_registro: A al registro E del VDP
	pop bc			;4d44
	ld hl,0e9deh		;4d45   ; 0xE9DE el hueco por 32
	ld e,(hl)			;4d48
	ld d,000h		;4d49
	push de			;4d4b
	ld a,d			;4d4c
	or 01eh		;4d4d
	ld d,a			;4d4f
	ld hl,04d1ah		;4d50   ; las piezas
	push bc			;4d53
	call atributos		;4d54   ; atributos: Los atributos de una figura
	ld e,00eh		;4d57   ; R#14
	xor a			;4d59
	call vdp_registro		;4d5a   ; vdp_registro: A al registro E del VDP
	pop bc			;4d5d   ; en la otra tabla, del reves
	ld a,060h		;4d5e
	pop de			;4d60
	sub e			;4d61
	ld e,a			;4d62
	ld d,000h		;4d63
	ld a,d			;4d65
	or 01eh		;4d66
	ld d,a			;4d68
	ld hl,04d27h		;4d69   ; las piezas
	call atributos		;4d6c   ; atributos: Los atributos de una figura
	ret			;4d6f
pon_personaje:		; Uno del mapa en las dos tablas de atributos: A el hueco, E la X, C la Y
	ld hl,0e9dfh		;4d70   ; 0xE9DF la X
	ld (hl),e			;4d73
	ld e,00eh		;4d74
	push af			;4d76
	ld a,002h		;4d77   ; detras de los cuatro del grupo
	ld hl,0e9e0h		;4d79   ; 0xE9E0 la Y
	ld (hl),c			;4d7c
	call vdp_registro		;4d7d   ; vdp_registro: A al registro E del VDP
	pop af			;4d80
	add a,004h		;4d81
	add a,a			;4d83   ; x2
	add a,a			;4d84   ; x4
	add a,a			;4d85   ; x8
	ld l,a			;4d86
	ld c,l			;4d87
	push hl			;4d88
	ld a,(0e9e0h)		;4d89   ; 0xE9E0 la Y
	dec a			;4d8c
	push af			;4d8d
	ld a,(0e9dfh)		;4d8e   ; 0xE9DF la X
	ld e,a			;4d91
	pop af			;4d92
	ld d,e			;4d93
	push af			;4d94
	ld a,e			;4d95
	ld (0e9dfh),a		;4d96   ; 0xE9DF la X
	pop af			;4d99
	ld e,a			;4d9a
	ld h,000h		;4d9b
	ld (0e9e0h),a		;4d9d   ; 0xE9E0 la Y
	ld a,h			;4da0
	or 01eh		;4da1
	ld h,a			;4da3
	call pon_dos_sprites		;4da4   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	ld e,00eh		;4da7   ; R#14
	xor a			;4da9
	call vdp_registro		;4daa   ; vdp_registro: A al registro E del VDP
	pop bc			;4dad
	ld b,000h		;4dae
	ld hl,01e78h		;4db0
	ld a,l			;4db3   ; resta de dos parejas
	sub c			;4db4
	ld l,a			;4db5   ; la parte baja
	ld a,h			;4db6
	sbc a,b			;4db7   ; la alta, con lo que se lleve
	ld h,a			;4db8
	ld a,(0e9e0h)		;4db9   ; 0xE9E0 la Y
	push af			;4dbc
	ld a,(0e9dfh)		;4dbd   ; 0xE9DF la X
	ld e,a			;4dc0
	pop af			;4dc1
	ld d,e			;4dc2
	ld e,a			;4dc3
	call pon_dos_sprites		;4dc4   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	ret			;4dc7
dibuja_grupo:		; El dibujo de los cuatro del grupo, si han cambiado de postura
	ld a,(0e938h)		;4dc8   ; 0xE938 se esta en una pelea
	or a			;4dcb   ; en la pelea, a pie
	jp nz,grupo_a_pie		;4dcc   ; grupo_a_pie: A pie
	ld a,(0e9b6h)		;4dcf   ; 0xE9B6 van en barco
	or a			;4dd2   ; es cero?
	jp z,grupo_a_caballo		;4dd3   ; embarcados
	call dibuja_barco		;4dd6   ; dibuja_barco: El barco
	ret			;4dd9
grupo_a_caballo:		; En tierra
	ld a,(0e11ah)		;4dda   ; 0xE11A van a caballo
	or a			;4ddd   ; a caballo
	jp z,grupo_a_pie		;4dde   ; grupo_a_pie: A pie
	ld e,000h		;4de1
	ld hl,0e22eh		;4de3   ; 0xE22E el grupo en el mapa: cuatro fichas de ocho bytes
	call dibuja_uno_caballo		;4de6   ; dibuja_uno_caballo: Uno de los cuatro, a caballo
	ld e,001h		;4de9
	ld hl,0e236h		;4deb   ; 0xE236 segundo del grupo
	call dibuja_uno_caballo		;4dee   ; dibuja_uno_caballo: Uno de los cuatro, a caballo
	ld e,002h		;4df1
	ld hl,0e23eh		;4df3   ; 0xE23E tercero del grupo
	call dibuja_uno_caballo		;4df6   ; dibuja_uno_caballo: Uno de los cuatro, a caballo
	ld e,003h		;4df9
	ld hl,0e246h		;4dfb   ; 0xE246 cuarto del grupo
	call dibuja_uno_caballo		;4dfe   ; dibuja_uno_caballo: Uno de los cuatro, a caballo
	ret			;4e01
grupo_a_pie:		; A pie
	ld e,000h		;4e02
	ld hl,0e22eh		;4e04   ; 0xE22E el grupo en el mapa: cuatro fichas de ocho bytes
	call dibuja_uno_pie		;4e07   ; dibuja_uno_pie: El de uno de los cuatro
	ld e,001h		;4e0a
	ld hl,0e236h		;4e0c   ; 0xE236 segundo del grupo
	call dibuja_uno_pie		;4e0f   ; dibuja_uno_pie: El de uno de los cuatro
	ld e,002h		;4e12
	ld hl,0e23eh		;4e14   ; 0xE23E tercero del grupo
	call dibuja_uno_pie		;4e17   ; dibuja_uno_pie: El de uno de los cuatro
	ld e,003h		;4e1a
	ld hl,0e246h		;4e1c   ; 0xE246 cuarto del grupo
	call dibuja_uno_pie		;4e1f   ; dibuja_uno_pie: El de uno de los cuatro
	ret			;4e22

; ----------------------------------------------------------------------
; DATOS t_postura_pie: Que dibujo toca segun el rumbo, a pie
;   0x4e23..0x4e2c  (9 bytes)
DATA_t_postura_pie:
	defb 001h,003h,000h,005h,000h,001h,000h,007h,000h	; 4e23  .........

; ======================================================================
; CODIGO 0x4e2c..0x4e55  (41 bytes)
; ======================================================================


dibuja_uno_pie:		; El de uno de los cuatro
	ld a,e			;4e2c
	ld (0e9e1h),a		;4e2d   ; 0xE9E1 cual del grupo
	ex de,hl			;4e30
	ld hl,00006h		;4e31
	add hl,de			;4e34
	ld l,(hl)			;4e35
	ld h,000h		;4e36   ; el indice, en 16 bits
	ld bc,04e23h		;4e38   ; tabla t_postura_pie
	add hl,bc			;4e3b   ; la entrada que toca
	ld a,(hl)			;4e3c   ; lo que pone la tabla
	ld hl,00007h		;4e3d
	add hl,de			;4e40
	cp (hl)			;4e41
	ret z			;4e42
	ld hl,00007h		;4e43   ; el mismo que hay puesto
	add hl,de			;4e46
	ld (hl),a			;4e47
	ld c,a			;4e48
	ld hl,00005h		;4e49
	add hl,de			;4e4c
	ld e,(hl)			;4e4d   ; su oficio
	ld a,(0e9e1h)		;4e4e   ; 0xE9E1 cual del grupo
	call dibujo_oficio		;4e51   ; dibujo_oficio: Lleva a la VRAM el dibujo de un oficio
	ret			;4e54

; ----------------------------------------------------------------------
; DATOS t_postura: Que dibujo toca segun el rumbo, a caballo o en barco
;   0x4e55..0x4e5e  (9 bytes)
DATA_t_postura:
	defb 000h,002h,000h,004h,000h,000h,000h,006h,000h	; 4e55  .........

; ======================================================================
; CODIGO 0x4e5e..0x5f9b  (4413 bytes)
; ======================================================================


dibuja_barco:		; El barco
	ld hl,0e234h		;4e5e   ; 0xE234 rumbo
	ld c,(hl)			;4e61
	ld b,000h		;4e62   ; en 16 bits
	ld hl,04e55h		;4e64   ; tabla t_postura
	add hl,bc			;4e67   ; la entrada que toca
	ld l,(hl)			;4e68
	ld a,(0e235h)		;4e69   ; 0xE235 dibujo puesto
	cp l			;4e6c
	ret z			;4e6d
	ld a,009h		;4e6e   ; el banco 9
	ld (07800h),a		;4e70
	ld e,00eh		;4e73   ; R#14
	ld a,001h		;4e75   ; valor 0x01
	push hl			;4e77
	call vdp_registro		;4e78   ; vdp_registro: A al registro E del VDP
	pop hl			;4e7b
	ld a,l			;4e7c
	ld (0e235h),a		;4e7d   ; 0xE235 dibujo puesto
	ld l,a			;4e80
	ld h,000h		;4e81   ; el indice, en 16 bits
	add hl,hl			;4e83   ; x2
	add hl,hl			;4e84   ; x4
	add hl,hl			;4e85   ; x8
	add hl,hl			;4e86   ; x16
	add hl,hl			;4e87   ; x32
	ld c,l			;4e88   ; 96 bytes por postura
	ld b,h			;4e89
	add hl,hl			;4e8a   ; x2: dos bytes por entrada
	add hl,bc			;4e8b
	ex de,hl			;4e8c
	ld hl,(0a00ah)		;4e8d
	add hl,de			;4e90
	ld de,03800h		;4e91   ; a la VRAM 0x3800
	ld c,040h		;4e94   ; 64 bytes
	push hl			;4e96
	call a_vram_corto		;4e97   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;4e9a
	push hl			;4e9b
	ld bc,00060h		;4e9c
	add hl,bc			;4e9f
	ld de,03000h		;4ea0   ; a la VRAM 0x3000
	ld c,040h		;4ea3   ; 64 bytes
	call a_vram_corto		;4ea5   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;4ea8   ; los colores
	ld a,002h		;4eaa   ; valor 0x02
	call vdp_registro		;4eac   ; vdp_registro: A al registro E del VDP
	pop hl			;4eaf
	ld bc,00040h		;4eb0
	add hl,bc			;4eb3
	ld de,01c00h		;4eb4   ; a la VRAM 0x1C00
	ld c,020h		;4eb7   ; 32 bytes
	push hl			;4eb9
	call a_vram_corto		;4eba   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;4ebd   ; R#14
	xor a			;4ebf
	call vdp_registro		;4ec0   ; vdp_registro: A al registro E del VDP
	pop hl			;4ec3
	ld de,01d80h		;4ec4   ; a la VRAM 0x1D80
	ld c,020h		;4ec7   ; 32 bytes
	call a_vram_corto		;4ec9   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld a,(0e2b6h)		;4ecc   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;4ecf
	ret			;4ed2
dibuja_uno_caballo:		; Uno de los cuatro, a caballo
	ld a,e			;4ed3
	ld (0e9e2h),a		;4ed4   ; 0xE9E2 cual del grupo
	ex de,hl			;4ed7
	ld hl,00006h		;4ed8
	add hl,de			;4edb
	ld l,(hl)			;4edc
	ld h,000h		;4edd   ; el indice, en 16 bits
	ld bc,04e55h		;4edf   ; tabla t_postura
	add hl,bc			;4ee2   ; la entrada que toca
	ld a,(hl)			;4ee3   ; lo que pone la tabla
	ld hl,00007h		;4ee4
	add hl,de			;4ee7
	cp (hl)			;4ee8
	ret z			;4ee9
	ld hl,00007h		;4eea
	add hl,de			;4eed
	ld (hl),a			;4eee
	ld c,a			;4eef
	ld a,(0e9e2h)		;4ef0   ; 0xE9E2 cual del grupo
	ld e,00bh		;4ef3   ; el oficio 0Bh son los caballos
	call dibujo_oficio		;4ef5   ; dibujo_oficio: Lleva a la VRAM el dibujo de un oficio
	ret			;4ef8
dibujo_oficio:		; Lleva a la VRAM el dibujo de un oficio: A el hueco, E el oficio, C la postura
	push af			;4ef9
	ld a,008h		;4efa   ; el banco 8
	ld (07800h),a		;4efc
	ld a,e			;4eff
	ld (0e9e3h),a		;4f00   ; 0xE9E3 el oficio
	ld e,00eh		;4f03
	ld a,001h		;4f05
	push af			;4f07
	ld a,c			;4f08
	ld (0e9e4h),a		;4f09   ; 0xE9E4 la postura
	pop af			;4f0c
	call vdp_registro		;4f0d   ; vdp_registro: A al registro E del VDP
	pop hl			;4f10
	ld l,h			;4f11
	ld h,000h		;4f12   ; el indice, en 16 bits
	push hl			;4f14
	add hl,hl			;4f15   ; x2
	add hl,hl			;4f16   ; x4
	add hl,hl			;4f17   ; x8
	add hl,hl			;4f18   ; x16
	add hl,hl			;4f19   ; x32
	add hl,hl			;4f1a   ; x64
	ld bc,03800h		;4f1b
	add hl,bc			;4f1e
	push hl			;4f1f
	ld hl,(0e9e4h)		;4f20   ; 0xE9E4 la postura
	ld h,000h		;4f23
	add hl,hl			;4f25   ; x2
	add hl,hl			;4f26   ; x4
	add hl,hl			;4f27   ; x8
	add hl,hl			;4f28   ; x16
	add hl,hl			;4f29   ; x32
	add hl,hl			;4f2a   ; x64
	ex de,hl			;4f2b
	ld hl,(0e9e3h)		;4f2c   ; 0xE9E3 el oficio
	ld h,000h		;4f2f
	ld c,l			;4f31   ; BC = HL
	ld b,h			;4f32
	add hl,hl			;4f33   ; x2
	add hl,hl			;4f34   ; x4
	add hl,hl			;4f35   ; x8
	add hl,bc			;4f36
	add hl,hl			;4f37   ; x2
	add hl,hl			;4f38   ; x4
	add hl,hl			;4f39   ; x8
	add hl,hl			;4f3a   ; x16
	add hl,hl			;4f3b   ; x32
	add hl,hl			;4f3c   ; x64
	ld bc,0a000h		;4f3d
	add hl,bc			;4f40   ; 704 bytes por oficio
	add hl,de			;4f41
	ld c,040h		;4f42   ; 64 bytes
	pop de			;4f44
	ld (0e9e5h),hl		;4f45   ; 0xE9E5 puntero al dibujo
	call a_vram_corto		;4f48   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;4f4b   ; el segundo paso
	ld h,000h		;4f4c
	add hl,hl			;4f4e   ; x2
	add hl,hl			;4f4f   ; x4
	add hl,hl			;4f50   ; x8
	add hl,hl			;4f51   ; x16
	add hl,hl			;4f52   ; x32
	add hl,hl			;4f53   ; x64
	ld bc,03000h		;4f54
	add hl,bc			;4f57
	ex de,hl			;4f58
	ld hl,(0e9e5h)		;4f59   ; 0xE9E5 puntero al dibujo
	ld bc,00040h		;4f5c
	add hl,bc			;4f5f
	ld c,040h		;4f60   ; 64 bytes
	call a_vram_corto		;4f62   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;4f65   ; R#14
	xor a			;4f67
	call vdp_registro		;4f68   ; vdp_registro: A al registro E del VDP
	ld a,(0e2b6h)		;4f6b   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;4f6e
	ret			;4f71
pon_del_grupo:		; Uno del grupo en las dos tablas de atributos: A el hueco, E la X, C la Y
	ld hl,0e9e7h		;4f72   ; 0xE9E7 la X
	ld (hl),e			;4f75
	ld e,00eh		;4f76
	push af			;4f78
	ld a,002h		;4f79   ; valor 0x02
	ld hl,0e9e8h		;4f7b   ; 0xE9E8 la Y
	ld (hl),c			;4f7e
	call vdp_registro		;4f7f   ; vdp_registro: A al registro E del VDP
	pop af			;4f82
	add a,a			;4f83   ; x2
	add a,a			;4f84   ; x4
	add a,a			;4f85   ; x8
	ld l,a			;4f86
	ld c,l			;4f87
	push hl			;4f88
	ld a,(0e9e8h)		;4f89   ; 0xE9E8 la Y
	dec a			;4f8c
	push af			;4f8d
	ld a,(0e9e7h)		;4f8e   ; 0xE9E7 la X
	ld e,a			;4f91
	pop af			;4f92
	ld d,e			;4f93
	push af			;4f94
	ld a,e			;4f95
	ld (0e9e7h),a		;4f96   ; 0xE9E7 la X
	pop af			;4f99
	ld e,a			;4f9a
	ld h,000h		;4f9b
	ld (0e9e8h),a		;4f9d   ; 0xE9E8 la Y
	ld a,h			;4fa0
	or 01eh		;4fa1
	ld h,a			;4fa3
	call pon_dos_sprites		;4fa4   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	ld e,00eh		;4fa7   ; R#14
	xor a			;4fa9
	call vdp_registro		;4faa   ; vdp_registro: A al registro E del VDP
	pop bc			;4fad
	ld b,000h		;4fae
	ld hl,01e60h		;4fb0
	add hl,bc			;4fb3
	ld a,(0e9e8h)		;4fb4   ; 0xE9E8 la Y
	push af			;4fb7
	ld a,(0e9e7h)		;4fb8   ; 0xE9E7 la X
	ld e,a			;4fbb
	pop af			;4fbc
	ld d,e			;4fbd
	ld e,a			;4fbe
	call pon_dos_sprites		;4fbf   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	ret			;4fc2
ajusta_pantalla:		; Corre la imagen los puntos sueltos del desplazamiento, con R#18 y R#23
	ld e,012h		;4fc3   ; R#18
	ld a,(0e262h)		;4fc5   ; 0xE262 puntos sueltos a los lados
	and 00fh		;4fc8   ; a los lados, hasta 15 puntos
	call vdp_registro		;4fca   ; vdp_registro: A al registro E del VDP
	ld e,017h		;4fcd   ; arriba y abajo
	ld a,(0e263h)		;4fcf   ; 0xE263 puntos sueltos arriba y abajo
	call vdp_registro		;4fd2   ; vdp_registro: A al registro E del VDP
	ret			;4fd5
tiembla:		; Un cuadro del terremoto: R#18 al azar
	call azar		;4fd6   ; azar: Un byte al azar
	and 077h		;4fd9
	sub 033h		;4fdb   ; -3 a 4 en cada direccion
	ld e,012h		;4fdd   ; R#18
	call vdp_registro		;4fdf   ; vdp_registro: A al registro E del VDP
	ret			;4fe2
deja_de_temblar:		; R#18 a cero
	ld e,012h		;4fe3   ; R#18
	xor a			;4fe5
	call vdp_registro		;4fe6   ; vdp_registro: A al registro E del VDP
	ret			;4fe9
pagina:		; Se ve la pagina A de la VRAM: nombres, dibujos y colores
	ld (0e274h),a		;4fea   ; 0xE274 pagina que se ve
	ld e,00eh		;4fed   ; R#14
	push af			;4fef
	call vdp_registro		;4ff0   ; vdp_registro: A al registro E del VDP
	pop af			;4ff3
	push af			;4ff4
	add a,a			;4ff5   ; x2
	add a,a			;4ff6   ; x4
	add a,a			;4ff7   ; x8
	or 003h		;4ff8   ; los dibujos
	ld e,004h		;4ffa   ; R#4
	call vdp_registro		;4ffc   ; vdp_registro: A al registro E del VDP
	ld e,003h		;4fff   ; R#3
	ld a,0ffh		;5001   ; los colores
	call vdp_registro		;5003   ; vdp_registro: A al registro E del VDP
	pop af			;5006
	ld e,00ah		;5007   ; R#10
	push af			;5009
	call vdp_registro		;500a   ; y su parte alta
	pop af			;500d
	add a,a			;500e   ; x2
	add a,a			;500f   ; x4
	add a,a			;5010   ; x8
	add a,a			;5011
	or 006h		;5012
	ld e,002h		;5014   ; los nombres
	call vdp_registro		;5016   ; vdp_registro: A al registro E del VDP
	ret			;5019
pagina_0:		; La de jugar
	xor a			;501a
	call pagina		;501b   ; pagina: Se ve la pagina A de la VRAM
	ret			;501e
pagina_2:		; La de los mensajes
	ld a,002h		;501f
	call pagina		;5021   ; pagina: Se ve la pagina A de la VRAM
	ret			;5024
a_pagina_2:		; Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld hl,0ffe0h		;5025   ; hace sitio en la pila
	add hl,sp			;5028
	ld sp,hl			;5029
	ld bc,00300h		;502a   ; 0x0300 bytes
	ld de,0e2c5h		;502d   ; los nombres que se ven
	ld hl,01800h		;5030   ; de la VRAM 0x1800
	call de_vram		;5033   ; de_vram: BC bytes de la VRAM en HL a DE
	ld hl,0e2c4h		;5036   ; 0xE2C4 tiembla la tierra
	ld (0e9ech),hl		;5039   ; empieza en la segunda mitad de los 768
	ld hl,0fff0h		;503c
	ld (0e9e9h),hl		;503f   ; 0xE9E9 letra de la pagina 2 en curso
	xor a			;5042
	ld (0e9ebh),a		;5043   ; 0xE9EB el tercio
a_pagina_2_tercio:		; Un tercio
	cp 003h		;5046   ; compara con 3
	jp nc,a_pagina_2_fin		;5048   ; a_pagina_2_fin: Y se ensena
	push af			;504b   ; tres tercios
	ld a,080h		;504c   ; valor 0x80
a_pagina_2_pareja:		; Dos letras
	ld e,00eh		;504e   ; 128 parejas de letras
	push af			;5050
	xor a			;5051
	call vdp_registro		;5052   ; vdp_registro: A al registro E del VDP
	ld hl,(0e9ebh)		;5055   ; 0xE9EB el tercio
	ld h,000h		;5058
	push hl			;505a
	ld h,l			;505b
	ld l,000h		;505c
	add hl,hl			;505e   ; x2
	add hl,hl			;505f   ; x4
	add hl,hl			;5060   ; x8
	ex de,hl			;5061
	ld hl,(0e9ech)		;5062   ; 0xE9EC puntero a los nombres
	inc hl			;5065   ; el dibujo de esa letra
	ld a,(hl)			;5066
	ld (0e9ech),hl		;5067   ; 0xE9EC puntero a los nombres
	ld l,a			;506a
	ld h,000h		;506b   ; el indice, en 16 bits
	add hl,hl			;506d   ; x2
	add hl,hl			;506e   ; x4
	add hl,hl			;506f   ; x8
	add hl,de			;5070
	push hl			;5071
	ld hl,00008h		;5072   ; un sitio de la pila
	add hl,sp			;5075
	ex de,hl			;5076
	ld c,008h		;5077   ; 8 bytes
	pop hl			;5079
	push hl			;507a
	call de_vram_corto		;507b   ; de_vram_corto: C bytes de la VRAM en HL a DE
	pop hl			;507e   ; y su color
	ld bc,02000h		;507f
	add hl,bc			;5082
	push hl			;5083
	ld hl,00018h		;5084   ; un sitio de la pila
	add hl,sp			;5087
	ex de,hl			;5088
	ld c,008h		;5089   ; 8 bytes
	pop hl			;508b
	call de_vram_corto		;508c   ; de_vram_corto: C bytes de la VRAM en HL a DE
	pop hl			;508f
	ld h,000h		;5090
	ld h,l			;5092
	ld l,000h		;5093
	add hl,hl			;5095   ; x2
	add hl,hl			;5096   ; x4
	add hl,hl			;5097   ; x8
	ex de,hl			;5098
	ld hl,(0e9ech)		;5099   ; 0xE9EC puntero a los nombres
	inc hl			;509c
	ld (0e9ech),hl		;509d   ; 0xE9EC puntero a los nombres
	ld a,(hl)			;50a0
	ld l,a			;50a1
	ld h,000h		;50a2   ; el indice, en 16 bits
	add hl,hl			;50a4   ; x2
	add hl,hl			;50a5   ; x4
	add hl,hl			;50a6   ; x8
	add hl,de			;50a7
	push hl			;50a8
	ld hl,0000eh		;50a9   ; un sitio de la pila
	add hl,sp			;50ac
	ex de,hl			;50ad
	ld c,008h		;50ae   ; 8 bytes
	pop hl			;50b0
	push hl			;50b1
	call de_vram_corto		;50b2   ; de_vram_corto: C bytes de la VRAM en HL a DE
	pop hl			;50b5
	ld bc,02000h		;50b6
	add hl,bc			;50b9
	push hl			;50ba
	ld hl,0001eh		;50bb   ; un sitio de la pila
	add hl,sp			;50be
	ex de,hl			;50bf
	ld c,008h		;50c0   ; 8 bytes
	pop hl			;50c2
	call de_vram_corto		;50c3   ; de_vram_corto: C bytes de la VRAM en HL a DE
	ld e,00eh		;50c6   ; R#14
	ld a,002h		;50c8   ; valor 0x02
	call vdp_registro		;50ca   ; vdp_registro: A al registro E del VDP
	ld hl,(0e9e9h)		;50cd   ; 0xE9E9 letra de la pagina 2 en curso
	ld bc,00010h		;50d0
	add hl,bc			;50d3
	ld (0e9e9h),hl		;50d4   ; 0xE9E9 letra de la pagina 2 en curso
	ld e,l			;50d7   ; DE = HL
	ld d,h			;50d8
	push hl			;50d9
	ld c,010h		;50da   ; 16 bytes
	ld hl,00006h		;50dc   ; un sitio de la pila
	add hl,sp			;50df
	call a_vram_corto		;50e0   ; a la pagina 2
	pop hl			;50e3
	ld bc,02000h		;50e4
	add hl,bc			;50e7
	ex de,hl			;50e8
	ld c,010h		;50e9   ; 16 bytes
	ld hl,00014h		;50eb   ; un sitio de la pila
	add hl,sp			;50ee
	call a_vram_corto		;50ef   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop af			;50f2
	dec a			;50f3   ; era 1?
	jp nz,a_pagina_2_pareja		;50f4   ; a_pagina_2_pareja: Dos letras
	pop af			;50f7
	inc a			;50f8
	ld (0e9ebh),a		;50f9   ; 0xE9EB el tercio
	jp a_pagina_2_tercio		;50fc   ; a_pagina_2_tercio: Un tercio
a_pagina_2_fin:		; Y se ensena
	ld a,002h		;50ff
	call pagina		;5101   ; pagina: Se ve la pagina A de la VRAM
	ld hl,00020h		;5104   ; un sitio de la pila
	add hl,sp			;5107
	ld sp,hl			;5108
	ret			;5109
vista_a_pagina_2:		; Lo mismo para la vista del calabozo, de 16 x 16 letras
	ld hl,0ffe0h		;510a   ; hace sitio en la pila
	add hl,sp			;510d
	ld sp,hl			;510e
	ld hl,0e6c4h		;510f
	ld (0e9f0h),hl		;5112   ; 0xE9F0 puntero a la vista
	ld hl,00110h		;5115
	ld (0e9eeh),hl		;5118   ; 0xE9EE letra de la pagina 2 en curso
	ld a,010h		;511b
vista_fila:		; Una fila
	push af			;511d
	ld a,010h		;511e   ; valor 0x10
vista_letra:		; Una letra
	ld e,00eh		;5120   ; R#14
	push af			;5122
	xor a			;5123
	call vdp_registro		;5124   ; vdp_registro: A al registro E del VDP
	ld hl,(0e9f0h)		;5127   ; 0xE9F0 puntero a la vista
	inc hl			;512a
	ld (0e9f0h),hl		;512b   ; 0xE9F0 puntero a la vista
	ld a,(hl)			;512e
	ld l,a			;512f
	ld h,000h		;5130   ; el indice, en 16 bits
	add hl,hl			;5132   ; x2
	add hl,hl			;5133   ; x4
	add hl,hl			;5134   ; x8
	push hl			;5135
	ld hl,00006h		;5136   ; un sitio de la pila
	add hl,sp			;5139
	ex de,hl			;513a
	ld c,008h		;513b   ; 8 bytes
	pop hl			;513d
	push hl			;513e
	call de_vram_corto		;513f   ; de_vram_corto: C bytes de la VRAM en HL a DE
	pop hl			;5142
	ld bc,02000h		;5143
	add hl,bc			;5146
	push hl			;5147
	ld hl,00016h		;5148   ; un sitio de la pila
	add hl,sp			;514b
	ex de,hl			;514c
	ld c,008h		;514d   ; 8 bytes
	pop hl			;514f
	call de_vram_corto		;5150   ; de_vram_corto: C bytes de la VRAM en HL a DE
	ld e,00eh		;5153   ; R#14
	ld a,002h		;5155   ; valor 0x02
	call vdp_registro		;5157   ; vdp_registro: A al registro E del VDP
	ld hl,(0e9eeh)		;515a   ; 0xE9EE letra de la pagina 2 en curso
	ld bc,00008h		;515d
	add hl,bc			;5160
	ld (0e9eeh),hl		;5161   ; 0xE9EE letra de la pagina 2 en curso
	ld e,l			;5164   ; DE = HL
	ld d,h			;5165
	push hl			;5166
	ld c,008h		;5167   ; 8 bytes
	ld hl,00006h		;5169   ; un sitio de la pila
	add hl,sp			;516c
	call a_vram_corto		;516d   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5170
	ld bc,02000h		;5171
	add hl,bc			;5174
	ex de,hl			;5175
	ld c,008h		;5176   ; 8 bytes
	ld hl,00014h		;5178   ; un sitio de la pila
	add hl,sp			;517b
	call a_vram_corto		;517c   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop af			;517f
	dec a			;5180   ; era 1?
	jp nz,vista_letra		;5181   ; vista_letra: Una letra
	ld hl,(0e9eeh)		;5184   ; 0xE9EE letra de la pagina 2 en curso
	ld bc,00080h		;5187
	add hl,bc			;518a
	ld (0e9eeh),hl		;518b   ; 0xE9EE letra de la pagina 2 en curso
	pop af			;518e
	dec a			;518f   ; era 1?
	jp nz,vista_fila		;5190   ; vista_fila: Una fila
	ld a,002h		;5193
	call pagina		;5195   ; pagina: Se ve la pagina A de la VRAM
	ld hl,00020h		;5198   ; un sitio de la pila
	add hl,sp			;519b
	ld sp,hl			;519c
	ret			;519d
ventana_grupo:		; Abre (A = 1) o cierra la ventana con el estado de los cuatro
	ld hl,0fff4h		;519e   ; hace sitio en la pila
	add hl,sp			;51a1   ; cierra
	ld sp,hl			;51a2
	or a			;51a3
	jp z,ventana_cierra		;51a4   ; ventana_cierra: Vuelven los nombres de debajo
	ld c,000h		;51a7   ; guarda los nombres de debajo
	ld de,0e2c5h		;51a9   ; 0xE2C5 los nombres de la pantalla, preparados
	ld hl,01800h		;51ac
	call lee_nombres		;51af   ; 18 filas de 12 columnas, abajo a la izquierda
	ld de,00c12h		;51b2   ; alto y ancho: 0x0C y 0x12
	ld hl,01400h		;51b5   ; fila y columna: 0x14 y 0x00
	call ventana		;51b8   ; ventana: Dibuja una ventana
	ld bc,00014h		;51bb   ; filas
	ld a,012h		;51be
	ld (0e9f2h),a		;51c0   ; 0xE9F2 filas que quedan
ventana_fila:		; Una fila
	ld a,(0e9f2h)		;51c3   ; 0xE9F2 filas que quedan
	dec a			;51c6
	ld (0e9f2h),a		;51c7   ; 0xE9F2 filas que quedan
	inc a			;51ca   ; era FFh?
	jp z,ventana_datos		;51cb   ; ventana_datos: Y los datos
	xor a			;51ce
ventana_letra:		; Una letra
	cp 00ch		;51cf
	jp nc,ventana_pon		;51d1   ; ventana_pon: La fila, a la VRAM
	inc a			;51d4
	push af			;51d5
	dec a			;51d6
	ld l,a			;51d7
	ld h,000h		;51d8   ; el indice, en 16 bits
	ex de,hl			;51da
	ld hl,00002h		;51db   ; un sitio de la pila
	add hl,sp			;51de
	add hl,de			;51df
	inc bc			;51e0
	ld a,c			;51e1
	dec a			;51e2
	ld (hl),a			;51e3
	pop af			;51e4
	jp ventana_letra		;51e5   ; ventana_letra: Una letra
ventana_pon:		; La fila, a la VRAM
	ld hl,017f4h		;51e8
	add hl,bc			;51eb
	push bc			;51ec
	ex de,hl			;51ed
	ld c,00ch		;51ee   ; 12 bytes
	ld hl,00002h		;51f0   ; un sitio de la pila
	add hl,sp			;51f3
	call a_vram_corto		;51f4   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop bc			;51f7
	ld hl,00014h		;51f8
	add hl,bc			;51fb
	ld c,l			;51fc   ; BC = HL
	ld b,h			;51fd
	jp ventana_fila		;51fe   ; ventana_fila: Una fila
ventana_datos:		; Y los datos
	call 06ee9h		;5201   ; b01 numeros_grupo: Los numeros de los cuatro en su ventana
	jp ventana_fin		;5204   ; ventana_fin: Suelta la pila
ventana_cierra:		; Vuelven los nombres de debajo
	ld c,000h		;5207
	ld de,01800h		;5209
	ld hl,0e2c5h		;520c   ; 0xE2C5 los nombres de la pantalla, preparados
	call escribe_nombres		;520f   ; escribe_nombres: Y al reves, de HL a la VRAM en DE
ventana_fin:		; Suelta la pila
	pop bc			;5212   ; suelta lo que se le ha pasado por la pila
	pop bc			;5213
	pop bc			;5214
	pop bc			;5215
	pop bc			;5216
	pop bc			;5217
	ret			;5218
pon_lunas:		; El recuadro de las dos lunas del mundo: seis sprites por capa, arriba a la izquierda
	ld e,00eh		;5219   ; R#14
	ld a,002h		;521b   ; valor 0x02
	call vdp_registro		;521d   ; vdp_registro: A al registro E del VDP
	ld a,014h		;5220
	call pon_recuadro		;5222   ; pon_recuadro: Seis sprites de 16 x 16 seguidos
	ld e,00eh		;5225   ; R#14
	xor a			;5227
	call vdp_registro		;5228   ; vdp_registro: A al registro E del VDP
	xor a			;522b
	call pon_recuadro		;522c   ; pon_recuadro: Seis sprites de 16 x 16 seguidos
	ld a,014h		;522f
lunas_color:		; Uno
	cp 020h		;5231   ; y sus colores
	ret nc			;5233
	ld e,00eh		;5234   ; R#14
	push af			;5236
	ld a,002h		;5237   ; valor 0x02
	call vdp_registro		;5239   ; vdp_registro: A al registro E del VDP
	pop af			;523c
	ld (0e9f4h),a		;523d   ; 0xE9F4 el sprite
	and 001h		;5240
	jp z,lunas_par		;5242   ; lunas_par: Los pares
	ld hl,00021h		;5245
	jp lunas_color_pon		;5248   ; lunas_color_pon: El color de sus 16 lineas
lunas_par:		; Los pares
	ld hl,0002fh		;524b
lunas_color_pon:		; El color de sus 16 lineas
	ld c,l			;524e
	push bc			;524f
	ld a,(0e9f4h)		;5250   ; 0xE9F4 el sprite
	push af			;5253
	ld a,l			;5254
	ld (0e9f3h),a		;5255   ; 0xE9F3 el color
	pop af			;5258
	ld l,a			;5259
	ld h,000h		;525a   ; el indice, en 16 bits
	add hl,hl			;525c   ; x2
	add hl,hl			;525d   ; x4
	add hl,hl			;525e   ; x8
	add hl,hl			;525f   ; x16
	ld bc,01c00h		;5260
	add hl,bc			;5263
	ld de,00010h		;5264   ; 0x0010 bytes
	pop bc			;5267
	ld (0e9f4h),a		;5268   ; 0xE9F4 el sprite
	push af			;526b
	call llena_vram		;526c   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld e,00eh		;526f   ; R#14
	xor a			;5271
	call vdp_registro		;5272   ; vdp_registro: A al registro E del VDP
	ld hl,0e9f3h		;5275   ; 0xE9F3 el color
	ld c,(hl)			;5278
	ld a,(0e9f4h)		;5279   ; 0xE9F4 el sprite
	sub 014h		;527c
	add a,a			;527e   ; x2
	add a,a			;527f   ; x4
	add a,a			;5280   ; x8
	add a,a			;5281
	ld l,a			;5282
	ld h,01ch		;5283
	ld de,00010h		;5285   ; 0x0010 bytes
	call llena_vram		;5288   ; llena_vram: DE bytes de la VRAM desde HL con C
	pop af			;528b
	inc a			;528c
	jp lunas_color		;528d   ; lunas_color: Uno
quita_lunas:		; Los doce, fuera de la pantalla
	ld e,00eh		;5290   ; R#14
	ld a,002h		;5292   ; valor 0x02
	call vdp_registro		;5294   ; vdp_registro: A al registro E del VDP
	ld e,00ch		;5297
	ld a,014h		;5299
	call esconde_sprites		;529b   ; esconde_sprites: E sprites desde el A, a la linea 211
	ld e,00eh		;529e   ; R#14
	xor a			;52a0
	call vdp_registro		;52a1   ; vdp_registro: A al registro E del VDP
	ld e,00ch		;52a4
	xor a			;52a6
	call esconde_sprites		;52a7   ; esconde_sprites: E sprites desde el A, a la linea 211
	ret			;52aa
pon_recuadro:		; Seis sprites de 16 x 16 seguidos: 48 x 32 puntos
	add a,a			;52ab   ; x2
	add a,a			;52ac   ; x4
	ld l,a			;52ad
	ld h,000h		;52ae   ; el indice, en 16 bits
	push af			;52b0
	ld a,h			;52b1
	or 01eh		;52b2
	ld h,a			;52b4
	ld a,(0e262h)		;52b5   ; 0xE262 puntos sueltos a los lados
	add a,020h		;52b8   ; 32 puntos a la derecha, y lo que este corrida la pantalla
	ld d,a			;52ba
	ld a,(0e263h)		;52bb   ; 0xE263 puntos sueltos arriba y abajo
	sub 001h		;52be   ; arriba del todo
	ld e,a			;52c0
	ld c,080h		;52c1
	call pon_dos_sprites		;52c3   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	pop af			;52c6
	add a,008h		;52c7
	ld l,a			;52c9
	ld h,000h		;52ca   ; el indice, en 16 bits
	push af			;52cc
	ld a,h			;52cd
	or 01eh		;52ce
	ld h,a			;52d0
	ld a,(0e262h)		;52d1   ; 0xE262 puntos sueltos a los lados
	add a,030h		;52d4
	ld d,a			;52d6
	ld a,(0e263h)		;52d7   ; 0xE263 puntos sueltos arriba y abajo
	sub 001h		;52da
	ld e,a			;52dc
	ld c,088h		;52dd
	call pon_dos_sprites		;52df   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	pop af			;52e2
	add a,008h		;52e3
	ld l,a			;52e5
	ld h,000h		;52e6   ; el indice, en 16 bits
	push af			;52e8
	ld a,h			;52e9
	or 01eh		;52ea
	ld h,a			;52ec
	ld a,(0e262h)		;52ed   ; 0xE262 puntos sueltos a los lados
	add a,040h		;52f0
	ld d,a			;52f2
	ld a,(0e263h)		;52f3   ; 0xE263 puntos sueltos arriba y abajo
	sub 001h		;52f6
	ld e,a			;52f8
	ld c,090h		;52f9
	call pon_dos_sprites		;52fb   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	pop af			;52fe
	add a,008h		;52ff
	ld l,a			;5301
	ld h,000h		;5302   ; el indice, en 16 bits
	push af			;5304
	ld a,h			;5305
	or 01eh		;5306
	ld h,a			;5308
	ld a,(0e262h)		;5309   ; 0xE262 puntos sueltos a los lados
	add a,020h		;530c
	ld d,a			;530e
	ld a,(0e263h)		;530f   ; 0xE263 puntos sueltos arriba y abajo
	add a,00fh		;5312
	ld e,a			;5314
	ld c,098h		;5315
	call pon_dos_sprites		;5317   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	pop af			;531a
	add a,008h		;531b
	ld l,a			;531d
	ld h,000h		;531e   ; el indice, en 16 bits
	push af			;5320
	ld a,h			;5321
	or 01eh		;5322
	ld h,a			;5324
	ld a,(0e262h)		;5325   ; 0xE262 puntos sueltos a los lados
	add a,030h		;5328
	ld d,a			;532a
	ld a,(0e263h)		;532b   ; 0xE263 puntos sueltos arriba y abajo
	add a,00fh		;532e
	ld e,a			;5330
	ld c,0a0h		;5331
	call pon_dos_sprites		;5333   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	pop af			;5336
	add a,008h		;5337
	ld l,a			;5339
	ld h,000h		;533a   ; el indice, en 16 bits
	ld a,h			;533c
	or 01eh		;533d
	ld h,a			;533f
	ld a,(0e262h)		;5340   ; 0xE262 puntos sueltos a los lados
	add a,040h		;5343
	ld d,a			;5345
	ld a,(0e263h)		;5346   ; 0xE263 puntos sueltos arriba y abajo
	add a,00fh		;5349
	ld e,a			;534b
	ld c,0a8h		;534c
	call pon_dos_sprites		;534e   ; pon_dos_sprites: Dos sprites seguidos en la tabla de atributos
	ret			;5351
esconde_sprites:		; E sprites desde el A, a la linea 211: fuera
	add a,a			;5352   ; x2
	add a,a			;5353   ; x4
	ld l,a			;5354
esconde_sprites_uno:		; Otro
	dec e			;5355
	ld a,e			;5356
	inc a			;5357   ; era FFh?
	ret z			;5358
	ld h,000h		;5359
	push de			;535b
	push hl			;535c
	ld a,h			;535d
	or 01eh		;535e
	ld h,a			;5360
	ld e,0d3h		;5361
	call pon_vram		;5363   ; pon_vram: Escribe E en la VRAM, en HL
	dec sp			;5366
	pop af			;5367   ; recupera un solo byte
	inc sp			;5368
	add a,004h		;5369
	ld l,a			;536b
	pop de			;536c
	jp esconde_sprites_uno		;536d   ; esconde_sprites_uno: Otro
espera_nada:		; Esconde los sprites y quita el aviso de pantalla nueva
	call esconde_todos		;5370   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	xor a			;5373
	ld (0e2c3h),a		;5374   ; 0xE2C3 hay pantalla preparada
	ret			;5377
apaga_pantalla:		; R#1 sin el bit 6: en negro
	ld e,001h		;5378   ; R#1
	ld a,0a2h		;537a   ; valor 0xA2
	call vdp_registro		;537c   ; vdp_registro: A al registro E del VDP
	ret			;537f
enciende_pantalla:		; R#1 con el bit 6
	ld e,001h		;5380   ; R#1
	ld a,0e2h		;5382   ; valor 0xE2
	call vdp_registro		;5384   ; vdp_registro: A al registro E del VDP
	ret			;5387
borra_letras:		; Los dibujos y los colores de las letras, a cero
	ld c,000h		;5388   ; con 0x00
	ld de,01800h		;538a   ; 0x1800 bytes
	ld hl,00000h		;538d   ; desde la VRAM 0x0000
	call llena_vram		;5390   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld c,000h		;5393   ; con 0x00
	ld de,01800h		;5395   ; 0x1800 bytes
	ld hl,02000h		;5398   ; desde la VRAM 0x2000
	call llena_vram		;539b   ; llena_vram: DE bytes de la VRAM desde HL con C
	ret			;539e
borra_letras_lenta:		; Lo mismo, byte a byte. No la llama nadie
	ld bc,01800h		;539f
L_53A2:
	dec bc			;53a2
	ld hl,00001h		;53a3
	add hl,bc			;53a6
	ld a,l			;53a7
	or h			;53a8
	ret z			;53a9
	ld l,c			;53aa   ; HL = BC
	ld h,b			;53ab
	ld e,000h		;53ac
	push bc			;53ae
	call pon_vram		;53af   ; pon_vram: Escribe E en la VRAM, en HL
	pop bc			;53b2
	jp L_53A2		;53b3
borra_pagina:		; Rellena de negro la SCREEN 5
	ld c,000h		;53b6
	ld de,0ffd4h		;53b8
	ld hl,00000h		;53bb
	call rellena		;53be   ; rellena: El VDP rellena
	ld a,005h		;53c1
	call 07bbdh		;53c3   ; b01 espera_cuadros: Espera A cuadros
	ret			;53c6
esconde_todos:		; Los 32 sprites, fuera, en las dos tablas
	xor a			;53c7
esconde_todos_uno:		; Otro
	cp 020h		;53c8
	ret nc			;53ca
	ld e,00eh		;53cb   ; R#14
	push af			;53cd
	ld a,002h		;53ce   ; valor 0x02
	call vdp_registro		;53d0   ; vdp_registro: A al registro E del VDP
	pop af			;53d3
	push af			;53d4
	add a,a			;53d5   ; x2
	add a,a			;53d6   ; x4
	ld e,a			;53d7
	pop af			;53d8
	push af			;53d9
	call esconde_uno		;53da   ; esconde_uno: Uno
	ld e,00eh		;53dd   ; R#14
	xor a			;53df
	call vdp_registro		;53e0   ; vdp_registro: A al registro E del VDP
	pop af			;53e3
	push af			;53e4
	add a,a			;53e5   ; x2
	add a,a			;53e6   ; x4
	ld e,a			;53e7
	pop af			;53e8
	push af			;53e9
	call esconde_uno		;53ea   ; esconde_uno: Uno
	pop af			;53ed
	inc a			;53ee
	jp esconde_todos_uno		;53ef   ; esconde_todos_uno: Otro
esconde_uno:		; Uno: Y = D3h y X = 0
	add a,a			;53f2   ; x2
	add a,a			;53f3   ; x4
	ld c,a			;53f4
	ld b,000h		;53f5   ; en 16 bits
	ld a,b			;53f7
	or 01eh		;53f8
	ld b,a			;53fa
	inc bc			;53fb
	ld hl,0ffffh		;53fc
	add hl,bc			;53ff
	push de			;5400
	ld e,0d3h		;5401
	push bc			;5403
	call pon_vram		;5404   ; pon_vram: Escribe E en la VRAM, en HL
	pop bc			;5407
	inc bc			;5408
	ld hl,0ffffh		;5409
	add hl,bc			;540c
	ld e,000h		;540d
	push hl			;540f
	ld l,c			;5410   ; HL = BC
	ld h,b			;5411
	ld (0e9f5h),hl		;5412   ; 0xE9F5 su sitio en la VRAM
	pop hl			;5415
	call pon_vram		;5416   ; pon_vram: Escribe E en la VRAM, en HL
	pop de			;5419
	ld hl,(0e9f5h)		;541a   ; 0xE9F5 su sitio en la VRAM
	call pon_vram		;541d   ; pon_vram: Escribe E en la VRAM, en HL
	ret			;5420
tapa_ventana:		; Esconde los sprites que caen debajo de una ventana: HL su sitio y DE su tamano, en letras
	ld c,07eh		;5421
	push de			;5423
	push hl			;5424
	ld de,0e5c5h		;5425   ; 0xE5C5 los atributos de los sprites, preparados
	ld hl,01e00h		;5428   ; los atributos
	call de_vram_corto		;542b   ; de_vram_corto: C bytes de la VRAM en HL a DE
	pop hl			;542e
	ld a,h			;542f
	add a,a			;5430   ; x2
	add a,a			;5431   ; x4
	add a,a			;5432   ; x8
	ld (0e9f7h),a		;5433   ; 0xE9F7 fila de la ventana, en puntos
	ld a,l			;5436
	add a,a			;5437   ; x2
	add a,a			;5438   ; x4
	add a,a			;5439   ; x8
	ld (0e9f8h),a		;543a   ; 0xE9F8 columna de la ventana, en puntos
	pop de			;543d   ; de letras a puntos
	ld a,d			;543e
	add a,a			;543f   ; x2
	add a,a			;5440   ; x4
	add a,a			;5441   ; x8
	ld (0e9f9h),a		;5442   ; 0xE9F9 alto, en puntos
	ld a,e			;5445
	add a,a			;5446   ; x2
	add a,a			;5447   ; x4
	add a,a			;5448   ; x8
	ld (0e9fah),a		;5449   ; 0xE9FA ancho, en puntos
	ld hl,0e5c5h		;544c   ; 0xE5C5 los atributos de los sprites, preparados
	ld e,000h		;544f
tapa_uno:		; Un sprite
	ld a,e			;5451
	cp 080h		;5452
	ret nc			;5454
	ld l,e			;5455
	ld h,000h		;5456   ; el indice, en 16 bits
	ld bc,0e5c5h		;5458   ; 0xE5C5 los atributos de los sprites, preparados
	add hl,bc			;545b
	ld a,(hl)			;545c   ; es FFh, el final?
	inc a			;545d
	ld l,a			;545e
	ld h,000h		;545f   ; el indice, en 16 bits
	ld a,(0e9f8h)		;5461   ; 0xE9F8 columna de la ventana, en puntos
	ld c,a			;5464
	ld b,000h		;5465   ; en 16 bits
	ld a,l			;5467   ; resta de dos parejas
	sub c			;5468
	ld l,a			;5469   ; la parte baja
	ld a,h			;546a
	sbc a,b			;546b   ; la alta, con lo que se lleve
	ld h,a			;546c
	ld a,(0e9fah)		;546d   ; 0xE9FA ancho, en puntos
	ld c,a			;5470
	ld b,000h		;5471   ; en 16 bits
	push de			;5473
	ld a,l			;5474   ; compara dos parejas
	sub c			;5475   ; a la derecha de la ventana
	ld a,h			;5476
	sbc a,b			;5477   ; acarreo: la primera es menor
	jp nc,tapa_no		;5478   ; tapa_no: No le toca
	ld a,e			;547b
	inc a			;547c
	ld l,a			;547d
	ld h,000h		;547e   ; el indice, en 16 bits
	ld bc,0e5c5h		;5480   ; 0xE5C5 los atributos de los sprites, preparados
	add hl,bc			;5483
	ld l,(hl)			;5484
	ld h,000h		;5485   ; el indice, en 16 bits
	ld a,(0e9f7h)		;5487   ; 0xE9F7 fila de la ventana, en puntos
	ld c,a			;548a   ; por la altura
	ld b,000h		;548b   ; en 16 bits
	ld a,l			;548d   ; resta de dos parejas
	sub c			;548e
	ld l,a			;548f   ; la parte baja
	ld a,h			;5490
	sbc a,b			;5491   ; la alta, con lo que se lleve
	ld h,a			;5492
	ld a,(0e9f9h)		;5493   ; 0xE9F9 alto, en puntos
	ld c,a			;5496
	ld b,000h		;5497   ; en 16 bits
	ld a,l			;5499   ; compara dos parejas
	sub c			;549a
	ld a,h			;549b
	sbc a,b			;549c   ; acarreo: la primera es menor
	jp nc,tapa_no		;549d   ; tapa_no: No le toca
	ld l,e			;54a0
	ld h,000h		;54a1   ; el indice, en 16 bits
	ld a,h			;54a3
	or 01eh		;54a4
	ld h,a			;54a6   ; debajo: fuera
	ld e,0d3h		;54a7
	call pon_vram		;54a9   ; pon_vram: Escribe E en la VRAM, en HL
tapa_no:		; No le toca
	dec sp			;54ac
	pop af			;54ad   ; recupera un solo byte
	inc sp			;54ae
	add a,004h		;54af
	ld e,a			;54b1
	jp tapa_uno		;54b2   ; tapa_uno: Un sprite
ventana:		; Dibuja una ventana: H y L la fila y la columna; D y E el alto y el ancho, en letras
	push de			;54b5
	ld e,00eh		;54b6   ; R#14
	ld a,002h		;54b8   ; valor 0x02
	ld (0e9fbh),hl		;54ba   ; 0xE9FB sitio de la ventana
	call vdp_registro		;54bd   ; vdp_registro: A al registro E del VDP
	pop hl			;54c0   ; la guarda, para poder repintarla
	ld (0e7e1h),hl		;54c1   ; 0xE7E1 tamano de la ventana
	ex de,hl			;54c4
	ld hl,(0e9fbh)		;54c5   ; 0xE9FB sitio de la ventana
	ld (0e7dfh),hl		;54c8   ; 0xE7DF sitio de la ventana
	push hl			;54cb
	push de			;54cc
	call tapa_ventana		;54cd   ; tapa_ventana: Esconde los sprites que caen debajo de una ventana
	ld e,00eh		;54d0   ; R#14
	xor a			;54d2
	call vdp_registro		;54d3   ; vdp_registro: A al registro E del VDP
	pop de			;54d6
	pop hl			;54d7
	push de			;54d8
	push hl			;54d9
	call tapa_ventana		;54da   ; tapa_ventana: Esconde los sprites que caen debajo de una ventana
	ld e,00eh		;54dd   ; R#14
	ld a,(0e274h)		;54df   ; 0xE274 pagina que se ve
	call vdp_registro		;54e2   ; vdp_registro: A al registro E del VDP
	ld a,(0e273h)		;54e5   ; 0xE273 3, SCREEN 4; 4, SCREEN 5
	pop hl			;54e8   ; en SCREEN 5 se dibuja de otra manera
	pop de			;54e9
	cp 004h		;54ea
	jp nz,ventana_4		;54ec   ; ventana_4: En SCREEN 4
	call ventana_5		;54ef   ; ventana_5: En SCREEN 5
	ret			;54f2
ventana_4:		; En SCREEN 4: el marco se escribe en el dibujo de las letras
	ld (0e9fbh),hl		;54f3   ; 0xE9FB sitio de la ventana
	ld l,h			;54f6
	ld h,000h		;54f7   ; el indice, en 16 bits
	add hl,hl			;54f9   ; x2
	add hl,hl			;54fa   ; x4
	add hl,hl			;54fb   ; x8
	push hl			;54fc
	ld hl,(0e9fbh)		;54fd   ; 0xE9FB sitio de la ventana
	ld h,000h		;5500
	add hl,hl			;5502   ; x2
	add hl,hl			;5503   ; x4
	add hl,hl			;5504   ; x8
	add hl,hl			;5505   ; x16
	add hl,hl			;5506   ; x32
	add hl,hl			;5507   ; x64
	add hl,hl			;5508   ; x2
	add hl,hl			;5509   ; x4
	ex de,hl			;550a   ; guarda DE, por HL
	ld (0e9fdh),hl		;550b   ; 0xE9FD tamano de la ventana
	ex de,hl			;550e
	pop de			;550f
	add hl,de			;5510
	push hl			;5511
	dec h			;5512
	ld (0ea01h),hl		;5513   ; 0xEA01 dibujo de la fila en curso
	ld hl,(0e9fdh)		;5516   ; 0xE9FD tamano de la ventana
	ex de,hl			;5519
	ld a,d			;551a
	add a,a			;551b   ; x2
	add a,a			;551c   ; x4
	add a,a			;551d   ; x8
	ld (0e9ffh),a		;551e   ; 0xE9FF ancho, en bytes
	ld a,e			;5521
	ld (0ea00h),a		;5522   ; 0xEA00 filas que quedan
ventana_4_fila:		; Otra fila
	ld a,(0ea00h)		;5525   ; 0xEA00 filas que quedan
	dec a			;5528
	ld (0ea00h),a		;5529   ; 0xEA00 filas que quedan
	inc a			;552c   ; las filas
	jp z,ventana_4_marco		;552d   ; ventana_4_marco: El borde de arriba y el de abajo
	ld a,(0e9ffh)		;5530   ; 0xE9FF ancho, en bytes
	ld e,a			;5533
	ld d,000h		;5534
	ld hl,(0ea01h)		;5536   ; 0xEA01 dibujo de la fila en curso
	inc h			;5539
	ld c,000h		;553a   ; con 0x00
	ld (0ea01h),hl		;553c   ; 0xEA01 dibujo de la fila en curso
	push hl			;553f
	push af			;5540
	call llena_vram		;5541   ; llena_vram: DE bytes de la VRAM desde HL con C
	pop de			;5544
	ld e,d			;5545   ; blanco sobre negro
	ld d,000h		;5546
	ld hl,(0ea01h)		;5548   ; 0xEA01 dibujo de la fila en curso
	ld bc,02000h		;554b
	add hl,bc			;554e
	ld c,0f1h		;554f   ; con 0xF1
	ld a,e			;5551
	ld (0e9ffh),a		;5552   ; 0xE9FF ancho, en bytes
	call llena_vram		;5555   ; llena_vram: DE bytes de la VRAM desde HL con C
	pop de			;5558
	ld c,008h		;5559   ; 8 bytes
	ld hl,06ca2h		;555b
	push de			;555e
	call a_vram_corto		;555f   ; el borde de la izquierda
	ld hl,(0e9ffh)		;5562   ; 0xE9FF ancho, en bytes
	ld h,000h		;5565
	pop de			;5567
	add hl,de			;5568
	ld bc,0fff8h		;5569
	add hl,bc			;556c
	ex de,hl			;556d
	ld c,008h		;556e   ; 8 bytes
	ld hl,06caah		;5570
	call a_vram_corto		;5573   ; y el de la derecha
	jp ventana_4_fila		;5576   ; ventana_4_fila: Otra fila
ventana_4_marco:		; El borde de arriba y el de abajo
	pop de			;5579
	ld c,008h		;557a
	ld hl,06c8ah		;557c
	ex de,hl			;557f   ; guarda DE, por HL
	ld (0ea03h),hl		;5580   ; 0xEA03 dibujo de la primera fila
	ex de,hl			;5583
	call a_vram_corto		;5584   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld hl,(0ea01h)		;5587   ; 0xEA01 dibujo de la fila en curso
	ld e,l			;558a   ; DE = HL
	ld d,h			;558b
	push hl			;558c
	ld c,008h		;558d   ; 8 bytes
	ld hl,06cb2h		;558f
	call a_vram_corto		;5592   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld hl,(0e9ffh)		;5595   ; 0xE9FF ancho, en bytes
	ld h,000h		;5598
	push hl			;559a
	ex de,hl			;559b   ; trae DE, por HL
	ld hl,(0ea03h)		;559c   ; 0xEA03 dibujo de la primera fila
	ex de,hl			;559f
	add hl,de			;55a0
	ld bc,0fff8h		;55a1
	add hl,bc			;55a4
	ex de,hl			;55a5
	ld c,008h		;55a6   ; 8 bytes
	ld hl,06c9ah		;55a8
	call a_vram_corto		;55ab   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;55ae
	ld h,000h		;55af
	pop de			;55b1
	push hl			;55b2
	add hl,de			;55b3
	ld bc,0fff8h		;55b4
	add hl,bc			;55b7
	ex de,hl			;55b8
	ld c,008h		;55b9   ; 8 bytes
	ld hl,06cc2h		;55bb
	call a_vram_corto		;55be   ; a_vram_corto: C bytes de HL a la VRAM en DE
	dec sp			;55c1
	pop af			;55c2   ; recupera un solo byte
	inc sp			;55c3
	rrca			;55c4   ; entre 2
	rrca			;55c5   ; entre 4
	rrca			;55c6   ; entre 8
	and 01fh		;55c7
	dec a			;55c9
	dec a			;55ca
	ld (0e9ffh),a		;55cb   ; 0xE9FF ancho, en bytes
ventana_4_borde:		; Otra letra del borde
	ld a,(0e9ffh)		;55ce   ; lo que queda del borde
	dec a			;55d1
	ld (0e9ffh),a		;55d2   ; 0xE9FF ancho, en bytes
	inc a			;55d5   ; era FFh?
	ret z			;55d6
	ld hl,(0ea03h)		;55d7   ; 0xEA03 dibujo de la primera fila
	ld bc,00008h		;55da
	add hl,bc			;55dd
	ld (0ea03h),hl		;55de   ; 0xEA03 dibujo de la primera fila
	ex de,hl			;55e1
	ld c,008h		;55e2   ; 8 bytes
	ld hl,06c92h		;55e4
	call a_vram_corto		;55e7   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld hl,(0ea01h)		;55ea   ; 0xEA01 dibujo de la fila en curso
	ld bc,00008h		;55ed
	add hl,bc			;55f0
	ld (0ea01h),hl		;55f1   ; 0xEA01 dibujo de la fila en curso
	ex de,hl			;55f4
	ld c,008h		;55f5   ; 8 bytes
	ld hl,06cbah		;55f7
	call a_vram_corto		;55fa   ; a_vram_corto: C bytes de HL a la VRAM en DE
	jp ventana_4_borde		;55fd   ; ventana_4_borde: Otra letra del borde
ventana_5:		; En SCREEN 5: rellena y escribe el marco con letras (7Eh a 85h)
	ld (0ea05h),hl		;5600   ; 0xEA05 sitio de la ventana
	ld hl,0ffdeh		;5603   ; hace sitio en la pila
	add hl,sp			;5606
	ld sp,hl			;5607
	ld hl,(0ea05h)		;5608   ; 0xEA05 sitio de la ventana
	ld a,h			;560b
	ld (0ea09h),a		;560c   ; 0xEA09 fila
	ld a,l			;560f
	ld (0ea0ah),a		;5610   ; 0xEA0A columna
	ld a,d			;5613
	ex de,hl			;5614
	ld (0ea07h),hl		;5615   ; 0xEA07 tamano
	ld e,a			;5618
	ld hl,0ea0ch		;5619   ; 0xEA0C alto
	ld (hl),e			;561c
	push de			;561d
	ld hl,(0ea07h)		;561e   ; 0xEA07 tamano
	ex de,hl			;5621
	ld l,e			;5622
	ld a,(0ea09h)		;5623   ; 0xEA09 fila
	ex de,hl			;5626   ; guarda DE, por HL
	ld (0ea07h),hl		;5627   ; 0xEA07 tamano
	ex de,hl			;562a
	pop de			;562b
	ld (0ea09h),a		;562c   ; 0xEA09 fila
	add a,e			;562f
	add a,a			;5630   ; x2
	add a,a			;5631   ; x4
	add a,a			;5632   ; x8
	sub 009h		;5633
	push de			;5635
	ld d,a			;5636
	ld a,(0ea0ah)		;5637   ; 0xEA0A columna
	push af			;563a
	add a,l			;563b
	add a,a			;563c   ; x2
	add a,a			;563d   ; x4
	add a,a			;563e   ; x8
	sub 009h		;563f
	ld e,a			;5641
	ld a,(0ea09h)		;5642   ; 0xEA09 fila
	ld (0ea09h),a		;5645   ; 0xEA09 fila
	inc a			;5648
	add a,a			;5649   ; x2
	add a,a			;564a   ; x4
	add a,a			;564b   ; x8
	ld h,a			;564c
	pop af			;564d
	ld (0ea0ah),a		;564e   ; 0xEA0A columna
	inc a			;5651
	add a,a			;5652   ; x2
	add a,a			;5653   ; x4
	add a,a			;5654   ; x8
	ld l,a			;5655
	ld c,000h		;5656
	call rellena		;5658   ; el fondo
	pop de			;565b
	ld d,000h		;565c
	ld c,07fh		;565e   ; con 0x7F
	ld hl,00000h		;5660   ; desde 0x0000
	add hl,sp			;5663   ; el borde de arriba: 7Fh
	push de			;5664
	call borra_ram		;5665   ; borra_ram: DE bytes desde HL con C
	ld hl,00002h		;5668   ; un sitio de la pila
	add hl,sp			;566b
	ld (hl),07eh		;566c
	pop bc			;566e
	ld a,c			;566f
	dec a			;5670   ; la esquina
	ld l,a			;5671
	ld h,000h		;5672   ; el indice, en 16 bits
	ex de,hl			;5674
	ld hl,00000h		;5675   ; un sitio de la pila
	add hl,sp			;5678
	add hl,de			;5679
	ld (hl),080h		;567a
	ld b,000h		;567c
	ld hl,00000h		;567e   ; un sitio de la pila
	add hl,sp			;5681   ; la otra esquina
	add hl,bc			;5682
	ld (hl),0ffh		;5683
	push bc			;5685
	ld c,0f1h		;5686
	push bc			;5688
	ld hl,0ea0ah		;5689   ; 0xEA0A columna
	ld c,(hl)			;568c
	ld hl,0ea09h		;568d   ; 0xEA09 fila
	ld e,(hl)			;5690
	ld hl,00004h		;5691   ; un sitio de la pila
	add hl,sp			;5694
	ld a,c			;5695
	ld (0ea0ah),a		;5696   ; 0xEA0A columna
	ld a,e			;5699
	ld (0ea09h),a		;569a   ; 0xEA09 fila
	call escribe		;569d   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;56a0
	pop de			;56a1
	ld d,000h		;56a2
	ld c,084h		;56a4   ; con 0x84
	ld hl,00000h		;56a6   ; el de abajo: 84h
	add hl,sp			;56a9
	push de			;56aa
	call borra_ram		;56ab   ; borra_ram: DE bytes desde HL con C
	ld hl,00002h		;56ae   ; un sitio de la pila
	add hl,sp			;56b1
	ld (hl),083h		;56b2
	dec sp			;56b4
	pop af			;56b5   ; recupera un solo byte
	inc sp			;56b6
	push af			;56b7
	dec a			;56b8
	ld l,a			;56b9
	ld h,000h		;56ba   ; el indice, en 16 bits
	ex de,hl			;56bc
	ld hl,00002h		;56bd   ; un sitio de la pila
	add hl,sp			;56c0
	add hl,de			;56c1
	ld (hl),085h		;56c2
	ld c,0f1h		;56c4
	push bc			;56c6
	ld hl,(0ea07h)		;56c7   ; 0xEA07 tamano
	ld a,(0ea0ah)		;56ca   ; 0xEA0A columna
	add a,l			;56cd
	dec a			;56ce
	ld c,a			;56cf
	ld a,l			;56d0
	ld (0ea0bh),a		;56d1   ; 0xEA0B ancho
	ld hl,0ea09h		;56d4   ; 0xEA09 fila
	ld e,(hl)			;56d7
	ld hl,00004h		;56d8   ; un sitio de la pila
	add hl,sp			;56db
	call escribe		;56dc   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;56df
	pop de			;56e0
	ld e,d			;56e1
	ld d,000h		;56e2
	ld c,000h		;56e4   ; con 0x00
	ld hl,00000h		;56e6   ; desde 0x0000
	add hl,sp			;56e9
	call borra_ram		;56ea   ; borra_ram: DE bytes desde HL con C
	ld hl,00000h		;56ed   ; un sitio de la pila
	add hl,sp			;56f0
	ld (hl),081h		;56f1
	ld hl,00001h		;56f3   ; un sitio de la pila
	add hl,sp			;56f6
	ld (hl),0ffh		;56f7
	ld hl,00002h		;56f9   ; un sitio de la pila
	add hl,sp			;56fc   ; los lados: 81h y 82h
	ld (hl),082h		;56fd
	ld hl,00003h		;56ff   ; un sitio de la pila
	add hl,sp			;5702
	ld (hl),0ffh		;5703
	ld hl,(0ea0bh)		;5705   ; 0xEA0B ancho
	dec l			;5708
ventana_5_lado:		; Una fila de los lados
	dec l			;5709
	jp z,ventana_5_fin		;570a   ; ventana_5_fin: Suelta la pila
	ld c,0f1h		;570d
	push hl			;570f
	push bc			;5710
	ld a,(0ea0ah)		;5711   ; 0xEA0A columna
	inc a			;5714
	ld c,a			;5715
	ld (0ea0ah),a		;5716   ; 0xEA0A columna
	ld a,(0ea09h)		;5719   ; 0xEA09 fila
	ld e,a			;571c
	ld hl,00004h		;571d   ; un sitio de la pila
	add hl,sp			;5720
	ld (0ea09h),a		;5721   ; 0xEA09 fila
	call escribe		;5724   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;5727
	ld c,0f1h		;5728
	push bc			;572a
	ld hl,0ea0ah		;572b   ; 0xEA0A columna
	ld c,(hl)			;572e
	ld a,(0ea09h)		;572f   ; 0xEA09 fila
	ld hl,(0ea0ch)		;5732   ; 0xEA0C alto
	add a,l			;5735
	dec a			;5736
	ld e,a			;5737
	ld hl,00006h		;5738   ; un sitio de la pila
	add hl,sp			;573b
	call escribe		;573c   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;573f
	pop hl			;5740
	jp ventana_5_lado		;5741   ; ventana_5_lado: Una fila de los lados
ventana_5_fin:		; Suelta la pila
	ld hl,00022h		;5744   ; un sitio de la pila
	add hl,sp			;5747
	ld sp,hl			;5748
	ret			;5749
espera_boton:		; Espera a que se suelte todo y se apriete un boton o el mando
	call 08145h		;574a   ; b02 boton: El primer boton
	or a			;574d   ; que ha dicho?
	jp nz,espera_boton		;574e   ; espera_boton: Espera a que se suelte todo y se apriete un boton o el mando
	call 08165h		;5751   ; b02 boton_no: El segundo boton
	or a			;5754   ; que ha dicho?
	jp nz,espera_boton		;5755   ; espera_boton: Espera a que se suelte todo y se apriete un boton o el mando
	call 08175h		;5758   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	or a			;575b   ; que ha dicho?
	jp nz,espera_boton		;575c   ; espera_boton: Espera a que se suelte todo y se apriete un boton o el mando
espera_boton_otra:		; Hasta que se apriete algo
	call 08145h		;575f   ; b02 boton: El primer boton
	or a			;5762   ; que ha dicho?
	ret nz			;5763
	call 08165h		;5764   ; b02 boton_no: El segundo boton
	or a			;5767   ; que ha dicho?
	ret nz			;5768
	call 08175h		;5769   ; b02 rumbo_recto: El rumbo del mando, sin diagonales
	or a			;576c   ; que ha dicho?
	jp z,espera_boton_otra		;576d   ; espera_boton_otra: Hasta que se apriete algo
	ret			;5770
letrero_calabozo:		; El letrero de la pared: uno por piso de cada calabozo
	ld de,01008h		;5771   ; alto y ancho: 0x10 y 0x08
	ld hl,0060eh		;5774   ; fila y columna: 0x06 y 0x0E
	call ventana		;5777   ; ventana: Dibuja una ventana
	ld a,00ch		;577a   ; el banco 0C
	ld (07800h),a		;577c
	ld c,0f1h		;577f
	push bc			;5781
	ld hl,0e7e3h		;5782   ; 0xE7E3 piso del calabozo
	ld l,(hl)			;5785
	ld h,000h		;5786   ; el piso
	add hl,hl			;5788   ; x2: dos bytes por entrada
	ex de,hl			;5789
	ld a,(0e113h)		;578a   ; 0xE113 lugar
	add a,a			;578d   ; x2
	add a,a			;578e   ; x4
	add a,a			;578f   ; 8 por calabozo, desde el primero (14h)
	add a,060h		;5790
	ld l,a			;5792
	ld h,000h		;5793   ; el indice, en 16 bits
	add hl,hl			;5795   ; x2: dos bytes por entrada
	ld bc,0a010h		;5796
	add hl,bc			;5799
	add hl,de			;579a
	ld a,(hl)			;579b   ; la palabra a la que apunta
	inc hl			;579c
	ld h,(hl)			;579d
	ld l,a			;579e   ; en HL
	ld e,008h		;579f   ; fila 8
	ld c,010h		;57a1   ; columna 16
	call escribe		;57a3   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;57a6
	ld a,(0e2b6h)		;57a7   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;57aa
	call espera_boton		;57ad   ; espera_boton: Espera a que se suelte todo y se apriete un boton o el mando
	ret			;57b0
mensaje_y_espera:		; El mensaje E, y espera C cuadros
	push bc			;57b1
	ld c,001h		;57b2
	call di_ventana		;57b4   ; di_ventana: Abre la ventana y lo escribe
	dec sp			;57b7
	pop af			;57b8   ; recupera un solo byte
	inc sp			;57b9
	call 07bbdh		;57ba   ; b01 espera_cuadros: Espera A cuadros
	ret			;57bd
dice:		; El mensaje E de la tabla A en la ventana de abajo (0, lo que dice el juego; 1, la gente)
	ld c,000h		;57be
	call di_ventana		;57c0   ; di_ventana: Abre la ventana y lo escribe
	ret			;57c3
di_ventana:		; Abre la ventana y lo escribe: C 0 con letras seguidas
	ld hl,0ea0dh		;57c4   ; 0xEA0D el mensaje
	ld (hl),e			;57c7
	ld de,01008h		;57c8
	ld hl,0060eh		;57cb   ; fila y columna: 0x06 y 0x0E
	push af			;57ce
	ld a,c			;57cf   ; 16 x 8 letras, en la fila 6 y la columna 14
	ld (0ea0eh),a		;57d0   ; 0xEA0E con espera
	call ventana		;57d3   ; ventana: Dibuja una ventana
	pop bc			;57d6
	ld c,b			;57d7
	push bc			;57d8
	ld hl,di_vuelve		;57d9   ; volvera a 57FA
	push hl			;57dc
	ld hl,0ea0eh		;57dd   ; 0xEA0E con espera
	ld c,(hl)			;57e0
	inc c			;57e1   ; es cero?
	dec c			;57e2
	jp z,di_normal		;57e3   ; di_normal: Sin ella
	ld hl,escribe_mensaje_espera		;57e6   ; con la espera entre pantallas
	jp di_salta		;57e9   ; di_salta: A la que toque
di_normal:		; Sin ella
	ld hl,escribe_mensaje		;57ec
di_salta:		; A la que toque
	push hl			;57ef
	ld hl,0ea0dh		;57f0   ; 0xEA0D el mensaje
	ld e,(hl)			;57f3
	ld c,008h		;57f4
	ld hl,0060eh		;57f6
	ret			;57f9
di_vuelve:		; Suelta la pila
	pop bc			;57fa
	ret			;57fb
di_en:		; Lo mismo en la ventana que digan HL y DE
	ex de,hl			;57fc   ; guarda DE, por HL
	ld (0ea11h),hl		;57fd   ; 0xEA11 su tamano
	ex de,hl			;5800
	ld (0ea0fh),hl		;5801   ; 0xEA0F sitio de la ventana
	ld a,c			;5804
	ld (0ea13h),a		;5805   ; 0xEA13 el mensaje
	call ventana		;5808   ; ventana: Dibuja una ventana
	ld c,000h		;580b
	push bc			;580d
	ld hl,(0ea11h)		;580e   ; 0xEA11 su tamano
	ld c,l			;5811   ; BC = HL
	ld b,h			;5812
	ld hl,0ea13h		;5813   ; 0xEA13 el mensaje
	ld e,(hl)			;5816
	ld hl,(0ea0fh)		;5817   ; 0xEA0F sitio de la ventana
	call escribe_mensaje		;581a   ; escribe_mensaje: El mensaje E en la ventana, hasta el final
	pop bc			;581d
	ret			;581e
di_en_espera:		; Lo mismo, con espera. No la llama nadie
	ex de,hl			;581f   ; guarda DE, por HL
	ld (0ea16h),hl		;5820   ; 0xEA16 su tamano
	ex de,hl			;5823
	ld (0ea14h),hl		;5824   ; 0xEA14 sitio de la ventana
	ld a,c			;5827
	ld (0ea18h),a		;5828   ; 0xEA18 el mensaje
	call ventana		;582b   ; ventana: Dibuja una ventana
	ld c,001h		;582e
	push bc			;5830
	ld hl,(0ea16h)		;5831   ; 0xEA16 su tamano
	ld c,l			;5834   ; BC = HL
	ld b,h			;5835
	ld hl,0ea18h		;5836   ; 0xEA18 el mensaje
	ld e,(hl)			;5839
	ld hl,(0ea14h)		;583a   ; 0xEA14 sitio de la ventana
	call escribe_mensaje		;583d   ; escribe_mensaje: El mensaje E en la ventana, hasta el final
	pop bc			;5840
	ret			;5841
escribe_mensaje:		; El mensaje E en la ventana, hasta el final
	ld a,c			;5842
	ld c,000h		;5843
	push bc			;5845
	ld c,0ffh		;5846
	push bc			;5848
	ld c,000h		;5849
	push bc			;584b
	ld (0ea19h),hl		;584c   ; 0xEA19 sitio de la ventana
	ld hl,00008h		;584f   ; un sitio de la pila
	add hl,sp			;5852
	ld l,(hl)			;5853
	push hl			;5854
	ld c,a			;5855
	ld hl,(0ea19h)		;5856   ; 0xEA19 sitio de la ventana
	call escribe_trozo		;5859   ; escribe_trozo: Lo que haya entre dos marcas del mensaje E
	pop bc			;585c   ; suelta lo que se le ha pasado por la pila
	pop bc			;585d
	pop bc			;585e
	pop bc			;585f
	ret			;5860
escribe_mensaje_espera:		; Y pasando pantalla cuando se llena
	ld a,c			;5861
	ld c,001h		;5862
	push bc			;5864
	ld c,0ffh		;5865
	push bc			;5867
	ld c,000h		;5868
	push bc			;586a
	ld (0ea1bh),hl		;586b   ; 0xEA1B sitio de la ventana
	ld hl,00008h		;586e   ; un sitio de la pila
	add hl,sp			;5871
	ld l,(hl)			;5872
	push hl			;5873
	ld c,a			;5874
	ld hl,(0ea1bh)		;5875   ; 0xEA1B sitio de la ventana
	call escribe_trozo		;5878   ; escribe_trozo: Lo que haya entre dos marcas del mensaje E
	pop bc			;587b   ; suelta lo que se le ha pasado por la pila
	pop bc			;587c
	pop bc			;587d
	pop bc			;587e
	ret			;587f
escribe_linea:		; Solo la linea C del mensaje E
	ld a,c			;5880
	ld c,000h		;5881
	push bc			;5883
	ld c,0fdh		;5884
	push bc			;5886
	ld c,a			;5887
	push bc			;5888
	ld c,000h		;5889
	push bc			;588b
	ld c,018h		;588c
	call escribe_trozo		;588e   ; escribe_trozo: Lo que haya entre dos marcas del mensaje E
	pop bc			;5891   ; suelta lo que se le ha pasado por la pila
	pop bc			;5892
	pop bc			;5893
	pop bc			;5894
	ret			;5895
escribe_trozo:		; Lo que haya entre dos marcas del mensaje E: lo busca en las tablas de los bancos 0E y 0F
	ld (0ea1dh),hl		;5896   ; 0xEA1D sitio de la ventana
	ld l,e			;5899
	ld a,l			;589a
	ld (0ea1fh),a		;589b   ; 0xEA1F el mensaje
	ld a,00fh		;589e
	ld (07800h),a		;58a0   ; los textos: 0F en 0xA000
	ld a,00eh		;58a3
	ld (07000h),a		;58a5   ; y 0E en 0x8000
	ld a,c			;58a8
	ld (0ea20h),a		;58a9   ; 0xEA20 las lineas que caben, por dos
trozo_busca:		; Con ese numero
	ld h,000h		;58ac
	add hl,hl			;58ae   ; x2: dos bytes por entrada
	ex de,hl			;58af
	ld hl,00002h		;58b0   ; un sitio de la pila
	add hl,sp			;58b3
	ld a,(hl)			;58b4   ; lo que hay guardado ahi
	or a			;58b5   ; es cero?
	jp z,trozo_juego		;58b6   ; cual de las dos tablas
	ld hl,0a000h		;58b9
	jp trozo_direccion		;58bc   ; trozo_direccion: Su direccion
trozo_juego:		; La de 0x8000: lo que dice el juego
	ld hl,08000h		;58bf
trozo_direccion:		; Su direccion
	add hl,de			;58c2
	ld a,(hl)			;58c3   ; la palabra a la que apunta
	inc hl			;58c4
	ld h,(hl)			;58c5
	ld l,a			;58c6   ; en HL
	push hl			;58c7
	ld hl,00006h		;58c8   ; un sitio de la pila
	add hl,sp			;58cb
	ld e,(hl)			;58cc
	ld c,0fdh		;58cd
	pop hl			;58cf
	call salta_lineas		;58d0   ; salta_lineas: HL avanza hasta detras del E-esimo byte igual a C
	ld (0ea21h),hl		;58d3   ; la linea que se pide
	ld a,(hl)			;58d6
	cp 0f6h		;58d7   ; F6h: esta frase es solo para la primera vez
	jp nz,trozo_escribe		;58d9   ; trozo_escribe: Lo escribe
	ld hl,(0e878h)		;58dc   ; 0xE878 con quien se habla
	ex de,hl			;58df
	ld hl,(0e876h)		;58e0   ; 0xE876 con quien se hablo antes
	ld a,e			;58e3
	cp l			;58e4
	jp nz,trozo_misma		;58e5   ; trozo_misma: Compara lo alto
	ld a,d			;58e8
	cp h			;58e9
trozo_misma:		; Compara lo alto
	jp nz,trozo_escribe		;58ea   ; ya se ha hablado con el
	ld hl,(0ea1fh)		;58ed   ; 0xEA1F el mensaje
	inc l			;58f0   ; dice la siguiente
	ld a,l			;58f1
	ld (0ea1fh),a		;58f2   ; 0xEA1F el mensaje
	jp trozo_busca		;58f5   ; trozo_busca: Con ese numero
trozo_escribe:		; Lo escribe
	ld hl,00008h		;58f8   ; un sitio de la pila
	add hl,sp			;58fb
	ld l,(hl)			;58fc
	push hl			;58fd
	ld hl,00008h		;58fe   ; un sitio de la pila
	add hl,sp			;5901
	ld l,(hl)			;5902
	push hl			;5903
	ld a,(0ea20h)		;5904   ; 0xEA20 las lineas que caben, por dos
	dec a			;5907
	dec a			;5908
	rrca			;5909
	and 07fh		;590a
	ld c,a			;590c
	push bc			;590d
	ld c,0f1h		;590e
	push bc			;5910
	ld hl,(0ea1dh)		;5911   ; 0xEA1D sitio de la ventana
	ex de,hl			;5914
	ld a,e			;5915
	inc a			;5916
	inc a			;5917
	ld c,a			;5918
	ld e,d			;5919
	inc e			;591a
	inc e			;591b
	ld hl,(0ea21h)		;591c   ; 0xEA21 puntero al texto
	call escribe_texto		;591f   ; escribe_texto: Escribe un texto
	pop bc			;5922   ; suelta lo que se le ha pasado por la pila
	pop bc			;5923
	pop bc			;5924
	pop bc			;5925
	push af			;5926
	ld a,002h		;5927   ; el banco 2 otra vez
	ld (07000h),a		;5929
	ld a,(0e2b6h)		;592c   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;592f
	pop af			;5932
	ret			;5933
di_raza:		; El nombre de la raza C
	push bc			;5934
	ld c,e			;5935
	ld e,a			;5936
	ld hl,066ffh		;5937   ; tabla t_razas
	call di_de_lista		;593a   ; di_de_lista: El nombre C de la lista HL, en la fila y columna que digan A y E
	pop bc			;593d
	ret			;593e
di_oficio:		; El del oficio C
	push bc			;593f
	ld c,e			;5940
	ld e,a			;5941
	ld hl,06718h		;5942   ; tabla t_oficios
	call di_de_lista		;5945   ; di_de_lista: El nombre C de la lista HL, en la fila y columna que digan A y E
	pop bc			;5948
	ret			;5949
di_arma:		; El del arma C
	push bc			;594a
	ld c,e			;594b
	ld e,a			;594c
	ld hl,06753h		;594d   ; tabla t_armas
	call di_de_lista		;5950   ; di_de_lista: El nombre C de la lista HL, en la fila y columna que digan A y E
	pop bc			;5953
	ret			;5954
di_armadura:		; El de la armadura C
	push bc			;5955
	ld c,e			;5956
	ld e,a			;5957
	ld hl,067c3h		;5958   ; tabla t_armaduras
	call di_de_lista		;595b   ; di_de_lista: El nombre C de la lista HL, en la fila y columna que digan A y E
	pop bc			;595e
	ret			;595f
di_objeto:		; El del objeto C
	push bc			;5960
	ld c,e			;5961
	ld e,a			;5962
	ld hl,06805h		;5963   ; tabla t_objetos
	call di_de_lista		;5966   ; di_de_lista: El nombre C de la lista HL, en la fila y columna que digan A y E
	pop bc			;5969
	ret			;596a
di_senal:		; El de la marca C
	push bc			;596b
	ld c,e			;596c
	ld e,a			;596d
	ld hl,06858h		;596e   ; tabla t_marcas
	call di_de_lista		;5971   ; di_de_lista: El nombre C de la lista HL, en la fila y columna que digan A y E
	pop bc			;5974
	ret			;5975
di_carta:		; El de la tablilla C
	push bc			;5976
	ld c,e			;5977
	ld e,a			;5978
	ld hl,06875h		;5979   ; tabla t_tablillas
	call di_de_lista		;597c   ; di_de_lista: El nombre C de la lista HL, en la fila y columna que digan A y E
	pop bc			;597f
	ret			;5980
di_de_lista:		; El nombre C de la lista HL, en la fila y columna que digan A y E
	ld a,c			;5981
	ld (0ea24h),a		;5982   ; 0xEA24 la columna
	ld c,0f1h		;5985
	push bc			;5987
	push hl			;5988
	ld hl,00006h		;5989   ; un sitio de la pila
	add hl,sp			;598c
	ld a,e			;598d
	ld (0ea23h),a		;598e   ; 0xEA23 la fila
	ld e,(hl)			;5991
	ld c,0ffh		;5992
	pop hl			;5994
	call salta_lineas		;5995   ; salta_lineas: HL avanza hasta detras del E-esimo byte igual a C
	ld a,(0ea23h)		;5998   ; 0xEA23 la fila
	ld e,a			;599b
	ld a,(0ea24h)		;599c   ; 0xEA24 la columna
	ld c,a			;599f
	call escribe		;59a0   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;59a3
	ret			;59a4
nombre_monstruo:		; Deja en E928 el nombre del monstruo A, para los mensajes
	ld l,a			;59a5
	ld a,00fh		;59a6   ; el banco 0F
	ld (07800h),a		;59a8
	ld h,000h		;59ab
	add hl,hl			;59ad   ; x2: dos bytes por entrada
	ld bc,0bd00h		;59ae
	add hl,bc			;59b1
	ld a,(hl)			;59b2   ; la palabra a la que apunta
	inc hl			;59b3
	ld h,(hl)			;59b4
	ld l,a			;59b5   ; su direccion
	ld de,0e928h		;59b6   ; a 0xE928
	ld bc,0000ah		;59b9   ; diez letras
	call copia		;59bc   ; copia: LDIR
	ld a,(0e2b6h)		;59bf   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;59c2
	ld hl,0e928h		;59c5   ; 0xE928 nombre del monstruo
	ld (0e91ch),hl		;59c8   ; es la cifra F4h de los mensajes
	ret			;59cb
prepara_pantalla:		; Prepara los nombres de la pantalla siguiente: nueva entera, o corrida una fila o columna
	inc e			;59cc   ; es cero?
	dec e			;59cd   ; nueva entera
	jp z,prepara_entera		;59ce   ; prepara_entera: Toda
	ld (0ea25h),a		;59d1   ; 0xEA25 de que lado
	push af			;59d4
	and 021h		;59d5
	ld c,a			;59d7
	ld b,000h		;59d8   ; en 16 bits
	ld hl,0e2c5h		;59da   ; de que lado se ha corrido
	add hl,bc			;59dd
	ex de,hl			;59de
	ld a,(0ea25h)		;59df   ; 0xEA25 de que lado
	push af			;59e2
	and 060h		;59e3
	jp z,prepara_abajo		;59e5   ; prepara_abajo: Hacia el otro
	ld hl,000e0h		;59e8
	jp prepara_corre		;59eb   ; prepara_corre: Los nombres, corridos en la RAM
prepara_abajo:		; Hacia el otro
	ld hl,000ffh		;59ee
prepara_corre:		; Los nombres, corridos en la RAM
	ld c,l			;59f1
	pop af			;59f2
	rrca			;59f3
	and 07fh		;59f4
	and 021h		;59f6
	ld l,a			;59f8
	ld h,018h		;59f9
	call lee_nombres		;59fb   ; lee_nombres: Tres veces C bytes de la VRAM en HL a la RAM en DE
	pop af			;59fe
	and 003h		;59ff
	jp z,prepara_sprites		;5a01   ; prepara_sprites: Los sprites tambien se corren
	dec a			;5a04
	call 0ae1bh		;5a05   ; b03 columna_nueva: Rellena la columna que entra, por la derecha o por la izquierda
	jp prepara_sprites		;5a08   ; y la fila o columna que entra
prepara_entera:		; Toda
	call 0ac2ch		;5a0b   ; b03 casillas_a_la_vista: Trae las 16 x 12 casillas que se ven, y tapa las que quedan detras de
	call 0ad07h		;5a0e   ; b03 casillas_a_letras: De casillas a los nombres de la pantalla
prepara_sprites:		; Los sprites tambien se corren
	call trae_sprites		;5a11   ; trae_sprites: Y de la VRAM a la RAM
	ld c,040h		;5a14
	ld a,(0e263h)		;5a16   ; 0xE263 puntos sueltos arriba y abajo
	ld e,a			;5a19
	ld a,(0e262h)		;5a1a   ; 0xE262 puntos sueltos a los lados
	call corre_sprites		;5a1d   ; corre_sprites: Corre C sprites A puntos a los lados y E arriba o abajo
	xor a			;5a20
	ld (0e263h),a		;5a21   ; 0xE263 puntos sueltos arriba y abajo
	ld (0e262h),a		;5a24   ; 0xE262 puntos sueltos a los lados
	ld a,001h		;5a27
	ld (0e2c3h),a		;5a29   ; aviso para la interrupcion
prepara_espera:		; Hasta que la saque
	ld a,(0e2c3h)		;5a2c   ; 0xE2C3 hay pantalla preparada
	or a			;5a2f   ; es cero?
	jp nz,prepara_espera		;5a30   ; prepara_espera: Hasta que la saque
	ret			;5a33
saca_pantalla:		; La interrupcion lleva a la VRAM lo preparado: ajuste, sprites y nombres
	call ajusta_pantalla		;5a34   ; ajusta_pantalla: Corre la imagen los puntos sueltos del desplazamiento, con R#18 y R#23
	call saca_sprites		;5a37   ; saca_sprites: Las dos tablas de atributos, a la VRAM
	ld c,000h		;5a3a
	ld de,01800h		;5a3c
	ld hl,0e2c5h		;5a3f   ; 0xE2C5 los nombres de la pantalla, preparados
	call escribe_nombres		;5a42   ; escribe_nombres: Y al reves, de HL a la VRAM en DE
	ret			;5a45
vuelve_mapa:		; Vuelve a pintar el sitio donde se esta; A dice si se enciende poco a poco
	ld e,00eh		;5a46   ; R#14
	push af			;5a48
	xor a			;5a49
	call vdp_registro		;5a4a   ; vdp_registro: A al registro E del VDP
	ld a,(0e114h)		;5a4d   ; en un calabozo, la vista
	cp 003h		;5a50
	jp nz,vuelve_mapa_fuera		;5a52   ; vuelve_mapa_fuera: Fuera
	call 090aah		;5a55   ; b02 pinta_calabozo: La vista del calabozo y su rotulo
	jp vuelve_mapa_colores		;5a58   ; vuelve_mapa_colores: Los colores
vuelve_mapa_fuera:		; Fuera
	call 0ac2ch		;5a5b   ; b03 casillas_a_la_vista: Trae las 16 x 12 casillas que se ven, y tapa las que quedan detras de
	call 0ad07h		;5a5e   ; b03 casillas_a_letras: De casillas a los nombres de la pantalla
	ld c,000h		;5a61
	ld de,01800h		;5a63
	ld hl,0e2c5h		;5a66   ; 0xE2C5 los nombres de la pantalla, preparados
	call escribe_nombres		;5a69   ; escribe_nombres: Y al reves, de HL a la VRAM en DE
	ld a,(0e114h)		;5a6c   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	or a			;5a6f   ; es cero?
	jp nz,vuelve_mapa_sin_lunas		;5a70   ; vuelve_mapa_sin_lunas: Sin ellas
	call pon_lunas		;5a73   ; en el mundo, las lunas
	jp vuelve_mapa_colores		;5a76   ; vuelve_mapa_colores: Los colores
vuelve_mapa_sin_lunas:		; Sin ellas
	call quita_lunas		;5a79   ; quita_lunas: Los doce, fuera de la pantalla
vuelve_mapa_colores:		; Los colores
	pop af			;5a7c
	or a			;5a7d
	ret z			;5a7e
	dec a			;5a7f   ; era 1?
	jp z,vuelve_mapa_ya		;5a80   ; vuelve_mapa_ya: De golpe
	ld a,001h		;5a83
	call 07af7h		;5a85   ; b01 enciende: Los colores, poco a poco
	ret			;5a88
vuelve_mapa_ya:		; De golpe
	ld a,001h		;5a89
	call 07ba8h		;5a8b   ; b01 pon_colores: De golpe
	ret			;5a8e
saca_sprites:		; Las dos tablas de atributos, a la VRAM
	ld e,00eh		;5a8f   ; R#14
	ld a,002h		;5a91   ; valor 0x02
	call vdp_registro		;5a93   ; vdp_registro: A al registro E del VDP
	ld c,080h		;5a96   ; 128 bytes
	ld de,01e00h		;5a98   ; a la VRAM 0x1E00
	ld hl,0e5c5h		;5a9b   ; 0xE5C5 los atributos de los sprites, preparados
	call a_vram_corto		;5a9e   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld e,00eh		;5aa1   ; R#14
	xor a			;5aa3
	call vdp_registro		;5aa4   ; vdp_registro: A al registro E del VDP
	ld c,080h		;5aa7   ; 128 bytes
	ld de,01e00h		;5aa9   ; a la VRAM 0x1E00
	ld hl,0e645h		;5aac   ; 0xE645 los de la otra tabla
	call a_vram_corto		;5aaf   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ret			;5ab2
trae_sprites:		; Y de la VRAM a la RAM
	ld e,00eh		;5ab3   ; R#14
	ld a,002h		;5ab5   ; valor 0x02
	call vdp_registro		;5ab7   ; vdp_registro: A al registro E del VDP
	ld c,080h		;5aba   ; 128 bytes
	ld de,0e5c5h		;5abc   ; 0xE5C5 los atributos de los sprites, preparados
	ld hl,01e00h		;5abf   ; de la VRAM 0x1E00
	call de_vram_corto		;5ac2   ; de_vram_corto: C bytes de la VRAM en HL a DE
	ld e,00eh		;5ac5   ; R#14
	xor a			;5ac7
	call vdp_registro		;5ac8   ; vdp_registro: A al registro E del VDP
	ld c,080h		;5acb   ; 128 bytes
	ld de,0e645h		;5acd   ; 0xE645 los de la otra tabla
	ld hl,01e00h		;5ad0   ; de la VRAM 0x1E00
	call de_vram_corto		;5ad3   ; de_vram_corto: C bytes de la VRAM en HL a DE
	ret			;5ad6
corre_sprites:		; Corre C sprites A puntos a los lados y E arriba o abajo
	ld (0ea26h),a		;5ad7   ; 0xEA26 puntos a los lados
	inc e			;5ada   ; es cero?
	dec e			;5adb
	jp z,corre_sprites_x		;5adc   ; corre_sprites_x: Las X
	ld hl,0e5c1h		;5adf   ; 0xE5C1 la Y del primer sprite, menos cuatro
	ld (0ea27h),hl		;5ae2   ; 0xEA27 puntero a los atributos
corre_sprites_y:		; La Y de uno
	ld hl,(0ea27h)		;5ae5   ; 0xEA27 puntero a los atributos
	inc hl			;5ae8
	inc hl			;5ae9
	inc hl			;5aea
	inc hl			;5aeb
	ld (0ea27h),hl		;5aec   ; 0xEA27 puntero a los atributos
	ld a,(hl)			;5aef
	add a,010h		;5af0
	cp 0cfh		;5af2   ; los escondidos no se tocan
	jp nc,L_5AFA		;5af4
	ld a,(hl)			;5af7
	sub e			;5af8
	ld (hl),a			;5af9
L_5AFA:
	dec c			;5afa
	ret z			;5afb
	jp corre_sprites_y		;5afc   ; corre_sprites_y: La Y de uno
corre_sprites_x:		; Las X
	ld hl,0e5c2h		;5aff   ; 0xE5C2 su X, menos cuatro
corre_sprites_x_uno:		; Una
	inc hl			;5b02
	inc hl			;5b03
	inc hl			;5b04
	inc hl			;5b05
	push hl			;5b06
	ld a,(hl)			;5b07
	ld hl,(0ea26h)		;5b08   ; 0xEA26 puntos a los lados
	sub l			;5b0b
	pop hl			;5b0c
	ld (hl),a			;5b0d
	dec c			;5b0e
	jp nz,corre_sprites_x_uno		;5b0f   ; corre_sprites_x_uno: Una
	ret			;5b12
mueve_lunas:		; Las lunas, a su sitio
	ld e,00eh		;5b13   ; R#14
	ld a,002h		;5b15   ; valor 0x02
	call vdp_registro		;5b17   ; vdp_registro: A al registro E del VDP
	ld a,014h		;5b1a
	call pon_recuadro		;5b1c   ; pon_recuadro: Seis sprites de 16 x 16 seguidos
	ld e,00eh		;5b1f   ; R#14
	xor a			;5b21
	call vdp_registro		;5b22   ; vdp_registro: A al registro E del VDP
	xor a			;5b25
	call pon_recuadro		;5b26   ; pon_recuadro: Seis sprites de 16 x 16 seguidos
	ret			;5b29
escribe:		; El texto HL, desde la fila E y la columna C, hasta FFh; el color va en la pila
	ld a,c			;5b2a
	ld c,000h		;5b2b
	push bc			;5b2d
	ld c,0ffh		;5b2e
	push bc			;5b30
	ld c,018h		;5b31
	push bc			;5b33
	ld (0ea29h),hl		;5b34   ; 0xEA29 puntero al texto
	ld hl,00008h		;5b37   ; un sitio de la pila
	add hl,sp			;5b3a
	ld l,(hl)			;5b3b
	push hl			;5b3c
	ld c,a			;5b3d
	ld hl,(0ea29h)		;5b3e   ; 0xEA29 puntero al texto
	call escribe_texto		;5b41   ; escribe_texto: Escribe un texto
	pop bc			;5b44   ; suelta lo que se le ha pasado por la pila
	pop bc			;5b45
	pop bc			;5b46
	pop bc			;5b47
	ret			;5b48
escribe_texto:		; Escribe un texto: FD baja, F3 a F5 meten un nombre, F7 pregunta
	ld a,e			;5b49
	ld (0ea2dh),a		;5b4a   ; 0xEA2D la fila
	ld e,c			;5b4d
	push af			;5b4e
	ld a,e			;5b4f
	ld (0ea2eh),a		;5b50   ; donde empieza
	pop af			;5b53
	ld (0ea2bh),hl		;5b54   ; 0xEA2B puntero al texto
	call pon_cursor		;5b57   ; pon_cursor: Donde va la letra siguiente
	xor a			;5b5a
	ld (0ea30h),a		;5b5b   ; 0xEA30 lineas escritas
escribe_letra:		; Otra letra
	ld hl,(0ea2bh)		;5b5e   ; 0xEA2B puntero al texto
	ld a,(hl)			;5b61
	inc hl			;5b62
	ld (0ea2bh),hl		;5b63   ; 0xEA2B puntero al texto
	ld (0ea2fh),a		;5b66   ; FFh: el final
	cp 0ffh		;5b69   ; FFh: no hay, o se acaba
	jp z,escribe_fin		;5b6b   ; escribe_fin: Se acabo
	ld hl,00006h		;5b6e   ; la marca de final que ha pedido quien llama
	add hl,sp			;5b71
	cp (hl)			;5b72
	jp z,escribe_fin		;5b73   ; escribe_fin: Se acabo
	cp 0f7h		;5b76   ; F7h: devuelve esa marca
	jp nz,escribe_no_pregunta		;5b78   ; escribe_no_pregunta: No es una pregunta
	ld a,0f7h		;5b7b
	ret			;5b7d
escribe_no_pregunta:		; No es una pregunta
	cp 0fdh		;5b7e   ; FDh: linea nueva
	jp nz,escribe_mete		;5b80   ; escribe_mete: F3h, F4h y F5h
	ld a,(0ea30h)		;5b83   ; 0xEA30 lineas escritas
	inc a			;5b86
	ld (0ea30h),a		;5b87   ; 0xEA30 lineas escritas
	ld hl,00004h		;5b8a   ; un sitio de la pila
	add hl,sp			;5b8d   ; las lineas que caben
	cp (hl)			;5b8e
	jp nc,escribe_llena		;5b8f   ; escribe_llena: La ventana esta llena
	ld a,(0ea2fh)		;5b92   ; 0xEA2F la letra
	ld hl,00002h		;5b95   ; un sitio de la pila
	add hl,sp			;5b98
	ld e,(hl)			;5b99
	call pon_letra		;5b9a   ; pon_letra: Una letra en la pantalla
	jp escribe_letra		;5b9d   ; escribe_letra: Otra letra
escribe_llena:		; La ventana esta llena
	ld hl,00008h		;5ba0   ; un sitio de la pila
	add hl,sp			;5ba3
	ld a,(hl)			;5ba4   ; lo que hay guardado ahi
	or a			;5ba5   ; es cero?
	jp z,escribe_boton		;5ba6   ; espera un boton o un rato
	ld a,078h		;5ba9
	call 07bbdh		;5bab   ; b01 espera_cuadros: Espera A cuadros
	jp escribe_vacia		;5bae   ; escribe_vacia: Vacia la ventana y sigue arriba
escribe_boton:		; Un boton, con el cursor abajo a la derecha
	ld hl,(0e7dfh)		;5bb1   ; 0xE7DF sitio de la ventana
	ld a,l			;5bb4
	ld hl,(0e7e1h)		;5bb5   ; 0xE7E1 tamano de la ventana
	add a,l			;5bb8
	dec a			;5bb9
	dec a			;5bba
	ld e,a			;5bbb
	ld hl,(0e7dfh)		;5bbc   ; 0xE7DF sitio de la ventana
	ld a,h			;5bbf
	ld hl,(0e7e1h)		;5bc0   ; 0xE7E1 tamano de la ventana
	ld l,h			;5bc3
	add a,l			;5bc4
	dec a			;5bc5
	dec a			;5bc6
	call 06ebah		;5bc7   ; b01 espera_boton_cursor: Espera un boton con el cursor girando
escribe_vacia:		; Vacia la ventana y sigue arriba
	ld hl,(0e7e1h)		;5bca   ; 0xE7E1 tamano de la ventana
	ex de,hl			;5bcd
	ld hl,(0e7dfh)		;5bce   ; 0xE7DF sitio de la ventana
	call ventana		;5bd1   ; ventana: Dibuja una ventana
	ld a,(0ea2eh)		;5bd4   ; 0xEA2E la columna
	ld e,a			;5bd7
	ld a,(0ea2dh)		;5bd8   ; 0xEA2D la fila
	call pon_cursor		;5bdb   ; pon_cursor: Donde va la letra siguiente
	xor a			;5bde
	ld (0ea30h),a		;5bdf   ; 0xEA30 lineas escritas
	jp escribe_letra		;5be2   ; escribe_letra: Otra letra
escribe_mete:		; F3h, F4h y F5h: el texto al que apunta E91A, E91C o E91E
	cp 0f3h		;5be5
	jp c,escribe_normal		;5be7   ; escribe_normal: Una letra corriente
	cp 0f6h		;5bea
	jp nc,escribe_normal		;5bec   ; escribe_normal: Una letra corriente
	add a,00dh		;5bef
	ld l,a			;5bf1
	ld h,000h		;5bf2   ; el indice, en 16 bits
	add hl,hl			;5bf4   ; x2: dos bytes por entrada
	ld bc,0e91ah		;5bf5   ; 0xE91A a que nombre apunta F3h
	add hl,bc			;5bf8   ; el que toca
	ld a,(hl)			;5bf9   ; la palabra a la que apunta
	inc hl			;5bfa
	ld h,(hl)			;5bfb
	ld l,a			;5bfc   ; en HL
escribe_mete_letra:		; Letra a letra
	ld a,(hl)			;5bfd
	inc hl			;5bfe
	cp 0ffh		;5bff   ; FFh: no hay, o se acaba
	jp z,escribe_letra		;5c01   ; escribe_letra: Otra letra
	push hl			;5c04
	ld hl,00004h		;5c05   ; un sitio de la pila
	add hl,sp			;5c08
	ld e,(hl)			;5c09
	call pon_letra		;5c0a   ; pon_letra: Una letra en la pantalla
	pop hl			;5c0d
	jp escribe_mete_letra		;5c0e   ; escribe_mete_letra: Letra a letra
escribe_normal:		; Una letra corriente
	ld hl,00002h		;5c11   ; un sitio de la pila
	add hl,sp			;5c14
	ld e,(hl)			;5c15
	call pon_letra		;5c16   ; pon_letra: Una letra en la pantalla
	jp escribe_letra		;5c19   ; escribe_letra: Otra letra
escribe_fin:		; Se acabo
	xor a			;5c1c   ; devuelve 0
	ret			;5c1d
pon_cursor:		; Donde va la letra siguiente: A la columna y E la fila
	push af			;5c1e
	add a,a			;5c1f   ; x2
	add a,a			;5c20   ; x4
	add a,a			;5c21   ; x8
	ld (0e7dch),a		;5c22   ; 0xE7DC X en que empieza la linea
	ld (0e7ddh),a		;5c25   ; 0xE7DD X de la letra
	ld a,e			;5c28
	add a,a			;5c29   ; x2
	add a,a			;5c2a   ; x4
	add a,a			;5c2b   ; x8
	ld (0e7deh),a		;5c2c   ; 0xE7DE Y de la letra
	pop af			;5c2f
	push af			;5c30
	add a,a			;5c31   ; x2
	add a,a			;5c32   ; x4
	add a,a			;5c33   ; x8
	ld c,a			;5c34
	ld b,000h		;5c35   ; en 16 bits
	ld h,e			;5c37
	ld l,000h		;5c38
	add hl,bc			;5c3a
	ld (0e7d8h),hl		;5c3b   ; 0xE7D8 dibujo de la letra siguiente
	ld (0e7d4h),hl		;5c3e   ; 0xE7D4 dibujo de la linea en curso
	pop af			;5c41
	ld c,a			;5c42
	ld b,000h		;5c43   ; en 16 bits
	ld l,e			;5c45
	ld h,000h		;5c46   ; el indice, en 16 bits
	add hl,hl			;5c48   ; x2
	add hl,hl			;5c49   ; x4
	add hl,hl			;5c4a   ; x8
	add hl,hl			;5c4b   ; x16
	add hl,hl			;5c4c   ; x32
	add hl,bc			;5c4d
	ld bc,01800h		;5c4e
	add hl,bc			;5c51
	ld (0e7dah),hl		;5c52   ; 0xE7DA nombre de la letra siguiente
	ld (0e7d6h),hl		;5c55   ; 0xE7D6 nombres de la linea en curso
	ret			;5c58
pon_letra:		; Una letra en la pantalla: A cual y E el color
	ld (0ea31h),a		;5c59   ; 0xEA31 la letra
	ld a,(0e273h)		;5c5c   ; 0xE273 3, SCREEN 4; 4, SCREEN 5
	cp 004h		;5c5f   ; en SCREEN 5, copiada
	jp nz,pon_letra_4		;5c61   ; pon_letra_4: En SCREEN 4
	ld a,(0ea31h)		;5c64   ; 0xEA31 la letra
	call pon_letra_5p		;5c67   ; pon_letra_5p: En SCREEN 5
	ret			;5c6a
pon_letra_4:		; En SCREEN 4
	ld a,(0ea31h)		;5c6b   ; 0xEA31 la letra
	cp 0fdh		;5c6e   ; FDh: dos filas mas abajo
	jp nz,pon_letra_acento		;5c70   ; pon_letra_acento: FBh y FCh
	ld hl,(0e7d4h)		;5c73   ; 0xE7D4 dibujo de la linea en curso
	inc h			;5c76
	inc h			;5c77
	ld (0e7d4h),hl		;5c78   ; 0xE7D4 dibujo de la linea en curso
	ld (0e7d8h),hl		;5c7b   ; 0xE7D8 dibujo de la letra siguiente
	ld hl,(0e7d6h)		;5c7e   ; 0xE7D6 nombres de la linea en curso
	ld bc,00040h		;5c81
	add hl,bc			;5c84
	ld (0e7d6h),hl		;5c85   ; 0xE7D6 nombres de la linea en curso
	ld (0e7dah),hl		;5c88   ; 0xE7DA nombre de la letra siguiente
	ret			;5c8b
pon_letra_acento:		; FBh y FCh: el dakuten y el handakuten, encima de la letra anterior
	cp 0fbh		;5c8c
	jp z,pon_letra_encima		;5c8e   ; pon_letra_encima: Una fila mas arriba y una columna antes
	cp 0fch		;5c91
	jp nz,pon_letra_corriente		;5c93   ; pon_letra_corriente: Las demas
pon_letra_encima:		; Una fila mas arriba y una columna antes
	ld hl,(0e7d8h)		;5c96   ; 0xE7D8 dibujo de la letra siguiente
	ld bc,0fef8h		;5c99
	add hl,bc			;5c9c
	push hl			;5c9d
	sub 053h		;5c9e
	ld l,a			;5ca0
	ld h,000h		;5ca1   ; el indice, en 16 bits
	add hl,hl			;5ca3   ; x2
	add hl,hl			;5ca4   ; x4
	add hl,hl			;5ca5   ; x8
	ld bc,0689ah		;5ca6   ; tabla t_letra
	add hl,bc			;5ca9   ; la entrada que toca
	ld c,008h		;5caa   ; 8 bytes
	ld a,e			;5cac
	ld (0ea32h),a		;5cad   ; 0xEA32 el color
	pop de			;5cb0
	call a_vram_corto		;5cb1   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld hl,(0e7d8h)		;5cb4   ; 0xE7D8 dibujo de la letra siguiente
	ld bc,01ef8h		;5cb7
	add hl,bc			;5cba
	ld a,(0ea32h)		;5cbb   ; 0xEA32 el color
	ld c,a			;5cbe
	ld de,00008h		;5cbf   ; 0x0008 bytes
	call llena_vram		;5cc2   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld hl,(0e7dah)		;5cc5   ; 0xE7DA nombre de la letra siguiente
	ld a,l			;5cc8
	sub 021h		;5cc9
	ld e,a			;5ccb
	ld hl,(0e7dah)		;5ccc   ; 0xE7DA nombre de la letra siguiente
	ld bc,0ffdfh		;5ccf
	add hl,bc			;5cd2
	call pon_vram		;5cd3   ; pon_vram: Escribe E en la VRAM, en HL
	ret			;5cd6
pon_letra_corriente:		; Las demas
	cp 0f0h		;5cd7   ; de F0h en adelante no hay letra
	ret nc			;5cd9
	ld l,a			;5cda
	ld h,000h		;5cdb   ; el indice, en 16 bits
	add hl,hl			;5cdd   ; x2
	add hl,hl			;5cde   ; x4
	add hl,hl			;5cdf   ; x8
	ld bc,0689ah		;5ce0   ; tabla t_letra
	add hl,bc			;5ce3   ; la entrada que toca
	push hl			;5ce4
	ld hl,(0e7d8h)		;5ce5   ; el dibujo, en 689A
	ld c,008h		;5ce8
	ld a,e			;5cea
	ld (0ea32h),a		;5ceb   ; 0xEA32 el color
	ex de,hl			;5cee
	pop hl			;5cef
	call a_vram_corto		;5cf0   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld hl,(0e7d8h)		;5cf3   ; el color
	ld bc,02000h		;5cf6
	add hl,bc			;5cf9
	ld a,(0ea32h)		;5cfa   ; 0xEA32 el color
	ld c,a			;5cfd
	ld de,00008h		;5cfe   ; 0x0008 bytes
	call llena_vram		;5d01   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld hl,(0e7dah)		;5d04   ; 0xE7DA nombre de la letra siguiente
	ld e,l			;5d07
	ld hl,(0e7dah)		;5d08   ; 0xE7DA nombre de la letra siguiente
	call pon_vram		;5d0b   ; y su numero, en los nombres
	ld hl,(0e7dah)		;5d0e   ; 0xE7DA nombre de la letra siguiente
	inc hl			;5d11
	ld (0e7dah),hl		;5d12   ; 0xE7DA nombre de la letra siguiente
	ld hl,(0e7d8h)		;5d15   ; 0xE7D8 dibujo de la letra siguiente
	ld bc,00008h		;5d18
	add hl,bc			;5d1b
	ld (0e7d8h),hl		;5d1c   ; 0xE7D8 dibujo de la letra siguiente
	ret			;5d1f
pon_letra_5p:		; En SCREEN 5
	cp 0fdh		;5d20
	jp nz,letra_5_acento		;5d22   ; letra_5_acento: Los acentos
	ld a,(0e7deh)		;5d25   ; 0xE7DE Y de la letra
	add a,010h		;5d28
	ld (0e7deh),a		;5d2a   ; 0xE7DE Y de la letra
	ld a,(0e7dch)		;5d2d   ; 0xE7DC X en que empieza la linea
	ld (0e7ddh),a		;5d30   ; 0xE7DD X de la letra
	ret			;5d33
letra_5_acento:		; Los acentos
	cp 0fbh		;5d34
	jp z,letra_5_encima		;5d36   ; letra_5_encima: Encima de la anterior
	cp 0fch		;5d39
	jp nz,letra_5_corriente		;5d3b   ; letra_5_corriente: Las demas
letra_5_encima:		; Encima de la anterior
	push af			;5d3e
	ld a,(0e7deh)		;5d3f   ; 0xE7DE Y de la letra
	sub 008h		;5d42
	ld c,a			;5d44
	ld a,(0e7ddh)		;5d45   ; 0xE7DD X de la letra
	sub 008h		;5d48
	ld e,a			;5d4a
	pop af			;5d4b
	sub 053h		;5d4c
	call pon_letra_5		;5d4e   ; pon_letra_5: Copia
	ret			;5d51
letra_5_corriente:		; Las demas
	cp 0f0h		;5d52
	ret nc			;5d54
	push af			;5d55
	ld a,(0e7deh)		;5d56   ; 0xE7DE Y de la letra
	ld c,a			;5d59
	ld a,(0e7ddh)		;5d5a   ; 0xE7DD X de la letra
	ld e,a			;5d5d
	pop af			;5d5e
	call pon_letra_5		;5d5f   ; pon_letra_5: Copia
	ld a,(0e7ddh)		;5d62   ; 0xE7DD X de la letra
	add a,008h		;5d65
	ld (0e7ddh),a		;5d67   ; 0xE7DD X de la letra
	ret			;5d6a
escribe_numero:		; El numero HL con E cifras, en la columna C y la fila de la pila
	push bc			;5d6b
	push bc			;5d6c
	push bc			;5d6d
	push bc			;5d6e
	push bc			;5d6f
	ld a,c			;5d70
	ld (0ea33h),a		;5d71   ; 0xEA33 las cifras
	ld c,e			;5d74
	push hl			;5d75
	ld hl,00002h		;5d76   ; un sitio de la pila
	add hl,sp			;5d79
	ex de,hl			;5d7a
	pop hl			;5d7b
	call a_cifras		;5d7c   ; a_cifras: Pasa HL a E cifras en DE
	ld hl,0000eh		;5d7f   ; un sitio de la pila
	add hl,sp			;5d82
	ld l,(hl)			;5d83
	push hl			;5d84
	ld hl,0ea33h		;5d85   ; 0xEA33 las cifras
	ld e,(hl)			;5d88
	ld hl,0000eh		;5d89   ; un sitio de la pila
	add hl,sp			;5d8c
	ld c,(hl)			;5d8d
	ld hl,00002h		;5d8e   ; un sitio de la pila
	add hl,sp			;5d91
	call escribe		;5d92   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;5d95   ; suelta lo que se le ha pasado por la pila
	pop bc			;5d96
	pop bc			;5d97
	pop bc			;5d98
	pop bc			;5d99
	pop bc			;5d9a
	ret			;5d9b
a_cifras:		; Pasa HL a E cifras en DE
	ld a,c			;5d9c
	ld (0ea36h),a		;5d9d   ; 0xEA36 cifras que quedan
	push hl			;5da0
	push de			;5da1
	ld b,c			;5da2
	push bc			;5da3
	ld a,001h		;5da4
	ex de,hl			;5da6   ; guarda DE, por HL
	ld (0ea34h),hl		;5da7   ; 0xEA34 destino
	ex de,hl			;5daa
	ld e,a			;5dab
a_cifras_cuenta:		; Cuantas tiene
	push de			;5dac
	ld de,0000ah		;5dad
	call 06638h		;5db0   ; b01 divide: HL = HL / DE
	pop de			;5db3
	ld a,l			;5db4   ; compara la pareja con un numero
	sub 001h		;5db5   ; 0x1, la parte baja
	ld a,h			;5db7
	sbc a,000h		;5db8   ; y la alta, 0x0
	jp c,a_cifras_caben		;5dba   ; a_cifras_caben: Mas de las que caben
	inc e			;5dbd
	jp a_cifras_cuenta		;5dbe   ; a_cifras_cuenta: Cuantas tiene
a_cifras_caben:		; Mas de las que caben
	pop af			;5dc1
	cp e			;5dc2
	jp nc,a_cifras_pon		;5dc3   ; a_cifras_pon: Rellena con ceros
	ld a,e			;5dc6
	ld (0ea36h),a		;5dc7   ; 0xEA36 cifras que quedan
a_cifras_pon:		; Rellena con ceros (38h)
	ld e,a			;5dca
	ld d,000h		;5dcb
	push af			;5dcd
	ld hl,(0ea34h)		;5dce   ; 0xEA34 destino
	ld c,038h		;5dd1   ; con 0x38
	call borra_ram		;5dd3   ; borra_ram: DE bytes desde HL con C
	pop hl			;5dd6
	ld l,h			;5dd7
	ld h,000h		;5dd8   ; el indice, en 16 bits
	pop de			;5dda
	add hl,de			;5ddb
	ld (hl),0ffh		;5ddc
	pop hl			;5dde
a_cifras_otra:		; Cifra a cifra, desde la ultima
	ex de,hl			;5ddf   ; guarda DE, por HL
	ld (0ea34h),hl		;5de0   ; 0xEA34 destino
	ex de,hl			;5de3
	ld de,0000ah		;5de4
	push hl			;5de7
	call 06638h		;5de8   ; b01 divide: HL = HL / DE
	ld a,e			;5deb
	add a,038h		;5dec
	ld hl,(0ea36h)		;5dee   ; 0xEA36 cifras que quedan
	dec l			;5df1   ; 38h es el 0
	push af			;5df2
	ld a,l			;5df3
	ld (0ea36h),a		;5df4   ; 0xEA36 cifras que quedan
	pop af			;5df7
	ld h,000h		;5df8
	ex de,hl			;5dfa   ; trae DE, por HL
	ld hl,(0ea34h)		;5dfb   ; 0xEA34 destino
	ex de,hl			;5dfe
	add hl,de			;5dff
	ld (hl),a			;5e00
	pop hl			;5e01
	push de			;5e02
	ld de,0000ah		;5e03
	call 06638h		;5e06   ; b01 divide: HL = HL / DE
	pop de			;5e09
	ld a,l			;5e0a   ; compara la pareja con un numero
	sub 001h		;5e0b   ; 0x1, la parte baja
	ld a,h			;5e0d
	sbc a,000h		;5e0e   ; y la alta, 0x0
	jp nc,a_cifras_otra		;5e10   ; a_cifras_otra: Cifra a cifra, desde la ultima
	ret			;5e13
trae_escena_inicio:		; Las 192 casillas de la escena de empezar
	ld a,00ch		;5e14
	ld (07800h),a		;5e16
	ld bc,000c0h		;5e19   ; 0x00C0 bytes
	ld de,0c100h		;5e1c   ; a 0xC100
	ld hl,(0a000h)		;5e1f
	call copia		;5e22   ; copia: LDIR
	ld a,(0e2b6h)		;5e25   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;5e28
	ret			;5e2b
trae_escena_marca:		; Las 256 letras de la vista de una marca
	ld a,00ch		;5e2c
	ld (07800h),a		;5e2e
	ld bc,00100h		;5e31   ; 0x0100 bytes
	ld de,0e6c5h		;5e34   ; a 0xE6C5
	ld hl,(0a002h)		;5e37
	call copia		;5e3a   ; copia: LDIR
	ld a,(0e2b6h)		;5e3d   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;5e40
	ret			;5e43
trae_escena_fuente:		; Las de una fuente
	ld a,00ch		;5e44
	ld (07800h),a		;5e46
	ld bc,00100h		;5e49   ; 0x0100 bytes
	ld de,0e6c5h		;5e4c   ; a 0xE6C5
	ld hl,(0a004h)		;5e4f
	call copia		;5e52   ; copia: LDIR
	ld a,(0e2b6h)		;5e55   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;5e58
	ret			;5e5b
trae_escena_tiempo:		; Las del Rey del Tiempo
	ld a,00ch		;5e5c
	ld (07800h),a		;5e5e
	ld bc,00100h		;5e61   ; 0x0100 bytes
	ld de,0e6c5h		;5e64   ; a 0xE6C5
	ld hl,(0a00ah)		;5e67
	call copia		;5e6a   ; copia: LDIR
	ld a,(0e2b6h)		;5e6d   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;5e70
	ret			;5e73
trae_campo:		; El campo de batalla A: 9 x 12 casillas
	ld l,a			;5e74
	ld a,00ch		;5e75
	ld (07800h),a		;5e77
	ld h,000h		;5e7a
	add hl,hl			;5e7c   ; x2
	add hl,hl			;5e7d   ; x4
	ld c,l			;5e7e   ; BC = HL
	ld b,h			;5e7f
	add hl,hl			;5e80   ; x2: dos bytes por entrada
	add hl,bc			;5e81
	ld c,l			;5e82   ; BC = HL
	ld b,h			;5e83
	add hl,hl			;5e84   ; x2
	add hl,hl			;5e85   ; x4
	add hl,hl			;5e86   ; x8
	add hl,bc			;5e87
	ex de,hl			;5e88
	ld hl,(0a006h)		;5e89
	add hl,de			;5e8c
	ld de,0e6c5h		;5e8d   ; a 0xE6C5
	ld bc,0006ch		;5e90   ; 108 bytes cada uno
	call copia		;5e93   ; copia: LDIR
	ld a,(0e2b6h)		;5e96   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;5e99
	ret			;5e9c
mueve_letras:		; Cada 30 cuadros cambia el dibujo de las letras que se mueven: agua, fuego, puertas
	ld a,(0e2c0h)		;5e9d   ; 0xE2C0 cuenta hasta el siguiente cuadro
	cp 01eh		;5ea0   ; compara con 30
	ret c			;5ea2
	xor a			;5ea3
	ld (0e2c0h),a		;5ea4   ; 0xE2C0 cuenta hasta el siguiente cuadro
	ld a,00ah		;5ea7   ; el banco 0A
	ld (07800h),a		;5ea9
	ld a,(0e2bfh)		;5eac   ; 0xE2BF cuadro de las letras que se mueven
	xor 001h		;5eaf
	ld (0e2bfh),a		;5eb1   ; 0xE2BF cuadro de las letras que se mueven
	or a			;5eb4
	jp z,mueve_letras_0		;5eb5   ; mueve_letras_0: El primer cuadro
	ld hl,(0a004h)		;5eb8
	jp mueve_letras_pon		;5ebb   ; mueve_letras_pon: Los tres tercios de los dibujos
mueve_letras_0:		; El primer cuadro
	ld hl,(0a002h)		;5ebe
mueve_letras_pon:		; Los tres tercios de los dibujos
	ld de,00460h		;5ec1   ; a la VRAM 0x0460
	ld c,040h		;5ec4   ; 64 bytes
	push hl			;5ec6
	call a_vram_corto		;5ec7   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5eca
	ld de,00c60h		;5ecb   ; a la VRAM 0x0C60
	ld c,040h		;5ece   ; 64 bytes
	push hl			;5ed0
	call a_vram_corto		;5ed1   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5ed4
	ld de,01460h		;5ed5   ; a la VRAM 0x1460
	ld c,040h		;5ed8   ; 64 bytes
	push hl			;5eda
	call a_vram_corto		;5edb   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5ede
	ld bc,00040h		;5edf
	add hl,bc			;5ee2
	ld de,00500h		;5ee3   ; a la VRAM 0x0500
	ld c,0a0h		;5ee6   ; 160 bytes
	push hl			;5ee8
	call a_vram_corto		;5ee9   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5eec
	ld de,00d00h		;5eed   ; a la VRAM 0x0D00
	ld c,0a0h		;5ef0   ; 160 bytes
	push hl			;5ef2
	call a_vram_corto		;5ef3   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5ef6
	ld de,01500h		;5ef7   ; a la VRAM 0x1500
	ld c,0a0h		;5efa   ; y siguen las demas
	push hl			;5efc
	call a_vram_corto		;5efd   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f00
	ld bc,000a0h		;5f01
	add hl,bc			;5f04
	ld de,00600h		;5f05   ; a la VRAM 0x0600
	ld c,080h		;5f08   ; 128 bytes
	push hl			;5f0a
	call a_vram_corto		;5f0b   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f0e
	ld de,00e00h		;5f0f   ; a la VRAM 0x0E00
	ld c,080h		;5f12   ; 128 bytes
	push hl			;5f14
	call a_vram_corto		;5f15   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f18
	ld de,01600h		;5f19   ; a la VRAM 0x1600
	ld c,080h		;5f1c   ; 128 bytes
	push hl			;5f1e
	call a_vram_corto		;5f1f   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld a,(0e2bfh)		;5f22   ; 0xE2BF cuadro de las letras que se mueven
	or a			;5f25   ; es cero?
	jp z,mueve_letras_largo		;5f26   ; mueve_letras_largo: Con el primer cuadro hay que saltar mas
	ld hl,00080h		;5f29
	jp mueve_letras_color		;5f2c   ; mueve_letras_color: Y los tres de los colores
mueve_letras_largo:		; Con el primer cuadro hay que saltar mas
	ld hl,00140h		;5f2f
mueve_letras_color:		; Y los tres de los colores
	pop de			;5f32
	add hl,de			;5f33
	ld de,02460h		;5f34   ; a la VRAM 0x2460
	ld c,040h		;5f37   ; 64 bytes
	push hl			;5f39
	call a_vram_corto		;5f3a   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f3d
	ld de,02c60h		;5f3e   ; a la VRAM 0x2C60
	ld c,040h		;5f41   ; 64 bytes
	push hl			;5f43
	call a_vram_corto		;5f44   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f47
	ld de,03460h		;5f48   ; a la VRAM 0x3460
	ld c,040h		;5f4b   ; 64 bytes
	push hl			;5f4d
	call a_vram_corto		;5f4e   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f51
	ld bc,00040h		;5f52
	add hl,bc			;5f55
	ld de,02500h		;5f56   ; a la VRAM 0x2500
	ld c,0a0h		;5f59   ; 160 bytes
	push hl			;5f5b
	call a_vram_corto		;5f5c   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f5f
	ld de,02d00h		;5f60   ; a la VRAM 0x2D00
	ld c,0a0h		;5f63   ; 160 bytes
	push hl			;5f65
	call a_vram_corto		;5f66   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f69
	ld de,03500h		;5f6a   ; a la VRAM 0x3500
	ld c,0a0h		;5f6d   ; 160 bytes
	push hl			;5f6f
	call a_vram_corto		;5f70   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f73
	ld bc,000a0h		;5f74
	add hl,bc			;5f77
	ld de,02600h		;5f78   ; a la VRAM 0x2600
	ld c,080h		;5f7b   ; 128 bytes
	push hl			;5f7d
	call a_vram_corto		;5f7e   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f81
	ld de,02e00h		;5f82   ; a la VRAM 0x2E00
	ld c,080h		;5f85   ; 128 bytes
	push hl			;5f87
	call a_vram_corto		;5f88   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;5f8b
	ld de,03600h		;5f8c   ; a la VRAM 0x3600
	ld c,080h		;5f8f   ; 128 bytes
	call a_vram_corto		;5f91   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld a,(0e2b6h)		;5f94   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;5f97
	ret			;5f9a

; ----------------------------------------------------------------------
; DATOS t_letras: Que juego de letras lleva cada clase de sitio
;   0x5f9b..0x5fa6  (11 bytes)
DATA_t_letras:
	defb 000h,000h,000h,003h,000h,000h,000h,005h,006h,007h,008h	; 5f9b  ...........

; ======================================================================
; CODIGO 0x5fa6..0x5ffe  (88 bytes)
; ======================================================================


pon_letras:		; Pone el juego de letras del sitio A, si no estaba
	ld l,a			;5fa6
	ld h,000h		;5fa7   ; el indice, en 16 bits
	ld bc,05f9bh		;5fa9   ; tabla t_letras
	add hl,bc			;5fac   ; la entrada que toca
	ld l,(hl)			;5fad
	ld a,(0e275h)		;5fae   ; 0xE275 juego de letras puesto
	cp l			;5fb1
	ret z			;5fb2
	ld a,l			;5fb3
	ld (0e275h),a		;5fb4   ; 0xE275 juego de letras puesto
	or a			;5fb7
	jp nz,pon_letras_otro		;5fb8   ; pon_letras_otro: Los que solo cambian una parte
	call pon_letras_0		;5fbb   ; pon_letras_0: El principal, entero
	ret			;5fbe
pon_letras_otro:		; Los que solo cambian una parte
	ld a,l			;5fbf
	call 0614bh		;5fc0   ; b01 pon_letras_parte: Cambia solo una parte del juego de letras
	ret			;5fc3
pon_letras_0:		; El principal, entero: dibujos y colores en los tres tercios
	ld a,00ah		;5fc4
	ld (07800h),a		;5fc6
	ld hl,(0a000h)		;5fc9
	push hl			;5fcc
	ld c,(hl)			;5fcd   ; la palabra, en BC
	inc hl			;5fce
	ld b,(hl)			;5fcf   ; cuanto miden los dibujos
	pop hl			;5fd0
	inc hl			;5fd1
	inc hl			;5fd2
	push hl			;5fd3
	push bc			;5fd4
	ld c,(hl)			;5fd5   ; la palabra, en BC
	inc hl			;5fd6
	ld b,(hl)			;5fd7   ; y los colores
	ld l,c			;5fd8   ; HL = BC
	ld h,b			;5fd9
	ld (0ea3bh),hl		;5fda   ; 0xEA3B cuanto miden los colores
	pop bc			;5fdd
	pop hl			;5fde
	inc hl			;5fdf
	inc hl			;5fe0
	ld de,00000h		;5fe1   ; a la VRAM 0x0000
	push hl			;5fe4
	push bc			;5fe5
	call descomprime_vram		;5fe6   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	pop bc			;5fe9
	pop hl			;5fea
	ld de,00800h		;5feb   ; a la VRAM 0x0800
	push hl			;5fee
	push bc			;5fef
	call descomprime_vram		;5ff0   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	pop bc			;5ff3
	pop hl			;5ff4
	ld de,01000h		;5ff5
	ld (0ea37h),hl		;5ff8   ; 0xEA37 puntero a los dibujos
	push hl			;5ffb
	ld l,c			;5ffc   ; HL = BC
	ld h,b			;5ffd

; ----------------------------------------------------------------------
; DATOS cruza_banco_0: Principio de `ld (EA39),hl`, que acaba en b01:6000
;   0x5ffe..0x6000  (2 bytes)
DATA_cruza_banco_0:
	defb 022h,039h	; 5ffe
