; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 12
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS t_rutinas_12: Las cuatro rutinas: un cuadro, pedir musica, pedir
;   sonido y empezar
;   0x6000..0x6014  (20 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 12: la musica y los sonidos. Se pone en 0x6000 en cada interrupcion =====
; ----------------------------------------------------------------------
DATA_t_rutinas_12:
	defb 09fh,060h	; 6000
	defb 015h,060h	; 6002
	defb 01ah,060h	; 6004
	defb 09dh,061h	; 6006
	defb 000h,000h	; 6008
	defb 000h,000h	; 600a
	defb 000h,000h	; 600c
	defb 000h,000h	; 600e
	defb 000h,000h	; 6010
	defb 000h,000h	; 6012

; ----------------------------------------------------------------------
; DATOS vacia_12: Un `ret` suelto
;   0x6014..0x6015  (1 bytes)
DATA_vacia_12:
	defb 0c9h	; 6014

; ======================================================================
; CODIGO 0x6015..0x601f  (10 bytes)
; ======================================================================


pide_musica:		; La musica L. No la llama nadie: se escribe en C000
	ld a,l			;6015
	ld (0c000h),a		;6016   ; 0xC000 musica que se pide
	ret			;6019
pide_sonido:		; El sonido L. No la llama nadie: se escribe en C001
	ld a,l			;601a
	ld (0c001h),a		;601b   ; 0xC001 sonido que se pide
	ret			;601e

; ----------------------------------------------------------------------
; DATOS t_notas: Los periodos de las notas, de medio tono en medio tono
;   0x601f..0x609f  (128 bytes)
DATA_t_notas:
	defb 0aeh,006h	; 601f
	defb 04eh,006h	; 6021
	defb 0f4h,005h	; 6023
	defb 09eh,005h	; 6025
	defb 04dh,005h	; 6027
	defb 001h,005h	; 6029
	defb 0b9h,004h	; 602b
	defb 075h,004h	; 602d
	defb 035h,004h	; 602f
	defb 0f9h,003h	; 6031
	defb 0c0h,003h	; 6033
	defb 08ah,003h	; 6035
	defb 057h,003h	; 6037
	defb 027h,003h	; 6039
	defb 0fah,002h	; 603b
	defb 0cfh,002h	; 603d
	defb 0a7h,002h	; 603f
	defb 081h,002h	; 6041
	defb 05dh,002h	; 6043
	defb 03bh,002h	; 6045
	defb 01bh,002h	; 6047
	defb 0fch,001h	; 6049
	defb 0e0h,001h	; 604b
	defb 0c5h,001h	; 604d
	defb 0ach,001h	; 604f
	defb 094h,001h	; 6051
	defb 07dh,001h	; 6053
	defb 068h,001h	; 6055
	defb 053h,001h	; 6057
	defb 040h,001h	; 6059
	defb 02eh,001h	; 605b
	defb 01dh,001h	; 605d
	defb 00dh,001h	; 605f
	defb 0feh,000h	; 6061
	defb 0f0h,000h	; 6063
	defb 0e2h,000h	; 6065
	defb 0d6h,000h	; 6067
	defb 0cah,000h	; 6069
	defb 0beh,000h	; 606b
	defb 0b4h,000h	; 606d
	defb 0aah,000h	; 606f
	defb 0a0h,000h	; 6071
	defb 097h,000h	; 6073
	defb 08fh,000h	; 6075
	defb 087h,000h	; 6077
	defb 07fh,000h	; 6079
	defb 078h,000h	; 607b
	defb 071h,000h	; 607d
	defb 06bh,000h	; 607f
	defb 065h,000h	; 6081
	defb 05fh,000h	; 6083
	defb 05ah,000h	; 6085
	defb 055h,000h	; 6087
	defb 050h,000h	; 6089
	defb 04ch,000h	; 608b
	defb 047h,000h	; 608d
	defb 043h,000h	; 608f
	defb 040h,000h	; 6091
	defb 03ch,000h	; 6093
	defb 039h,000h	; 6095
	defb 035h,000h	; 6097
	defb 000h,000h	; 6099
	defb 000h,000h	; 609b
	defb 000h,000h	; 609d

; ======================================================================
; CODIGO 0x609f..0x6440  (929 bytes)
; ======================================================================


suena:		; Un cuadro: musica, sonido, volumen y vibrato
	ld a,(0c000h)		;609f   ; 0xC000 musica que se pide
	or a			;60a2   ; es cero?
	jp z,suena_misma		;60a3   ; suena_misma: La misma
	ld hl,0c00ah		;60a6   ; si piden otra musica
	ld a,(0c000h)		;60a9   ; 0xC000 musica que se pide
	cp (hl)			;60ac
	jp z,suena_misma		;60ad   ; suena_misma: La misma
	ld a,(0c000h)		;60b0   ; 0xC000 musica que se pide
	call empieza_musica		;60b3   ; empieza_musica: Empieza la musica A
	jp suena_tercio		;60b6   ; suena_tercio: Cada tres cuadros
suena_misma:		; La misma
	ld a,(0c008h)		;60b9   ; 0xC008 cuadros hasta la nota siguiente
	dec a			;60bc
	ld (0c008h),a		;60bd   ; 0xC008 cuadros hasta la nota siguiente
	or a			;60c0
	jp nz,suena_tercio		;60c1   ; suena_tercio: Cada tres cuadros
	ld a,(0c00ah)		;60c4   ; le toca una nota?
	or a			;60c7   ; es cero?
	jp z,suena_compas		;60c8   ; suena_compas: Cuanto dura la siguiente
	call pasa_nota		;60cb   ; pasa_nota: Una nota en los tres canales
suena_compas:		; Cuanto dura la siguiente
	ld hl,0c013h		;60ce   ; 0xC013 nota del compas
	inc (hl)			;60d1
	ld a,(hl)			;60d2
	dec a			;60d3
	and 007h		;60d4   ; de ocho en ocho
	ld l,a			;60d6
	ld h,000h		;60d7   ; el indice, en 16 bits
	ld bc,0c00bh		;60d9   ; 0xC00B el compas: ocho duraciones
	add hl,bc			;60dc
	ld a,(hl)			;60dd
	ld (0c008h),a		;60de   ; 0xC008 cuadros hasta la nota siguiente
suena_tercio:		; Cada tres cuadros
	ld a,(0c009h)		;60e1   ; 0xC009 cuenta de tres cuadros
	inc a			;60e4
	ld (0c009h),a		;60e5   ; 0xC009 cuenta de tres cuadros
	cp 003h		;60e8
	jp c,suena_efecto		;60ea   ; suena_efecto: Los sonidos
	xor a			;60ed
	ld (0c009h),a		;60ee   ; 0xC009 cuenta de tres cuadros
suena_efecto:		; Los sonidos
	ld a,(0c001h)		;60f1   ; 0xC001 sonido que se pide
	or a			;60f4   ; es cero?
	jp z,suena_efecto_sigue		;60f5   ; suena_efecto_sigue: Un paso cada tres cuadros
	ld a,(0c001h)		;60f8   ; 0xC001 sonido que se pide
	call empieza_sonido		;60fb   ; empieza_sonido: Empieza el sonido A
	xor a			;60fe   ; empieza uno
	ld (0c001h),a		;60ff   ; 0xC001 sonido que se pide
	jp suena_volumen		;6102   ; suena_volumen: El volumen y el vibrato de los tres canales
suena_efecto_sigue:		; Un paso cada tres cuadros
	ld a,(0c009h)		;6105   ; 0xC009 cuenta de tres cuadros
	or a			;6108   ; es cero?
	jp nz,suena_volumen		;6109   ; suena_volumen: El volumen y el vibrato de los tres canales
	ld a,(0c004h)		;610c   ; 0xC004 sonido en marcha
	or a			;610f   ; es cero?
	jp z,suena_volumen		;6110   ; suena_volumen: El volumen y el vibrato de los tres canales
	call pasa_sonido		;6113   ; pasa_sonido: Un paso del sonido
suena_volumen:		; El volumen y el vibrato de los tres canales
	ld c,000h		;6116
	ld hl,0c045h		;6118   ; 0xC045 canal
	ld (hl),c			;611b
	ld de,0c015h		;611c   ; 0xC015 fichas de los tres canales
suena_canal:		; Uno
	ld hl,0c045h		;611f   ; 0xC045 canal
	ld c,(hl)			;6122
	ld a,c			;6123
	cp 003h		;6124
	ret nc			;6126
	push de			;6127
	push bc			;6128
	ld hl,00005h		;6129
	add hl,de			;612c
	push de			;612d
	ld a,(hl)			;612e   ; en silencio
	or a			;612f   ; es cero?
	jp z,suena_vibrato		;6130   ; suena_vibrato: Vibrato
	ld a,c			;6133
	ld (0c003h),a		;6134   ; 0xC003 canal que suena
	ld hl,0000bh		;6137
	add hl,de			;613a
	ld c,e			;613b   ; BC = DE
	ld b,d			;613c
	ld e,(hl)			;613d   ; la palabra, en DE
	inc hl			;613e
	ld d,(hl)			;613f
	inc de			;6140
	ld (hl),d			;6141
	dec hl			;6142
	ld (hl),e			;6143
	ld l,e			;6144   ; HL = DE
	ld h,d			;6145
	ld a,(hl)			;6146
	cp 0ffh		;6147   ; FFh: el ultimo volumen se queda
	jp nz,suena_canal_volumen		;6149   ; suena_canal_volumen: Registros 8 a 10
	ld hl,0000bh		;614c
	add hl,bc			;614f
	ld a,(hl)			;6150
	add a,0ffh		;6151
	ld (hl),a			;6153
	inc hl			;6154
	ld a,(hl)			;6155
	adc a,0ffh		;6156
	ld (hl),a			;6158
	jp suena_vibrato		;6159   ; suena_vibrato: Vibrato
suena_canal_volumen:		; Registros 8 a 10
	ld e,a			;615c
	ld hl,0c045h		;615d   ; 0xC045 canal
	ld c,(hl)			;6160
	ld a,c			;6161
	or 008h		;6162
	call escribe_musica		;6164   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
suena_vibrato:		; Vibrato: el periodo sube y baja
	pop bc			;6167
	ld hl,0000fh		;6168
	add hl,bc			;616b
	ld a,(hl)			;616c
	or a			;616d   ; es cero?
	jp z,suena_canal_sigue		;616e   ; suena_canal_sigue: El siguiente
	ld hl,0c045h		;6171   ; 0xC045 canal
	ld c,(hl)			;6174
	ld a,c			;6175
	add a,a			;6176
	ld b,c			;6177
	push bc			;6178
	call lee_psg_12		;6179   ; el periodo que hay
	ld d,a			;617c
	ld hl,0c014h		;617d   ; 0xC014 cuenta del vibrato
	inc (hl)			;6180
	ld a,(hl)			;6181
	dec a			;6182
	and 004h		;6183
	add a,d			;6185
	dec a			;6186   ; cuatro cuadros mas y cuatro menos
	dec a			;6187
	ld e,a			;6188
	pop af			;6189
	add a,a			;618a
	call escribe_musica		;618b   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
suena_canal_sigue:		; El siguiente
	pop bc			;618e
	inc c			;618f
	ld hl,0c045h		;6190   ; 0xC045 canal
	ld (hl),c			;6193
	pop bc			;6194
	ld hl,00010h		;6195
	add hl,bc			;6198
	ex de,hl			;6199
	jp suena_canal		;619a   ; suena_canal: Uno
empieza_12:		; Calla el PSG y deja todo a cero
	call calla_12		;619d   ; calla_12: GICINI
	ld e,0b8h		;61a0
	ld a,007h		;61a2
	call escribe_psg_12		;61a4   ; escribe_psg_12: WRTPSG
	xor a			;61a7   ; tres canales de tono
	ld (0c004h),a		;61a8   ; 0xC004 sonido en marcha
	ld (0c001h),a		;61ab   ; 0xC001 sonido que se pide
	ld (0c00ah),a		;61ae   ; 0xC00A musica que suena
	ld (0c000h),a		;61b1   ; 0xC000 musica que se pide
	ld (0c013h),a		;61b4   ; 0xC013 nota del compas
	ld (0c014h),a		;61b7   ; 0xC014 cuenta del vibrato
	ld c,000h		;61ba
	ld de,00030h		;61bc
	ld hl,0c015h		;61bf   ; 0xC015 fichas de los tres canales
	call borra_ram_12		;61c2   ; borra_ram_12: DE bytes desde HL con C
	ret			;61c5
lee_nota:		; Lee la partitura de HL hasta una nota o un silencio
	ld (0c046h),hl		;61c6   ; 0xC046 ficha del canal
lee_nota_otra:		; Otro byte
	ld hl,(0c046h)		;61c9   ; 0xC046 ficha del canal
	ld c,l			;61cc   ; BC = HL
	ld b,h			;61cd
	ld l,c			;61ce   ; HL = BC
	ld h,b			;61cf
	ld e,(hl)			;61d0   ; la palabra, en DE
	inc hl			;61d1
	ld d,(hl)			;61d2
	inc de			;61d3
	ld (hl),d			;61d4
	dec hl			;61d5
	ld (hl),e			;61d6
	dec de			;61d7
	ld a,(de)			;61d8
	push af			;61d9
	and 0c0h		;61da   ; los bits 6 y 7: que es
	ld (0c049h),a		;61dc   ; 0xC049 bits 6 y 7 de la nota
	pop af			;61df
	push af			;61e0
	and 03fh		;61e1   ; los seis bits bajos: de 0 a 63
	ld (0c04ah),a		;61e3   ; 0xC04A nota
	pop af			;61e6
	inc a			;61e7   ; era FFh?
	jp nz,lee_nota_no_fin		;61e8   ; FFh: se acabo el trozo
	ld a,001h		;61eb   ; devuelve 1
	ret			;61ed
lee_nota_no_fin:		; No es el final
	ld a,(0c049h)		;61ee   ; 0xC049 bits 6 y 7 de la nota
	cp 0c0h		;61f1
	jp nz,lee_duracion		;61f3   ; C0h: volumen o ruido
	ld a,(0c04ah)		;61f6   ; 0xC04A nota
	cp 020h		;61f9
	jp c,lee_volumen		;61fb   ; E0h en adelante, ruido
	push af			;61fe
	ld a,007h		;61ff
	call lee_psg_12		;6201   ; el canal A, de ruido
	and 0f7h		;6204
	or 001h		;6206
	ld e,a			;6208
	ld a,007h		;6209
	call escribe_musica		;620b   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
	pop af			;620e
	push af			;620f
	and 00fh		;6210
	add a,a			;6212
	ld e,a			;6213
	ld a,006h		;6214
	call escribe_musica		;6216   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
	pop af			;6219   ; F0h: y sigue
	cp 030h		;621a
	jp c,lee_ruido		;621c   ; lee_ruido: Un golpe de ruido, con su volumen
	ld a,001h		;621f
	ld (0c002h),a		;6221   ; 0xC002 el tono estaba en ruido
	jp lee_nota_otra		;6224   ; lee_nota_otra: Otro byte
lee_ruido:		; Un golpe de ruido, con su volumen
	ld hl,(0c046h)		;6227   ; 0xC046 ficha del canal
	ex de,hl			;622a
	ld hl,00003h		;622b
	add hl,de			;622e
	ld a,(hl)			;622f
	ld hl,00002h		;6230
	add hl,de			;6233
	ld (hl),a			;6234
	ld hl,0000dh		;6235
	add hl,de			;6238
	ld c,(hl)			;6239   ; la palabra, en BC
	inc hl			;623a
	ld b,(hl)			;623b
	ld hl,0000bh		;623c
	add hl,de			;623f
	ld (hl),c			;6240   ; guarda BC
	inc hl			;6241
	ld (hl),b			;6242
	xor a			;6243   ; devuelve 0
	ret			;6244
lee_volumen:		; D0h a DFh: que curva de volumen
	cp 010h		;6245
	jp c,lee_nota_otra		;6247   ; lee_nota_otra: Otro byte
	sub 010h		;624a
	ld l,a			;624c
	ld h,000h		;624d   ; el indice, en 16 bits
	add hl,hl			;624f   ; x2
	add hl,hl			;6250   ; x4
	add hl,hl			;6251   ; dieciseis bytes por curva
	add hl,hl			;6252   ; x16
	ld bc,065e8h		;6253
	add hl,bc			;6256
	ex de,hl			;6257
	ld hl,(0c046h)		;6258   ; 0xC046 ficha del canal
	push hl			;625b
	ld bc,0000dh		;625c
	add hl,bc			;625f
	ld (hl),e			;6260   ; guarda DE
	inc hl			;6261
	ld (hl),d			;6262
	pop hl			;6263
	ld bc,0000bh		;6264
	add hl,bc			;6267
	ld (hl),e			;6268   ; guarda DE
	inc hl			;6269
	ld (hl),d			;626a
	jp lee_nota_otra		;626b   ; lee_nota_otra: Otro byte
lee_duracion:		; 40h y 80h: duracion
	cp 040h		;626e
	jp c,lee_tono		;6270   ; lee_tono: 0
	ld a,(0c04ah)		;6273   ; 0xC04A nota
	cp 03eh		;6276   ; 7Eh y 7Fh: sin vibrato y con el
	jp c,lee_duracion_larga		;6278   ; lee_duracion_larga: 7Dh
	sub 03eh		;627b
	ld hl,0000fh		;627d
	add hl,bc			;6280
	ld (hl),a			;6281
	jp lee_nota_otra		;6282   ; lee_nota_otra: Otro byte
lee_duracion_larga:		; 7Dh: la duracion, en el byte siguiente
	cp 03dh		;6285
	jp nz,lee_silencio		;6287   ; lee_silencio: 80h
	ld l,c			;628a   ; HL = BC
	ld h,b			;628b
	ld e,(hl)			;628c   ; la palabra, en DE
	inc hl			;628d
	ld d,(hl)			;628e
	inc de			;628f
	ld (hl),d			;6290
	dec hl			;6291
	ld (hl),e			;6292
	dec de			;6293
	ld a,(de)			;6294
lee_silencio:		; 80h: silencio de esa duracion
	ld hl,00002h		;6295
	add hl,bc			;6298
	ld (hl),a			;6299
	ld hl,00003h		;629a
	add hl,bc			;629d
	ld (hl),a			;629e
	ld a,(0c049h)		;629f   ; 0xC049 bits 6 y 7 de la nota
	cp 080h		;62a2
	jp nz,lee_nota_otra		;62a4   ; lee_nota_otra: Otro byte
	ld hl,00005h		;62a7
	add hl,bc			;62aa
	ld (hl),000h		;62ab
	ld e,000h		;62ad
	ld hl,00006h		;62af
	add hl,bc			;62b2
	ld a,(hl)			;62b3
	or 008h		;62b4
	call escribe_musica		;62b6   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
	xor a			;62b9   ; devuelve 0
	ret			;62ba
lee_tono:		; 0: una nota
	or a			;62bb
	jp nz,lee_nota_otra		;62bc   ; lee_nota_otra: Otro byte
	ld hl,00006h		;62bf
	add hl,bc			;62c2
	push bc			;62c3
	ld a,(hl)			;62c4
	ld (0c048h),a		;62c5   ; 0xC048 canal
	or a			;62c8
	jp nz,lee_tono_pon		;62c9   ; si el canal A venia de ruido
	ld a,(0c002h)		;62cc   ; 0xC002 el tono estaba en ruido
	or a			;62cf   ; es cero?
	jp z,lee_tono_a		;62d0   ; lee_tono_a: Sin ruido
	ld a,007h		;62d3
	call lee_psg_12		;62d5   ; lee_psg_12: RDPSG
	and 0feh		;62d8
	ld e,a			;62da
	ld a,007h		;62db
	call escribe_musica		;62dd   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
	xor a			;62e0
	ld (0c002h),a		;62e1   ; 0xC002 el tono estaba en ruido
	jp lee_tono_pon		;62e4   ; lee_tono_pon: Su volumen y su periodo
lee_tono_a:		; Sin ruido
	ld a,007h		;62e7
	call lee_psg_12		;62e9   ; lee_psg_12: RDPSG
	or 008h		;62ec
	and 0feh		;62ee
	ld e,a			;62f0
	ld a,007h		;62f1
	call escribe_musica		;62f3   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
lee_tono_pon:		; Su volumen y su periodo
	pop de			;62f6
	ld hl,0000bh		;62f7
	add hl,de			;62fa
	ld c,(hl)			;62fb   ; la palabra, en BC
	inc hl			;62fc
	ld b,(hl)			;62fd
	ld a,(bc)			;62fe
	ld hl,00005h		;62ff
	add hl,de			;6302
	ld (hl),a			;6303
	push de			;6304
	ld e,a			;6305
	ld a,(0c048h)		;6306   ; 0xC048 canal
	ld (0c048h),a		;6309   ; 0xC048 canal
	or 008h		;630c
	call escribe_musica		;630e   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
	ld hl,(0c04ah)		;6311   ; 0xC04A nota
	ld h,000h		;6314   ; el periodo
	add hl,hl			;6316   ; x2: dos bytes por entrada
	ld bc,0601fh		;6317
	add hl,bc			;631a
	ld e,(hl)			;631b   ; la palabra, en DE
	inc hl			;631c
	ld d,(hl)			;631d
	push de			;631e
	ld a,(0c048h)		;631f   ; 0xC048 canal
	add a,a			;6322
	ld (0c048h),a		;6323   ; 0xC048 canal
	call escribe_musica		;6326   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
	pop de			;6329
	ld e,d			;632a
	ld a,(0c048h)		;632b   ; 0xC048 canal
	inc a			;632e
	call escribe_musica		;632f   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
	pop de			;6332
	ld hl,00003h		;6333
	add hl,de			;6336
	ld a,(hl)			;6337
	ld hl,00002h		;6338
	add hl,de			;633b
	ld (hl),a			;633c
	ld hl,0000dh		;633d
	add hl,de			;6340
	ld c,(hl)			;6341   ; la palabra, en BC
	inc hl			;6342
	ld b,(hl)			;6343
	ld hl,0000bh		;6344
	add hl,de			;6347
	ld (hl),c			;6348   ; guarda BC
	inc hl			;6349
	ld (hl),b			;634a
	xor a			;634b   ; devuelve 0
	ret			;634c
sigue_trozo:		; El trozo siguiente: cuantas veces y donde; FEh, vuelta a empezar, y FFh, el final
	ld (0c04bh),hl		;634d   ; 0xC04B ficha del canal
	push hl			;6350
	ld bc,00007h		;6351
	add hl,bc			;6354
	ld a,(hl)			;6355   ; la palabra a la que apunta
	inc hl			;6356
	ld h,(hl)			;6357
	ld l,a			;6358   ; en HL
	ld a,(hl)			;6359
	push af			;635a
	ld hl,(0c04bh)		;635b   ; 0xC04B ficha del canal
	ld bc,00007h		;635e
	add hl,bc			;6361
	ld e,(hl)			;6362
	ld a,e			;6363
	add a,003h		;6364
	ld (hl),a			;6366
	inc hl			;6367
	ld d,(hl)			;6368
	ld a,d			;6369
	adc a,000h		;636a
	ld (hl),a			;636c
	inc de			;636d
	ex de,hl			;636e
	ld e,(hl)			;636f   ; la palabra, en DE
	inc hl			;6370
	ld d,(hl)			;6371
	pop af			;6372
	pop hl			;6373
	cp 0feh		;6374
	ret nc			;6376
	push hl			;6377
	ld (hl),e			;6378   ; guarda DE
	inc hl			;6379
	ld (hl),d			;637a
	dec a			;637b
	pop hl			;637c
	inc hl			;637d
	inc hl			;637e
	inc hl			;637f
	inc hl			;6380
	ld (hl),a			;6381
	xor a			;6382   ; devuelve 0
	ret			;6383
pasa_nota:		; Una nota en los tres canales
	xor a			;6384
	ld (0c04fh),a		;6385   ; 0xC04F canal
	ld hl,0c015h		;6388   ; 0xC015 fichas de los tres canales
	ld (0c04dh),hl		;638b   ; 0xC04D ficha del canal
pasa_nota_canal:		; Uno
	cp 003h		;638e
	ret nc			;6390
	ld (0c003h),a		;6391   ; 0xC003 canal que suena
	push hl			;6394
	inc hl			;6395
	inc hl			;6396
	dec (hl)			;6397
	ld a,(hl)			;6398   ; es FFh, el final?
	inc a			;6399
	pop hl			;639a
	or a			;639b
	jp z,pasa_nota_lee		;639c   ; pasa_nota_lee: Se le ha acabado
	jp pasa_nota_sigue		;639f   ; pasa_nota_sigue: El siguiente canal
pasa_nota_lee:		; Se le ha acabado
	call lee_nota		;63a2   ; lee_nota: Lee la partitura de HL hasta una nota o un silencio
	or a			;63a5   ; que ha dicho?
	jp z,pasa_nota_sigue		;63a6   ; pasa_nota_sigue: El siguiente canal
	ld hl,(0c04dh)		;63a9   ; 0xC04D ficha del canal
	ex de,hl			;63ac   ; se repite el trozo?
	ld hl,00004h		;63ad
	add hl,de			;63b0
	dec (hl)			;63b1
	ld a,(hl)			;63b2   ; es FFh, el final?
	inc a			;63b3   ; era FFh?
	jp z,pasa_nota_trozo		;63b4   ; pasa_nota_trozo: Otro trozo
	ld hl,00009h		;63b7
	add hl,de			;63ba
	ld c,(hl)			;63bb   ; la palabra, en BC
	inc hl			;63bc
	ld b,(hl)			;63bd
	ld hl,00007h		;63be
	add hl,de			;63c1
	ld (hl),c			;63c2   ; guarda BC
	inc hl			;63c3
	ld (hl),b			;63c4
	ld hl,00007h		;63c5
	add hl,de			;63c8
	ld c,e			;63c9   ; BC = DE
	ld b,d			;63ca
	ld e,(hl)			;63cb
	ld a,e			;63cc
	add a,003h		;63cd
	ld (hl),a			;63cf
	inc hl			;63d0
	ld d,(hl)			;63d1
	ld a,d			;63d2
	adc a,000h		;63d3
	ld (hl),a			;63d5
	inc de			;63d6
	ex de,hl			;63d7
	ld e,(hl)			;63d8   ; la palabra, en DE
	inc hl			;63d9
	ld d,(hl)			;63da
	ld l,c			;63db   ; HL = BC
	ld h,b			;63dc
	ld (hl),e			;63dd   ; guarda DE
	inc hl			;63de
	ld (hl),d			;63df
	jp pasa_nota_primera		;63e0   ; pasa_nota_primera: La primera del trozo
pasa_nota_trozo:		; Otro trozo
	ld hl,00009h		;63e3
	add hl,de			;63e6
	push de			;63e7
	ld a,(hl)			;63e8
	add a,003h		;63e9
	ld (hl),a			;63eb
	inc hl			;63ec
	ld a,(hl)			;63ed
	adc a,000h		;63ee
	ld (hl),a			;63f0
	pop de			;63f1
	ld l,e			;63f2   ; HL = DE
	ld h,d			;63f3
	call sigue_trozo		;63f4   ; sigue_trozo: El trozo siguiente
	ld (0c04fh),a		;63f7   ; 0xC04F canal
	or a			;63fa
	jp z,pasa_nota_primera		;63fb   ; pasa_nota_primera: La primera del trozo
	inc a			;63fe   ; era FFh?
	jp nz,pasa_nota_para		;63ff   ; pasa_nota_para: FEh
	xor a			;6402   ; FFh: la musica no se repite
	ld (0c00ah),a		;6403   ; 0xC00A musica que suena
	ld (0c000h),a		;6406   ; 0xC000 musica que se pide
	jp pasa_nota_calla		;6409   ; pasa_nota_calla: Calla los tres
pasa_nota_para:		; FEh: para, y volvera a empezar
	xor a			;640c
	ld (0c00ah),a		;640d   ; 0xC00A musica que suena
pasa_nota_calla:		; Calla los tres
	ld e,000h		;6410
	ld a,008h		;6412
	call escribe_musica		;6414   ; escribe_musica: Escribe en el PSG, si el canal A no esta ocupado por un sonido
	ld e,000h		;6417
	ld a,009h		;6419
	call escribe_psg_12		;641b   ; escribe_psg_12: WRTPSG
	ld e,000h		;641e
	ld a,00ah		;6420
	call escribe_psg_12		;6422   ; escribe_psg_12: WRTPSG
	ret			;6425
pasa_nota_primera:		; La primera del trozo
	ld hl,(0c04dh)		;6426   ; 0xC04D ficha del canal
	call lee_nota		;6429   ; lee_nota: Lee la partitura de HL hasta una nota o un silencio
pasa_nota_sigue:		; El siguiente canal
	ld a,(0c04fh)		;642c   ; 0xC04F canal
	inc a			;642f
	ld (0c04fh),a		;6430   ; 0xC04F canal
	ld hl,(0c04dh)		;6433   ; 0xC04D ficha del canal
	ld bc,00010h		;6436
	add hl,bc			;6439
	ld (0c04dh),hl		;643a   ; 0xC04D ficha del canal
	jp pasa_nota_canal		;643d   ; pasa_nota_canal: Uno

; ----------------------------------------------------------------------
; DATOS t_compases: Ocho compases: lo que se suma a cada una de ocho notas
;   0x6440..0x6480  (64 bytes)
DATA_t_compases:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6440  ........
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; 6448  ........
	defb 000h,000h,000h,001h,000h,000h,000h,001h	; 6450  ........
	defb 000h,000h,000h,001h,000h,001h,000h,001h	; 6458  ........
	defb 000h,001h,000h,001h,000h,001h,000h,001h	; 6460  ........
	defb 000h,001h,000h,001h,000h,001h,001h,001h	; 6468  ........
	defb 000h,001h,001h,001h,000h,001h,001h,001h	; 6470  ........
	defb 000h,001h,001h,001h,001h,001h,001h,001h	; 6478  ........

; ======================================================================
; CODIGO 0x6480..0x65e8  (360 bytes)
; ======================================================================


empieza_musica:		; Empieza la musica A
	ld (0c050h),a		;6480   ; 0xC050 musica
	push af			;6483
	xor a			;6484
	ld (0c002h),a		;6485   ; 0xC002 el tono estaba en ruido
	pop af			;6488
	ld (0c00ah),a		;6489   ; 0xC00A musica que suena
	ld c,000h		;648c
	ld de,0002dh		;648e   ; las tres fichas, a cero
	ld hl,0c015h		;6491   ; 0xC015 fichas de los tres canales
	push af			;6494
	call borra_ram_12		;6495   ; borra_ram_12: DE bytes desde HL con C
	xor a			;6498
	ld hl,0c015h		;6499   ; 0xC015 fichas de los tres canales
empieza_canal:		; Una por canal
	ld c,l			;649c   ; BC = HL
	ld b,h			;649d
	cp 003h		;649e
	jp nc,empieza_velocidad		;64a0   ; empieza_velocidad: La velocidad
	ld l,c			;64a3   ; HL = BC
	ld h,b			;64a4
	ld (0c051h),hl		;64a5   ; 0xC051 ficha del canal
	ld l,a			;64a8
	ld h,000h		;64a9   ; el indice, en 16 bits
	add hl,hl			;64ab   ; x2: dos bytes por entrada
	ex de,hl			;64ac   ; seis bytes por musica
	push af			;64ad
	ld a,(0c050h)		;64ae   ; 0xC050 musica
	dec a			;64b1
	ld l,a			;64b2
	ld h,000h		;64b3   ; el indice, en 16 bits
	add hl,hl			;64b5   ; x2: dos bytes por entrada
	ld c,l			;64b6   ; BC = HL
	ld b,h			;64b7
	add hl,hl			;64b8   ; x2: dos bytes por entrada
	add hl,bc			;64b9
	ld bc,078efh		;64ba
	add hl,bc			;64bd
	add hl,de			;64be
	ld e,(hl)			;64bf   ; la palabra, en DE
	inc hl			;64c0
	ld d,(hl)			;64c1
	ld hl,(0c051h)		;64c2   ; 0xC051 ficha del canal
	ld c,l			;64c5   ; BC = HL
	ld b,h			;64c6
	ld hl,00009h		;64c7
	add hl,bc			;64ca
	ld (hl),e			;64cb   ; guarda DE
	inc hl			;64cc
	ld (hl),d			;64cd
	ld hl,00007h		;64ce
	add hl,bc			;64d1
	ld (hl),e			;64d2   ; guarda DE
	inc hl			;64d3
	ld (hl),d			;64d4
	ld hl,00003h		;64d5
	add hl,bc			;64d8
	xor a			;64d9
	ld (hl),a			;64da
	ld hl,00002h		;64db
	add hl,bc			;64de
	ld (hl),a			;64df
	ld hl,0000fh		;64e0
	add hl,bc			;64e3
	ld (hl),a			;64e4
	ld hl,00005h		;64e5
	add hl,bc			;64e8
	ld (hl),00fh		;64e9
	ld hl,00006h		;64eb
	add hl,bc			;64ee
	pop af			;64ef
	ld (hl),a			;64f0
	ld l,c			;64f1   ; HL = BC
	ld h,b			;64f2
	push bc			;64f3
	push af			;64f4
	call sigue_trozo		;64f5   ; sigue_trozo: El trozo siguiente
	pop af			;64f8
	inc a			;64f9
	pop bc			;64fa
	ld hl,00010h		;64fb
	add hl,bc			;64fe
	jp empieza_canal		;64ff   ; empieza_canal: Una por canal
empieza_velocidad:		; La velocidad: el compas y los cuadros por nota
	pop af			;6502
	dec a			;6503
	ld l,a			;6504
	ld h,000h		;6505   ; el indice, en 16 bits
	ld bc,0793dh		;6507
	add hl,bc			;650a
	ld a,(hl)			;650b
	push af			;650c
	and 007h		;650d
	ld l,a			;650f
	ld h,000h		;6510   ; el indice, en 16 bits
	add hl,hl			;6512   ; x2
	add hl,hl			;6513   ; x4
	add hl,hl			;6514   ; x8
	ld bc,06440h		;6515
	add hl,bc			;6518   ; los tres bits bajos
	ld de,0c00bh		;6519   ; 0xC00B el compas: ocho duraciones
	ld bc,00008h		;651c
	call copia_12		;651f   ; copia_12: LDIR
	pop af			;6522
	rrca			;6523   ; entre 2
	rrca			;6524   ; entre 4
	rrca			;6525   ; entre 8
	rrca			;6526   ; entre 16
	and 00fh		;6527   ; y los cuatro altos
	ld e,a			;6529
	ld a,e			;652a
	ld (0c008h),a		;652b   ; 0xC008 cuadros hasta la nota siguiente
	xor a			;652e
empieza_compas:		; Se suman
	cp 008h		;652f
	jp nc,empieza_suena		;6531   ; empieza_suena: La primera nota
	ld l,a			;6534
	ld h,000h		;6535   ; el indice, en 16 bits
	ld bc,0c00bh		;6537   ; 0xC00B el compas: ocho duraciones
	add hl,bc			;653a
	push af			;653b
	ld a,(hl)			;653c
	add a,e			;653d
	ld (hl),a			;653e
	pop af			;653f
	inc a			;6540
	jp empieza_compas		;6541   ; empieza_compas: Se suman
empieza_suena:		; La primera nota
	call pasa_nota		;6544   ; pasa_nota: Una nota en los tres canales
	ret			;6547
empieza_sonido:		; Empieza el sonido A
	ld (0c004h),a		;6548   ; 0xC004 sonido en marcha
	ld l,a			;654b
	ld h,000h		;654c   ; el indice, en 16 bits
	add hl,hl			;654e   ; x2: dos bytes por entrada
	ld bc,07a2ch		;654f
	add hl,bc			;6552
	ld a,(hl)			;6553   ; la palabra a la que apunta
	inc hl			;6554
	ld h,(hl)			;6555
	ld l,a			;6556   ; en HL
	ld (0c005h),hl		;6557   ; 0xC005 puntero al sonido
	ld hl,(0c005h)		;655a   ; 0xC005 puntero al sonido
	ld a,(hl)			;655d
	ld (0c053h),a		;655e   ; 0xC053 primer byte del sonido
	and 0f0h		;6561   ; el primer byte: de ruido o de tono
	jp z,empieza_sonido_tono		;6563   ; empieza_sonido_tono: De tono, con su octava
	ld a,001h		;6566
	ld (0c007h),a		;6568   ; 0xC007 el sonido es de ruido
	ld e,0b1h		;656b
	ld a,007h		;656d   ; (registro 7) ruido en el canal A
	call escribe_psg_12		;656f   ; escribe_psg_12: WRTPSG
	jp empieza_sonido_ya		;6572   ; empieza_sonido_ya: El primer paso
empieza_sonido_tono:		; De tono, con su octava
	xor a			;6575
	ld (0c007h),a		;6576   ; 0xC007 el sonido es de ruido
	ld e,0b8h		;6579
	ld a,007h		;657b
	call escribe_psg_12		;657d   ; escribe_psg_12: WRTPSG
	ld a,(0c053h)		;6580   ; 0xC053 primer byte del sonido
	and 00fh		;6583
	ld e,a			;6585
	ld a,001h		;6586
	call escribe_psg_12		;6588   ; escribe_psg_12: WRTPSG
empieza_sonido_ya:		; El primer paso
	call pasa_sonido		;658b   ; pasa_sonido: Un paso del sonido
	ret			;658e
pasa_sonido:		; Un paso del sonido
	ld hl,(0c005h)		;658f   ; 0xC005 puntero al sonido
	inc hl			;6592
	ld (0c005h),hl		;6593   ; 0xC005 puntero al sonido
	ld l,(hl)			;6596   ; FFh: se acabo
	ld a,l			;6597
	inc a			;6598   ; era FFh?
	jp nz,pasa_sonido_paso		;6599   ; pasa_sonido_paso: Un byte
	xor a			;659c
	ld (0c004h),a		;659d   ; 0xC004 sonido en marcha
	ld e,000h		;65a0
	ld a,008h		;65a2
	call escribe_psg_12		;65a4   ; escribe_psg_12: WRTPSG
	ret			;65a7
pasa_sonido_paso:		; Un byte: arriba el tono, abajo el volumen
	ld a,(0c007h)		;65a8   ; 0xC007 el sonido es de ruido
	ld h,l			;65ab
	push hl			;65ac
	or a			;65ad
	jp z,pasa_sonido_tono		;65ae   ; pasa_sonido_tono: El tono
	ld a,l			;65b1
	rrca			;65b2   ; entre 2
	rrca			;65b3   ; entre 4
	rrca			;65b4   ; entre 8
	and 01fh		;65b5   ; el ruido
	ld e,a			;65b7
	ld a,006h		;65b8
	call escribe_psg_12		;65ba   ; escribe_psg_12: WRTPSG
	jp pasa_sonido_volumen		;65bd   ; pasa_sonido_volumen: Registro 8
pasa_sonido_tono:		; El tono
	ld a,l			;65c0
	and 0f0h		;65c1
	ld e,a			;65c3
	xor a			;65c4
	call escribe_psg_12		;65c5   ; escribe_psg_12: WRTPSG
pasa_sonido_volumen:		; Registro 8
	pop af			;65c8
	and 00fh		;65c9
	ld e,a			;65cb
	ld a,008h		;65cc
	call escribe_psg_12		;65ce   ; escribe_psg_12: WRTPSG
	ret			;65d1
escribe_musica:		; Escribe en el PSG, si el canal A no esta ocupado por un sonido
	ld (0c054h),a		;65d2   ; 0xC054 registro del PSG
	ld a,(0c003h)		;65d5   ; 0xC003 canal que suena
	or a			;65d8   ; es cero?
	jp nz,escribe_musica_ya		;65d9   ; escribe_musica_ya: Escribe
	ld a,(0c004h)		;65dc   ; 0xC004 sonido en marcha
	or a			;65df   ; es cero?
	ret nz			;65e0
escribe_musica_ya:		; Escribe
	ld a,(0c054h)		;65e1   ; 0xC054 registro del PSG
	call escribe_psg_12		;65e4   ; escribe_psg_12: WRTPSG
	ret			;65e7

; ----------------------------------------------------------------------
; DATOS t_curvas: Las curvas de volumen, 16 bytes cada una; la ultima se
;   solapa con lo que sigue
;   0x65e8..0x66b8  (208 bytes)
DATA_t_curvas:
	defb 00bh,00ah,009h,008h,007h,006h,005h,004h,003h,002h,001h,0ffh,000h,000h,000h,000h	; 65e8  ................
	defb 00bh,00bh,00ah,00ah,009h,009h,008h,008h,007h,007h,006h,006h,005h,005h,004h,0ffh	; 65f8  ................
	defb 006h,007h,008h,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0ffh	; 6608  ................
	defb 009h,00ah,00bh,00ah,009h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,0ffh	; 6618  ................
	defb 009h,00ah,00ah,00bh,00bh,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h,009h,0ffh	; 6628  ................
	defb 009h,00bh,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,0ffh	; 6638  ................
	defb 006h,007h,008h,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0ffh	; 6648  ................
	defb 00bh,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0ffh	; 6658  ................
	defb 0d3h,045h,005h,005h,0a3h,045h,005h,005h,0a3h,045h,00ch,00ch,0a3h,045h,00ch,00ch	; 6668  .E...E...E...E..
	defb 0a3h,0ffh,045h,006h,006h,0a3h,045h,006h,006h,0a3h,045h,00dh,00dh,0a3h,045h,00dh	; 6678  ..E...E...E...E.
	defb 00dh,0a3h,0ffh,0bdh,05fh,0bdh,05fh,045h,009h,00ch,00dh,00fh,010h,00fh,08bh,045h	; 6688  ...._._E.......E
	defb 015h,015h,08bh,045h,015h,015h,08bh,045h,009h,009h,009h,009h,009h,009h,04bh,009h	; 6698  ...E...E......K.
	defb 045h,009h,009h,009h,009h,009h,009h,04bh,009h,0ffh,045h,00ch,00ch,018h,018h,0ffh	; 66a8  E......K..E.....

; ----------------------------------------------------------------------
; DATOS t_partituras: Las partituras de las trece musicas: por canal, la lista
;   de trozos y los trozos
;   0x66b8..0x78ef  (4663 bytes)
DATA_t_partituras:
	defb 002h,068h,066h,002h,07ah,066h,002h,068h,066h,002h,07ah,066h,001h,08bh,066h,010h	; 66b8  .hf.zf.hf.zf..f.
	defb 0b2h,066h,0feh,000h,000h,0d3h,097h,01bh,019h,01bh,0ffh,097h,01ch,01ah,01ch,0ffh	; 66c8  .f..............
	defb 0afh,045h,018h,018h,08bh,045h,018h,018h,08bh,045h,01fh,022h,021h,024h,022h,025h	; 66d8  .E...E...E."!$"%
	defb 024h,027h,025h,029h,027h,02bh,085h,028h,028h,028h,0ffh,08bh,045h,02ah,02ah,0ffh	; 66e8  $'%)'+.(((..E**.
	defb 004h,0cdh,066h,004h,0d3h,066h,004h,0cdh,066h,004h,0d3h,066h,002h,0d8h,066h,010h	; 66f8  ..f..f..f..f..f.
	defb 0f3h,066h,0feh,000h,000h,0d3h,045h,024h,021h,022h,025h,024h,022h,021h,022h,0ffh	; 6708  .f....E$!"%$"!".
	defb 045h,025h,022h,023h,026h,025h,023h,022h,023h,0ffh,045h,02bh,029h,026h,025h,029h	; 6718  E%"#&%#"#.E+)&%)
	defb 027h,022h,021h,01bh,01bh,08bh,045h,01bh,01bh,08bh,045h,01fh,022h,021h,024h,022h	; 6728  '"!...E...E."!$"
	defb 025h,024h,027h,025h,029h,027h,02bh,085h,02ah,02ah,02ah,0ffh,08bh,045h,02bh,02bh	; 6738  %$'%)'+.***..E++
	defb 0ffh,008h,00dh,067h,008h,018h,067h,008h,00dh,067h,008h,018h,067h,002h,022h,067h	; 6748  ...g..g..g..g."g
	defb 010h,044h,067h,0feh,000h,000h,0d3h,04bh,009h,009h,009h,009h,009h,009h,009h,009h	; 6758  .Dg....K........
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; 6768  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh	; 6778  ................
	defb 00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 6788  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; 6798  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 67a8  ................
	defb 0ffh,011h,0ffh,010h,0ffh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 67b8  ................
	defb 00eh,00eh,00eh,00eh,057h,010h,04bh,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 67c8  ....W.K.........
	defb 010h,010h,045h,010h,00eh,04bh,00bh,045h,010h,00eh,04bh,00bh,0ffh,002h,05eh,067h	; 67d8  ..E..K.E..K...^g
	defb 010h,0b9h,067h,010h,0bbh,067h,010h,0b9h,067h,010h,0bbh,067h,001h,0bdh,067h,0feh	; 67e8  ..g..g..g..g..g.
	defb 000h,000h,0d3h,04bh,021h,018h,01ch,018h,021h,018h,01ch,021h,01fh,017h,01ah,017h	; 67f8  ...K!...!..!....
	defb 01fh,017h,01ah,01fh,01fh,018h,01ch,018h,01fh,018h,01ch,01fh,01fh,019h,01ch,019h	; 6808  ................
	defb 01fh,019h,01ch,01fh,021h,01ah,01dh,01ah,021h,019h,01dh,021h,021h,018h,01dh,018h	; 6818  ....!...!..!!...
	defb 021h,017h,01ah,01fh,01dh,016h,01ah,016h,01dh,016h,01ah,01dh,01dh,01ch,018h,01dh	; 6828  !...............
	defb 01ch,018h,01dh,01ch,01dh,01ch,018h,01dh,01ch,018h,01dh,01ch,021h,020h,01ch,021h	; 6838  ............! .!
	defb 020h,01ch,021h,020h,021h,020h,01ch,021h,020h,01ch,021h,020h,0ffh,04bh,024h,024h	; 6848   .! ! .! .! .K$$
	defb 023h,057h,024h,023h,024h,04bh,024h,057h,023h,024h,028h,04bh,023h,023h,021h,057h	; 6858  #W$#$K$W#$(K##!W
	defb 023h,021h,023h,04bh,023h,057h,021h,023h,024h,0ffh,04bh,026h,026h,026h,026h,026h	; 6868  #!#K#W!#$.K&&&&&
	defb 057h,028h,026h,04bh,026h,057h,024h,023h,04bh,021h,06fh,028h,04bh,028h,063h,028h	; 6878  W(&K&W$#K!o(K(c(
	defb 04bh,026h,063h,026h,04bh,026h,045h,026h,028h,04bh,02ah,045h,028h,02ah,04bh,020h	; 6888  K&c&K&E&(K*E(*K
	defb 0ffh,002h,0fah,067h,002h,055h,068h,001h,072h,068h,0feh,000h,000h,0d4h,06fh,024h	; 6898  ...g.Uh.rh....o$
	defb 04bh,024h,026h,028h,024h,063h,026h,07bh,02bh,06fh,028h,04bh,024h,026h,028h,024h	; 68a8  K$&($c&{+o(K$&($
	defb 063h,028h,02dh,057h,028h,07dh,05fh,029h,06fh,029h,04fh,029h,02bh,02dh,06fh,029h	; 68b8  c(-W(}_)o)O)+-o)
	defb 04bh,029h,028h,026h,02dh,063h,029h,07bh,028h,08bh,045h,029h,028h,026h,029h,028h	; 68c8  K)(&-c){(.E)(&)(
	defb 026h,08bh,045h,02bh,029h,028h,02bh,029h,028h,063h,02dh,07bh,02ch,08bh,045h,02dh	; 68d8  &.E+)(+)(c-{,.E-
	defb 02ch,02ah,02dh,02ch,02ah,08bh,045h,02fh,02dh,02ch,02fh,02dh,02ch,0ffh,04bh,028h	; 68e8  ,*-,*.E/-,/-,.K(
	defb 028h,026h,057h,028h,026h,028h,04bh,028h,057h,026h,028h,02bh,04bh,026h,026h,024h	; 68f8  (&W(&(K(W&(+K&&$
	defb 057h,026h,024h,026h,04bh,026h,057h,024h,026h,028h,0ffh,04bh,029h,029h,029h,029h	; 6908  W&$&K&W$&(.K))))
	defb 029h,057h,02bh,029h,04bh,029h,057h,028h,026h,04bh,024h,06fh,02dh,04bh,02ch,063h	; 6918  )W+)K)W(&K$o-K,c
	defb 02ch,04bh,02ah,063h,02ah,04bh,02ah,045h,02ah,02ch,04bh,02dh,045h,02ch,02dh,04bh	; 6928  ,K*c*K*E*,K-E,-K
	defb 02fh,0ffh,002h,0a5h,068h,002h,0f6h,068h,001h,013h,069h,0feh,000h,000h,0d3h,04bh	; 6938  /...h..h..i....K
	defb 00eh,00ch,00ch,00eh,0afh,04bh,00eh,00ch,00ch,00eh,0afh,04bh,00ch,00ah,00ah,00ch	; 6948  .....K.....K....
	defb 0afh,04bh,00ch,00ah,00ah,00ch,0afh,04bh,00ah,009h,009h,00ah,0afh,04bh,00ah,009h	; 6958  .K.....K.....K..
	defb 009h,00ah,0afh,04bh,009h,015h,013h,015h,009h,015h,013h,015h,013h,013h,013h,010h	; 6968  ...K............
	defb 010h,010h,00dh,00ah,0ffh,0d1h,057h,006h,012h,006h,012h,08bh,010h,00fh,00dh,045h	; 6978  ......W........E
	defb 012h,010h,00eh,00dh,085h,009h,008h,004h,0ffh,057h,004h,010h,004h,010h,08bh,00eh	; 6988  .........W......
	defb 00dh,00bh,045h,010h,00eh,00dh,00bh,085h,008h,006h,002h,0ffh,001h,046h,069h,002h	; 6998  ..E..........Fi.
	defb 07dh,069h,002h,091h,069h,002h,07dh,069h,002h,091h,069h,0feh,000h,000h,0d3h,04bh	; 69a8  }i..i.}i..i....K
	defb 021h,01dh,01fh,01dh,021h,045h,01fh,01dh,01ah,01ch,04bh,01dh,0ffh,04bh,01fh,01ch	; 69b8  !...!E....K..K..
	defb 01dh,01ch,01fh,045h,01dh,01ch,018h,01ah,04bh,01ch,0ffh,04bh,01dh,01ah,01ch,01ah	; 69c8  ...E....K..K....
	defb 01dh,045h,01ch,01ah,016h,018h,04bh,01ah,0ffh,045h,01ch,01fh,021h,022h,04bh,021h	; 69d8  .E....K..E..!"K!
	defb 01fh,0ffh,04bh,020h,021h,01eh,020h,045h,021h,020h,021h,020h,04bh,01eh,021h,0ffh	; 69e8  ..K !. E! ! K.!.
	defb 04bh,01eh,020h,01ch,01eh,045h,020h,01eh,020h,01eh,04bh,01ch,020h,0ffh,002h,0b6h	; 69f8  K. ..E . .K. ...
	defb 069h,002h,0c5h,069h,002h,0d3h,069h,004h,0e1h,069h,004h,0eah,069h,004h,0f8h,069h	; 6a08  i..i..i..i..i..i
	defb 004h,0eah,069h,004h,0f8h,069h,0feh,000h,000h,0d3h,04bh,026h,045h,028h,029h,04bh	; 6a18  ..i..i....K&E()K
	defb 028h,026h,04bh,026h,045h,028h,029h,04bh,028h,026h,04bh,026h,045h,028h,029h,04bh	; 6a28  (&K&E()K(&K&E()K
	defb 02bh,045h,029h,028h,04bh,029h,045h,028h,026h,04bh,028h,045h,026h,024h,04bh,024h	; 6a38  +E)(K)E(&K(E&$K$
	defb 045h,026h,028h,04bh,026h,024h,04bh,024h,045h,026h,028h,04bh,026h,024h,04bh,024h	; 6a48  E&(K&$K$E&(K&$K$
	defb 045h,026h,028h,04bh,029h,045h,028h,026h,04bh,028h,045h,026h,024h,04bh,026h,045h	; 6a58  E&(K)E(&K(E&$K&E
	defb 024h,022h,04bh,022h,045h,024h,026h,04bh,024h,022h,04bh,022h,045h,024h,026h,04bh	; 6a68  $"K"E$&K$"K"E$&K
	defb 024h,022h,04bh,022h,045h,024h,026h,04bh,028h,045h,026h,024h,04bh,026h,045h,024h	; 6a78  $"K"E$&K(E&$K&E$
	defb 022h,04bh,024h,045h,022h,021h,0ffh,045h,021h,022h,024h,025h,04bh,024h,022h,0ffh	; 6a88  "K$E"!.E!"$%K$".
	defb 04bh,02ch,02dh,01eh,02ch,045h,02dh,02ch,02dh,02ch,04bh,02ah,02dh,0ffh,04bh,02ah	; 6a98  K,-.,E-,-,K*-.K*
	defb 02ch,028h,02ah,045h,02ch,02ah,02ch,02ah,04bh,028h,02ch,0ffh,001h,021h,06ah,004h	; 6aa8  ,(*E,*,*K(,..!j.
	defb 08fh,06ah,004h,098h,06ah,004h,0a6h,06ah,004h,098h,06ah,004h,0a6h,06ah,0feh,000h	; 6ab8  .j..j..j..j..j..
	defb 000h,0d3h,07dh,047h,00eh,08bh,00ch,07dh,047h,00eh,08bh,00ch,07dh,047h,010h,08bh	; 6ac8  ..}G...}G...}G..
	defb 010h,07dh,047h,011h,08bh,011h,07dh,047h,012h,08bh,012h,07dh,047h,013h,08bh,013h	; 6ad8  .}G...}G...}G...
	defb 07dh,047h,014h,08bh,014h,057h,015h,06fh,009h,045h,011h,010h,00eh,00dh,0ffh,057h	; 6ae8  }G...W.o.E.....W
	defb 00ah,097h,057h,00ah,097h,057h,00ah,097h,057h,00ah,097h,057h,009h,097h,057h,009h	; 6af8  ..W..W..W..W..W.
	defb 097h,057h,009h,097h,057h,009h,097h,0ffh,04bh,008h,00bh,00eh,010h,08bh,010h,00eh	; 6b08  .W..W...K.......
	defb 00bh,04bh,008h,00bh,00eh,010h,08bh,010h,00eh,00bh,009h,015h,009h,015h,009h,015h	; 6b18  .K..............
	defb 009h,015h,045h,015h,013h,010h,009h,015h,013h,010h,009h,057h,009h,00ch,0ffh,002h	; 6b28  ..E........W....
	defb 0c9h,06ah,002h,0f7h,06ah,001h,010h,06bh,0feh,000h,000h,0d3h,08bh,01ah,01dh,01fh	; 6b38  .j..j..k........
	defb 057h,021h,01ah,08bh,01ah,01dh,01fh,057h,022h,01ah,08bh,018h,01ch,01dh,057h,01fh	; 6b48  W!.....W".....W.
	defb 018h,08bh,018h,01dh,01fh,057h,021h,018h,08bh,01ah,01eh,021h,024h,022h,021h,01eh	; 6b58  .....W!....!$"!.
	defb 08bh,01fh,01ah,022h,024h,042h,022h,024h,045h,022h,04bh,021h,01ah,08bh,01dh,017h	; 6b68  ..."$B"$E"K!....
	defb 01ah,01dh,017h,020h,01dh,063h,01ah,045h,01ah,01ch,06fh,019h,0ffh,08bh,045h,026h	; 6b78  ... .c.E..o...E&
	defb 028h,029h,028h,026h,028h,0ffh,08bh,045h,024h,026h,028h,026h,024h,026h,0ffh,047h	; 6b88  ()(&(..E$&(&$&.G
	defb 021h,021h,022h,022h,024h,024h,024h,024h,026h,026h,028h,028h,0ffh,04bh,029h,026h	; 6b98  !!""$$$$&&((.K)&
	defb 026h,023h,023h,057h,020h,04bh,029h,029h,026h,026h,023h,023h,063h,020h,025h,045h	; 6ba8  &##W K))&&##c %E
	defb 025h,026h,063h,028h,045h,028h,029h,063h,02bh,045h,02bh,02dh,06fh,028h,0ffh,002h	; 6bb8  %&c(E()c+E+-o(..
	defb 043h,06bh,004h,085h,06bh,002h,08eh,06bh,001h,097h,06bh,004h,085h,06bh,002h,08eh	; 6bc8  Ck..k..k..k..k..
	defb 06bh,001h,097h,06bh,001h,0a5h,06bh,0feh,000h,000h,0d3h,07bh,01dh,04bh,01fh,021h	; 6bd8  k..k..k....{.K.!
	defb 01ah,06fh,022h,01dh,01fh,057h,018h,024h,07dh,05fh,021h,0a3h,04bh,01ah,021h,022h	; 6be8  .o"..W.$}_!.K.!"
	defb 024h,021h,063h,022h,01ah,057h,01fh,06fh,01dh,08bh,045h,01fh,020h,04bh,01fh,01dh	; 6bf8  $!c".W.o..E. K..
	defb 063h,01dh,045h,01dh,01fh,06fh,01ch,0ffh,04bh,028h,057h,029h,04bh,02bh,06fh,028h	; 6c08  c.E..o..K(W)K+o(
	defb 04bh,028h,057h,029h,04bh,02bh,02dh,043h,02bh,02dh,02bh,04bh,029h,028h,063h,026h	; 6c18  K(W)K+-C+-+K)(c&
	defb 07bh,024h,047h,024h,024h,026h,026h,028h,028h,028h,028h,029h,029h,02bh,02bh,0ffh	; 6c28  {$G$$&&(((())++.
	defb 04bh,02ch,029h,029h,026h,026h,057h,023h,04bh,02ch,04bh,02ch,029h,029h,026h,026h	; 6c38  K,))&&W#K,K,))&&
	defb 063h,023h,063h,028h,045h,028h,029h,063h,02bh,045h,02bh,02dh,063h,02eh,045h,02eh	; 6c48  c#c(E()c+E+-c.E.
	defb 030h,06fh,02dh,0ffh,002h,0e2h,06bh,002h,010h,06ch,001h,038h,06ch,0feh,000h,000h	; 6c58  0o-...k..l.8l...
	defb 0d5h,045h,009h,009h,08bh,010h,045h,00fh,00eh,09dh,045h,007h,009h,00ch,0ffh,045h	; 6c68  .E....E...E....E
	defb 006h,006h,009h,006h,00ch,009h,085h,04bh,00fh,045h,00fh,00eh,00ch,00eh,00fh,08bh	; 6c78  .......K.E......
	defb 0ffh,004h,068h,06ch,004h,077h,06ch,0feh,000h,000h,0d5h,045h,015h,015h,08bh,01ch	; 6c88  ..hl.wl....E....
	defb 045h,01bh,01ah,09dh,045h,013h,015h,018h,0ffh,045h,012h,012h,015h,012h,018h,015h	; 6c98  E...E....E......
	defb 085h,04bh,01bh,045h,01bh,01ah,018h,01ah,01bh,08bh,0ffh,004h,092h,06ch,004h,0a1h	; 6ca8  .K.E.........l..
	defb 06ch,0feh,000h,000h,0d3h,045h,015h,015h,08bh,018h,045h,017h,015h,09dh,045h,013h	; 6cb8  l....E....E...E.
	defb 015h,018h,0ffh,045h,012h,012h,015h,012h,018h,015h,085h,04bh,01bh,045h,01bh,01ah	; 6cc8  ...E.......K.E..
	defb 018h,01ah,01bh,08bh,0ffh,004h,0bch,06ch,004h,0cbh,06ch,0feh,000h,000h,0d3h,051h	; 6cd8  .......l..l....Q
	defb 007h,00eh,04bh,007h,051h,007h,00bh,04bh,00eh,0ffh,051h,009h,010h,04bh,009h,051h	; 6ce8  ..K.Q..K..Q..K.Q
	defb 009h,00ch,04bh,010h,0ffh,051h,00eh,015h,04bh,00eh,051h,00eh,012h,04bh,015h,0ffh	; 6cf8  ..K..Q..K.Q..K..
	defb 051h,00ch,00ch,04bh,00ch,0afh,051h,00ch,00ch,04bh,00ch,08bh,045h,012h,010h,012h	; 6d08  Q..K..Q..K..E...
	defb 010h,00eh,00ch,051h,00bh,00bh,04bh,00bh,0afh,051h,010h,010h,04bh,010h,08bh,045h	; 6d18  ...Q..K..Q..K..E
	defb 010h,00eh,010h,00eh,00bh,00eh,04bh,009h,009h,009h,009h,051h,009h,009h,04bh,009h	; 6d28  ......K....Q..K.
	defb 04bh,006h,006h,006h,006h,051h,006h,006h,04bh,006h,08bh,011h,08bh,011h,051h,011h	; 6d38  K....Q..K.....Q.
	defb 045h,011h,097h,08bh,011h,08bh,011h,051h,011h,045h,011h,097h,0ffh,002h,0e6h,06ch	; 6d48  E......Q.E.....l
	defb 002h,0f2h,06ch,002h,0fdh,06ch,004h,0e6h,06ch,002h,0f2h,06ch,002h,0fdh,06ch,002h	; 6d58  ..l..l..l..l..l.
	defb 0e6h,06ch,001h,008h,06dh,0feh,000h,000h,0d5h,04bh,026h,023h,026h,045h,023h,04bh	; 6d68  .l..m....K&#&E#K
	defb 026h,028h,045h,023h,04bh,026h,023h,0ffh,04bh,028h,024h,028h,045h,024h,04bh,028h	; 6d78  &(E#K&#.K($(E$K(
	defb 02ah,045h,024h,04bh,028h,024h,0ffh,04bh,026h,023h,026h,045h,023h,04bh,026h,02ah	; 6d88  *E$K($.K&#&E#K&*
	defb 045h,026h,04bh,026h,023h,0ffh,04bh,026h,023h,026h,045h,023h,026h,08bh,045h,026h	; 6d98  E&K&#.K&#&E#&.E&
	defb 023h,04bh,024h,026h,0ffh,051h,01fh,01fh,04bh,01fh,0afh,051h,02ah,02ah,04bh,028h	; 6da8  #K$&.Q..K..Q**K(
	defb 08bh,045h,02ah,028h,02ah,028h,026h,024h,051h,01eh,01eh,04bh,01eh,0afh,051h,026h	; 6db8  .E*(*(&$Q..K..Q&
	defb 026h,04bh,023h,08bh,045h,028h,026h,028h,026h,023h,026h,04bh,01ch,018h,015h,01ch	; 6dc8  &K#.E(&(&#&K....
	defb 018h,015h,01ch,018h,04bh,01ch,018h,015h,01ch,018h,015h,01ch,018h,08bh,022h,08bh	; 6dd8  ....K.........".
	defb 022h,051h,022h,045h,022h,097h,08bh,022h,08bh,022h,051h,022h,045h,022h,022h,024h	; 6de8  "Q"E".."."Q"E""$
	defb 026h,027h,0ffh,002h,070h,06dh,004h,080h,06dh,002h,08fh,06dh,002h,070h,06dh,004h	; 6df8  &'..pm..m..m.pm.
	defb 080h,06dh,001h,08fh,06dh,001h,09eh,06dh,001h,0adh,06dh,0feh,000h,000h,0d4h,051h	; 6e08  .m..m..m..m....Q
	defb 023h,023h,04bh,023h,051h,026h,026h,08bh,08bh,045h,01fh,01fh,04bh,023h,026h,02bh	; 6e18  ##K#Q&&..E..K#&+
	defb 02ah,028h,026h,051h,028h,028h,04bh,024h,051h,024h,024h,08bh,0bdh,053h,04bh,02ah	; 6e28  *(&Q((K$Q$$..SK*
	defb 02ah,028h,028h,026h,051h,026h,024h,04bh,02ah,02ah,028h,028h,026h,051h,026h,024h	; 6e38  *((&Q&$K**((&Q&$
	defb 045h,023h,024h,04bh,026h,026h,08bh,045h,023h,024h,04bh,026h,026h,08bh,045h,023h	; 6e48  E#$K&&.E#$K&&.E#
	defb 024h,0ffh,063h,026h,045h,023h,024h,04bh,02ah,028h,057h,026h,0ffh,06fh,026h,08bh	; 6e58  $.c&E#$K*(W&.o&.
	defb 045h,029h,026h,04bh,028h,029h,051h,028h,028h,04bh,028h,08bh,028h,02bh,028h,051h	; 6e68  E)&K()Q((K(.(+(Q
	defb 02dh,02dh,04bh,02bh,0afh,051h,026h,026h,04bh,026h,08bh,026h,028h,026h,051h,02ah	; 6e78  --K+.Q&&K&.&(&Q*
	defb 02ah,04bh,028h,0afh,04bh,024h,026h,028h,045h,024h,04bh,026h,028h,045h,024h,04bh	; 6e88  *K(.K$&(E$K&(E$K
	defb 026h,028h,024h,026h,028h,045h,024h,04bh,026h,028h,045h,024h,04bh,026h,028h,08bh	; 6e98  &($&(E$K&(E$K&(.
	defb 027h,08bh,027h,051h,027h,045h,027h,097h,08bh,027h,08bh,027h,051h,027h,045h,027h	; 6ea8  '.'Q'E'..'.'Q'E'
	defb 045h,026h,027h,029h,02bh,0ffh,001h,016h,06eh,001h,05ah,06eh,001h,016h,06eh,001h	; 6eb8  E&')+...n.Zn..n.
	defb 065h,06eh,0feh,000h,000h,0d3h,06fh,00eh,01ah,057h,00eh,00eh,06fh,01ah,06fh,00eh	; 6ec8  en....o..W..o.o.
	defb 01ah,057h,00eh,00eh,01ah,045h,009h,00bh,00eh,00bh,057h,010h,013h,00dh,015h,015h	; 6ed8  .W...E....W.....
	defb 00eh,012h,00bh,06fh,01ch,057h,004h,010h,06fh,01ch,057h,004h,010h,015h,015h,013h	; 6ee8  ...o.W..o.W.....
	defb 013h,012h,012h,010h,010h,04bh,015h,057h,015h,04bh,015h,013h,057h,013h,04bh,013h	; 6ef8  .....K.W.K..W.K.
	defb 012h,057h,012h,04bh,012h,010h,057h,010h,04bh,010h,04bh,00eh,00eh,045h,00eh,00eh	; 6f08  .W.K..W.K.K..E..
	defb 00eh,00eh,04bh,00eh,00eh,045h,00eh,00eh,00eh,00eh,04bh,00dh,00dh,045h,00dh,00dh	; 6f18  ..K..E....K..E..
	defb 00dh,00dh,04bh,00dh,00dh,045h,00dh,00dh,00dh,00dh,04bh,00bh,00bh,045h,00bh,00bh	; 6f28  ..K..E....K..E..
	defb 00bh,00bh,04bh,00ah,00ah,045h,00ah,00ah,00ah,00ah,04bh,009h,009h,045h,009h,009h	; 6f38  ..K..E....K..E..
	defb 009h,009h,04bh,008h,008h,045h,008h,008h,008h,008h,04bh,007h,007h,007h,007h,007h	; 6f48  ..K..E....K.....
	defb 007h,007h,007h,04bh,006h,006h,006h,006h,006h,006h,006h,006h,04bh,005h,005h,005h	; 6f58  ...K........K...
	defb 005h,005h,005h,005h,005h,057h,004h,006h,007h,009h,010h,012h,013h,015h,0ffh,001h	; 6f68  .....W..........
	defb 0cdh,06eh,0feh,000h,000h,0d3h,04bh,01ch,01ah,01ch,015h,01ch,01ah,01ch,015h,01ch	; 6f78  .n....K.........
	defb 01ah,01ch,017h,01ch,01ah,01ch,017h,01ch,01ah,01ch,016h,01ch,01ah,01ch,016h,01ch	; 6f88  ................
	defb 01ah,01ch,015h,01ch,01ah,01ch,015h,01fh,01eh,028h,026h,025h,026h,028h,025h,021h	; 6f98  .........(&%&(%!
	defb 01fh,02ah,028h,026h,028h,02ah,026h,04fh,023h,025h,026h,026h,025h,023h,023h,025h	; 6fa8  .*(&(*&O#%&&%##%
	defb 026h,026h,025h,023h,0ffh,04bh,028h,023h,025h,028h,0ffh,08bh,021h,02ah,021h,08bh	; 6fb8  &&%#.K(#%(..!*!.
	defb 021h,02ah,021h,08bh,021h,028h,021h,08bh,021h,028h,021h,08bh,01eh,026h,01eh,08bh	; 6fc8  !*!.!(!.!(!..&..
	defb 01eh,026h,01eh,08bh,01eh,026h,01eh,08bh,01fh,026h,01fh,08bh,026h,023h,02ah,026h	; 6fd8  .&...&...&..&#*&
	defb 023h,026h,02ah,08bh,026h,023h,02ah,026h,023h,026h,02ah,08bh,026h,023h,029h,026h	; 6fe8  #&*.&#*&#&*.&#)&
	defb 023h,026h,029h,043h,01ch,01eh,01fh,021h,01fh,01eh,01eh,01fh,021h,023h,021h,01fh	; 6ff8  #&)C...!....!#!.
	defb 01fh,021h,023h,025h,023h,021h,021h,023h,025h,026h,025h,023h,023h,025h,026h,028h	; 7008  .!#%#!!#%&%##%&(
	defb 026h,025h,025h,026h,028h,02ah,028h,026h,026h,028h,02ah,02bh,02ah,028h,028h,02ah	; 7018  &%%&(*(&&(*+*((*
	defb 02bh,02dh,02bh,02ah,0ffh,001h,07dh,06fh,008h,0bdh,06fh,001h,0c3h,06fh,0feh,000h	; 7028  +-+*..}o..o..o..
	defb 000h,0d4h,06fh,02ah,04bh,02bh,02ah,028h,026h,06fh,02dh,02bh,02bh,04bh,02bh,02ah	; 7038  ..o*K+*(&o-++K+*
	defb 028h,02ah,07dh,05fh,021h,06fh,02fh,045h,02bh,02dh,04bh,02bh,02ah,028h,06fh,02dh	; 7048  (*}_!o/E+-K+*(o-
	defb 045h,02ah,02bh,04bh,02ah,028h,026h,04fh,026h,028h,02ah,02ah,028h,026h,026h,028h	; 7058  E*+K*(&O&(**(&&(
	defb 02ah,02ah,028h,026h,0ffh,04bh,02dh,057h,028h,04bh,028h,0ffh,04bh,032h,043h,031h	; 7068  **(&.K-W(K(.K2C1
	defb 032h,031h,04bh,02fh,02dh,02fh,031h,032h,02fh,04bh,034h,043h,032h,034h,032h,04bh	; 7078  21K/-/12/K4C242K
	defb 031h,02fh,02dh,02fh,031h,034h,0ffh,04bh,036h,043h,034h,036h,034h,04bh,032h,034h	; 7088  1/-/14.K6C464K24
	defb 0ffh,063h,02dh,04bh,026h,06fh,026h,063h,02dh,04bh,026h,06fh,026h,063h,02dh,04bh	; 7098  .c-K&o&c-K&o&c-K
	defb 026h,057h,026h,02dh,07dh,05fh,02dh,043h,023h,019h,01ah,01ch,01ah,019h,019h,01ah	; 70a8  &W&-}_-C#.......
	defb 01ch,01eh,01ch,01ah,01ah,01ch,01eh,01fh,01eh,01ch,01ch,01eh,01fh,021h,01fh,01eh	; 70b8  .............!..
	defb 0ffh,001h,039h,070h,008h,06dh,070h,001h,074h,070h,004h,08fh,070h,001h,099h,070h	; 70c8  ..9p.mp.tp..p..p
	defb 0feh,000h,000h,0d5h,063h,00ah,04bh,00ah,06fh,00ah,0ffh,063h,00fh,04bh,00fh,063h	; 70d8  ....c.K.o..c.K.c
	defb 00eh,04bh,00eh,063h,00ch,04bh,00ch,063h,00eh,04bh,00eh,063h,00fh,04bh,00fh,063h	; 70e8  .K.c.K.c.K.c.K.c
	defb 00fh,04bh,00fh,063h,011h,04bh,011h,063h,011h,04bh,011h,0ffh,00fh,00fh,00fh,00fh	; 70f8  .K.c.K.c.K......
	defb 00ch,00ch,00ch,00ch,005h,005h,005h,005h,00ah,00ah,00ah,00ah,00fh,00fh,00fh,00fh	; 7108  ................
	defb 00eh,00eh,00eh,00eh,00ch,00ch,00ch,00ch,005h,005h,005h,005h,04bh,007h,007h,045h	; 7118  ............K..E
	defb 007h,007h,007h,007h,04bh,009h,009h,045h,009h,009h,009h,009h,04bh,00ah,00ah,045h	; 7128  ....K..E....K..E
	defb 00ah,00ah,00ah,00ah,04bh,00eh,00eh,045h,00eh,00eh,00eh,00eh,04bh,00fh,00fh,045h	; 7138  ....K..E....K..E
	defb 00fh,00fh,00fh,00fh,04bh,00fh,00fh,045h,00fh,00fh,00fh,00fh,04bh,005h,005h,045h	; 7148  ....K..E....K..E
	defb 005h,005h,005h,005h,04bh,005h,005h,045h,005h,005h,005h,005h,0ffh,004h,0dbh,070h	; 7158  ....K..E.......p
	defb 001h,0e3h,070h,004h,0dbh,070h,001h,0e3h,070h,001h,004h,071h,0feh,000h,000h,0d3h	; 7168  ..p..p..p..q....
	defb 08bh,045h,02bh,022h,027h,02bh,027h,022h,08bh,045h,02ah,022h,027h,02ah,027h,022h	; 7178  .E+"'+'".E*"'*'"
	defb 08bh,045h,029h,022h,026h,029h,026h,022h,08bh,045h,029h,022h,026h,029h,026h,022h	; 7188  .E)"&)&".E)"&)&"
	defb 0ffh,08bh,045h,022h,01fh,026h,022h,01fh,01bh,08bh,045h,022h,01dh,026h,022h,01dh	; 7198  ..E".&"...E".&".
	defb 01ah,0ffh,08bh,045h,022h,01fh,026h,022h,01fh,01bh,08bh,045h,022h,01fh,026h,022h	; 71a8  ...E".&"...E".&"
	defb 01fh,01bh,08bh,045h,024h,022h,024h,022h,029h,024h,08bh,045h,024h,022h,024h,021h	; 71b8  ...E$"$")$.E$"$!
	defb 029h,024h,0ffh,06fh,01fh,04bh,01fh,01dh,01dh,016h,018h,01ah,01bh,07bh,01ah,06fh	; 71c8  )$.o.K.......{.o
	defb 01fh,04bh,01fh,01dh,01dh,016h,07dh,047h,018h,04bh,021h,022h,045h,026h,022h,01fh	; 71d8  .K....}G.K!"E&".
	defb 022h,026h,022h,01fh,022h,029h,024h,02dh,024h,029h,024h,02dh,024h,0ffh,029h,022h	; 71e8  "&".")$-$)$-$.)"
	defb 026h,022h,0ffh,02bh,022h,027h,022h,0ffh,02dh,024h,029h,024h,0ffh,002h,077h,071h	; 71f8  &".+"'".-$)$..wq
	defb 002h,099h,071h,001h,0aah,071h,002h,077h,071h,002h,099h,071h,001h,0aah,071h,001h	; 7208  ..q..q.wq..q..q.
	defb 0cbh,071h,004h,0f6h,071h,004h,0fbh,071h,004h,000h,072h,0feh,000h,000h,0d4h,057h	; 7218  .q..q..q..r....W
	defb 024h,04bh,024h,024h,024h,026h,024h,022h,057h,026h,04bh,022h,07bh,022h,057h,024h	; 7228  $K$$$&$"W&K"{"W$
	defb 04bh,024h,024h,024h,026h,024h,045h,022h,024h,07dh,047h,026h,04bh,022h,024h,0ffh	; 7238  K$$$&$E"$}G&K"$.
	defb 04bh,026h,026h,026h,045h,024h,057h,026h,04bh,029h,045h,027h,026h,024h,0ffh,07bh	; 7248  K&&&E$W&K)E'&$.{
	defb 026h,057h,022h,04bh,01fh,051h,022h,07dh,04dh,024h,0ffh,06fh,02bh,04bh,02bh,029h	; 7258  &W"K.Q"}M$.o+K+)
	defb 029h,022h,024h,026h,027h,07bh,026h,06fh,02bh,04bh,02bh,029h,029h,022h,07dh,047h	; 7268  )"$&'{&o+K+))"}G
	defb 024h,04bh,02dh,02eh,02dh,063h,02bh,029h,045h,026h,024h,06fh,026h,08bh,057h,02dh	; 7278  $K-.-c+)E&$o&.W-
	defb 04bh,02eh,02dh,07bh,02bh,04bh,02dh,02eh,02bh,07dh,053h,029h,0ffh,001h,026h,072h	; 7288  K.-{+K-.+}S)..&r
	defb 002h,048h,072h,001h,057h,072h,001h,026h,072h,002h,048h,072h,001h,057h,072h,001h	; 7298  .Hr.Wr.&r.Hr.Wr.
	defb 063h,072h,0feh,000h,000h,0d3h,057h,009h,04bh,00eh,010h,08bh,008h,009h,010h,08bh	; 72a8  cr....W.K.......
	defb 012h,00eh,00bh,057h,009h,008h,0ffh,04bh,009h,015h,0ffh,04bh,009h,0afh,04bh,009h	; 72b8  ...W...K...K..K.
	defb 006h,004h,0a3h,04bh,004h,08bh,004h,097h,04bh,00bh,0afh,04bh,00bh,009h,006h,0a3h	; 72c8  ...K....K..K....
	defb 04bh,006h,08bh,006h,097h,0ffh,04bh,00eh,0afh,04bh,00eh,00bh,009h,0a3h,04bh,00eh	; 72d8  K.....K..K....K.
	defb 08bh,00eh,097h,04bh,00dh,0afh,04bh,00dh,00bh,008h,0a3h,04bh,00dh,08bh,00dh,097h	; 72e8  ...K..K....K....
	defb 0ffh,04bh,00eh,057h,00eh,04bh,00eh,04bh,00eh,057h,00eh,04bh,00eh,04bh,00eh,057h	; 72f8  .K.W.K.K.W.K.K.W
	defb 00eh,04bh,00eh,04bh,00eh,057h,00eh,04bh,00eh,04bh,00dh,057h,00dh,04bh,00dh,04bh	; 7308  .K.K.W.K.K.W.K.K
	defb 00dh,057h,00dh,04bh,00dh,04bh,00dh,057h,00dh,04bh,00dh,04bh,00dh,057h,00dh,04bh	; 7318  .W.K.K.W.K.K.W.K
	defb 00dh,00eh,01ah,00bh,017h,009h,015h,00bh,017h,00eh,01ah,00bh,017h,009h,015h,00bh	; 7328  ................
	defb 017h,00dh,019h,00bh,017h,009h,015h,00bh,017h,00dh,019h,00bh,017h,009h,015h,00bh	; 7338  ................
	defb 017h,00bh,017h,009h,015h,008h,014h,009h,015h,00bh,017h,009h,015h,008h,014h,009h	; 7348  ................
	defb 015h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 7358  ................
	defb 009h,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,063h,009h,04bh,00dh,08bh,063h,00dh	; 7368  .........c.K..c.
	defb 0ffh,04bh,006h,097h,04bh,006h,08bh,045h,006h,008h,009h,008h,006h,004h,04bh,006h	; 7378  .K..K..E......K.
	defb 097h,04bh,006h,08bh,045h,012h,014h,015h,014h,012h,010h,04bh,004h,097h,04bh,004h	; 7388  .K..E......K..K.
	defb 08bh,045h,004h,006h,008h,006h,004h,00bh,04bh,004h,097h,04bh,004h,08bh,045h,010h	; 7398  .E......K..K..E.
	defb 012h,014h,012h,010h,00bh,0ffh,04bh,00eh,097h,04bh,00eh,08bh,00eh,08bh,00eh,04bh	; 73a8  ......K..K.....K
	defb 00eh,097h,04bh,00eh,08bh,00eh,08bh,00eh,04bh,00dh,097h,04bh,00dh,08bh,00dh,08bh	; 73b8  ..K.....K..K....
	defb 00dh,04bh,00dh,097h,04bh,00dh,08bh,045h,00bh,008h,00dh,008h,00bh,008h,0ffh,04bh	; 73c8  .K..K..E.......K
	defb 00eh,097h,04bh,00eh,08bh,00eh,08bh,00eh,04bh,00eh,097h,04bh,00eh,08bh,00eh,08bh	; 73d8  ..K.....K..K....
	defb 00eh,04bh,00dh,097h,04bh,00dh,08bh,00dh,08bh,00dh,04bh,00dh,097h,04bh,00dh,08bh	; 73e8  .K..K.....K..K..
	defb 00dh,08bh,00dh,04bh,00eh,00eh,00eh,057h,00eh,04bh,00eh,00eh,00eh,04bh,00eh,00eh	; 73f8  ...K...W.K...K..
	defb 00eh,057h,00eh,04bh,00eh,00eh,00eh,04bh,006h,006h,006h,057h,006h,04bh,006h,006h	; 7408  .W.K...K...W.K..
	defb 006h,04bh,006h,006h,006h,057h,006h,04bh,006h,006h,006h,0ffh,002h,0adh,072h,010h	; 7418  .K...W.K......r.
	defb 0bfh,072h,001h,0c3h,072h,001h,0deh,072h,001h,0c3h,072h,001h,0f9h,072h,001h,079h	; 7428  .r..r..r..r..r.y
	defb 073h,001h,0aeh,073h,001h,079h,073h,001h,0d7h,073h,010h,0bfh,072h,001h,0c3h,072h	; 7438  s..s.ys..s..r..r
	defb 001h,0deh,072h,001h,0c3h,072h,001h,0f9h,072h,001h,079h,073h,001h,0aeh,073h,001h	; 7448  ..r..r..r.ys..s.
	defb 079h,073h,001h,0d7h,073h,0feh,000h,000h,0d3h,057h,015h,04bh,01ah,01ch,08bh,014h	; 7458  ys..s....W.K....
	defb 015h,01ch,08bh,01eh,01ah,017h,057h,015h,014h,0ffh,057h,025h,025h,08bh,026h,026h	; 7468  ......W...W%%.&&
	defb 028h,0a3h,04bh,028h,026h,028h,026h,025h,057h,028h,028h,08bh,026h,026h,025h,0a3h	; 7478  (.K(&(&%W((.&&%.
	defb 04bh,026h,025h,026h,025h,023h,0ffh,08bh,045h,015h,019h,04bh,01eh,01ch,08bh,045h	; 7488  K&%&%#..E..K...E
	defb 015h,019h,04bh,01ch,01ch,08bh,045h,015h,019h,04bh,01eh,01ch,08bh,045h,015h,019h	; 7498  ..K...E..K...E..
	defb 04bh,01ch,01ch,08bh,045h,012h,015h,04bh,01ch,01ah,08bh,045h,012h,015h,04bh,01ah	; 74a8  K...E..K...E..K.
	defb 01ah,08bh,045h,012h,015h,04bh,01ah,019h,08bh,045h,012h,015h,04bh,019h,019h,0ffh	; 74b8  ..E..K...E..K...
	defb 01ah,012h,015h,057h,01ch,01ah,04bh,015h,01ah,012h,015h,057h,01ch,01ah,04bh,015h	; 74c8  ...W..K....W..K.
	defb 019h,014h,017h,057h,01ch,019h,04bh,014h,045h,014h,017h,04bh,019h,01ch,019h,045h	; 74d8  ...W..K.E..K...E
	defb 014h,017h,04bh,019h,01ch,019h,0ffh,01ah,012h,015h,057h,01ch,01ah,04bh,015h,01ah	; 74e8  ..K.......W..K..
	defb 012h,015h,057h,01ch,01ah,04bh,015h,019h,014h,017h,057h,01ch,019h,04bh,014h,019h	; 74f8  ..W..K....W..K..
	defb 014h,017h,057h,01ch,019h,057h,015h,04bh,01ah,07dh,047h,01ah,08bh,01ah,021h,020h	; 7508  ..W..W.K.}G...!
	defb 021h,020h,01eh,01ch,051h,020h,020h,04bh,020h,051h,020h,01ch,07dh,053h,019h,08bh	; 7518  ! ..Q  K Q .}S..
	defb 057h,01eh,04bh,01ah,07dh,047h,01ah,04bh,01ah,021h,020h,057h,021h,01eh,04bh,01ch	; 7528  W.K.}G.K.! W!.K.
	defb 019h,057h,020h,04bh,020h,01eh,057h,01ch,04bh,019h,019h,057h,020h,04bh,020h,01eh	; 7538  .W K .W.K..W K .
	defb 057h,01ch,04bh,019h,019h,057h,020h,04bh,020h,01eh,057h,01ch,04bh,019h,019h,019h	; 7548  W.K..W K .W.K...
	defb 017h,019h,019h,019h,017h,019h,0ffh,051h,01eh,020h,04bh,019h,051h,01eh,05dh,020h	; 7558  .......Q. K.Q.]
	defb 08bh,01eh,020h,021h,023h,057h,021h,045h,020h,01eh,051h,01eh,01eh,07dh,053h,01ch	; 7568  .. !#W!E .Q..}S.
	defb 0bbh,04bh,026h,0ffh,051h,02ah,028h,04bh,026h,051h,026h,028h,04bh,02ah,06fh,02ah	; 7578  .K&.Q*(K&Q&(K*o*
	defb 08bh,02ah,028h,026h,063h,02ch,07bh,029h,045h,01dh,020h,04bh,021h,045h,020h,021h	; 7588  .*(&c,{)E. K!E !
	defb 04bh,023h,045h,025h,023h,021h,020h,01eh,01dh,01ah,019h,0ffh,051h,02ah,028h,04bh	; 7598  K#E%#! .....Q*(K
	defb 026h,051h,026h,028h,04bh,02ah,06fh,02ah,051h,02ah,02ch,04bh,026h,06fh,029h,051h	; 75a8  &Q&(K*o*Q*,K&o)Q
	defb 029h,02ch,04bh,025h,08bh,025h,023h,025h,045h,020h,021h,04bh,023h,045h,01dh,01eh	; 75b8  ),K%.%#%E !K#E..
	defb 04bh,020h,057h,020h,04bh,020h,01ch,01eh,057h,01eh,04bh,01ah,057h,020h,04bh,020h	; 75c8  K W K ..W.K.W K
	defb 01ch,01eh,057h,01eh,04bh,01ah,057h,020h,04bh,020h,01ch,022h,057h,022h,04bh,01eh	; 75d8  ..W.K.W K ."W"K.
	defb 057h,020h,04bh,020h,01ch,022h,057h,022h,04bh,01eh,0ffh,002h,060h,074h,001h,072h	; 75e8  W K ."W"K...`t.r
	defb 074h,001h,08fh,074h,001h,0c8h,074h,001h,08fh,074h,001h,0efh,074h,001h,05fh,075h	; 75f8  t..t..t..t..t._u
	defb 001h,07ch,075h,001h,05fh,075h,001h,0a4h,075h,001h,072h,074h,001h,08fh,074h,001h	; 7608  .|u._u..u.rt..t.
	defb 0c8h,074h,001h,08fh,074h,001h,0efh,074h,001h,05fh,075h,001h,07ch,075h,001h,05fh	; 7618  .t..t..t._u.|u._
	defb 075h,001h,0a4h,075h,0feh,000h,000h,0d7h,057h,015h,04bh,01ah,01ch,08bh,014h,015h	; 7628  u..u....W.K.....
	defb 01ch,08bh,01eh,01ah,017h,057h,015h,014h,0ffh,057h,028h,028h,08bh,02ah,02ah,02bh	; 7638  .....W...W((.**+
	defb 0a3h,04bh,02bh,02ah,02bh,02ah,028h,057h,02bh,02bh,08bh,02ah,02ah,028h,0a3h,04bh	; 7648  .K+*+*(W++.**(.K
	defb 02bh,02ah,02bh,02ah,028h,0ffh,0d4h,0a3h,057h,028h,04bh,025h,028h,025h,028h,057h	; 7658  +*+*(...W(K%(%(W
	defb 02ah,028h,0a3h,0a3h,057h,02ah,04bh,02ah,028h,026h,025h,057h,023h,021h,0a3h,0ffh	; 7668  *(..W*K*(&%W#!..
	defb 097h,02ah,02ah,025h,028h,04bh,02ah,057h,028h,04bh,025h,023h,021h,051h,023h,025h	; 7678  .**%(K*W(K%#!Q#%
	defb 057h,025h,0a3h,045h,020h,023h,04bh,025h,028h,025h,045h,020h,023h,04bh,025h,028h	; 7688  W%.E #K%(%E #K%(
	defb 025h,0ffh,097h,02ah,02ah,025h,028h,04bh,02ah,057h,028h,04bh,025h,023h,021h,051h	; 7698  %..**%(K*W(K%#!Q
	defb 028h,025h,057h,025h,0a3h,08bh,02ch,02ch,02ch,02ch,02ah,02ch,057h,02dh,04bh,026h	; 76a8  (%W%..,,,,*,W-K&
	defb 07dh,047h,026h,08bh,026h,02dh,02ch,02dh,02ch,02ah,028h,051h,02ch,02ch,04bh,02ch	; 76b8  }G&.&-,-,*(Q,,K,
	defb 051h,02ch,028h,07dh,053h,025h,08bh,057h,02ah,04bh,026h,07dh,047h,026h,04bh,026h	; 76c8  Q,(}S%.W*K&}G&K&
	defb 02dh,02ch,057h,02dh,02ah,04bh,028h,057h,02ch,04bh,025h,07bh,028h,0bbh,04bh,02fh	; 76d8  -,W-*K(W,K%{(.K/
	defb 02dh,02fh,057h,02ch,04bh,025h,06fh,028h,045h,020h,023h,04bh,025h,025h,023h,025h	; 76e8  -/W,K%o(E #K%%#%
	defb 025h,025h,023h,025h,0ffh,051h,02ah,02ch,04bh,025h,051h,02ah,05dh,02ch,08bh,02ah	; 76f8  %%#%.Q*,K%Q*],.*
	defb 02ch,02dh,02fh,057h,02dh,045h,02ch,02ah,051h,02ah,02ah,07dh,053h,028h,0bbh,04bh	; 7708  ,-/W-E,*Q**}S(.K
	defb 02ah,0ffh,051h,02dh,02ch,04bh,02ah,051h,02ah,02ch,04bh,02dh,06fh,02dh,08bh,02dh	; 7718  *.Q-,K*Q*,K-o-.-
	defb 02ch,02ah,063h,02fh,07bh,02ch,045h,01dh,020h,04bh,021h,045h,020h,021h,04bh,023h	; 7728  ,*c/{,E. K!E !K#
	defb 045h,025h,023h,021h,020h,01eh,01dh,01ah,019h,0ffh,051h,02dh,02ch,04bh,02ah,051h	; 7738  E%#! .....Q-,K*Q
	defb 02ah,02ch,04bh,02dh,06fh,02dh,051h,02dh,02fh,04bh,02ah,06fh,02ch,051h,02ch,02fh	; 7748  *,K-o-Q-/K*o,Q,/
	defb 04bh,029h,08bh,025h,023h,025h,045h,020h,021h,04bh,023h,045h,01dh,01eh,04bh,020h	; 7758  K).%#%E !K#E..K
	defb 063h,02ch,07dh,05fh,02dh,0bbh,063h,02ch,07dh,05fh,02ah,0bbh,0ffh,002h,02fh,076h	; 7768  c,}_-.c,}_*.../v
	defb 001h,041h,076h,001h,05eh,076h,001h,078h,076h,001h,05eh,076h,001h,09ah,076h,001h	; 7778  .Av.^v.xv.^v..v.
	defb 0fdh,076h,001h,01ah,077h,001h,0fdh,076h,001h,042h,077h,001h,041h,076h,001h,05eh	; 7788  .v..w..v.Bw.Av.^
	defb 076h,001h,078h,076h,001h,05eh,076h,001h,09ah,076h,001h,0fdh,076h,001h,01ah,077h	; 7798  v.xv.^v..v..v..w
	defb 001h,0fdh,076h,001h,042h,077h,0feh,000h,000h,0d3h,063h,00ch,00fh,057h,011h,063h	; 77a8  ..v.Bw....c..W.c
	defb 00fh,04bh,00ch,0afh,0ffh,063h,00ch,00fh,057h,011h,063h,00fh,04bh,00ch,097h,045h	; 77b8  .K...c..W.c.K..E
	defb 013h,011h,00fh,00ch,0ffh,04bh,00ch,0ffh,04bh,00ch,00ch,00ch,00ch,00fh,057h,011h	; 77c8  .....K..K.....W.
	defb 04bh,00ch,04bh,00ch,00ch,00ch,00ch,00fh,057h,011h,04bh,00ah,0ffh,003h,0b1h,077h	; 77d8  K.K.....W.K....w
	defb 001h,0bdh,077h,020h,0cdh,077h,004h,0d0h,077h,0feh,000h,000h,0d3h,063h,018h,01bh	; 77e8  ..w .w..w....c..
	defb 057h,01dh,063h,01bh,04bh,018h,0afh,0ffh,063h,018h,01bh,057h,01dh,063h,01bh,04bh	; 77f8  W.c.K...c..W.c.K
	defb 018h,097h,045h,01fh,01dh,01bh,018h,0ffh,063h,01fh,04bh,01dh,097h,063h,01bh,04bh	; 7808  ..E.....c.K..c.K
	defb 01ah,097h,04bh,018h,018h,045h,018h,01ah,04bh,01bh,0ffh,01bh,01bh,01fh,01bh,01dh	; 7818  ..K..E..K.......
	defb 01bh,01ah,01bh,01bh,01bh,01fh,01bh,01dh,01bh,045h,018h,01ah,04bh,01bh,0ffh,003h	; 7828  .........E..K...
	defb 0f4h,077h,001h,000h,078h,002h,010h,078h,004h,023h,078h,0feh,000h,000h,0d4h,07eh	; 7838  .w..x..x.#x....~
	defb 063h,018h,01bh,057h,01dh,063h,01bh,04bh,018h,0afh,0ffh,063h,018h,01bh,057h,01dh	; 7848  c..W.c.K...c..W.
	defb 063h,01bh,04bh,018h,097h,045h,01fh,01dh,01bh,018h,0ffh,063h,022h,04bh,021h,097h	; 7858  c.K..E.....c"K!.
	defb 063h,01fh,04bh,01dh,097h,04bh,01bh,01bh,045h,01bh,01dh,04bh,01fh,0ffh,07fh,057h	; 7868  c.K..K..E..K...W
	defb 01bh,04bh,018h,06fh,01dh,04bh,018h,057h,01bh,04bh,018h,07bh,01dh,0ffh,003h,046h	; 7878  .K.o.K.W.K.{...F
	defb 078h,001h,053h,078h,002h,063h,078h,004h,076h,078h,0feh,000h,000h,0bdh,05fh,0bdh	; 7888  x.Sx.cx.vx...._.
	defb 05fh,0ffh,001h,095h,078h,0ffh,000h,000h,0d6h,07fh,063h,018h,01bh,057h,01dh,063h	; 7898  _...x.....c..W.c
	defb 01bh,04bh,018h,0afh,07eh,0ffh,001h,0a0h,078h,0ffh,000h,000h,0d6h,063h,018h,01bh	; 78a8  .K..~...x....c..
	defb 057h,01dh,063h,01bh,04bh,018h,0afh,0ffh,001h,0b4h,078h,0ffh,000h,000h,0d2h,07fh	; 78b8  W.c.K.....x.....
	defb 044h,000h,080h,044h,001h,080h,0a3h,07eh,0ffh,001h,0c6h,078h,0feh,000h,000h,0d2h	; 78c8  D..D...~...x....
	defb 044h,000h,080h,044h,001h,080h,0a3h,0ffh,001h,0d7h,078h,0feh,000h,000h,0bdh,05fh	; 78d8  D..D......x...._
	defb 0ffh,0c8h,0e6h,078h,0feh,000h,000h	; 78e8

; ----------------------------------------------------------------------
; DATOS t_musicas: Donde empieza cada canal de cada musica
;   0x78ef..0x793d  (78 bytes)
DATA_t_musicas:
	defb 0b8h,066h,0f8h,066h,049h,067h	; 78ef
	defb 0e5h,067h,099h,068h,03ah,069h	; 78f5
	defb 0a4h,069h,006h,06ah,0b4h,06ah	; 78fb
	defb 037h,06bh,0c7h,06bh,05ch,06ch	; 7901
	defb 089h,06ch,0b3h,06ch,0ddh,06ch	; 7907
	defb 055h,06dh,0fbh,06dh,0beh,06eh	; 790d
	defb 077h,06fh,02dh,070h,0c9h,070h	; 7913
	defb 065h,071h,005h,072h,095h,072h	; 7919
	defb 024h,074h,0f3h,075h,075h,077h	; 791f
	defb 0e5h,077h,037h,078h,086h,078h	; 7925
	defb 09ah,078h,0aeh,078h,0c0h,078h	; 792b
	defb 09ah,078h,0d1h,078h,0e0h,078h	; 7931
	defb 0e9h,078h,0e9h,078h,0e9h,078h	; 7937

; ----------------------------------------------------------------------
; DATOS t_velocidad: La velocidad y el compas de cada musica
;   0x793d..0x794a  (13 bytes)
DATA_t_velocidad:
	defb 011h,011h,011h,015h,014h,011h,013h,015h,011h,012h,012h,016h,011h	; 793d  .............

; ----------------------------------------------------------------------
; DATOS t_sonidos: Los veinte sonidos: ruido o tono, y un byte por paso
;   0x794a..0x7a2c  (226 bytes)
DATA_t_sonidos:
	defb 003h,08eh,0ffh,010h,0dbh,0dch,0ffh,010h,0fch,0bdh,07eh,0fbh,0bch,07dh,0fah,0bbh	; 794a  ..........~..}..
	defb 07ch,0f9h,0bah,07bh,0f8h,0b9h,07ah,0f7h,0b8h,079h,0ffh,010h,0ceh,0ach,0cah,0f8h	; 795a  |..{..z..y......
	defb 0ffh,000h,0ddh,0adh,07dh,0dch,0ach,07ch,0dbh,0abh,07bh,0dah,0aah,07ah,0d8h,0a8h	; 796a  ....}..|..{..z..
	defb 078h,0ffh,001h,00dh,01dh,02dh,03ch,04bh,05ah,069h,078h,0ffh,002h,00ch,01dh,03dh	; 797a  x....-<KZix....=
	defb 05ch,07bh,0ffh,010h,08ch,08dh,0ffh,000h,09dh,08dh,07dh,09ch,08ch,07ch,0ffh,010h	; 798a  \{........}..|..
	defb 08dh,0feh,0ffh,000h,05dh,04dh,03dh,0ffh,010h,08ah,0dfh,0fdh,0fch,0fbh,0fah,0f9h	; 799a  ....]M=.........
	defb 0f8h,0ffh,000h,02ch,01ch,02ch,01ch,0fdh,0dch,0eah,0c9h,0d6h,0b5h,028h,009h,018h	; 79aa  ...,.,.......(..
	defb 007h,006h,015h,004h,013h,0ffh,000h,03ch,02ch,03ch,02ch,01bh,02ah,019h,008h,017h	; 79ba  .......<,<,.*...
	defb 006h,0ffh,00ah,08ah,08bh,080h,02ah,02bh,020h,088h,088h,080h,026h,026h,020h,020h	; 79ca  ......*+ ...&&
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0ffh,000h,06dh	; 79da               ..m
	defb 05dh,04dh,03dh,0ffh,000h,03dh,02dh,03ch,02ch,01bh,02bh,01ah,02ah,019h,009h,018h	; 79ea  ]M=..=-<,.+.*...
	defb 008h,017h,007h,0ffh,010h,0dfh,0fah,0deh,0f9h,0ddh,0f8h,0dch,0f7h,0ffh,000h,01fh	; 79fa  ................
	defb 01fh,01eh,01eh,01dh,01dh,01ch,01ch,01ch,01bh,01bh,01bh,01ah,01ah,019h,019h,018h	; 7a0a  ................
	defb 017h,016h,0ffh,000h,09dh,08dh,099h,089h,0ffh,005h,09dh,090h,08dh,090h,099h,090h	; 7a1a  ................
	defb 089h,0ffh	; 7a2a

; ----------------------------------------------------------------------
; DATOS t_sonido_donde: Donde empieza cada uno
;   0x7a2c..0x7a56  (42 bytes)
DATA_t_sonido_donde:
	defb 04ah,079h	; 7a2c
	defb 04ah,079h	; 7a2e
	defb 04dh,079h	; 7a30
	defb 0a2h,079h	; 7a32
	defb 023h,07ah	; 7a34
	defb 08dh,079h	; 7a36
	defb 09dh,079h	; 7a38
	defb 06bh,079h	; 7a3a
	defb 051h,079h	; 7a3c
	defb 07ch,079h	; 7a3e
	defb 065h,079h	; 7a40
	defb 086h,079h	; 7a42
	defb 01dh,07ah	; 7a44
	defb 091h,079h	; 7a46
	defb 0ach,079h	; 7a48
	defb 0c0h,079h	; 7a4a
	defb 0cch,079h	; 7a4c
	defb 0e8h,079h	; 7a4e
	defb 0eeh,079h	; 7a50
	defb 0feh,079h	; 7a52
	defb 008h,07ah	; 7a54

; ======================================================================
; CODIGO 0x7a56..0x7a59  (3 bytes)
; ======================================================================


copia_12:		; LDIR
	ldir		;7a56
	ret			;7a58

; ----------------------------------------------------------------------
; DATOS copia_atras_12: LDDR: no la llama nadie
;   0x7a59..0x7a5c  (3 bytes)
DATA_copia_atras_12:
	defb 0edh,0b8h,0c9h	; 7a59

; ======================================================================
; CODIGO 0x7a5c..0x7a69  (13 bytes)
; ======================================================================


borra_ram_12:		; DE bytes desde HL con C
	ld (hl),c			;7a5c
	ld b,d			;7a5d
	ld c,e			;7a5e
	ld e,l			;7a5f   ; DE = HL
	ld d,h			;7a60
	inc de			;7a61
	dec bc			;7a62
	ld a,c			;7a63
	or b			;7a64
	ret z			;7a65
	ldir		;7a66
	ret			;7a68

; ----------------------------------------------------------------------
; DATOS sobras_arranque_12: Restos: la cabecera de un cartucho y la misma
;   biblioteca de arranque del banco 0, montada para otra direccion
;   0x7a69..0x7bc6  (349 bytes)
DATA_sobras_arranque_12:
	defb 041h,042h,079h,07ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a69  AByz............
	defb 0f3h,031h,080h,0f3h,0c3h,080h,07ah,0cdh,086h,07ah,0c3h,000h,000h,0f3h,0cdh,038h	; 7a79  .1....z..z.....8
	defb 001h,00fh,00fh,0e6h,003h,04fh,006h,000h,021h,0c1h,0fch,009h,0b6h,0f2h,0a2h,07ah	; 7a89  .....O..!......z
	defb 04fh,023h,023h,023h,023h,07eh,0e6h,00ch,0b1h,032h,055h,0c0h,0f5h,021h,000h,080h	; 7a99  O####~...2U..!..
	defb 0cdh,024h,000h,03eh,000h,032h,057h,0c0h,021h,09fh,0fdh,03eh,0f7h,0f3h,077h,0f1h	; 7aa9  .$.>.2W.!..>..w.
	defb 023h,077h,011h,0edh,07bh,023h,073h,023h,072h,023h,03eh,0c9h,077h,03eh,001h,032h	; 7ab9  #w..{#s#r#>.w>.2
	defb 000h,068h,03ch,032h,000h,070h,03ch,032h,000h,078h,0fbh,0c9h,0e3h,0e3h,0c9h,021h	; 7ac9  .h<2.p<2.x.....!
	defb 0e9h,0f3h,077h,07bh,021h,0eah,0f3h,077h,079h,021h,0ebh,0f3h,077h,03eh,002h,0cdh	; 7ad9  ..w{!..wy!..w>..
	defb 062h,000h,0cdh,003h,07bh,0c9h,021h,0e9h,0f3h,077h,07bh,021h,0eah,0f3h,077h,079h	; 7ae9  b...{.!..w{!..wy
	defb 021h,0ebh,0f3h,077h,03eh,008h,0cdh,062h,000h,0c9h,0cdh,03bh,000h,021h,0afh,0fch	; 7af9  !..w>..b.....!..
	defb 03eh,002h,077h,0cdh,069h,000h,03eh,002h,0cdh,05fh,000h,0cdh,072h,000h,0cdh,07eh	; 7b09  >.w.i.>.._..r..~
	defb 000h,0cdh,0c3h,000h,0c9h,0f3h,07dh,0d3h,099h,07ch,0d3h,099h,0cdh,0d5h,07ah,0dbh	; 7b19  ......}..|....z.
	defb 098h,0fbh,0c9h,0f3h,07dh,0d3h,099h,07ch,0c6h,040h,0d3h,099h,0cdh,0d5h,07ah,07bh	; 7b29  ....}..|.@....z{
	defb 0d3h,098h,0fbh,0c9h,0f3h,07dh,0d3h,099h,07ch,0c6h,040h,0d3h,099h,0cdh,0d5h,07ah	; 7b39  .....}..|.@....z
	defb 079h,0d3h,098h,01bh,07ah,0b3h,0c2h,049h,07bh,0fbh,0c9h,0f3h,07bh,0d3h,099h,07ah	; 7b49  y...z..I{...{..z
	defb 0c6h,040h,0d3h,099h,0cdh,0d5h,07ah,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,060h	; 7b59  .@....z~..#.x..`
	defb 07bh,0fbh,0c9h,0f3h,07dh,0d3h,099h,07ch,0d3h,099h,0cdh,0d5h,07ah,0dbh,098h,012h	; 7b69  {...}..|....z...
	defb 013h,00bh,078h,0b1h,0c2h,076h,07bh,0fbh,0c9h,03eh,002h,0cdh,0d5h,000h,0b7h,0c0h	; 7b79  ..x..v{..>......
	defb 03eh,001h,0cdh,0d5h,000h,0b7h,0c0h,03eh,000h,0cdh,0d5h,000h,0c9h,006h,002h,078h	; 7b89  >......>.......x
	defb 0c5h,0cdh,0d5h,000h,0c1h,0b7h,0c0h,005h,0d8h,018h,0f4h,03eh,002h,0cdh,0d8h,000h	; 7b99  ...........>....
	defb 0b7h,0c0h,03eh,001h,0cdh,0d8h,000h,0b7h,0c0h,03eh,000h,0cdh,0d8h,000h,0c9h,006h	; 7ba9  ..>......>......
	defb 002h,078h,0c5h,0cdh,0d8h,000h,0c1h,0b7h,0c0h,005h,0d8h,018h,0f4h	; 7bb9  .x...........

; ======================================================================
; CODIGO 0x7bc6..0x7bcf  (9 bytes)
; ======================================================================


calla_12:		; GICINI
	jp 00090h		;7bc6   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | GICINI
escribe_psg_12:		; WRTPSG
	jp 00093h		;7bc9   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
lee_psg_12:		; RDPSG
	jp 00096h		;7bcc   ; BIOS RDPSG - Reads value from PSG-register | RDPSG

; ----------------------------------------------------------------------
; DATOS sobras_biblioteca_12: Lo que queda de esa biblioteca: no la llama
;   nadie
;   0x7bcf..0x7c4d  (126 bytes)
DATA_sobras_biblioteca_12:
	defb 0f3h,0c5h,0cdh,093h,000h,0f3h,0c1h,079h,0cdh,096h,000h,0fbh,0c9h,0c3h,041h,001h	; 7bcf  .......y......A.
	defb 0afh,05fh,0cdh,09ch,000h,07bh,0c8h,0cdh,09fh,000h,018h,0f5h,0c9h,0c9h,0c3h,000h	; 7bdf  ._...{..........
	defb 000h,0fbh,0c9h,0f3h,0c9h,0f3h,0d3h,099h,03eh,090h,0d3h,099h,07bh,0d3h,09ah,079h	; 7bef  ........>...{..y
	defb 0d3h,09ah,0fbh,0c9h,0f3h,0d3h,099h,07bh,0c6h,080h,0d3h,099h,0fbh,0c9h,0cdh,05fh	; 7bff  .......{......._
	defb 000h,0c9h,0edh,04bh,059h,0c0h,0edh,05fh,081h,080h,048h,047h,0edh,043h,059h,0c0h	; 7c0f  ...KY.._..HG.CY.
	defb 0c9h,03eh,001h,032h,057h,0c0h,03ah,056h,0c0h,021h,000h,080h,0c3h,024h,000h,03ah	; 7c1f  .>.2W.:V.!...$.:
	defb 055h,0c0h,021h,000h,080h,0cdh,024h,000h,03eh,000h,032h,057h,0c0h,0fbh,0c9h,021h	; 7c2f  U.!...$.>.2W...!
	defb 000h,080h,0c3h,024h,000h,0ebh,0c3h,00ch,000h,0ebh,059h,0c3h,014h,000h	; 7c3f  ...$......Y...

; ----------------------------------------------------------------------
; DATOS hueco_12: Ceros hasta el final del banco
;   0x7c4d..0x8000  (947 bytes)
DATA_hueco_12:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ccd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ced  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cfd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dcd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ddd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ded  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dfd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ead  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ebd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ecd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7edd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7efd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fcd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fed  ................
	defb 000h,000h,000h	; 7ffd
