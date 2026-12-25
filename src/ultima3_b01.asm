; ==========================================================================
; Ultima - Kyoufu no Exodus - Pony Canyon - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 01
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS cruza_banco_1: Ultimo byte de `ld (EA39),hl`, que empieza en b00:5FFE
;   0x6000..0x6001  (1 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 1: siempre en 0x6000. Sitios, partidas guardadas, biblioteca de C, letras, grupo, menus y colores =====
; ----------------------------------------------------------------------
DATA_cruza_banco_1:
	defb 0eah	; 6000

; ======================================================================
; CODIGO 0x6001..0x6145  (324 bytes)
; ======================================================================


pon_letras_0_colores:		; Sigue pon_letras_0: los colores, y las letras que se mueven
	pop hl			;6001
	call 04461h		;6002   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	ld hl,(0ea3bh)		;6005   ; 0xEA3B cuanto miden los colores
	ld c,l			;6008   ; BC = HL
	ld b,h			;6009
	push bc			;600a
	ld hl,(0ea37h)		;600b   ; 0xEA37 puntero a los dibujos
	push hl			;600e
	ld hl,(0ea39h)		;600f   ; 0xEA39 cuanto miden
	ld c,l			;6012   ; BC = HL
	ld b,h			;6013
	pop hl			;6014
	add hl,bc			;6015
	ld de,02000h		;6016
	pop bc			;6019
	push hl			;601a
	push bc			;601b
	call 04461h		;601c   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	pop bc			;601f
	pop hl			;6020
	ld de,02800h		;6021
	push hl			;6024
	push bc			;6025
	call 04461h		;6026   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	pop bc			;6029
	pop hl			;602a
	ld de,03000h		;602b
	call 04461h		;602e   ; el bloque de las que se mueven, primer cuadro
	ld hl,(0a002h)		;6031   ; 32 letras desde la 8Ch
	ld de,00460h		;6034
	ld c,040h		;6037
	push hl			;6039
	call 04392h		;603a   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;603d
	ld de,00c60h		;603e
	ld c,040h		;6041
	push hl			;6043
	call 04392h		;6044   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6047
	ld de,01460h		;6048
	ld c,040h		;604b
	push hl			;604d
	call 04392h		;604e   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6051
	ld bc,00040h		;6052   ; desde la A0h
	add hl,bc			;6055
	ld de,00500h		;6056
	ld c,0a0h		;6059
	push hl			;605b
	call 04392h		;605c   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;605f
	ld de,00d00h		;6060
	ld c,0a0h		;6063
	push hl			;6065
	call 04392h		;6066   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6069
	ld de,01500h		;606a
	ld c,0a0h		;606d
	push hl			;606f
	call 04392h		;6070   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6073   ; desde la C0h
	ld bc,000a0h		;6074
	add hl,bc			;6077
	ld de,00600h		;6078
	ld c,0a0h		;607b
	push hl			;607d
	call 04392h		;607e   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6081
	ld de,00e00h		;6082
	ld c,0a0h		;6085
	push hl			;6087
	call 04392h		;6088   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;608b
	ld de,01600h		;608c
	ld c,0a0h		;608f   ; desde la E0h
	push hl			;6091
	call 04392h		;6092   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6095
	ld bc,000a0h		;6096
	add hl,bc			;6099
	ld de,00700h		;609a
	ld c,0a0h		;609d
	push hl			;609f
	call 04392h		;60a0   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;60a3
	ld de,00f00h		;60a4
	ld c,0a0h		;60a7
	push hl			;60a9
	call 04392h		;60aa   ; y sus colores
	pop hl			;60ad
	ld de,01700h		;60ae
	ld c,0a0h		;60b1
	push hl			;60b3
	call 04392h		;60b4   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;60b7
	ld bc,000a0h		;60b8
	add hl,bc			;60bb
	ld de,02460h		;60bc
	ld c,040h		;60bf
	push hl			;60c1
	call 04392h		;60c2   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;60c5
	ld de,02c60h		;60c6
	ld c,040h		;60c9
	push hl			;60cb
	call 04392h		;60cc   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;60cf
	ld de,03460h		;60d0
	ld c,040h		;60d3
	push hl			;60d5
	call 04392h		;60d6   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;60d9
	ld bc,00040h		;60da
	add hl,bc			;60dd
	ld de,02500h		;60de
	ld c,0a0h		;60e1
	push hl			;60e3
	call 04392h		;60e4   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;60e7
	ld de,02d00h		;60e8
	ld c,0a0h		;60eb
	push hl			;60ed
	call 04392h		;60ee   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;60f1
	ld de,03500h		;60f2
	ld c,0a0h		;60f5
	push hl			;60f7
	call 04392h		;60f8   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;60fb
	ld bc,000a0h		;60fc
	add hl,bc			;60ff
	ld de,02600h		;6100
	ld c,0a0h		;6103
	push hl			;6105
	call 04392h		;6106   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6109
	ld de,02e00h		;610a
	ld c,0a0h		;610d
	push hl			;610f
	call 04392h		;6110   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6113
	ld de,03600h		;6114
	ld c,0a0h		;6117
	push hl			;6119
	call 04392h		;611a   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;611d
	ld bc,000a0h		;611e
	add hl,bc			;6121
	ld de,02700h		;6122
	ld c,0a0h		;6125
	push hl			;6127
	call 04392h		;6128   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;612b
	ld de,02f00h		;612c
	ld c,0a0h		;612f
	push hl			;6131
	call 04392h		;6132   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop hl			;6135
	ld de,03700h		;6136
	ld c,0a0h		;6139
	call 04392h		;613b   ; a_vram_corto: C bytes de HL a la VRAM en DE
	ld a,(0e2b6h)		;613e   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;6141
	ret			;6144

; ----------------------------------------------------------------------
; DATOS t_letras_desde: Desde que letra se cargan los juegos parciales
;   0x6145..0x614b  (6 bytes)
DATA_t_letras_desde:
	defb 020h,000h,000h,020h,020h,020h	; 6145

; ======================================================================
; CODIGO 0x614b..0x6222  (215 bytes)
; ======================================================================


pon_letras_parte:		; Cambia solo una parte del juego de letras: los calabozos, las fuentes, las marcas
	push af			;614b
	ld a,00ah		;614c
	ld (07800h),a		;614e   ; el banco 0A
	pop af			;6151
	ld l,a			;6152
	ld h,000h		;6153   ; el indice, en 16 bits
	add hl,hl			;6155   ; x2: dos bytes por entrada
	ld bc,0a000h		;6156
	add hl,bc			;6159   ; su bloque
	push af			;615a
	ld a,(hl)			;615b   ; la palabra a la que apunta
	inc hl			;615c
	ld h,(hl)			;615d
	ld l,a			;615e   ; en HL
	push hl			;615f
	ld c,(hl)			;6160   ; la palabra, en BC
	inc hl			;6161
	ld b,(hl)			;6162
	pop hl			;6163   ; lo que miden los dibujos
	inc hl			;6164
	inc hl			;6165
	ld (0ea3dh),hl		;6166   ; 0xEA3D puntero a lo comprimido
	push hl			;6169
	ld l,c			;616a   ; HL = BC
	ld h,b			;616b
	ld (0ea41h),hl		;616c   ; 0xEA41 cuanto miden los dibujos
	pop hl			;616f   ; y los colores
	ld c,(hl)			;6170   ; la palabra, en BC
	inc hl			;6171
	ld b,(hl)			;6172
	pop af			;6173
	sub 003h		;6174
	ld l,a			;6176
	ld h,000h		;6177   ; el indice, en 16 bits
	push bc			;6179
	ld bc,06145h		;617a   ; tabla t_letras_desde
	add hl,bc			;617d   ; desde que letra
	ld l,(hl)			;617e
	ld h,000h		;617f   ; el indice, en 16 bits
	add hl,hl			;6181   ; x2
	add hl,hl			;6182   ; x4
	add hl,hl			;6183   ; x8
	push hl			;6184
	ld hl,(0ea41h)		;6185   ; 0xEA41 cuanto miden los dibujos
	ld c,l			;6188   ; BC = HL
	ld b,h			;6189
	pop hl			;618a
	ld e,l			;618b   ; DE = HL
	ld d,h			;618c
	ld (0ea3fh),hl		;618d   ; 0xEA3F sitio en la VRAM
	ld hl,(0ea3dh)		;6190   ; 0xEA3D puntero a lo comprimido
	inc hl			;6193
	inc hl			;6194
	ld (0ea3dh),hl		;6195   ; 0xEA3D puntero a lo comprimido
	push bc			;6198   ; el primer tercio
	call 04461h		;6199   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	pop bc			;619c
	push bc			;619d
	ld hl,(0ea3fh)		;619e   ; 0xEA3F sitio en la VRAM
	ld (0ea3fh),hl		;61a1   ; 0xEA3F sitio en la VRAM
	ld bc,00800h		;61a4
	add hl,bc			;61a7
	ex de,hl			;61a8
	ld hl,(0ea3dh)		;61a9   ; 0xEA3D puntero a lo comprimido
	pop bc			;61ac
	ld (0ea3dh),hl		;61ad   ; 0xEA3D puntero a lo comprimido
	push bc			;61b0
	call 04461h		;61b1   ; el segundo
	pop bc			;61b4
	push bc			;61b5
	ld hl,(0ea3fh)		;61b6   ; 0xEA3F sitio en la VRAM
	ld (0ea3fh),hl		;61b9   ; 0xEA3F sitio en la VRAM
	ld bc,01000h		;61bc
	add hl,bc			;61bf
	ex de,hl			;61c0
	ld hl,(0ea3dh)		;61c1   ; 0xEA3D puntero a lo comprimido
	pop bc			;61c4
	ld (0ea3dh),hl		;61c5   ; 0xEA3D puntero a lo comprimido
	push hl			;61c8
	ld l,c			;61c9   ; HL = BC
	ld h,b			;61ca
	ld (0ea41h),hl		;61cb   ; el tercero
	pop hl			;61ce
	call 04461h		;61cf   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	pop bc			;61d2
	push bc			;61d3
	ld hl,(0ea3fh)		;61d4   ; 0xEA3F sitio en la VRAM
	ld (0ea3fh),hl		;61d7   ; 0xEA3F sitio en la VRAM
	ld bc,02000h		;61da
	add hl,bc			;61dd
	ex de,hl			;61de
	ld hl,(0ea3dh)		;61df   ; 0xEA3D puntero a lo comprimido
	push hl			;61e2
	ld hl,(0ea41h)		;61e3   ; 0xEA41 cuanto miden los dibujos
	ld c,l			;61e6   ; BC = HL
	ld b,h			;61e7
	pop hl			;61e8
	add hl,bc			;61e9
	pop bc			;61ea
	ld (0ea3dh),hl		;61eb   ; 0xEA3D puntero a lo comprimido
	push bc			;61ee
	call 04461h		;61ef   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	pop bc			;61f2
	push bc			;61f3   ; y los colores, en los tres
	ld hl,(0ea3fh)		;61f4   ; 0xEA3F sitio en la VRAM
	ld (0ea3fh),hl		;61f7   ; 0xEA3F sitio en la VRAM
	ld bc,02800h		;61fa
	add hl,bc			;61fd
	ex de,hl			;61fe
	ld hl,(0ea3dh)		;61ff   ; 0xEA3D puntero a lo comprimido
	pop bc			;6202
	ld (0ea3dh),hl		;6203   ; 0xEA3D puntero a lo comprimido
	push bc			;6206
	call 04461h		;6207   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	pop bc			;620a
	push bc			;620b
	ld hl,(0ea3fh)		;620c   ; 0xEA3F sitio en la VRAM
	ld bc,03000h		;620f
	add hl,bc			;6212
	ex de,hl			;6213
	ld hl,(0ea3dh)		;6214   ; 0xEA3D puntero a lo comprimido
	pop bc			;6217
	call 04461h		;6218   ; descomprime_vram: BC bytes comprimidos en HL a la VRAM en DE
	ld a,(0e2b6h)		;621b   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;621e
	ret			;6221

; ----------------------------------------------------------------------
; DATOS t_lugares: Los 27 lugares, cinco bytes cada uno: banco, numero en ese
;   banco, si da la vuelta, por donde se entra y musica
;   0x6222..0x62a9  (135 bytes)
DATA_t_lugares:
	defb 004h,000h,000h,001h,00ah,004h,001h,000h,002h,007h,004h,002h,000h,000h,004h,004h	; 6222  ................
	defb 003h,000h,002h,007h,005h,000h,000h,002h,007h,005h,001h,000h,001h,008h,005h,002h	; 6232  ................
	defb 000h,001h,00ah,005h,003h,000h,002h,007h,006h,000h,000h,002h,007h,006h,001h,000h	; 6242  ................
	defb 002h,007h,006h,002h,001h,000h,003h,006h,003h,000h,002h,007h,007h,000h,000h,000h	; 6252  ................
	defb 004h,007h,001h,000h,002h,007h,007h,002h,000h,002h,007h,007h,003h,000h,002h,007h	; 6262  ................
	defb 005h,004h,000h,001h,004h,005h,004h,000h,002h,004h,005h,004h,000h,003h,004h,005h	; 6272  ................
	defb 004h,000h,004h,004h,013h,000h,000h,000h,001h,013h,001h,000h,000h,001h,013h,002h	; 6282  ................
	defb 000h,000h,001h,013h,003h,000h,000h,001h,014h,000h,000h,000h,001h,014h,001h,000h	; 6292  ................
	defb 000h,001h,014h,002h,000h,000h,001h	; 62a2

; ======================================================================
; CODIGO 0x62a9..0x63b8  (271 bytes)
; ======================================================================


musica_de:		; La musica del lugar A: a caballo la 4 y en barco la 6
	ld l,a			;62a9
	ld a,(0e114h)		;62aa   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	dec a			;62ad   ; a caballo
	jp nz,musica_barco		;62ae   ; musica_barco: No van a caballo
	ld a,004h		;62b1
	ret			;62b3
musica_barco:		; No van a caballo
	ld a,(0e9b6h)		;62b4   ; en barco
	or a			;62b7   ; es cero?
	jp z,musica_lugar		;62b8   ; musica_lugar: La del lugar
	ld a,006h		;62bb
	ret			;62bd
musica_lugar:		; La del lugar
	ld h,000h		;62be
	ld c,l			;62c0   ; BC = HL
	ld b,h			;62c1   ; cinco bytes por lugar
	add hl,hl			;62c2   ; x2
	add hl,hl			;62c3   ; x4
	add hl,bc			;62c4
	ld bc,06226h		;62c5
	add hl,bc			;62c8
	ld a,(hl)			;62c9
	ret			;62ca
entrada_de:		; Por donde se entra en el lugar A
	ld l,a			;62cb
	ld h,000h		;62cc   ; el indice, en 16 bits
	ld c,l			;62ce   ; BC = HL
	ld b,h			;62cf
	add hl,hl			;62d0   ; x2
	add hl,hl			;62d1   ; x4
	add hl,bc			;62d2
	ld bc,06225h		;62d3
	add hl,bc			;62d6
	ld a,(hl)			;62d7
	ret			;62d8
trae_mapa:		; Trae el mapa del lugar A a C100, y una copia a D100
	ld l,a			;62d9
	ld h,000h		;62da   ; el indice, en 16 bits
	ld c,l			;62dc   ; BC = HL
	ld b,h			;62dd
	add hl,hl			;62de   ; x2
	add hl,hl			;62df   ; x4
	add hl,bc			;62e0
	ld bc,06222h		;62e1   ; tabla t_lugares
	add hl,bc			;62e4   ; la entrada que toca
	ex de,hl			;62e5
	ld hl,00002h		;62e6
	add hl,de			;62e9
	push af			;62ea
	ld a,(hl)			;62eb
	ld (0e25bh),a		;62ec   ; 0xE25B el mapa da la vuelta
	ld a,(de)			;62ef   ; si da la vuelta
	ld (07800h),a		;62f0
	pop af			;62f3   ; su banco
	cp 014h		;62f4
	jp c,trae_mapa_comprimido		;62f6   ; de 14h en adelante, un calabozo
	ld hl,00001h		;62f9
	add hl,de			;62fc
	ld h,(hl)			;62fd
	ld l,000h		;62fe   ; 2.048 bytes, sin comprimir
	add hl,hl			;6300   ; x2
	add hl,hl			;6301   ; x4
	add hl,hl			;6302   ; x8
	ld bc,0a000h		;6303
	add hl,bc			;6306
	ld de,0c100h		;6307   ; 0xC100 el mapa: 64 x 64, por columnas
	ld bc,00800h		;630a   ; ocho pisos de 16 x 16
	call 044aeh		;630d   ; copia: LDIR
	jp trae_mapa_fin		;6310   ; trae_mapa_fin: Vuelve el banco, y los colores del sitio
trae_mapa_comprimido:		; Los demas van en rachas
	ld hl,00001h		;6313
	add hl,de			;6316
	ld l,(hl)			;6317
	ld h,000h		;6318   ; el indice, en 16 bits
	add hl,hl			;631a   ; x2: dos bytes por entrada
	ld bc,0a000h		;631b
	add hl,bc			;631e
	ld a,(hl)			;631f   ; la palabra a la que apunta
	inc hl			;6320
	ld h,(hl)			;6321
	ld l,a			;6322   ; en HL
	call abre_rachas		;6323   ; abre_rachas: Empieza a leer rachas en HL
	ld hl,0c0c0h		;6326   ; por filas en la ROM, por columnas en la RAM
	ld (0ea43h),hl		;6329   ; 64 filas
	ld a,040h		;632c
trae_mapa_fila:		; Una fila
	push af			;632e
	ld a,040h		;632f
trae_mapa_casilla:		; Una casilla
	push af			;6331
	call byte_racha		;6332   ; byte_racha: El byte siguiente
	ld hl,(0ea43h)		;6335   ; 0xEA43 destino
	ld bc,00040h		;6338
	add hl,bc			;633b
	ld (0ea43h),hl		;633c   ; 0xEA43 destino
	ld (hl),a			;633f
	pop af			;6340
	dec a			;6341   ; era 1?
	jp nz,trae_mapa_casilla		;6342   ; trae_mapa_casilla: Una casilla
	ld bc,0f001h		;6345   ; a la fila siguiente
	add hl,bc			;6348
	ld (0ea43h),hl		;6349   ; 0xEA43 destino
	pop af			;634c
	dec a			;634d   ; era 1?
	jp nz,trae_mapa_fila		;634e   ; trae_mapa_fila: Una fila
trae_mapa_fin:		; Vuelve el banco, y los colores del sitio
	ld a,(0e2b6h)		;6351   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;6354
	ld a,(0e114h)		;6357   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	call pon_sitio_colores		;635a   ; la copia
	ld bc,01000h		;635d
	ld de,0d100h		;6360   ; 0xD100 el mismo mapa, sin tocar
	ld hl,0c100h		;6363   ; 0xC100 el mapa: 64 x 64, por columnas
	call 044aeh		;6366   ; copia: LDIR
	ret			;6369
abre_rachas:		; Empieza a leer rachas en HL
	ld (0ea48h),hl		;636a   ; 0xEA48 puntero a lo comprimido
	xor a			;636d
	ld (0ea45h),a		;636e   ; 0xEA45 cuantas quedan de la racha
	ret			;6371
byte_racha:		; El byte siguiente: bit 7, repetido
	ld a,(0ea45h)		;6372   ; 0xEA45 cuantas quedan de la racha
	or a			;6375   ; es cero?
	jp nz,byte_racha_sigue		;6376   ; byte_racha_sigue: Queda racha
	ld hl,(0ea48h)		;6379   ; 0xEA48 puntero a lo comprimido
	ld a,(hl)			;637c
	inc hl			;637d
	ld (0ea48h),hl		;637e   ; 0xEA48 puntero a lo comprimido
	ld (0ea45h),a		;6381   ; 0xEA45 cuantas quedan de la racha
	and 080h		;6384
	ld (0ea46h),a		;6386   ; lo que queda por repetir
	or a			;6389
	jp z,byte_racha_sigue		;638a   ; byte_racha_sigue: Queda racha
	ld a,(0ea45h)		;638d   ; 0xEA45 cuantas quedan de la racha
	sub 07dh		;6390
	ld (0ea45h),a		;6392   ; 0xEA45 cuantas quedan de la racha
	ld hl,(0ea48h)		;6395   ; 0xEA48 puntero a lo comprimido
	ld a,(hl)			;6398
	inc hl			;6399
	ld (0ea48h),hl		;639a   ; 0xEA48 puntero a lo comprimido
	ld (0ea47h),a		;639d   ; 0xEA47 byte repetido
byte_racha_sigue:		; Queda racha
	ld hl,0ea45h		;63a0   ; 0xEA45 cuantas quedan de la racha
	dec (hl)			;63a3
	ld a,(0ea46h)		;63a4   ; 0xEA46 racha repetida
	or a			;63a7   ; es cero?
	jp z,byte_racha_suelto		;63a8   ; byte_racha_suelto: Uno suelto
	ld a,(0ea47h)		;63ab   ; 0xEA47 byte repetido
	ret			;63ae
byte_racha_suelto:		; Uno suelto
	ld hl,(0ea48h)		;63af   ; 0xEA48 puntero a lo comprimido
	ld a,(hl)			;63b2
	inc hl			;63b3
	ld (0ea48h),hl		;63b4   ; 0xEA48 puntero a lo comprimido
	ret			;63b7

; ----------------------------------------------------------------------
; DATOS firma: "Ultima Msx2 version by Miki & Fujiwara Production": lo que se
;   busca en la SRAM para saber si hay partidas
;   0x63b8..0x63ea  (50 bytes)
DATA_firma:
	defb 055h,06ch,074h,069h,06dh,061h,020h,04dh,073h,078h,032h,020h,076h,065h,072h,073h	; 63b8  Ultima Msx2 vers
	defb 069h,06fh,06eh,020h,062h,079h,020h,04dh,069h,06bh,069h,020h,026h,020h,046h,075h	; 63c8  ion by Miki & Fu
	defb 06ah,069h,077h,061h,072h,061h,020h,050h,072h,06fh,064h,075h,063h,074h,069h,06fh	; 63d8  jiwara Productio
	defb 06eh,000h	; 63e8

; ======================================================================
; CODIGO 0x63ea..0x66ed  (771 bytes)
; ======================================================================


hay_sram:		; Mira si la SRAM lleva la firma: 0, si; 1, hay que prepararla
	ld a,020h		;63ea
	ld (07800h),a		;63ec   ; el banco 20h es la SRAM
	ld de,063b8h		;63ef   ; tabla firma
	ld hl,0bf80h		;63f2   ; en el ultimo rincon
hay_sram_letra:		; Letra a letra
	ld a,(de)			;63f5
	cp (hl)			;63f6
	jp nz,hay_sram_no		;63f7   ; hay_sram_no: No coincide
	ld a,(de)			;63fa
	or a			;63fb   ; es cero?
	jp nz,hay_sram_otra		;63fc   ; hay_sram_otra: Coincide
	ld a,(0e2b6h)		;63ff   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;6402
	xor a			;6405   ; devuelve 0
	ret			;6406
hay_sram_otra:		; Coincide
	inc de			;6407
	inc hl			;6408
	jp hay_sram_letra		;6409   ; hay_sram_letra: Letra a letra
hay_sram_no:		; No coincide
	ld a,(0e2b6h)		;640c   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;640f
	ld a,001h		;6412   ; devuelve 1
	ret			;6414
firma_sram:		; Escribe la firma en la SRAM
	ld a,020h		;6415
	ld (07800h),a		;6417
	ld bc,00080h		;641a
	ld de,0bf80h		;641d
	ld hl,063b8h		;6420   ; tabla firma
	call 044aeh		;6423   ; copia: LDIR
	ld a,(0e2b6h)		;6426   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;6429
	ret			;642c
borra_personajes:		; Borra (FFh) los veinte personajes de la partida A
	ld l,a			;642d
	ld a,020h		;642e
	ld (07800h),a		;6430
	ld h,000h		;6433
	ld de,0053dh		;6435   ; 0x53D bytes por partida
	call multiplica		;6438   ; multiplica: HL = HL * DE
	ld bc,0a029h		;643b
	add hl,bc			;643e   ; 1.300 bytes: 20 de 65
	ld de,00514h		;643f
	ld c,0ffh		;6442
	call 044c8h		;6444   ; borra_ram: DE bytes desde HL con C
	ld a,(0e2b6h)		;6447   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;644a
	ret			;644d
borra_personaje:		; Borra el personaje E de la partida A
	ld l,a			;644e
	ld a,020h		;644f
	ld (07800h),a		;6451
	ld h,000h		;6454
	push de			;6456
	ld de,0053dh		;6457   ; por 0x053D
	call multiplica		;645a   ; multiplica: HL = HL * DE
	ld bc,0a029h		;645d
	add hl,bc			;6460
	ex de,hl			;6461
	pop hl			;6462
	ld h,000h		;6463
	ld c,l			;6465
	ld b,h			;6466
	add hl,hl			;6467   ; x2
	add hl,hl			;6468   ; x4
	add hl,hl			;6469   ; x8
	add hl,hl			;646a   ; x16
	add hl,hl			;646b   ; x32
	add hl,hl			;646c   ; x64
	add hl,bc			;646d   ; x65: la ficha de un personaje
	add hl,de			;646e
	ld de,00041h		;646f
	ld c,0ffh		;6472
	call 044c8h		;6474   ; borra_ram: DE bytes desde HL con C
	ld a,(0e2b6h)		;6477   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;647a
	ret			;647d
hay_partida:		; Si la partida A tiene nombre
	ld l,a			;647e
	ld a,020h		;647f
	ld (07800h),a		;6481
	ld h,000h		;6484
	ld de,0053dh		;6486   ; por 0x053D
	call multiplica		;6489   ; multiplica: HL = HL * DE
	ld bc,0a000h		;648c
	add hl,bc			;648f
	ld a,(hl)			;6490   ; es FFh, el final?
	inc a			;6491   ; era FFh?
	jp z,hay_partida_no		;6492   ; hay_partida_no: No
	ld a,001h		;6495   ; FFh: vacia
	jp hay_partida_fin		;6497   ; hay_partida_fin: Vuelve el banco
hay_partida_no:		; No
	xor a			;649a
hay_partida_fin:		; Vuelve el banco
	push af			;649b
	ld a,(0e2b6h)		;649c   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;649f
	pop af			;64a2
	ret			;64a3
hay_personaje:		; Si el personaje E de la partida A existe
	ld l,a			;64a4
	ld a,020h		;64a5
	ld (07800h),a		;64a7
	ld h,000h		;64aa
	push de			;64ac
	ld de,0053dh		;64ad   ; por 0x053D
	call multiplica		;64b0   ; multiplica: HL = HL * DE
	ld bc,0a029h		;64b3
	add hl,bc			;64b6
	ex de,hl			;64b7
	pop hl			;64b8
	ld h,000h		;64b9
	ld c,l			;64bb
	ld b,h			;64bc
	add hl,hl			;64bd   ; x2
	add hl,hl			;64be   ; x4
	add hl,hl			;64bf   ; x8
	add hl,hl			;64c0   ; x16
	add hl,hl			;64c1   ; x32
	add hl,hl			;64c2   ; x64
	add hl,bc			;64c3   ; x65: la ficha de un personaje
	add hl,de			;64c4
	ld a,(hl)			;64c5   ; es FFh, el final?
	inc a			;64c6   ; era FFh?
	jp z,hay_personaje_no		;64c7   ; hay_personaje_no: No
	ld a,001h		;64ca
	jp hay_personaje_fin		;64cc   ; hay_personaje_fin: Vuelve el banco
hay_personaje_no:		; No
	xor a			;64cf
hay_personaje_fin:		; Vuelve el banco
	push af			;64d0
	ld a,(0e2b6h)		;64d1   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;64d4
	pop af			;64d7
	ret			;64d8
guarda_nombre:		; El nombre de la partida A, a la SRAM
	ld l,a			;64d9
	ld a,020h		;64da
	ld (07800h),a		;64dc
	ld h,000h		;64df
	push de			;64e1
	ld de,0053dh		;64e2   ; por 0x053D
	call multiplica		;64e5   ; multiplica: HL = HL * DE
	ld bc,0a000h		;64e8
	add hl,bc			;64eb
	ex de,hl			;64ec
	pop hl			;64ed
	ld bc,00006h		;64ee
	call 044aeh		;64f1   ; copia: LDIR
	ld a,(0e2b6h)		;64f4   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;64f7
	ret			;64fa
lee_nombre:		; Y de la SRAM
	ld l,a			;64fb
	ld a,020h		;64fc
	ld (07800h),a		;64fe
	ld h,000h		;6501
	push de			;6503
	ld de,0053dh		;6504   ; por 0x053D
	call multiplica		;6507   ; multiplica: HL = HL * DE
	ld bc,0a000h		;650a
	add hl,bc			;650d
	pop de			;650e
	ld bc,00006h		;650f
	call 044aeh		;6512   ; copia: LDIR
	ld a,(0e2b6h)		;6515   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;6518
	ret			;651b
lee_partida:		; Los 41 bytes de la partida A: nombre, grupo, sitio y senales
	ld l,a			;651c
	ld a,020h		;651d
	ld (07800h),a		;651f
	ld h,000h		;6522
	push de			;6524
	ld de,0053dh		;6525   ; por 0x053D
	call multiplica		;6528   ; multiplica: HL = HL * DE
	ld bc,0a000h		;652b
	add hl,bc			;652e
	pop de			;652f
	ld bc,00029h		;6530
	call 044aeh		;6533   ; copia: LDIR
	ld a,(0e2b6h)		;6536   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;6539
	ret			;653c
guarda_partida:		; Y al reves, a la SRAM
	ld l,a			;653d
	ld a,020h		;653e
	ld (07800h),a		;6540
	ld h,000h		;6543
	push de			;6545
	ld de,0053dh		;6546   ; por 0x053D
	call multiplica		;6549   ; multiplica: HL = HL * DE
	ld bc,0a000h		;654c
	add hl,bc			;654f
	ex de,hl			;6550
	pop hl			;6551
	ld bc,00029h		;6552
	call 044aeh		;6555   ; copia: LDIR
	ld a,(0e2b6h)		;6558   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;655b
	ret			;655e
lee_personaje:		; Los 65 bytes del personaje E de la partida A, a BC
	ld l,a			;655f
	ld a,020h		;6560
	ld (07800h),a		;6562
	ld h,000h		;6565
	ld a,e			;6567
	ld (0ea4ah),a		;6568   ; 0xEA4A el personaje
	ld de,0053dh		;656b   ; por 0x053D
	push bc			;656e
	call multiplica		;656f   ; multiplica: HL = HL * DE
	ld bc,0a029h		;6572
	add hl,bc			;6575
	ex de,hl			;6576
	ld hl,(0ea4ah)		;6577   ; 0xEA4A el personaje
	ld h,000h		;657a
	ld c,l			;657c
	ld b,h			;657d
	add hl,hl			;657e   ; x2
	add hl,hl			;657f   ; x4
	add hl,hl			;6580   ; x8
	add hl,hl			;6581   ; x16
	add hl,hl			;6582   ; x32
	add hl,hl			;6583   ; x64
	add hl,bc			;6584   ; x65: la ficha de un personaje
	add hl,de			;6585
	pop de			;6586
	ld bc,00041h		;6587
	call 044aeh		;658a   ; copia: LDIR
	ld a,(0e2b6h)		;658d   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;6590
	ret			;6593
guarda_personaje:		; Y de BC a la SRAM
	ld l,a			;6594
	ld a,020h		;6595
	ld (07800h),a		;6597
	ld h,000h		;659a
	ld a,e			;659c
	ld (0ea4bh),a		;659d   ; 0xEA4B el personaje
	ld de,0053dh		;65a0   ; por 0x053D
	push bc			;65a3
	call multiplica		;65a4   ; multiplica: HL = HL * DE
	ld bc,0a029h		;65a7
	add hl,bc			;65aa
	ex de,hl			;65ab
	ld hl,(0ea4bh)		;65ac   ; 0xEA4B el personaje
	ld h,000h		;65af
	ld c,l			;65b1
	ld b,h			;65b2
	add hl,hl			;65b3   ; x2
	add hl,hl			;65b4   ; x4
	add hl,hl			;65b5   ; x8
	add hl,hl			;65b6   ; x16
	add hl,hl			;65b7   ; x32
	add hl,hl			;65b8   ; x64
	add hl,bc			;65b9   ; x65: la ficha de un personaje
	add hl,de			;65ba
	ex de,hl			;65bb
	pop hl			;65bc
	ld bc,00041h		;65bd
	call 044aeh		;65c0   ; copia: LDIR
	ld a,(0e2b6h)		;65c3   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;65c6
	ret			;65c9
compara_signo:		; Compara HL y DE con signo. Biblioteca de C a la que no llama nadie
	ld a,h			;65ca
	xor d			;65cb
	jp p,compara_sin_signo		;65cc   ; compara_sin_signo: Si los signos son iguales
	ld a,d			;65cf
	cp h			;65d0
	ret			;65d1
compara_sin_signo:		; Si los signos son iguales
	ld a,h			;65d2
	cp d			;65d3
	ret nz			;65d4
	ld a,l			;65d5
	cp e			;65d6
	ret			;65d7
divide_2n:		; A entre 2 elevado a B
	inc b			;65d8   ; es cero?
divide_2n_otra:		; Otra vez
	dec b			;65d9
	ret z			;65da
	srl a		;65db
	jr divide_2n_otra		;65dd   ; divide_2n_otra: Otra vez
divide_2n_signo:		; HL entre 2 elevado a B, con signo. No la llama nadie
	inc b			;65df   ; es cero?
L_65E0:
	dec b			;65e0
	ret z			;65e1
	sra h		;65e2
	rr l		;65e4
	jr L_65E0		;65e6
parte_2n_16:		; HL entre 2 elevado a B
	inc b			;65e8   ; es cero?
parte_2n_16_otra:		; Otra vez
	dec b			;65e9
	ret z			;65ea
	srl h		;65eb
	rr l		;65ed
	jr parte_2n_16_otra		;65ef   ; parte_2n_16_otra: Otra vez
por_2n:		; A por 2 elevado a B
	inc b			;65f1   ; es cero?
por_2n_otra:		; Otra vez
	dec b			;65f2
	ret z			;65f3
	add a,a			;65f4
	jr por_2n_otra		;65f5   ; por_2n_otra: Otra vez
por_2n_16:		; HL por 2 elevado a B
	inc b			;65f7   ; es cero?
por_2n_16_otra:		; Otra vez
	dec b			;65f8
	ret z			;65f9
	add hl,hl			;65fa   ; x2: dos bytes por entrada
	jr por_2n_16_otra		;65fb   ; por_2n_16_otra: Otra vez
divide_8:		; A entre B: el cociente en A y el resto en B
	ld l,a			;65fd
	ld h,000h		;65fe   ; el indice, en 16 bits
	ld c,008h		;6600   ; ocho bits
L_6602:
	add hl,hl			;6602   ; x2: dos bytes por entrada
	ld a,h			;6603   ; resta mientras quepa
	jr c,L_6609		;6604
	cp b			;6606
	jr c,L_660C		;6607
L_6609:
	sub b			;6609
	ld h,a			;660a
	inc l			;660b   ; es cero?
L_660C:
	dec c			;660c
	jr nz,L_6602		;660d
	ld a,l			;660f
	ld b,h			;6610
	ret			;6611
divide_signo:		; HL = HL / DE, con signo
	ld a,h			;6612
	or a			;6613
	push af			;6614   ; el signo del dividendo
	xor d			;6615
	push af			;6616   ; y el del resultado
	call positivo		;6617   ; positivo: El valor absoluto de HL
	ex de,hl			;661a
	call positivo		;661b   ; positivo: El valor absoluto de HL
	ex de,hl			;661e
	call divide		;661f   ; divide: HL = HL / DE
	pop af			;6622
	call m,cambia_signo		;6623   ; cambia_signo: -HL
	pop af			;6626
	ex de,hl			;6627
	call m,cambia_signo		;6628   ; cambia_signo: -HL
	ex de,hl			;662b
	ret			;662c
positivo:		; El valor absoluto de HL
	ld a,h			;662d
	or a			;662e
	ret p			;662f
cambia_signo:		; -HL
	dec hl			;6630
	ld a,l			;6631
	cpl			;6632
	ld l,a			;6633
	ld a,h			;6634
	cpl			;6635
	ld h,a			;6636
	ret			;6637
divide:		; HL = HL / DE; el resto, en DE
	ld b,d			;6638
	ld c,e			;6639
	ld de,00000h		;663a
	ld a,010h		;663d   ; dieciseis bits
L_663F:
	add hl,hl			;663f   ; x2: dos bytes por entrada
	ex de,hl			;6640
	adc hl,hl		;6641
	jr c,L_664B		;6643
	push hl			;6645
	sbc hl,bc		;6646
	pop hl			;6648
	jr c,L_664F		;6649
L_664B:
	and a			;664b
	sbc hl,bc		;664c
	inc e			;664e
L_664F:
	ex de,hl			;664f
	dec a			;6650
	jr nz,L_663F		;6651
	ret			;6653
multiplica_8:		; A = A * B
	ld h,a			;6654
	xor a			;6655
	ld c,008h		;6656
L_6658:
	add a,a			;6658
	add hl,hl			;6659   ; x2: dos bytes por entrada
	jr nc,L_665D		;665a
	add a,b			;665c
L_665D:
	dec c			;665d
	jr nz,L_6658		;665e
	ret			;6660
multiplica:		; HL = HL * DE
	ld b,h			;6661
	ld c,l			;6662
	ld hl,00000h		;6663
	ld a,010h		;6666
L_6668:
	add hl,hl			;6668   ; x2: dos bytes por entrada
	ex de,hl			;6669
	add hl,hl			;666a   ; x2: dos bytes por entrada
	ex de,hl			;666b
	jr nc,L_666F		;666c
	add hl,bc			;666e
L_666F:
	dec a			;666f
	jr nz,L_6668		;6670
	ret			;6672
local_10_pon:		; Guarda HL en una variable de la pila. Biblioteca de C: hay una entrada por sitio
	ld de,0000ah		;6673
	jp local_pon_ya		;6676   ; local_pon_ya: Lo guarda
local_9_pon:		; Otra
	ld de,00009h		;6679
	jp local_pon_ya		;667c   ; local_pon_ya: Lo guarda
local_8_pon:		; Otra
	ld de,00008h		;667f
	jp local_pon_ya		;6682   ; local_pon_ya: Lo guarda
local_7_pon:		; Otra. No la llama nadie
	ld de,00007h		;6685
	jp local_pon_ya		;6688   ; local_pon_ya: Lo guarda
local_6_pon:		; Otra
	ld de,00006h		;668b
	jp local_pon_ya		;668e   ; local_pon_ya: Lo guarda
local_5_pon:		; Otra. No la llama nadie
	ld de,00005h		;6691
	jp local_pon_ya		;6694   ; local_pon_ya: Lo guarda
local_4_pon:		; Otra
	ld de,00004h		;6697
	jp local_pon_ya		;669a   ; local_pon_ya: Lo guarda
local_3_pon:		; Otra. No la llama nadie
	ld de,00003h		;669d
	jp local_pon_ya		;66a0   ; local_pon_ya: Lo guarda
local_pon:		; La misma, con el sitio en los dos bytes que siguen a la llamada
	ex (sp),hl			;66a3
	ld e,(hl)			;66a4   ; el sitio: los dos bytes de detras
	inc hl			;66a5
	ld d,(hl)			;66a6
	inc hl			;66a7
	ex (sp),hl			;66a8
local_pon_ya:		; Lo guarda
	ex de,hl			;66a9
	add hl,sp			;66aa
	ld (hl),e			;66ab   ; guarda DE
	inc hl			;66ac
	ld (hl),d			;66ad
	ex de,hl			;66ae
	ret			;66af
local_10_lee:		; Trae a HL una variable de la pila
	ld hl,0000ah		;66b0
	jp local_lee_ya		;66b3   ; local_lee_ya: Lo trae
local_9_lee:		; Otra
	ld hl,00009h		;66b6
	jp local_lee_ya		;66b9   ; local_lee_ya: Lo trae
local_8_lee:		; Otra
	ld hl,00008h		;66bc
	jp local_lee_ya		;66bf   ; local_lee_ya: Lo trae
local_7_lee:		; Otra. No la llama nadie
	ld hl,00007h		;66c2
	jp local_lee_ya		;66c5   ; local_lee_ya: Lo trae
local_6_lee:		; Otra
	ld hl,00006h		;66c8
	jp local_lee_ya		;66cb   ; local_lee_ya: Lo trae
local_5_lee:		; Otra. No la llama nadie
	ld hl,00005h		;66ce
	jp local_lee_ya		;66d1   ; local_lee_ya: Lo trae
local_4_lee:		; Otra
	ld hl,00004h		;66d4
	jp local_lee_ya		;66d7   ; local_lee_ya: Lo trae
local_3_lee:		; Otra. No la llama nadie
	ld hl,00003h		;66da
	jp local_lee_ya		;66dd   ; local_lee_ya: Lo trae
local_lee:		; La misma, con el sitio detras de la llamada
	pop hl			;66e0
	ld e,(hl)			;66e1   ; la palabra, en DE
	inc hl			;66e2
	ld d,(hl)			;66e3
	inc hl			;66e4
	push hl			;66e5
	ex de,hl			;66e6
local_lee_ya:		; Lo trae
	add hl,sp			;66e7
	ld e,(hl)			;66e8   ; la palabra, en DE
	inc hl			;66e9
	ld d,(hl)			;66ea
	ex de,hl			;66eb
	ret			;66ec

; ----------------------------------------------------------------------
; DATOS t_compilador: "MSX-C ver 1.1 CRUN": la firma de la biblioteca del
;   compilador
;   0x66ed..0x66ff  (18 bytes)
DATA_t_compilador:
	defb 04dh,053h,058h,02dh,043h,020h,076h,065h,072h,020h,031h,02eh,031h,020h,043h,052h	; 66ed  MSX-C ver 1.1 CR
	defb 055h,04eh	; 66fd

; ----------------------------------------------------------------------
; DATOS t_razas: Los nombres de las cinco razas
;   0x66ff..0x6718  (25 bytes)
DATA_t_razas:
	defb 01bh,014h,0ffh,026h,003h,00eh,002h,0ffh,009h,023h,019h,00fh,0fbh,008h,0ffh,00ah	; 66ff  ...&.....#......
	defb 01bh,0fbh,014h,0ffh,01fh,00fh,0fbh,008h,0ffh	; 670f  .........

; ----------------------------------------------------------------------
; DATOS t_oficios: Los de los once oficios
;   0x6718..0x6753  (59 bytes)
DATA_t_oficios:
	defb 00eh,02eh,00ch,0ffh,04fh,050h,053h,07bh,0ffh,01fh,00ch,0fbh,031h,012h,00ch,0ffh	; 6718  ....OPS{....1...
	defb 014h,003h,00fh,0fbh,008h,0ffh,007h,00ch,0ffh,00bh,02eh,00fh,0fbh,008h,0ffh,00ch	; 6728  ................
	defb 00ch,0fbh,02eh,0ffh,01fh,00ch,032h,0ffh,00fh,003h,028h,032h,0ffh,006h,006h,0fbh	; 6738  ......2...(2....
	defb 008h,00ch,030h,0ffh,06dh,071h,04fh,0fbh,067h,07bh,0ffh	; 6748  ..0.mqO.g{.

; ----------------------------------------------------------------------
; DATOS t_armas: Los de las armas (el 0 es no llevar nada)
;   0x6753..0x67c3  (112 bytes)
DATA_t_armas:
	defb 00fh,003h,01bh,0fbh,00ch,013h,002h,015h,002h,0ffh,058h,045h,05fh,0ffh,00ah,02eh	; 6753  ..........XE_...
	defb 01eh,0fbh,003h,0ffh,05dh,0fch,054h,071h,04dh,0ffh,002h,00ch,019h,005h,019h,0ffh	; 6763  ....].TqM.......
	defb 01ch,007h,024h,0ffh,00eh,002h,014h,0fbh,003h,019h,012h,029h,007h,0fbh,0ffh,024h	; 6773  ..$........)...$
	defb 028h,0ffh,01fh,00bh,006h,028h,0ffh,025h,020h,024h,0ffh,01ah,006h,0fbh,018h,019h	; 6783  (....(.% $......
	defb 012h,029h,007h,0fbh,0ffh,04dh,0fbh,07bh,050h,057h,05dh,0fbh,050h,053h,07bh,0ffh	; 6793  .)...M.{PW].PS{.
	defb 00eh,02eh,00ch,019h,005h,019h,0ffh,007h,0fbh,02eh,019h,025h,020h,0ffh,010h,002h	; 67a3  ...........% ...
	defb 026h,003h,019h,012h,029h,007h,0fbh,0ffh,013h,02eh,019h,012h,029h,007h,0fbh,0ffh	; 67b3  &...).......)...

; ----------------------------------------------------------------------
; DATOS t_armaduras: Los de las armaduras
;   0x67c3..0x6805  (66 bytes)
DATA_t_armaduras:
	defb 00fh,003h,01bh,0fbh,00ch,013h,002h,015h,002h,0ffh,017h,019h,019h,01ch,008h,0ffh	; 67c3  ................
	defb 006h,02ch,019h,026h,02bh,002h,0ffh,00eh,002h,014h,0fbh,003h,019h,026h,02bh,002h	; 67d3  .,.&+........&+.
	defb 0ffh,013h,012h,019h,026h,02bh,002h,0ffh,01ah,006h,0fbh,018h,019h,026h,02bh,002h	; 67e3  ....&+.......&+.
	defb 0ffh,028h,031h,003h,019h,026h,02bh,002h,0ffh,010h,0fbh,002h,011h,019h,026h,02bh	; 67f3  .(1..&+.......&+
	defb 002h,0ffh	; 6803

; ----------------------------------------------------------------------
; DATOS t_objetos: Los de los nueve objetos
;   0x6805..0x6858  (83 bytes)
DATA_t_objetos:
	defb 02bh,003h,00fh,008h,000h,000h,000h,0ffh,01fh,01eh,003h,019h,006h,007h,0fbh,000h	; 6805  +...............
	defb 0ffh,04fh,0fbh,05fh,0fch,04fh,07bh,019h,010h,01fh,0ffh,014h,007h,019h,00dh,015h	; 6815  .O._.O{.........
	defb 000h,000h,0ffh,056h,071h,057h,000h,000h,000h,000h,0ffh,007h,0fbh,02eh,019h,012h	; 6825  ...VqW..........
	defb 029h,01ah,00ch,0ffh,005h,003h,00ah,0fbh,02eh,019h,012h,029h,01ah,00ch,0ffh,007h	; 6835  )..........)....
	defb 0fbh,02eh,019h,012h,019h,01ch,0fbh,004h,0ffh,05dh,07bh,057h,019h,00ch,0fbh,00ch	; 6845  .........]{W....
	defb 030h,008h,0ffh	; 6855

; ----------------------------------------------------------------------
; DATOS t_marcas: Los de las cuatro marcas
;   0x6858..0x6875  (29 bytes)
DATA_t_marcas:
	defb 011h,006h,027h,019h,00ch,029h,00ch,0ffh,01bh,019h,00ch,029h,00ch,0ffh,01dh,01bh	; 6858  ..'..).....)....
	defb 0fbh,019h,00ch,029h,00ch,0ffh,005h,003h,019h,00ch,029h,00ch,0ffh	; 6868  ...)......)..

; ----------------------------------------------------------------------
; DATOS t_tablillas: Los de las cuatro tablillas
;   0x6875..0x689a  (37 bytes)
DATA_t_tablillas:
	defb 001h,002h,019h,00eh,007h,01ah,0fbh,02eh,0ffh,012h,007h,019h,00eh,007h,01ah,0fbh	; 6875  ................
	defb 02eh,0ffh,010h,002h,026h,003h,019h,00eh,007h,01ah,0fbh,02eh,0ffh,00ch,019h,00eh	; 6885  ....&...........
	defb 007h,01ah,0fbh,02eh,0ffh	; 6895

; ----------------------------------------------------------------------
; DATOS t_letra: Los dibujos de las 170 letras propias, ocho bytes cada una
;   0x689a..0x6dea  (1360 bytes)
DATA_t_letra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 689a  ........
	defb 020h,0feh,020h,03ch,066h,0aah,092h,064h	; 68a2   . <f..d
	defb 000h,084h,082h,082h,082h,080h,090h,060h	; 68aa  .......`
	defb 038h,000h,07ch,082h,002h,002h,004h,018h	; 68b2  8.|.....
	defb 030h,000h,0fch,008h,010h,030h,050h,08eh	; 68ba  0....0P.
	defb 022h,0fah,020h,03ch,062h,0a2h,0a2h,064h	; 68c2  ". <b..d
	defb 020h,024h,0f2h,02ah,048h,048h,088h,090h	; 68ca   $.*HH..
	defb 020h,0fch,010h,0fch,008h,018h,080h,07ch	; 68d2   ......|
	defb 008h,010h,020h,040h,040h,020h,010h,008h	; 68da  .. @@ ..
	defb 004h,084h,09eh,084h,084h,084h,084h,008h	; 68e2  ........
	defb 078h,004h,000h,000h,040h,080h,080h,07ch	; 68ea  x...@..|
	defb 020h,010h,0feh,008h,004h,040h,040h,03ch	; 68f2   ....@@<
	defb 040h,040h,040h,040h,040h,040h,044h,038h	; 68fa  @@@@@@D8
	defb 008h,0feh,008h,038h,048h,038h,008h,030h	; 6902  ...8H8.0
	defb 044h,044h,0feh,044h,044h,040h,042h,03ch	; 690a  DD.DD@B<
	defb 078h,010h,020h,0feh,010h,020h,022h,01ch	; 6912  x. .. ".
	defb 020h,020h,0fch,020h,04eh,040h,090h,08eh	; 691a    . N@..
	defb 010h,010h,0fch,020h,03ch,042h,002h,03ch	; 6922  ... <B.<
	defb 000h,000h,0fch,002h,002h,002h,004h,038h	; 692a  .......8
	defb 000h,0feh,008h,010h,020h,020h,010h,00ch	; 6932  ....  ..
	defb 040h,040h,026h,038h,040h,080h,080h,07eh	; 693a  @@&8@..~
	defb 020h,024h,0f2h,040h,088h,038h,04ch,038h	; 6942   $.@.8L8
	defb 000h,09eh,082h,080h,080h,080h,0a0h,09eh	; 694a  ........
	defb 008h,048h,05ch,06ah,0d2h,0a6h,0aah,04dh	; 6952  .H\j...M
	defb 020h,020h,0ech,032h,022h,066h,0aah,02eh	; 695a    .2"f..
	defb 000h,038h,054h,092h,092h,0a2h,0a2h,064h	; 6962  .8T....d
	defb 004h,084h,09eh,084h,084h,09ch,0a6h,09ch	; 696a  ........
	defb 000h,0f0h,024h,046h,084h,088h,088h,070h	; 6972  ..$F...p
	defb 030h,008h,000h,010h,048h,08ah,08ah,030h	; 697a  0...H..0
	defb 000h,000h,020h,050h,088h,004h,002h,000h	; 6982  .. P....
	defb 01eh,084h,09eh,084h,09ch,0a6h,09ch,000h	; 698a  ........
	defb 008h,07ch,008h,07ch,008h,07ch,08ah,070h	; 6992  .|.|.|.p
	defb 070h,010h,014h,014h,07eh,0a4h,0a4h,048h	; 699a  p...~..H
	defb 020h,0f2h,022h,020h,060h,0a2h,0e2h,03ch	; 69a2   ." `..<
	defb 008h,048h,058h,06ch,0cah,0b2h,092h,064h	; 69aa  .HXl...d
	defb 020h,020h,0f8h,020h,0f8h,020h,022h,01ch	; 69b2    . . ".
	defb 048h,048h,0fch,042h,042h,024h,020h,020h	; 69ba  HH.BB$
	defb 008h,088h,0bch,0cah,08ah,0aah,01ch,030h	; 69c2  .......0
	defb 010h,010h,01ch,010h,010h,078h,094h,070h	; 69ca  .....x.p
	defb 030h,008h,080h,0b8h,0c4h,004h,004h,038h	; 69d2  0......8
	defb 044h,044h,044h,044h,024h,008h,008h,010h	; 69da  DDDD$...
	defb 07ch,008h,030h,07ch,082h,032h,04ah,03ch	; 69e2  |.0|.2J<
	defb 020h,024h,0ech,034h,024h,064h,0a4h,022h	; 69ea   $.4$d."
	defb 07ch,008h,030h,07ch,082h,002h,002h,03ch	; 69f2  |.0|...<
	defb 020h,020h,0ech,032h,022h,062h,0a2h,024h	; 69fa    .2"b.$
	defb 020h,0f8h,020h,02ch,070h,098h,080h,07ch	; 6a02   . ,p..|
	defb 010h,010h,020h,020h,070h,050h,092h,08ch	; 6a0a  ..  pP..
	defb 000h,000h,000h,0f8h,004h,004h,008h,030h	; 6a12  .......0
	defb 000h,050h,07ch,0d4h,044h,028h,020h,020h	; 6a1a  .P|.D(
	defb 000h,010h,0b8h,0d4h,094h,094h,038h,010h	; 6a22  ......8.
	defb 000h,000h,020h,038h,020h,060h,0b0h,068h	; 6a2a  .. 8 `.h
	defb 000h,000h,020h,0f8h,020h,078h,0a8h,074h	; 6a32  .. . x.t
	defb 000h,000h,000h,090h,088h,088h,088h,040h	; 6a3a  .......@
	defb 000h,000h,060h,000h,060h,090h,010h,020h	; 6a42  ..`.`..
	defb 000h,000h,030h,000h,0f8h,008h,030h,0d8h	; 6a4a  ..0...0.
	defb 000h,000h,020h,0f8h,024h,070h,0a8h,068h	; 6a52  .. .$p.h
	defb 000h,03ch,066h,066h,066h,066h,066h,03ch	; 6a5a  .<fffff<
	defb 000h,018h,038h,018h,018h,018h,018h,018h	; 6a62  ..8.....
	defb 000h,03ch,066h,006h,00ch,018h,030h,07eh	; 6a6a  .<f...0~
	defb 000h,03ch,066h,006h,01ch,006h,066h,03ch	; 6a72  .<f...f<
	defb 000h,00ch,01ch,02ch,04ch,07eh,00ch,00ch	; 6a7a  ...,L~..
	defb 000h,07eh,060h,07ch,046h,006h,066h,03ch	; 6a82  .~`|F.f<
	defb 000h,03ch,066h,060h,07ch,066h,066h,03ch	; 6a8a  .<f`|ff<
	defb 000h,07eh,004h,008h,018h,018h,018h,018h	; 6a92  .~......
	defb 000h,03ch,066h,066h,03ch,066h,066h,03ch	; 6a9a  .<ff<ff<
	defb 000h,03ch,066h,066h,03eh,006h,066h,03ch	; 6aa2  .<ff>.f<
	defb 010h,028h,010h,000h,000h,000h,000h,000h	; 6aaa  .(......
	defb 018h,024h,024h,018h,000h,000h,000h,000h	; 6ab2  .$$.....
	defb 0feh,002h,024h,018h,010h,010h,020h,040h	; 6aba  ..$... @
	defb 004h,008h,010h,030h,0d0h,010h,010h,010h	; 6ac2  ...0....
	defb 010h,010h,0feh,082h,082h,002h,004h,038h	; 6aca  .......8
	defb 000h,07ch,010h,010h,010h,010h,010h,0feh	; 6ad2  .|......
	defb 008h,008h,0feh,018h,028h,048h,088h,018h	; 6ada  ....(H..
	defb 010h,0feh,012h,012h,022h,022h,042h,08ch	; 6ae2  ....""B.
	defb 020h,03ch,0f0h,010h,01eh,0f0h,010h,010h	; 6aea   <......
	defb 07ch,044h,044h,084h,008h,008h,010h,020h	; 6af2  |DD....
	defb 040h,07eh,048h,088h,008h,008h,010h,060h	; 6afa  @~H....`
	defb 000h,0fch,004h,004h,004h,004h,0fch,000h	; 6b02  ........
	defb 044h,044h,0feh,044h,044h,004h,008h,030h	; 6b0a  DD.DD..0
	defb 000h,060h,012h,0c2h,024h,004h,018h,0e0h	; 6b12  .`..$...
	defb 000h,0fch,004h,008h,010h,030h,048h,084h	; 6b1a  .....0H.
	defb 040h,040h,0feh,042h,044h,040h,040h,03ch	; 6b22  @@.BD@@<
	defb 000h,084h,084h,044h,008h,008h,030h,0c0h	; 6b2a  ...D..0.
	defb 07ch,044h,044h,0a4h,018h,008h,010h,020h	; 6b32  |DD....
	defb 00ch,070h,010h,0feh,010h,010h,020h,040h	; 6b3a  .p.... @
	defb 000h,0a2h,0a2h,0a2h,004h,004h,018h,060h	; 6b42  .......`
	defb 07ch,000h,000h,0feh,010h,010h,010h,020h	; 6b4a  |......
	defb 040h,040h,040h,070h,04ch,040h,040h,040h	; 6b52  @@@pL@@@
	defb 010h,010h,0feh,010h,010h,010h,020h,0c0h	; 6b5a  ...... .
	defb 000h,07ch,000h,000h,000h,000h,0feh,000h	; 6b62  .|......
	defb 07ch,004h,004h,048h,028h,010h,028h,0c4h	; 6b6a  |..H(.(.
	defb 010h,07ch,004h,008h,018h,034h,0d2h,010h	; 6b72  .|...4..
	defb 000h,004h,004h,004h,008h,008h,030h,0c0h	; 6b7a  ......0.
	defb 000h,008h,028h,024h,044h,042h,082h,082h	; 6b82  ..($DB..
	defb 080h,080h,0fch,080h,080h,080h,080h,07eh	; 6b8a  .......~
	defb 000h,0feh,002h,002h,004h,004h,018h,0e0h	; 6b92  ........
	defb 000h,000h,020h,050h,088h,004h,002h,000h	; 6b9a  .. P....
	defb 010h,010h,0feh,010h,054h,054h,092h,030h	; 6ba2  ....TT.0
	defb 000h,0feh,002h,004h,048h,030h,010h,008h	; 6baa  ....H0..
	defb 060h,01ch,000h,060h,018h,000h,0c0h,03ch	; 6bb2  `..`...<
	defb 000h,010h,010h,020h,020h,048h,044h,0fah	; 6bba  ...  HD.
	defb 000h,004h,004h,024h,018h,008h,014h,060h	; 6bc2  ...$...`
	defb 07ch,010h,010h,0feh,010h,010h,010h,00eh	; 6bca  |.......
	defb 020h,020h,0feh,022h,024h,010h,010h,010h	; 6bd2    ."$...
	defb 000h,078h,008h,008h,008h,008h,008h,0feh	; 6bda  .x......
	defb 000h,0fch,004h,004h,0fch,004h,004h,0fch	; 6be2  ........
	defb 07ch,000h,0feh,002h,002h,004h,008h,030h	; 6bea  |......0
	defb 044h,044h,044h,044h,004h,008h,008h,010h	; 6bf2  DDDD....
	defb 050h,050h,050h,050h,052h,092h,094h,098h	; 6bfa  PPPPR...
	defb 080h,080h,080h,080h,080h,084h,098h,0e0h	; 6c02  ........
	defb 000h,0feh,082h,082h,082h,082h,082h,0feh	; 6c0a  ........
	defb 000h,0feh,082h,002h,002h,004h,008h,030h	; 6c12  .......0
	defb 0feh,001h,0ffh,001h,001h,002h,00ch,070h	; 6c1a  .......p
	defb 000h,0c2h,022h,002h,004h,004h,018h,0e0h	; 6c22  ..".....
	defb 000h,000h,000h,0a8h,0a8h,008h,010h,060h	; 6c2a  .......`
	defb 000h,000h,000h,040h,0f8h,048h,020h,020h	; 6c32  ...@.H
	defb 000h,000h,000h,000h,070h,010h,010h,0f8h	; 6c3a  ....p...
	defb 000h,000h,000h,078h,008h,078h,008h,078h	; 6c42  ...x.x.x
	defb 000h,000h,000h,0f8h,028h,030h,020h,040h	; 6c4a  ....(0 @
	defb 000h,000h,010h,020h,060h,0a0h,020h,020h	; 6c52  ... `.
	defb 000h,000h,000h,020h,0f8h,088h,010h,020h	; 6c5a  ... ...
	defb 000h,000h,000h,070h,020h,020h,020h,0f8h	; 6c62  ...p   .
	defb 000h,000h,000h,010h,0f8h,030h,050h,0b0h	; 6c6a  .....0P.
	defb 000h,000h,000h,0feh,000h,000h,000h,000h	; 6c72  ........
	defb 000h,008h,008h,008h,008h,008h,000h,008h	; 6c7a  ........
	defb 01ch,022h,022h,004h,008h,008h,000h,008h	; 6c82  ."".....
	defb 07fh,0ffh,0e0h,0cfh,0d8h,0d0h,0d0h,0d0h	; 6c8a  ........
	defb 0ffh,0ffh,000h,0ffh,000h,000h,000h,000h	; 6c92  ........
	defb 0feh,0ffh,007h,0f3h,01bh,00bh,00bh,00bh	; 6c9a  ........
	defb 0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h	; 6ca2  ........
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; 6caa  ........
	defb 0d0h,0d0h,0d0h,0d8h,0cfh,0e0h,0ffh,07fh	; 6cb2  ........
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,0ffh	; 6cba  ........
	defb 00bh,00bh,00bh,01bh,0f3h,007h,0ffh,0feh	; 6cc2  ........
	defb 000h,000h,000h,000h,000h,000h,060h,060h	; 6cca  ......``
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6cd2  ........
	defb 03ch,042h,099h,0a1h,0a1h,099h,042h,03ch	; 6cda  <B....B<
	defb 000h,000h,000h,000h,000h,000h,049h,000h	; 6ce2  ......I.
	defb 000h,038h,06ch,044h,0c6h,0feh,082h,082h	; 6cea  .8lD....
	defb 000h,0fch,0c6h,0c6h,0fch,0c6h,0c6h,0fch	; 6cf2  ........
	defb 000h,03ch,066h,0c2h,0c0h,0c2h,066h,03ch	; 6cfa  .<f...f<
	defb 000h,0f8h,0cch,0c6h,0c6h,0c6h,0cch,0f8h	; 6d02  ........
	defb 000h,07eh,060h,060h,07eh,060h,060h,07eh	; 6d0a  .~``~``~
	defb 000h,07eh,060h,060h,07eh,060h,060h,060h	; 6d12  .~``~```
	defb 000h,03ch,066h,0c0h,0ceh,0c6h,066h,03eh	; 6d1a  .<f...f>
	defb 000h,0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h	; 6d22  ........
	defb 000h,030h,030h,030h,030h,030h,030h,030h	; 6d2a  .0000000
	defb 000h,00ch,00ch,00ch,0cch,0cch,0cch,078h	; 6d32  .......x
	defb 000h,0cch,0d8h,0f0h,0f0h,0d8h,0cch,0c6h	; 6d3a  ........
	defb 000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0feh	; 6d42  ........
	defb 000h,082h,0c6h,0eeh,0b6h,086h,086h,086h	; 6d4a  ........
	defb 000h,0c6h,0e6h,0f6h,0deh,0ceh,0c6h,0c6h	; 6d52  ........
	defb 000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch	; 6d5a  .|.....|
	defb 000h,0fch,0c6h,0c6h,0c6h,0fch,0c0h,0c0h	; 6d62  ........
	defb 000h,078h,0cch,0cch,0cch,0dch,0cch,076h	; 6d6a  .x.....v
	defb 000h,0fch,0c6h,0c6h,0c6h,0fch,0c8h,0c6h	; 6d72  ........
	defb 000h,07ch,0c6h,0c0h,07ch,006h,0c6h,07ch	; 6d7a  .|..|..|
	defb 000h,0fch,030h,030h,030h,030h,030h,030h	; 6d82  ..000000
	defb 000h,0c6h,0c6h,0c6h,0c6h,0c6h,0eeh,07ch	; 6d8a  .......|
	defb 000h,0c6h,0c6h,0c6h,06ch,06ch,038h,010h	; 6d92  ....ll8.
	defb 000h,086h,086h,086h,096h,0beh,0ceh,086h	; 6d9a  ........
	defb 000h,0c6h,06ch,038h,010h,038h,06ch,0c6h	; 6da2  ..l8.8l.
	defb 000h,0c6h,06ch,038h,010h,010h,010h,010h	; 6daa  ..l8....
	defb 000h,0feh,00ch,018h,030h,060h,0c0h,0feh	; 6db2  ....0`..
	defb 03ch,07eh,0e3h,0d1h,0c9h,079h,032h,000h	; 6dba  <~...y2.
	defb 03ch,062h,0c0h,0cch,0d6h,0e6h,07ch,038h	; 6dc2  <b....|8
	defb 000h,04ch,09eh,093h,08bh,0c7h,07eh,03ch	; 6dca  .L....~<
	defb 01ch,03eh,067h,06bh,033h,003h,046h,03ch	; 6dd2  .>gk3.F<
	defb 000h,000h,000h,000h,000h,002h,005h,002h	; 6dda  ........
	defb 000h,000h,000h,000h,006h,009h,009h,006h	; 6de2  ........

; ======================================================================
; CODIGO 0x6dea..0x6efd  (275 bytes)
; ======================================================================


cursor_nuevo:		; El cursor aun no esta puesto
	ld a,001h		;6dea
	ld (0e7c5h),a		;6dec   ; 0xE7C5 el cursor se acaba de poner
	xor a			;6def
	ld (0e7c7h),a		;6df0   ; 0xE7C7 dibujo del cursor
	ld (0e7c6h),a		;6df3   ; 0xE7C6 cuadros del cursor
	ret			;6df6
pon_cursor_menu:		; El cursor que gira, en la columna A y la fila E
	ld l,a			;6df7
	ld a,e			;6df8
	ld (0ea4dh),a		;6df9   ; 0xEA4D fila
	ld a,l			;6dfc
	ld (0ea4ch),a		;6dfd   ; 0xEA4C columna
	ld a,(0e7c5h)		;6e00   ; 0xE7C5 el cursor se acaba de poner
	or a			;6e03   ; es cero?
	jp nz,cursor_tiempo		;6e04   ; cursor_tiempo: Cada cuatro cuadros, otro dibujo
	ld a,(0e7c8h)		;6e07   ; acabado de poner
	cp l			;6e0a
	jp nz,cursor_movido		;6e0b   ; cursor_movido: Si
	ld a,(0e7c9h)		;6e0e   ; se ha movido?
	cp e			;6e11
	jp z,cursor_quieto		;6e12   ; cursor_quieto: No
cursor_movido:		; Si
	ld a,001h		;6e15
	jp cursor_mira		;6e17   ; cursor_mira: Lo apunta
cursor_quieto:		; No
	xor a			;6e1a
cursor_mira:		; Lo apunta
	ld (0ea4eh),a		;6e1b   ; 0xEA4E se ha movido
	or a			;6e1e
	jp z,cursor_tiempo		;6e1f   ; cursor_tiempo: Cada cuatro cuadros, otro dibujo
	ld a,(0e273h)		;6e22   ; 0xE273 3, SCREEN 4; 4, SCREEN 5
	cp 003h		;6e25   ; compara con 3
	jp nz,cursor_borra_5		;6e27   ; cursor_borra_5: En SCREEN 5 lo tapa con un espacio
	ld c,008h		;6e2a   ; en SCREEN 4 devuelve lo que habia debajo
	ld hl,(0e7d2h)		;6e2c   ; 0xE7D2 sitio del cursor en la VRAM
	ex de,hl			;6e2f
	ld hl,0e7cah		;6e30   ; 0xE7CA lo que hay debajo del cursor
	call 04392h		;6e33   ; a_vram_corto: C bytes de HL a la VRAM en DE
	jp cursor_tiempo		;6e36   ; cursor_tiempo: Cada cuatro cuadros, otro dibujo
cursor_borra_5:		; En SCREEN 5 lo tapa con un espacio
	ld a,(0e7c9h)		;6e39   ; 0xE7C9 fila del cursor
	ld e,a			;6e3c
	ld a,(0e7c8h)		;6e3d   ; 0xE7C8 columna del cursor
	call 05c1eh		;6e40   ; pon_cursor: Donde va la letra siguiente
	ld e,0f1h		;6e43
	xor a			;6e45
	call 05c59h		;6e46   ; pon_letra: Una letra en la pantalla
cursor_tiempo:		; Cada cuatro cuadros, otro dibujo
	ld a,(0e7c6h)		;6e49   ; 0xE7C6 cuadros del cursor
	cp 004h		;6e4c   ; compara con 4
	jp c,cursor_pinta		;6e4e   ; cursor_pinta: Si toca pintarlo
	xor a			;6e51
	ld (0e7c6h),a		;6e52   ; 0xE7C6 cuadros del cursor
	ld hl,0e7c7h		;6e55   ; 0xE7C7 dibujo del cursor
	inc (hl)			;6e58
	jp cursor_guarda		;6e59   ; cursor_guarda: Donde esta
cursor_pinta:		; Si toca pintarlo
	ld a,(0e7c5h)		;6e5c   ; 0xE7C5 el cursor se acaba de poner
	or a			;6e5f   ; es cero?
	jp nz,cursor_guarda		;6e60   ; cursor_guarda: Donde esta
	ld a,(0ea4eh)		;6e63   ; 0xEA4E se ha movido
	or a			;6e66   ; es cero?
	ret z			;6e67
cursor_guarda:		; Donde esta
	ld a,(0e273h)		;6e68   ; 0xE273 3, SCREEN 4; 4, SCREEN 5
	cp 003h		;6e6b   ; compara con 3
	jp nz,cursor_letra		;6e6d   ; cursor_letra: Las letras A4h a A7h
	ld a,(0ea4ch)		;6e70   ; 0xEA4C columna
	add a,a			;6e73   ; x2
	add a,a			;6e74   ; x4
	add a,a			;6e75   ; x8
	ld c,a			;6e76
	ld b,000h		;6e77   ; en 16 bits
	ld a,(0ea4dh)		;6e79   ; 0xEA4D fila
	ld h,a			;6e7c
	ld l,000h		;6e7d
	add hl,bc			;6e7f
	ld a,(0ea4eh)		;6e80   ; 0xEA4E se ha movido
	or a			;6e83   ; es cero?
	jp nz,cursor_guarda_ya		;6e84   ; cursor_guarda_ya: Los ocho bytes de debajo
	ld a,(0e7c5h)		;6e87   ; 0xE7C5 el cursor se acaba de poner
	or a			;6e8a   ; es cero?
	jp z,cursor_letra		;6e8b   ; cursor_letra: Las letras A4h a A7h
cursor_guarda_ya:		; Los ocho bytes de debajo
	ld (0e7d2h),hl		;6e8e   ; 0xE7D2 sitio del cursor en la VRAM
	ld de,0e7cah		;6e91   ; 0xE7CA lo que hay debajo del cursor
	ld c,008h		;6e94   ; guarda lo que tapa
	call 043d9h		;6e96   ; de_vram_corto: C bytes de la VRAM en HL a DE
cursor_letra:		; Las letras A4h a A7h
	ld a,(0ea4dh)		;6e99   ; 0xEA4D fila
	ld (0e7c9h),a		;6e9c   ; 0xE7C9 fila del cursor
	ld e,a			;6e9f
	ld a,(0ea4ch)		;6ea0   ; 0xEA4C columna
	ld (0e7c8h),a		;6ea3   ; 0xE7C8 columna del cursor
	call 05c1eh		;6ea6   ; pon_cursor: Donde va la letra siguiente
	ld e,0f1h		;6ea9
	ld a,(0e7c7h)		;6eab   ; 0xE7C7 dibujo del cursor
	and 003h		;6eae
	sub 05ch		;6eb0
	call 05c59h		;6eb2   ; pon_letra: Una letra en la pantalla
	xor a			;6eb5
	ld (0e7c5h),a		;6eb6   ; 0xE7C5 el cursor se acaba de poner
	ret			;6eb9
espera_boton_cursor:		; Espera un boton con el cursor girando
	ld (0ea4fh),a		;6eba   ; 0xEA4F columna
	ld hl,0ea50h		;6ebd   ; 0xEA50 fila
	ld (hl),e			;6ec0
	call cursor_nuevo		;6ec1   ; cursor_nuevo: El cursor aun no esta puesto
espera_boton_suelto:		; Que los suelte
	call 0413bh		;6ec4   ; boton_1: El primer boton
	or a			;6ec7   ; que ha dicho?
	jp nz,espera_boton_suelto		;6ec8   ; espera_boton_suelto: Que los suelte
	call 047a2h		;6ecb   ; boton_2: El segundo boton de cualquiera
	or a			;6ece   ; que ha dicho?
	jp nz,espera_boton_suelto		;6ecf   ; espera_boton_suelto: Que los suelte
espera_boton_gira:		; Y que apriete uno
	call 0413bh		;6ed2   ; boton_1: El primer boton
	or a			;6ed5   ; que ha dicho?
	ret nz			;6ed6
	call 047a2h		;6ed7   ; boton_2: El segundo boton de cualquiera
	or a			;6eda   ; que ha dicho?
	ret nz			;6edb
	ld a,(0ea50h)		;6edc   ; 0xEA50 fila
	ld e,a			;6edf
	ld a,(0ea4fh)		;6ee0   ; 0xEA4F columna
	call pon_cursor_menu		;6ee3   ; pon_cursor_menu: El cursor que gira, en la columna A y la fila E
	jp espera_boton_gira		;6ee6   ; espera_boton_gira: Y que apriete uno
numeros_grupo:		; Los numeros de los cuatro en su ventana
	xor a			;6ee9
	call numeros		;6eea   ; numeros: Los de uno
	ld a,001h		;6eed   ; 1
	call numeros		;6eef   ; numeros: Los de uno
	ld a,002h		;6ef2   ; 2
	call numeros		;6ef4   ; numeros: Los de uno
	ld a,003h		;6ef7   ; 3
	call numeros		;6ef9   ; numeros: Los de uno
	ret			;6efc

; ----------------------------------------------------------------------
; DATOS t_rotulos: Los rotulos H (vida), M (magia), F (comida) y L (nivel)
;   0x6efd..0x6f05  (8 bytes)
DATA_t_rotulos:
	defb 091h,0ffh,096h,0ffh,08fh,0ffh,095h,0ffh	; 6efd  ........

; ======================================================================
; CODIGO 0x6f05..0x7028  (291 bytes)
; ======================================================================


numeros:		; Los de uno: nombre, estado, vida, magia, comida y nivel
	push bc			;6f05
	push bc			;6f06
	push bc			;6f07
	ld l,a			;6f08
	ld h,000h		;6f09   ; el indice, en 16 bits
	ld c,l			;6f0b
	ld b,h			;6f0c
	add hl,hl			;6f0d   ; x2
	add hl,hl			;6f0e   ; x4
	add hl,hl			;6f0f   ; x8
	add hl,hl			;6f10   ; x16
	add hl,hl			;6f11   ; x32
	add hl,hl			;6f12   ; x64
	add hl,bc			;6f13   ; x65: la ficha de un personaje
	ld bc,0e12ah		;6f14   ; 0xE12A personaje 1
	add hl,bc			;6f17   ; el que toca
	ld c,0f1h		;6f18
	push bc			;6f1a
	add a,a			;6f1b   ; cuatro filas por personaje
	add a,a			;6f1c   ; x4
	inc a			;6f1d
	inc a			;6f1e
	ld c,a			;6f1f
	ld (0ea53h),a		;6f20   ; 0xEA53 columna en que se escribe
	ld e,015h		;6f23
	ld (0ea51h),hl		;6f25   ; 0xEA51 personaje
	call 05b2ah		;6f28   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;6f2b
	ld hl,00000h		;6f2c   ; el nombre
	add hl,sp			;6f2f
	ex de,hl			;6f30
	ld hl,(0ea51h)		;6f31   ; 0xEA51 personaje
	ld (0ea51h),hl		;6f34   ; estado, raza y oficio, en letras
	call letras_de		;6f37   ; letras_de: Las cuatro letras de un personaje
	ld c,0f1h		;6f3a
	push bc			;6f3c
	ld hl,0ea53h		;6f3d   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;6f40
	ld e,01ah		;6f41
	ld hl,00002h		;6f43   ; un sitio de la pila
	add hl,sp			;6f46
	ld a,c			;6f47
	ld (0ea53h),a		;6f48   ; 0xEA53 columna en que se escribe
	call 05b2ah		;6f4b   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;6f4e
	ld c,0f1h		;6f4f
	push bc			;6f51
	ld hl,0ea53h		;6f52   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;6f55
	inc c			;6f56
	ld e,015h		;6f57
	ld hl,06efdh		;6f59   ; tabla t_rotulos
	ld a,c			;6f5c   ; la vida
	ld (0ea53h),a		;6f5d   ; 0xEA53 columna en que se escribe
	call 05b2ah		;6f60   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;6f63
	ld c,0f1h		;6f64
	push bc			;6f66
	ld hl,0ea53h		;6f67   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;6f6a
	ld e,01bh		;6f6b
	ld hl,06effh		;6f6d
	ld a,c			;6f70
	ld (0ea53h),a		;6f71   ; 0xEA53 columna en que se escribe
	call 05b2ah		;6f74   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;6f77
	ld c,0f1h		;6f78   ; la magia
	push bc			;6f7a
	ld hl,0ea53h		;6f7b   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;6f7e
	push bc			;6f7f
	ld hl,0ea53h		;6f80   ; 0xEA53 columna en que se escribe
	ld (hl),c			;6f83
	ld hl,(0ea51h)		;6f84   ; 0xEA51 personaje
	ld (0ea51h),hl		;6f87   ; 0xEA51 personaje
	ld bc,00030h		;6f8a   ; ficha +0x30: vida
	add hl,bc			;6f8d   ; donde esta ese dato
	ld a,(hl)			;6f8e   ; vida
	inc hl			;6f8f
	ld h,(hl)			;6f90
	ld l,a			;6f91   ; en HL
	ld e,004h		;6f92
	ld c,016h		;6f94
	call 05d6bh		;6f96   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;6f99
	pop bc			;6f9a
	ld c,0f1h		;6f9b
	push bc			;6f9d
	ld hl,0ea53h		;6f9e   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;6fa1
	push bc			;6fa2
	ld hl,0ea53h		;6fa3   ; 0xEA53 columna en que se escribe
	ld (hl),c			;6fa6
	ld hl,(0ea51h)		;6fa7   ; 0xEA51 personaje
	ld (0ea51h),hl		;6faa   ; 0xEA51 personaje
	ld bc,00032h		;6fad   ; ficha +0x32: magia
	add hl,bc			;6fb0   ; donde esta ese dato
	ld l,(hl)			;6fb1
	ld h,000h		;6fb2   ; el indice, en 16 bits
	ld e,002h		;6fb4
	ld c,01ch		;6fb6
	call 05d6bh		;6fb8   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;6fbb
	pop bc			;6fbc
	ld c,0f1h		;6fbd
	push bc			;6fbf
	ld hl,0ea53h		;6fc0   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;6fc3   ; la comida
	inc c			;6fc4
	ld e,015h		;6fc5
	ld hl,06f01h		;6fc7
	ld a,c			;6fca
	ld (0ea53h),a		;6fcb   ; 0xEA53 columna en que se escribe
	call 05b2ah		;6fce   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;6fd1
	ld c,0f1h		;6fd2
	push bc			;6fd4
	ld hl,0ea53h		;6fd5   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;6fd8
	ld e,01bh		;6fd9
	ld hl,06f03h		;6fdb
	ld a,c			;6fde
	ld (0ea53h),a		;6fdf   ; 0xEA53 columna en que se escribe
	call 05b2ah		;6fe2   ; escribe: El texto HL, desde la fila E y la columna C, hasta FFh
	pop bc			;6fe5
	ld c,0f1h		;6fe6
	push bc			;6fe8
	ld hl,0ea53h		;6fe9   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;6fec
	push bc			;6fed
	ld hl,0ea53h		;6fee   ; 0xEA53 columna en que se escribe
	ld (hl),c			;6ff1
	ld hl,(0ea51h)		;6ff2   ; 0xEA51 personaje
	ld (0ea51h),hl		;6ff5   ; 0xEA51 personaje
	ld bc,0002eh		;6ff8   ; el nivel
	add hl,bc			;6ffb
	ld a,(hl)			;6ffc   ; la palabra a la que apunta
	inc hl			;6ffd
	ld h,(hl)			;6ffe
	ld l,a			;6fff   ; en HL
	ld e,004h		;7000
	ld c,016h		;7002
	call 05d6bh		;7004   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;7007
	pop bc			;7008
	ld c,0f1h		;7009
	push bc			;700b
	ld hl,0ea53h		;700c   ; 0xEA53 columna en que se escribe
	ld c,(hl)			;700f
	push bc			;7010
	ld hl,(0ea51h)		;7011   ; 0xEA51 personaje
	ld bc,00036h		;7014   ; ficha +0x36: nivel
	add hl,bc			;7017   ; donde esta ese dato
	ld l,(hl)			;7018
	ld h,000h		;7019   ; el indice, en 16 bits
	ld e,002h		;701b
	ld c,01ch		;701d
	call 05d6bh		;701f   ; escribe_numero: El numero HL con E cifras, en la columna C y la fila de la pila
	pop bc			;7022   ; suelta lo que se le ha pasado por la pila
	pop bc			;7023
	pop bc			;7024
	pop bc			;7025
	pop bc			;7026
	ret			;7027

; ----------------------------------------------------------------------
; DATOS t_oficio: Seis bytes por oficio: dos letras, arma y armadura mayores,
;   de que sale la magia y habilidad de ladron
;   0x7028..0x706a  (66 bytes)
DATA_t_oficio:
	defb 08fh,096h,00fh,007h,000h,000h,08ch,08fh,002h,003h,001h,000h,0a0h,096h,001h,001h	; 7028  ................
	defb 002h,000h,09dh,096h,006h,002h,000h,080h,099h,08fh,00fh,004h,003h,000h,08bh,096h	; 7038  ................
	defb 00fh,002h,000h,040h,095h,096h,00fh,001h,004h,000h,092h,08fh,002h,002h,003h,040h	; 7048  ...@...........@
	defb 08dh,096h,002h,001h,005h,000h,08ah,096h,001h,001h,004h,000h,09bh,096h,00ah,007h	; 7058  ................
	defb 006h,040h	; 7068

; ======================================================================
; CODIGO 0x706a..0x712d  (195 bytes)
; ======================================================================


puede_arma:		; Si el oficio de HL puede con el arma E (la 15, todos)
	ld a,e			;706a
	cp 00fh		;706b
	jp z,puede_arma_si		;706d   ; puede_arma_si: Si
	ld bc,00007h		;7070
	add hl,bc			;7073
	ld l,(hl)			;7074
	ld h,000h		;7075   ; el indice, en 16 bits
	add hl,hl			;7077   ; x2: dos bytes por entrada
	ld c,l			;7078   ; BC = HL
	ld b,h			;7079
	add hl,hl			;707a   ; x2: dos bytes por entrada
	add hl,bc			;707b
	ld bc,0702ah		;707c
	add hl,bc			;707f
	ld a,(hl)			;7080
	cp e			;7081
	jp c,puede_arma_no		;7082   ; puede_arma_no: No
puede_arma_si:		; Si
	ld a,001h		;7085   ; devuelve 1
	ret			;7087
puede_arma_no:		; No
	xor a			;7088   ; devuelve 0
	ret			;7089
puede_armadura:		; Lo mismo con la armadura E (la 7, todos)
	ld a,e			;708a
	cp 007h		;708b
	jp z,puede_armadura_si		;708d   ; puede_armadura_si: Si
	ld bc,00007h		;7090
	add hl,bc			;7093
	ld l,(hl)			;7094
	ld h,000h		;7095   ; el indice, en 16 bits
	add hl,hl			;7097   ; x2: dos bytes por entrada
	ld c,l			;7098   ; BC = HL
	ld b,h			;7099
	add hl,hl			;709a   ; x2: dos bytes por entrada
	add hl,bc			;709b
	ld bc,0702bh		;709c
	add hl,bc			;709f
	ld a,(hl)			;70a0
	cp e			;70a1
	jp c,puede_armadura_no		;70a2   ; puede_armadura_no: No
puede_armadura_si:		; Si
	ld a,001h		;70a5   ; devuelve 1
	ret			;70a7
puede_armadura_no:		; No
	xor a			;70a8   ; devuelve 0
	ret			;70a9
calcula_magia:		; La magia maxima, de la inteligencia y la sabiduria segun el oficio
	ld (0ea54h),hl		;70aa   ; 0xEA54 la ficha
	ld bc,00007h		;70ad
	add hl,bc			;70b0
	ld l,(hl)			;70b1
	ld h,000h		;70b2   ; el indice, en 16 bits
	add hl,hl			;70b4   ; x2: dos bytes por entrada
	ld c,l			;70b5   ; BC = HL
	ld b,h			;70b6
	add hl,hl			;70b7   ; x2: dos bytes por entrada
	add hl,bc			;70b8
	ld bc,0702ch		;70b9
	add hl,bc			;70bc
	ld c,(hl)			;70bd
	push bc			;70be
	ld hl,(0ea54h)		;70bf   ; 0xEA54 la ficha
	push hl			;70c2
	ld bc,0000ah		;70c3
	add hl,bc			;70c6
	ld e,(hl)			;70c7
	pop bc			;70c8
	ld hl,0000bh		;70c9
	add hl,bc			;70cc
	ld a,(hl)			;70cd
	ld l,c			;70ce   ; HL = BC
	ld h,b			;70cf
	ld (0ea54h),hl		;70d0   ; 0xEA54 la ficha
	pop bc			;70d3
	call magia_formula		;70d4   ; magia_formula: 0, nada
	ld hl,(0ea54h)		;70d7   ; 0xEA54 la ficha
	ld c,l			;70da   ; BC = HL
	ld b,h			;70db
	ld hl,0003bh		;70dc   ; ficha +0x3B: magia maxima
	add hl,bc			;70df   ; donde esta ese dato
	ld (hl),a			;70e0   ; pone: magia maxima
	ret			;70e1
magia_formula:		; 0, nada; impar, la sabiduria partida; par, la inteligencia; 5 y 6, la mitad de la mayor o la menor
	ld l,a			;70e2
	inc c			;70e3   ; es cero?
	dec c			;70e4
	jp nz,magia_5		;70e5   ; magia_5: La mitad de la mayor
	xor a			;70e8   ; devuelve 0
	ret			;70e9
magia_5:		; La mitad de la mayor
	ld a,c			;70ea
	cp 005h		;70eb
	jp nz,magia_6		;70ed   ; magia_6: La mitad de la menor
	ld a,e			;70f0
	cp l			;70f1
	jp nc,magia_5_otra		;70f2   ; magia_5_otra: La otra
	ld a,l			;70f5
	jp magia_5_mitad		;70f6   ; magia_5_mitad: Entre dos
magia_5_otra:		; La otra
	ld a,e			;70f9
magia_5_mitad:		; Entre dos
	rrca			;70fa
	and 07fh		;70fb
	ret			;70fd
magia_6:		; La mitad de la menor
	ld a,c			;70fe
	cp 006h		;70ff
	jp nz,magia_impar		;7101   ; magia_impar: La sabiduria, entera o a medias
	ld a,e			;7104
	cp l			;7105
	jp nc,magia_6_otra		;7106   ; magia_6_otra: La otra
	ld a,e			;7109
	jp magia_6_mitad		;710a   ; magia_6_mitad: Entre dos
magia_6_otra:		; La otra
	ld a,l			;710d
magia_6_mitad:		; Entre dos
	rrca			;710e
	and 07fh		;710f
	ret			;7111
magia_impar:		; La sabiduria, entera o a medias
	ld a,c			;7112
	and 001h		;7113
	jp z,magia_par		;7115   ; magia_par: La inteligencia, entera o a medias
	ld a,c			;7118
	rrca			;7119
	and 07fh		;711a
	ld b,a			;711c
	ld a,l			;711d
	call divide_2n		;711e   ; divide_2n: A entre 2 elevado a B
	ret			;7121
magia_par:		; La inteligencia, entera o a medias
	ld a,c			;7122
	rrca			;7123
	rrca			;7124
	and 03fh		;7125   ; los seis bits bajos: de 0 a 63
	ld b,a			;7127
	ld a,e			;7128
	call divide_2n		;7129   ; divide_2n: A entre 2 elevado a B
	ret			;712c

; ----------------------------------------------------------------------
; DATOS t_raza: Cinco bytes por raza: una letra y el tope de fuerza, destreza,
;   inteligencia y sabiduria
;   0x712d..0x7146  (25 bytes)
DATA_t_raza:
	defb 091h,04bh,04bh,04bh,04bh,08eh,04bh,063h,04bh,032h,08dh,063h,04bh,032h,04bh,08bh	; 712d  .KKKK.KcK2.cK2K.
	defb 04bh,032h,04bh,063h,08fh,019h,063h,063h,04bh	; 713d  K2Kc..ccK

; ----------------------------------------------------------------------
; DATOS t_estado: La letra de cada estado: G sano, P envenenado, C acatarrado,
;   D muerto, A cenizas
;   0x7146..0x714b  (5 bytes)
DATA_t_estado:
	defb 090h,099h,08ch,08dh,08ah	; 7146

; ======================================================================
; CODIGO 0x714b..0x7336  (491 bytes)
; ======================================================================


letras_de:		; Las cuatro letras de un personaje: estado, raza y oficio
	ex de,hl			;714b   ; guarda DE, por HL
	ld (0ea56h),hl		;714c   ; 0xEA56 destino de las letras
	ex de,hl			;714f
	ex de,hl			;7150
	ld hl,0000ch		;7151
	add hl,de			;7154
	ld l,(hl)			;7155
	ld h,000h		;7156   ; el indice, en 16 bits
	ld bc,07146h		;7158   ; tabla t_estado
	add hl,bc			;715b   ; la entrada que toca
	ld a,(hl)			;715c   ; lo que pone la tabla
	push de			;715d
	ld hl,(0ea56h)		;715e   ; 0xEA56 destino de las letras
	ex de,hl			;7161
	ld (de),a			;7162
	ex de,hl			;7163
	ld (0ea56h),hl		;7164   ; 0xEA56 destino de las letras
	pop de			;7167
	ld hl,00007h		;7168
	add hl,de			;716b
	ld l,(hl)			;716c
	ld h,000h		;716d   ; el indice, en 16 bits
	add hl,hl			;716f   ; x2: dos bytes por entrada
	ld c,l			;7170   ; BC = HL
	ld b,h			;7171
	add hl,hl			;7172   ; x2: dos bytes por entrada
	add hl,bc			;7173
	ld bc,07029h		;7174
	add hl,bc			;7177
	ld b,(hl)			;7178
	push de			;7179
	ld hl,(0ea56h)		;717a   ; 0xEA56 destino de las letras
	ex de,hl			;717d
	ld hl,00001h		;717e
	add hl,de			;7181
	ld (hl),b			;7182
	ex de,hl			;7183
	ld (0ea56h),hl		;7184   ; 0xEA56 destino de las letras
	pop de			;7187
	ld hl,00007h		;7188
	add hl,de			;718b
	ld l,(hl)			;718c
	ld h,000h		;718d   ; el indice, en 16 bits
	add hl,hl			;718f   ; x2: dos bytes por entrada
	ld c,l			;7190   ; BC = HL
	ld b,h			;7191
	add hl,hl			;7192   ; x2: dos bytes por entrada
	add hl,bc			;7193
	ld bc,07028h		;7194   ; tabla t_oficio
	add hl,bc			;7197   ; la entrada que toca
	ld b,(hl)			;7198
	push de			;7199
	ld hl,(0ea56h)		;719a   ; 0xEA56 destino de las letras
	ex de,hl			;719d
	ld hl,00003h		;719e
	add hl,de			;71a1
	ld (hl),b			;71a2
	ex de,hl			;71a3
	ld (0ea56h),hl		;71a4   ; 0xEA56 destino de las letras
	pop de			;71a7
	ld hl,00006h		;71a8
	add hl,de			;71ab
	ld l,(hl)			;71ac
	ld h,000h		;71ad   ; el indice, en 16 bits
	ld c,l			;71af   ; BC = HL
	ld b,h			;71b0
	add hl,hl			;71b1   ; x2
	add hl,hl			;71b2   ; x4
	add hl,bc			;71b3
	ld bc,0712dh		;71b4   ; tabla t_raza
	add hl,bc			;71b7   ; la entrada que toca
	ld b,(hl)			;71b8
	ld hl,(0ea56h)		;71b9   ; 0xEA56 destino de las letras
	ex de,hl			;71bc
	ld hl,00002h		;71bd
	add hl,de			;71c0
	ld (hl),b			;71c1
	ld hl,00004h		;71c2
	add hl,de			;71c5
	ld (hl),0ffh		;71c6
	ret			;71c8
sube_atributo:		; Suma C al atributo E del personaje A, sin pasar del tope de su raza, y recalcula la magia
	ld hl,0ea58h		;71c9   ; 0xEA58 el atributo
	ld (hl),e			;71cc
	ld e,c			;71cd
	push de			;71ce
	ld l,a			;71cf
	ld h,000h		;71d0   ; el indice, en 16 bits
	ld c,l			;71d2
	ld b,h			;71d3
	add hl,hl			;71d4   ; x2
	add hl,hl			;71d5   ; x4
	add hl,hl			;71d6   ; x8
	add hl,hl			;71d7   ; x16
	add hl,hl			;71d8   ; x32
	add hl,hl			;71d9   ; x64
	add hl,bc			;71da   ; x65: la ficha de un personaje
	ld bc,0e12ah		;71db   ; 0xE12A personaje 1
	add hl,bc			;71de   ; el que toca
	ld (0ea59h),hl		;71df   ; 0xEA59 la ficha
	ld bc,00008h		;71e2
	add hl,bc			;71e5
	ex de,hl			;71e6
	ld hl,(0ea58h)		;71e7   ; 0xEA58 el atributo
	ld h,000h		;71ea
	ld a,l			;71ec
	ld (0ea58h),a		;71ed   ; 0xEA58 el atributo
	add hl,de			;71f0
	ld a,(hl)			;71f1
	pop de			;71f2
	add a,e			;71f3
	ld e,a			;71f4
	push hl			;71f5
	ld hl,(0ea59h)		;71f6   ; 0xEA59 la ficha
	ld (0ea59h),hl		;71f9   ; 0xEA59 la ficha
	ld bc,00006h		;71fc
	add hl,bc			;71ff
	ld l,(hl)			;7200
	ld h,000h		;7201   ; el tope
	ld c,l			;7203   ; BC = HL
	ld b,h			;7204
	add hl,hl			;7205   ; x2
	add hl,hl			;7206   ; x4
	add hl,bc			;7207
	ld a,(0ea58h)		;7208   ; 0xEA58 el atributo
	ld c,a			;720b
	ld b,000h		;720c   ; en 16 bits
	add hl,bc			;720e
	ld bc,0712eh		;720f
	add hl,bc			;7212
	ld a,(hl)			;7213
	cp e			;7214
	jp nc,sube_atributo_pon		;7215   ; sube_atributo_pon: Lo deja
	ld e,a			;7218
sube_atributo_pon:		; Lo deja
	ld a,e			;7219
	pop hl			;721a
	ld (hl),a			;721b
	ld hl,(0ea59h)		;721c   ; 0xEA59 la ficha
	call calcula_magia		;721f   ; calcula_magia: La magia maxima, de la inteligencia y la sabiduria segun el oficio
	ret			;7222
suma_vida:		; Suma DE a la vida de HL: 1 si se queda sin ella. A los muertos no les hace nada
	ld c,e			;7223   ; BC = DE
	ld b,d			;7224
	ex de,hl			;7225
	ld hl,0000ch		;7226
	add hl,de			;7229
	ld a,(hl)			;722a
	cp 003h		;722b   ; muerto o en cenizas
	jp c,suma_vida_vivo		;722d   ; suma_vida_vivo: Vivo
	xor a			;7230   ; devuelve 0
	ret			;7231
suma_vida_vivo:		; Vivo
	ld hl,00030h		;7232   ; ficha +0x30: vida
	add hl,de			;7235   ; donde esta ese dato
	ld a,(hl)			;7236   ; vida
	inc hl			;7237
	ld h,(hl)			;7238
	ld l,a			;7239   ; en HL
	add hl,bc			;723a
	ld c,l			;723b   ; BC = HL
	ld b,h			;723c
	inc b			;723d   ; es cero?
	dec b			;723e
	jp p,suma_vida_tope		;723f   ; suma_vida_tope: Sin pasar de la maxima
	ld hl,00030h		;7242   ; menos de cero
	add hl,de			;7245
	ld (hl),000h		;7246
	inc hl			;7248
	ld (hl),000h		;7249
	ld a,001h		;724b   ; devuelve 1
	ret			;724d
suma_vida_tope:		; Sin pasar de la maxima
	ld hl,00039h		;724e   ; ficha +0x39: vida maxima
	add hl,de			;7251   ; donde esta ese dato
	ld a,(hl)			;7252   ; vida maxima
	sub c			;7253
	inc hl			;7254
	ld a,(hl)			;7255
	sbc a,b			;7256
	jp nc,suma_vida_pon		;7257   ; suma_vida_pon: La deja
	ld hl,00039h		;725a   ; ficha +0x39: vida maxima
	add hl,de			;725d   ; donde esta ese dato
	ld c,(hl)			;725e   ; la palabra, en BC
	inc hl			;725f
	ld b,(hl)			;7260
suma_vida_pon:		; La deja
	ld hl,00030h		;7261   ; ficha +0x30: vida
	add hl,de			;7264   ; donde esta ese dato
	ld (hl),c			;7265   ; pone: vida
	inc hl			;7266
	ld (hl),b			;7267
	xor a			;7268   ; devuelve 0
	ret			;7269
cura:		; Suma DE a la vida y deja en F5h lo que de verdad ha subido
	ld (0ea5bh),hl		;726a   ; 0xEA5B la ficha
	ld bc,00030h		;726d   ; ficha +0x30: vida
	add hl,bc			;7270   ; donde esta ese dato
	ld c,(hl)			;7271   ; la palabra, en BC
	inc hl			;7272
	ld b,(hl)			;7273
	push bc			;7274
	ld hl,(0ea5bh)		;7275   ; 0xEA5B la ficha
	push hl			;7278
	call suma_vida		;7279   ; suma_vida: Suma DE a la vida de HL
	ld (0ea5dh),a		;727c   ; 0xEA5D lo que ha pasado
	pop hl			;727f
	ld bc,00030h		;7280   ; ficha +0x30: vida
	add hl,bc			;7283   ; donde esta ese dato
	pop bc			;7284
	ld a,c			;7285
	sub (hl)			;7286
	ld c,a			;7287
	inc hl			;7288
	ld a,b			;7289
	sbc a,(hl)			;728a
	ld b,a			;728b
	inc b			;728c   ; es cero?
	dec b			;728d
	jp p,cura_cifra		;728e   ; cura_cifra: En cifras, para el mensaje
	ld a,c			;7291
	cpl			;7292
	ld c,a			;7293
	ld a,b			;7294
	cpl			;7295
	ld b,a			;7296
	inc bc			;7297
cura_cifra:		; En cifras, para el mensaje
	ld l,c			;7298   ; HL = BC
	ld h,b			;7299
	ld e,002h		;729a
	call cifra_mensaje		;729c   ; cifra_mensaje: Deja el numero HL como texto E de los mensajes
	ld a,(0ea5dh)		;729f   ; 0xEA5D lo que ha pasado
	ret			;72a2
suma_magia:		; Suma E a la magia, entre 0 y la maxima
	ld c,l			;72a3   ; BC = HL
	ld b,h			;72a4
	ld hl,0000ch		;72a5
	add hl,bc			;72a8
	ld a,(hl)			;72a9
	cp 003h		;72aa
	jp c,suma_magia_vivo		;72ac   ; suma_magia_vivo: Vivo
	xor a			;72af   ; devuelve 0
	ret			;72b0
suma_magia_vivo:		; Vivo
	ld hl,00032h		;72b1   ; ficha +0x32: magia
	add hl,bc			;72b4   ; donde esta ese dato
	ld a,e			;72b5
	add a,(hl)			;72b6
	ld e,a			;72b7
	ld a,e			;72b8
	and 080h		;72b9
	jp z,suma_magia_tope		;72bb   ; suma_magia_tope: Sin pasar de la maxima
	ld e,000h		;72be
	jp suma_magia_pon		;72c0   ; suma_magia_pon: La deja
suma_magia_tope:		; Sin pasar de la maxima
	ld hl,0003bh		;72c3   ; ficha +0x3B: magia maxima
	add hl,bc			;72c6   ; donde esta ese dato
	ld a,(hl)			;72c7   ; magia maxima
	cp e			;72c8
	jp nc,suma_magia_pon		;72c9   ; suma_magia_pon: La deja
	ld hl,0003bh		;72cc   ; ficha +0x3B: magia maxima
	add hl,bc			;72cf   ; donde esta ese dato
	ld e,(hl)			;72d0
suma_magia_pon:		; La deja
	ld hl,00032h		;72d1   ; ficha +0x32: magia
	add hl,bc			;72d4   ; donde esta ese dato
	ld (hl),e			;72d5   ; pone: magia
	ret			;72d6
cura_del_todo:		; Toda la vida (fuente buena)
	ld de,0270fh		;72d7   ; 0x270F
	call suma_vida		;72da   ; suma_vida: Suma DE a la vida de HL
	ret			;72dd
cifra_mensaje:		; Deja el numero HL como texto E de los mensajes (F3h, F4h o F5h)
	push de			;72de
	ld de,0e922h		;72df   ; 0xE922 cifras
	ld c,000h		;72e2
	call 05d9ch		;72e4   ; a_cifras: Pasa HL a E cifras en DE
	pop hl			;72e7
	ld h,000h		;72e8
	add hl,hl			;72ea   ; x2: dos bytes por entrada
	ld bc,0e91ah		;72eb   ; 0xE91A a que nombre apunta F3h
	add hl,bc			;72ee   ; el que toca
	ld bc,0e922h		;72ef   ; 0xE922 cifras
	ld (hl),c			;72f2   ; guarda BC
	inc hl			;72f3
	ld (hl),b			;72f4
	ret			;72f5
quita_vida:		; Quita DE a la vida de HL; si no le queda, muere: 1
	ld (0e91ah),hl		;72f6   ; 0xE91A a que nombre apunta F3h
	push hl			;72f9
	ld l,e			;72fa   ; HL = DE
	ld h,d			;72fb
	push de			;72fc
	ld e,002h		;72fd
	call cifra_mensaje		;72ff   ; cifra_mensaje: Deja el numero HL como texto E de los mensajes
	pop de			;7302
	ld a,e			;7303
	cpl			;7304
	ld e,a			;7305
	ld a,d			;7306
	cpl			;7307
	ld d,a			;7308
	inc de			;7309
	pop hl			;730a
	push hl			;730b
	call suma_vida		;730c   ; suma_vida: Suma DE a la vida de HL
	pop de			;730f
	or a			;7310
	jp z,quita_vida_no		;7311   ; quita_vida_no: Sigue vivo
	ld hl,0000ch		;7314   ; estado: muerto
	add hl,de			;7317
	ld (hl),003h		;7318
	ld hl,00032h		;731a   ; ficha +0x32: magia
	add hl,de			;731d   ; donde esta ese dato
	ld (hl),000h		;731e   ; pone: magia
	ld hl,0e933h		;7320   ; uno menos
	dec (hl)			;7323
	ld a,001h		;7324
	ld (0e934h),a		;7326   ; 0xE934 ha muerto o resucitado alguien
	ret			;7329
quita_vida_no:		; Sigue vivo
	xor a			;732a   ; devuelve 0
	ret			;732b
envenena_fuente:		; Dano de trampa (fuente mala)
	push hl			;732c
	call dano_trampa		;732d   ; dano_trampa: De 0 a 77, mas lo del piso
	ld e,a			;7330
	pop hl			;7331
	call quita_dano_ya		;7332   ; quita_dano_ya: Sin mirar
	ret			;7335

; ----------------------------------------------------------------------
; DATOS t_dano_piso: Lo que dana una trampa, por piso
;   0x7336..0x733e  (8 bytes)
DATA_t_dano_piso:
	defb 008h,00ah,012h,014h,01ch,01eh,026h,028h	; 7336  ......&(

; ======================================================================
; CODIGO 0x733e..0x775b  (1053 bytes)
; ======================================================================


dano_trampa:		; De 0 a 77, mas lo del piso
	ld a,04dh		;733e
	call 0878fh		;7340   ; b02 dado: Un numero al azar de 0 a A
	ld hl,0e7e3h		;7343   ; 0xE7E3 piso del calabozo
	ld c,(hl)			;7346
	ld b,000h		;7347   ; en 16 bits
	ld hl,07336h		;7349   ; tabla t_dano_piso
	add hl,bc			;734c   ; la entrada que toca
	add a,(hl)			;734d
	ret			;734e
limpia:		; Se cura de lo que tenga, menos de la muerte (fuente que limpia)
	push hl			;734f
	ld bc,0000ch		;7350
	add hl,bc			;7353
	ld a,(hl)			;7354
	pop hl			;7355
	cp 003h		;7356
	ret nc			;7358
	ld bc,0000ch		;7359
	add hl,bc			;735c
	ld (hl),000h		;735d
	ret			;735f
veneno:		; Envenena a quien este sano: 1
	ex de,hl			;7360
	ld hl,0000ch		;7361
	add hl,de			;7364
	ld a,(hl)			;7365
	or a			;7366   ; es cero?
	jp nz,veneno_no		;7367   ; veneno_no: Ya tenia algo
	ld hl,0000ch		;736a
	add hl,de			;736d
	ld (hl),001h		;736e
	ld a,001h		;7370   ; devuelve 1
	ret			;7372
veneno_no:		; Ya tenia algo
	xor a			;7373   ; devuelve 0
	ret			;7374
catarro:		; Acatarra a quien este sano o envenenado
	push hl			;7375
	ld bc,0000ch		;7376
	add hl,bc			;7379
	ld a,(hl)			;737a
	pop hl			;737b
	cp 002h		;737c
	ret nc			;737e
	ld bc,0000ch		;737f
	add hl,bc			;7382
	ld (hl),002h		;7383
	ret			;7385
resucita:		; Vuelve a la vida sin vida ni magia
	ex de,hl			;7386
	ld hl,0000ch		;7387
	add hl,de			;738a
	ld (hl),000h		;738b
	ld hl,00030h		;738d   ; ficha +0x30: vida
	add hl,de			;7390   ; donde esta ese dato
	ld (hl),000h		;7391   ; pone: vida
	inc hl			;7393
	ld (hl),000h		;7394
	ld hl,00032h		;7396   ; ficha +0x32: magia
	add hl,de			;7399   ; donde esta ese dato
	ld (hl),000h		;739a   ; pone: magia
	call coloca_grupo		;739c   ; coloca_grupo: Pone a los cuatro en el sitio del grupo, y cuenta los vivos
	ld a,001h		;739f
	ld (0e934h),a		;73a1   ; 0xE934 ha muerto o resucitado alguien
	ret			;73a4
quita_dano:		; Dano E a HL, con su mensaje, si no esta muerto
	push hl			;73a5
	ld bc,0000ch		;73a6
	add hl,bc			;73a9
	ld a,(hl)			;73aa
	pop hl			;73ab
	cp 003h		;73ac
	ret nc			;73ae
	call quita_dano_ya		;73af   ; quita_dano_ya: Sin mirar
	ret			;73b2
quita_dano_ya:		; Sin mirar
	ld d,000h		;73b3
	call quita_vida		;73b5   ; quita_vida: Quita DE a la vida de HL
	ld e,02dh		;73b8   ; mensaje 2D: ¡Una trampa! {nombre} ha recibido {cosa} de daño.
	push af			;73ba
	xor a			;73bb
	call 08231h		;73bc   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	pop af			;73bf
	or a			;73c0
	ret z			;73c1
	ld e,029h		;73c2   ; mensaje 29: {nombre} ha muerto.
	xor a			;73c4
	call 08231h		;73c5   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;73c8
trampa_veneno:		; Una trampa que envenena
	push hl			;73c9
	ld bc,0000ch		;73ca
	add hl,bc			;73cd
	ld a,(hl)			;73ce
	pop hl			;73cf
	cp 003h		;73d0
	ret nc			;73d2
	ld (0e91ah),hl		;73d3   ; 0xE91A a que nombre apunta F3h
	call veneno		;73d6   ; veneno: Envenena a quien este sano
	ld e,02eh		;73d9   ; mensaje 2E: {nombre} está envenenado.
	xor a			;73db
	call 08231h		;73dc   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;73df
trampa_catarro:		; Una trampa que acatarra
	ld (0e91ah),hl		;73e0   ; 0xE91A a que nombre apunta F3h
	call catarro		;73e3   ; catarro: Acatarra a quien este sano o envenenado
	ld e,0d9h		;73e6   ; mensaje D9: {nombre} se ha acatarrado.
	xor a			;73e8
	call 08231h		;73e9   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;73ec
trampa:		; Cae en una trampa: la esquiva, le envenena, le acatarra, o hiere a uno o a todos
	push hl			;73ed
	call esquiva		;73ee   ; esquiva: Destreza mas la habilidad del oficio, contra un numero al azar de 0 a
	pop hl			;73f1
	or a			;73f2
	jp nz,trampa_cae		;73f3   ; trampa_cae: No la ha esquivado
	ld (0e91ah),hl		;73f6   ; 0xE91A a que nombre apunta F3h
	ld e,02fh		;73f9   ; mensaje 2F: ¡Una trampa! Pero {nombre} la ha esquivado.
	xor a			;73fb
	call 08231h		;73fc   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;73ff
trampa_cae:		; No la ha esquivado
	push hl			;7400
	call 041a8h		;7401   ; azar: Un byte al azar
	and 003h		;7404   ; una de cuatro
	pop hl			;7406
	or a			;7407
	jp nz,trampa_gas		;7408   ; trampa_gas: Veneno a los cuatro
	ld (0ea5eh),hl		;740b   ; 0xEA5E la ficha
	ld hl,trampa_vuelve		;740e
	push hl			;7411
	call 041a8h		;7412   ; azar: Un byte al azar
	and 080h		;7415
	jp z,trampa_catarro_va		;7417   ; trampa_catarro_va: Catarro
	ld hl,trampa_veneno		;741a
	jp trampa_va		;741d   ; trampa_va: A la que toque
trampa_catarro_va:		; Catarro
	ld hl,trampa_catarro		;7420
trampa_va:		; A la que toque
	push hl			;7423
	ld hl,(0ea5eh)		;7424   ; 0xEA5E la ficha
	ret			;7427
trampa_vuelve:		; Hecho
	ret			;7428
trampa_gas:		; Veneno a los cuatro
	cp 001h		;7429
	jp nz,trampa_uno		;742b   ; trampa_uno: Dano a uno
	ld hl,0e12ah		;742e   ; 0xE12A personaje 1
	call trampa_veneno		;7431   ; trampa_veneno: Una trampa que envenena
	ld hl,0e16bh		;7434   ; 0xE16B personaje 2
	call trampa_veneno		;7437   ; trampa_veneno: Una trampa que envenena
	ld hl,0e1ach		;743a   ; 0xE1AC personaje 3
	call trampa_veneno		;743d   ; trampa_veneno: Una trampa que envenena
	ld hl,0e1edh		;7440   ; 0xE1ED personaje 4
	call trampa_veneno		;7443   ; trampa_veneno: Una trampa que envenena
	ret			;7446
trampa_uno:		; Dano a uno
	cp 002h		;7447
	jp nz,trampa_todos		;7449   ; trampa_todos: Dano a los cuatro
	push hl			;744c
	call dano_trampa		;744d   ; dano_trampa: De 0 a 77, mas lo del piso
	ld e,a			;7450
	pop hl			;7451
	call quita_dano		;7452   ; quita_dano: Dano E a HL, con su mensaje, si no esta muerto
	ret			;7455
trampa_todos:		; Dano a los cuatro
	call dano_trampa		;7456   ; dano_trampa: De 0 a 77, mas lo del piso
	ld e,a			;7459
	ld hl,0e12ah		;745a   ; 0xE12A personaje 1
	push af			;745d
	call quita_dano		;745e   ; quita_dano: Dano E a HL, con su mensaje, si no esta muerto
	pop de			;7461
	ld e,d			;7462
	ld hl,0e16bh		;7463   ; 0xE16B personaje 2
	push de			;7466
	call quita_dano		;7467   ; quita_dano: Dano E a HL, con su mensaje, si no esta muerto
	pop de			;746a
	ld hl,0e1ach		;746b   ; 0xE1AC personaje 3
	push de			;746e
	call quita_dano		;746f   ; quita_dano: Dano E a HL, con su mensaje, si no esta muerto
	pop de			;7472
	ld hl,0e1edh		;7473   ; 0xE1ED personaje 4
	call quita_dano		;7476   ; quita_dano: Dano E a HL, con su mensaje, si no esta muerto
	ret			;7479
esquiva:		; Destreza mas la habilidad del oficio, contra un numero al azar de 0 a 255
	push hl			;747a
	ld bc,00009h		;747b
	add hl,bc			;747e
	ld a,(hl)			;747f
	pop hl			;7480
	ld bc,00007h		;7481
	add hl,bc			;7484
	ld l,(hl)			;7485
	ld h,000h		;7486   ; el indice, en 16 bits
	add hl,hl			;7488   ; x2: dos bytes por entrada
	ld c,l			;7489   ; BC = HL
	ld b,h			;748a
	add hl,hl			;748b   ; x2: dos bytes por entrada
	add hl,bc			;748c
	ld bc,0702dh		;748d
	add hl,bc			;7490
	add a,(hl)			;7491
	push af			;7492
	call 041a8h		;7493   ; azar: Un byte al azar
	pop hl			;7496
	cp h			;7497
	jp c,esquiva_no		;7498   ; esquiva_no: No la esquiva
	ld a,001h		;749b   ; devuelve 1
	ret			;749d
esquiva_no:		; No la esquiva
	xor a			;749e   ; devuelve 0
	ret			;749f
menu:		; Un menu con cursor: HL donde, E filas, C opciones. Devuelve la elegida, FFh si se deja
	ld (0ea60h),hl		;74a0   ; 0xEA60 sitio del cursor
	ld hl,0ea63h		;74a3   ; 0xEA63 opciones
	ld (hl),c			;74a6
	ld hl,0ea62h		;74a7   ; 0xEA62 columnas del menu
	ld (hl),e			;74aa
	push de			;74ab
	call local_10_lee		;74ac   ; local_10_lee: Trae a HL una variable de la pila
	ld e,h			;74af
	inc e			;74b0   ; es cero?
	dec e			;74b1
	jp z,menu_columnas		;74b2   ; menu_columnas: Cuantas columnas
	call cursor_nuevo		;74b5   ; cursor_nuevo: El cursor aun no esta puesto
menu_columnas:		; Cuantas columnas
	pop de			;74b8
	ld b,e			;74b9
	push de			;74ba
	call local_lee		;74bb   ; local_lee: La misma, con el sitio detras de la llamada
	inc c			;74be
	nop			;74bf
	ld a,l			;74c0   ; donde estaba
	call divide_8		;74c1   ; divide_8: A entre B
	ld (0ea64h),a		;74c4   ; 0xEA64 columna
	pop de			;74c7
	ld b,e			;74c8
	call local_10_lee		;74c9   ; local_10_lee: Trae a HL una variable de la pila
	ld a,l			;74cc
	call divide_8		;74cd   ; divide_8: A entre B
	ld a,b			;74d0
	ld (0ea65h),a		;74d1   ; 0xEA65 fila
menu_suelta:		; Que suelte el boton
	call 0413bh		;74d4   ; boton_1: El primer boton
	or a			;74d7   ; que ha dicho?
	jp nz,menu_suelta		;74d8   ; menu_suelta: Que suelte el boton
	call 047a2h		;74db   ; boton_2: El segundo boton de cualquiera
	or a			;74de   ; que ha dicho?
	jp nz,menu_suelta		;74df   ; menu_suelta: Que suelte el boton
menu_espera:		; Mira los mandos
	call 0413bh		;74e2   ; boton_1: El primer boton
	or a			;74e5   ; que ha dicho?
	jp z,menu_no_boton		;74e6   ; menu_no_boton: No ha elegido
	ld a,(0ea62h)		;74e9   ; fila por columnas mas columna
	ld b,a			;74ec
	ld a,(0ea64h)		;74ed   ; 0xEA64 columna
	call multiplica_8		;74f0   ; multiplica_8: A = A * B
	ld hl,(0ea65h)		;74f3   ; 0xEA65 fila
	add a,l			;74f6
	ret			;74f7
menu_no_boton:		; No ha elegido
	call local_6_lee		;74f8   ; local_6_lee: Otra
	inc l			;74fb   ; el segundo boton lo deja
	dec l			;74fc
	jp z,menu_mueve		;74fd   ; menu_mueve: Hacia donde
	call 047a2h		;7500   ; boton_2: El segundo boton de cualquiera
	or a			;7503   ; que ha dicho?
	jp z,menu_mueve		;7504   ; menu_mueve: Hacia donde
	ld a,0ffh		;7507
	ret			;7509
menu_mueve:		; Hacia donde
	xor a			;750a
	ld (0ea67h),a		;750b   ; 0xEA67 salto arriba o abajo
	ld (0ea66h),a		;750e   ; 0xEA66 salto a los lados
	call rumbo_repite		;7511   ; rumbo_repite: El rumbo, con repeticion a los 13 cuadros
	or a			;7514   ; que ha dicho?
	jp z,menu_cursor		;7515   ; arriba
	cp 001h		;7518
	jp nz,menu_abajo		;751a   ; menu_abajo: Abajo
	ld a,0ffh		;751d
	ld (0ea67h),a		;751f   ; 0xEA67 salto arriba o abajo
	jp menu_cabe		;7522   ; abajo
menu_abajo:		; Abajo
	cp 005h		;7525
	jp nz,menu_izquierda		;7527   ; menu_izquierda: Izquierda
	ld a,001h		;752a
	ld (0ea67h),a		;752c   ; 0xEA67 salto arriba o abajo
	jp menu_cabe		;752f   ; izquierda
menu_izquierda:		; Izquierda
	cp 007h		;7532
	jp nz,menu_derecha		;7534   ; menu_derecha: Derecha
	ld a,0ffh		;7537
	ld (0ea66h),a		;7539   ; 0xEA66 salto a los lados
	jp menu_cabe		;753c   ; derecha
menu_derecha:		; Derecha
	cp 003h		;753f
	jp nz,menu_cabe		;7541   ; menu_cabe: Si cae dentro
	ld a,001h		;7544
	ld (0ea66h),a		;7546   ; 0xEA66 salto a los lados
menu_cabe:		; Si cae dentro
	ld a,(0ea65h)		;7549   ; 0xEA65 fila
	ld hl,(0ea67h)		;754c   ; 0xEA67 salto arriba o abajo
	add a,l			;754f
	ld hl,(0ea62h)		;7550   ; 0xEA62 columnas del menu
	cp l			;7553
	jp nc,menu_vuelta		;7554   ; menu_vuelta: Se sale
	ld b,l			;7557
	ld a,(0ea64h)		;7558   ; 0xEA64 columna
	ld hl,(0ea66h)		;755b   ; 0xEA66 salto a los lados
	add a,l			;755e
	call multiplica_8		;755f   ; multiplica_8: A = A * B
	push af			;7562
	ld a,(0ea65h)		;7563   ; 0xEA65 fila
	ld hl,(0ea67h)		;7566   ; 0xEA67 salto arriba o abajo
	add a,l			;7569
	pop hl			;756a
	add a,h			;756b
	ld hl,(0ea63h)		;756c   ; 0xEA63 opciones
	cp l			;756f
	jp nc,menu_vuelta		;7570   ; menu_vuelta: Se sale
	ld a,(0ea65h)		;7573   ; 0xEA65 fila
	ld hl,(0ea67h)		;7576   ; 0xEA67 salto arriba o abajo
	add a,l			;7579
	ld (0ea65h),a		;757a   ; 0xEA65 fila
	ld a,(0ea64h)		;757d   ; 0xEA64 columna
	ld hl,(0ea66h)		;7580   ; 0xEA66 salto a los lados
	add a,l			;7583
	ld (0ea64h),a		;7584   ; 0xEA64 columna
	jp menu_pagina		;7587   ; menu_pagina: O pide otra pagina
menu_vuelta:		; Se sale: da la vuelta, si el menu lo permite
	call local_8_lee		;758a   ; local_8_lee: Otra
	inc l			;758d   ; es cero?
	dec l			;758e
	jp z,menu_pagina		;758f   ; menu_pagina: O pide otra pagina
	ld a,(0ea66h)		;7592   ; 0xEA66 salto a los lados
	cp 001h		;7595   ; compara con 1
	jp nz,menu_vuelta_izq		;7597   ; menu_vuelta_izq: Por la izquierda
	xor a			;759a
	ld (0ea64h),a		;759b   ; 0xEA64 columna
	jp menu_pagina		;759e   ; menu_pagina: O pide otra pagina
menu_vuelta_izq:		; Por la izquierda
	inc a			;75a1   ; era FFh?
	jp nz,menu_vuelta_abajo		;75a2   ; menu_vuelta_abajo: Por abajo
	ld hl,(0ea62h)		;75a5   ; 0xEA62 columnas del menu
	ld b,l			;75a8
	ld hl,(0ea63h)		;75a9   ; 0xEA63 opciones
	ld a,l			;75ac
	push hl			;75ad
	call divide_8		;75ae   ; divide_8: A entre B
	ld (0ea64h),a		;75b1   ; 0xEA64 columna
	pop hl			;75b4
menu_vuelta_sube:		; La ultima fila que tenga
	push hl			;75b5
	ld hl,(0ea62h)		;75b6   ; 0xEA62 columnas del menu
	ld b,l			;75b9
	call multiplica_8		;75ba   ; multiplica_8: A = A * B
	ld hl,(0ea65h)		;75bd   ; 0xEA65 fila
	add a,l			;75c0
	pop hl			;75c1
	cp l			;75c2
	jp c,menu_pagina		;75c3   ; menu_pagina: O pide otra pagina
	ld a,(0ea64h)		;75c6   ; 0xEA64 columna
	dec a			;75c9
	ld (0ea64h),a		;75ca   ; 0xEA64 columna
	jp menu_vuelta_sube		;75cd   ; menu_vuelta_sube: La ultima fila que tenga
menu_vuelta_abajo:		; Por abajo
	ld hl,(0ea67h)		;75d0   ; 0xEA67 salto arriba o abajo
	ld a,l			;75d3
	dec a			;75d4   ; era 1?
	jp nz,menu_vuelta_arriba		;75d5   ; menu_vuelta_arriba: Por arriba
	ld l,000h		;75d8
	ld a,l			;75da
	ld (0ea65h),a		;75db   ; 0xEA65 fila
	jp menu_pagina		;75de   ; menu_pagina: O pide otra pagina
menu_vuelta_arriba:		; Por arriba
	ld hl,(0ea62h)		;75e1   ; 0xEA62 columnas del menu
	ld a,l			;75e4
	dec a			;75e5
	ld (0ea65h),a		;75e6   ; 0xEA65 fila
	push af			;75e9
	ld b,l			;75ea
	ld a,(0ea64h)		;75eb   ; 0xEA64 columna
	call multiplica_8		;75ee   ; multiplica_8: A = A * B
	pop hl			;75f1
	ld l,h			;75f2
	add a,l			;75f3
	ld hl,(0ea63h)		;75f4   ; 0xEA63 opciones
	cp l			;75f7
	jp c,menu_pagina		;75f8   ; menu_pagina: O pide otra pagina
	push hl			;75fb
	ld hl,(0ea62h)		;75fc   ; 0xEA62 columnas del menu
	ld b,l			;75ff
	ld a,(0ea64h)		;7600   ; 0xEA64 columna
	call multiplica_8		;7603   ; multiplica_8: A = A * B
	ld h,a			;7606
	pop hl			;7607
	ld a,l			;7608
	sub h			;7609
	dec a			;760a
	ld (0ea65h),a		;760b   ; 0xEA65 fila
menu_pagina:		; O pide otra pagina: 80h o 81h
	call local_10_lee		;760e   ; local_10_lee: Trae a HL una variable de la pila
	ld e,h			;7611
	inc e			;7612   ; es cero?
	dec e			;7613
	jp z,menu_cursor		;7614   ; menu_cursor: Pinta el cursor donde toque
	ld a,(0ea66h)		;7617   ; 0xEA66 salto a los lados
	or a			;761a   ; es cero?
	jp z,menu_cursor		;761b   ; menu_cursor: Pinta el cursor donde toque
	inc a			;761e
	rrca			;761f
	and 07fh		;7620
	sub 080h		;7622
	ret			;7624
menu_cursor:		; Pinta el cursor donde toque
	ld a,(0ea65h)		;7625   ; 0xEA65 fila
	add a,a			;7628
	ld hl,(0ea60h)		;7629   ; 0xEA60 sitio del cursor
	add a,l			;762c
	ld e,a			;762d
	push de			;762e
	ld a,(0ea64h)		;762f   ; 0xEA64 columna
	push hl			;7632
	ld hl,00006h		;7633   ; un sitio de la pila
	add hl,sp			;7636
	ld b,(hl)			;7637
	call multiplica_8		;7638   ; multiplica_8: A = A * B
	pop bc			;763b
	ld c,b			;763c
	add a,c			;763d
	pop de			;763e
	call pon_cursor_menu		;763f   ; pon_cursor_menu: El cursor que gira, en la columna A y la fila E
	jp menu_espera		;7642   ; menu_espera: Mira los mandos
casilla_calabozo:		; Que hay en la casilla X = A, Y = E de este piso
	push af			;7645
	ld a,e			;7646
	and 00fh		;7647
	ld c,a			;7649
	ld b,000h		;764a   ; en 16 bits
	ld hl,0e7e3h		;764c   ; 0xE7E3 piso del calabozo
	ld l,(hl)			;764f   ; 256 por piso
	ld h,000h		;7650   ; el indice, en 16 bits
	add hl,hl			;7652   ; x2
	add hl,hl			;7653   ; x4
	add hl,hl			;7654   ; x8
	add hl,hl			;7655   ; x16
	add hl,bc			;7656
	add hl,hl			;7657   ; x2
	add hl,hl			;7658   ; x4
	add hl,hl			;7659   ; x8
	add hl,hl			;765a   ; x16
	pop af			;765b
	and 00fh		;765c
	ld c,a			;765e   ; 16 por fila
	ld b,000h		;765f   ; en 16 bits
	add hl,bc			;7661
	ld bc,0c100h		;7662   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;7665   ; el que toca
	ld a,(hl)			;7666
	ret			;7667
pon_calabozo:		; Pone C en ella
	ld d,e			;7668
	push de			;7669
	ld e,c			;766a
	ld (0ea68h),a		;766b   ; 0xEA68 la X
	pop af			;766e
	and 00fh		;766f
	ld c,a			;7671
	ld b,000h		;7672   ; en 16 bits
	ld hl,0e7e3h		;7674   ; 0xE7E3 piso del calabozo
	ld l,(hl)			;7677
	ld h,000h		;7678   ; el indice, en 16 bits
	add hl,hl			;767a   ; x2
	add hl,hl			;767b   ; x4
	add hl,hl			;767c   ; x8
	add hl,hl			;767d   ; x16
	add hl,bc			;767e
	add hl,hl			;767f   ; x2
	add hl,hl			;7680   ; x4
	add hl,hl			;7681   ; x8
	add hl,hl			;7682   ; x16
	ld a,(0ea68h)		;7683   ; 0xEA68 la X
	and 00fh		;7686
	ld c,a			;7688
	ld b,000h		;7689   ; en 16 bits
	add hl,bc			;768b
	ld bc,0c100h		;768c   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;768f   ; el que toca
	ld (hl),e			;7690
	ret			;7691
vacia_calabozo:		; La que se pisa, a 0Dh: suelo
	ld c,00dh		;7692
	ld a,(0e7e6h)		;7694   ; 0xE7E6 Y en el calabozo
	ld e,a			;7697
	ld a,(0e7e5h)		;7698   ; 0xE7E5 X en el calabozo
	call pon_calabozo		;769b   ; pon_calabozo: Pone C en ella
	ret			;769e
casilla:		; Que hay en la casilla X = A, Y = E del mapa
	ld l,a			;769f
	ld a,l			;76a0
	or e			;76a1
	and 0c0h		;76a2   ; bits 7 y 6: si se pasa de 63
	jp nz,casilla_fuera		;76a4   ; se sale del mapa
	ld c,e			;76a7
	ld b,000h		;76a8   ; en 16 bits
	ld h,000h		;76aa
	add hl,hl			;76ac   ; x2
	add hl,hl			;76ad   ; x4
	add hl,hl			;76ae   ; x8
	add hl,hl			;76af   ; x16
	add hl,hl			;76b0   ; x32
	add hl,hl			;76b1   ; x64
	add hl,bc			;76b2   ; 64 por columna: la casilla
	ld bc,0c100h		;76b3   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;76b6   ; el que toca
	ld a,(hl)			;76b7
	ret			;76b8
casilla_fuera:		; Fuera: hierba, o la vuelta
	ld a,(0e25bh)		;76b9   ; 0xE25B el mapa da la vuelta
	or a			;76bc   ; es cero?
	jp nz,casilla_vuelta		;76bd   ; 22h
	ld a,022h		;76c0
	ret			;76c2
casilla_vuelta:		; Da la vuelta
	ld a,e			;76c3
	and 03fh		;76c4   ; los seis bits bajos: de 0 a 63
	ld c,a			;76c6
	ld b,000h		;76c7   ; en 16 bits
	ld a,l			;76c9
	and 03fh		;76ca   ; los seis bits bajos: de 0 a 63
	ld l,a			;76cc
	ld h,000h		;76cd   ; el indice, en 16 bits
	add hl,hl			;76cf   ; x2
	add hl,hl			;76d0   ; x4
	add hl,hl			;76d1   ; x8
	add hl,hl			;76d2   ; x16
	add hl,hl			;76d3   ; x32
	add hl,hl			;76d4   ; x64
	add hl,bc			;76d5   ; 64 por columna: la casilla
	ld bc,0c100h		;76d6   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;76d9   ; el que toca
	ld a,(hl)			;76da
	ret			;76db
pon_mapa:		; Pone C en el mapa, y en la pantalla si se ve
	ld d,e			;76dc
	push de			;76dd
	ld e,c			;76de
	ld hl,0ea6ah		;76df   ; 0xEA6A la Y
	ld (hl),e			;76e2
	ld (0ea69h),a		;76e3   ; 0xEA69 la X
	pop af			;76e6
	and 03fh		;76e7   ; los seis bits bajos: de 0 a 63
	ld c,a			;76e9
	ld b,000h		;76ea   ; en 16 bits
	push af			;76ec
	ld a,(0ea69h)		;76ed   ; 0xEA69 la X
	and 03fh		;76f0   ; los seis bits bajos: de 0 a 63
	ld l,a			;76f2
	ld h,000h		;76f3   ; el indice, en 16 bits
	add hl,hl			;76f5   ; x2
	add hl,hl			;76f6   ; x4
	add hl,hl			;76f7   ; x8
	add hl,hl			;76f8   ; x16
	add hl,hl			;76f9   ; x32
	add hl,hl			;76fa   ; x64
	add hl,bc			;76fb   ; 64 por columna: la casilla
	ld bc,0c100h		;76fc   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;76ff   ; el que toca
	ld (hl),e			;7700
	ld hl,0e260h		;7701   ; desde la primera columna que se ve
	sub (hl)			;7704
	ld e,a			;7705
	pop af			;7706
	ld hl,0e261h		;7707   ; 0xE261 fila del mapa que se ve la primera
	sub (hl)			;770a
	ld l,a			;770b
	ld a,(0e25bh)		;770c   ; 0xE25B el mapa da la vuelta
	or a			;770f   ; es cero?
	jp z,pon_mapa_ve		;7710   ; pon_mapa_ve: Si se ve
	ld a,e			;7713
	and 03fh		;7714   ; los seis bits bajos: de 0 a 63
	ld e,a			;7716
	ld a,l			;7717
	and 03fh		;7718   ; los seis bits bajos: de 0 a 63
	ld l,a			;771a
pon_mapa_ve:		; Si se ve
	ld a,e			;771b
	cp 010h		;771c
	ret nc			;771e
	ld a,l			;771f
	cp 00ch		;7720
	ret nc			;7722
	push hl			;7723
	ld c,e			;7724
	ld b,000h		;7725   ; en 16 bits
	ld h,000h		;7727
	add hl,hl			;7729   ; x2
	add hl,hl			;772a   ; x4
	add hl,hl			;772b   ; x8
	add hl,hl			;772c   ; x16
	add hl,bc			;772d
	ld bc,0e6c5h		;772e   ; 0xE6C5 las casillas que se ven
	add hl,bc			;7731
	ld a,(hl)			;7732
	pop hl			;7733
	cp 062h		;7734   ; tapada por lo que no se ve
	ret z			;7736
	ld a,(0ea6ah)		;7737   ; 0xEA6A la Y
	and 03fh		;773a   ; los seis bits bajos: de 0 a 63
	ld c,a			;773c
	ld h,000h		;773d
	add hl,hl			;773f   ; x2
	add hl,hl			;7740   ; x4
	add hl,hl			;7741   ; x8
	add hl,hl			;7742   ; x16
	push hl			;7743
	ld l,e			;7744
	ld h,000h		;7745   ; el indice, en 16 bits
	add hl,hl			;7747   ; x2
	add hl,hl			;7748   ; x4
	add hl,hl			;7749   ; x8
	add hl,hl			;774a   ; x16
	pop de			;774b
	call pon_casilla_en		;774c   ; pon_casilla_en: Pone la casilla C en el punto X = HL, Y = DE de la pantalla
	ret			;774f
casilla_grupo:		; La casilla en que se esta
	ld a,(0e10eh)		;7750   ; 0xE10E Y
	ld e,a			;7753
	ld a,(0e10dh)		;7754   ; 0xE10D X
	call casilla		;7757   ; casilla: Que hay en la casilla X = A, Y = E del mapa
	ret			;775a

; ----------------------------------------------------------------------
; DATOS t_dx: Lo que suma a la X cada rumbo
;   0x775b..0x7764  (9 bytes)
DATA_t_dx:
	defb 000h,000h,000h,001h,000h,000h,000h,0ffh,000h	; 775b  .........

; ----------------------------------------------------------------------
; DATOS t_dy: Lo que suma a la Y
;   0x7764..0x776d  (9 bytes)
DATA_t_dy:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h	; 7764  .........

; ======================================================================
; CODIGO 0x776d..0x798a  (541 bytes)
; ======================================================================


casilla_delante:		; La casilla de delante
	ld a,001h		;776d
	call casilla_a		;776f   ; casilla_a: La que hay A pasos adelante
	ret			;7772
casilla_a:		; La que hay A pasos adelante
	ld hl,0e234h		;7773   ; 0xE234 rumbo
	ld c,(hl)			;7776
	ld b,000h		;7777   ; en 16 bits
	ld hl,07764h		;7779   ; tabla t_dy
	add hl,bc			;777c   ; la entrada que toca
	ld (0ea6bh),a		;777d   ; 0xEA6B cuantos pasos
	ld a,(hl)			;7780
	push af			;7781
	ld a,(0ea6bh)		;7782   ; 0xEA6B cuantos pasos
	ld b,a			;7785
	ld (0ea6bh),a		;7786   ; 0xEA6B cuantos pasos
	pop af			;7789
	call multiplica_8		;778a   ; multiplica_8: A = A * B
	ld hl,0e10eh		;778d   ; 0xE10E Y
	add a,(hl)			;7790
	ld e,a			;7791
	push de			;7792
	ld hl,0e234h		;7793   ; 0xE234 rumbo
	ld c,(hl)			;7796
	ld b,000h		;7797   ; en 16 bits
	ld hl,0775bh		;7799   ; tabla t_dx
	add hl,bc			;779c   ; la entrada que toca
	ld a,(hl)			;779d   ; lo que pone la tabla
	push af			;779e
	ld a,(0ea6bh)		;779f   ; 0xEA6B cuantos pasos
	ld b,a			;77a2
	pop af			;77a3
	call multiplica_8		;77a4   ; multiplica_8: A = A * B
	ld hl,0e10dh		;77a7   ; 0xE10D X
	add a,(hl)			;77aa
	pop de			;77ab
	call casilla		;77ac   ; casilla: Que hay en la casilla X = A, Y = E del mapa
	ret			;77af
hay_cofre:		; Si hay un cofre: debajo, delante o detras de un mostrador
	ld a,(0e114h)		;77b0   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;77b3   ; compara con 3
	jp nz,hay_cofre_fuera		;77b5   ; hay_cofre_fuera: Fuera, la 10h
	ld a,(0e7e6h)		;77b8   ; 0xE7E6 Y en el calabozo
	ld e,a			;77bb
	ld a,(0e7e5h)		;77bc   ; 0xE7E5 X en el calabozo
	call casilla_calabozo		;77bf   ; casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 00bh		;77c2   ; compara con 11
	jp nz,hay_cofre_no		;77c4   ; en el calabozo, la casilla 0Bh
	ld a,001h		;77c7   ; devuelve 1
	ret			;77c9
hay_cofre_no:		; No
	xor a			;77ca   ; devuelve 0
	ret			;77cb
hay_cofre_fuera:		; Fuera, la 10h
	call casilla_grupo		;77cc   ; casilla_grupo: La casilla en que se esta
	cp 010h		;77cf   ; compara con 16
	jp z,hay_cofre_si		;77d1   ; hay_cofre_si: Si
	call casilla_delante		;77d4   ; casilla_delante: La casilla de delante
	cp 08ch		;77d7   ; compara con 140
	jp nz,hay_cofre_nada		;77d9   ; hay_cofre_nada: No
	ld a,002h		;77dc   ; un mostrador: mira detras
	call casilla_a		;77de   ; casilla_a: La que hay A pasos adelante
	cp 010h		;77e1   ; compara con 16
	jp nz,hay_cofre_nada		;77e3   ; hay_cofre_nada: No
hay_cofre_si:		; Si
	ld a,001h		;77e6   ; devuelve 1
	ret			;77e8
hay_cofre_nada:		; No
	xor a			;77e9   ; devuelve 0
	ret			;77ea
pon_cofre:		; Deja un cofre donde se ha ganado la pelea
	ld a,(0e114h)		;77eb   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;77ee   ; compara con 3
	jp nz,pon_cofre_fuera		;77f0   ; pon_cofre_fuera: Fuera, en la casilla del enemigo
	ld c,00bh		;77f3
	ld a,(0e7e6h)		;77f5   ; 0xE7E6 Y en el calabozo
	ld e,a			;77f8
	ld a,(0e7e5h)		;77f9   ; 0xE7E5 X en el calabozo
	call pon_calabozo		;77fc   ; pon_calabozo: Pone C en ella
	ret			;77ff
pon_cofre_fuera:		; Fuera, en la casilla del enemigo
	ld a,(0e93dh)		;7800   ; 0xE93D Y del enemigo en el mapa
	ld c,a			;7803
	ld b,000h		;7804   ; en 16 bits
	ld hl,0e93ch		;7806   ; 0xE93C X del enemigo en el mapa
	ld l,(hl)			;7809
	ld h,000h		;780a   ; el indice, en 16 bits
	add hl,hl			;780c   ; x2
	add hl,hl			;780d   ; x4
	add hl,hl			;780e   ; x8
	add hl,hl			;780f   ; x16
	add hl,hl			;7810   ; x32
	add hl,hl			;7811   ; x64
	add hl,bc			;7812   ; 64 por columna: la casilla
	ld bc,0c100h		;7813   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;7816   ; el que toca
	ld (hl),010h		;7817
	ret			;7819
quita_cofre:		; Quita el cofre que se abre
	ld a,(0e114h)		;781a   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;781d   ; compara con 3
	jp nz,quita_cofre_fuera		;781f   ; quita_cofre_fuera: Fuera
	call vacia_calabozo		;7822   ; vacia_calabozo: La que se pisa, a 0Dh
quita_cofre_fuera:		; Fuera
	ld a,(0e10dh)		;7825   ; 0xE10D X
	ld (0ea6ch),a		;7828   ; 0xEA6C la X
	push af			;782b
	ld a,(0e10eh)		;782c   ; 0xE10E Y
	push af			;782f
	call casilla_grupo		;7830   ; casilla_grupo: La casilla en que se esta
	pop hl			;7833
	ld l,h			;7834
	pop de			;7835
	ld e,d			;7836
	cp 010h		;7837
	jp z,quita_cofre_ya		;7839   ; quita_cofre_ya: En esa casilla
	push hl			;783c
	ld hl,0e234h		;783d   ; 0xE234 rumbo
	ld c,(hl)			;7840
	ld b,000h		;7841   ; en 16 bits
	ld hl,0775bh		;7843   ; tabla t_dx
	add hl,bc			;7846   ; la entrada que toca
	ld a,(hl)			;7847   ; lo que pone la tabla
	add a,a			;7848
	add a,e			;7849
	ld (0ea6ch),a		;784a   ; 0xEA6C la X
	ld hl,0e234h		;784d   ; 0xE234 rumbo
	ld c,(hl)			;7850
	ld b,000h		;7851   ; en 16 bits
	ld hl,07764h		;7853   ; tabla t_dy
	add hl,bc			;7856   ; la entrada que toca
	ld a,(hl)			;7857   ; lo que pone la tabla
	add a,a			;7858
	pop hl			;7859
	add a,l			;785a
	ld l,a			;785b
quita_cofre_ya:		; En esa casilla
	ld a,(0ea6ch)		;785c   ; 0xEA6C la X
	and 03fh		;785f   ; los seis bits bajos: de 0 a 63
	ld e,a			;7861
	ld a,l			;7862
	and 03fh		;7863   ; los seis bits bajos: de 0 a 63
	ld c,a			;7865
	ld b,000h		;7866   ; en 16 bits
	ld a,e			;7868
	add a,040h		;7869
	ld l,a			;786b
	ld h,000h		;786c   ; el indice, en 16 bits
	add hl,hl			;786e   ; x2
	add hl,hl			;786f   ; x4
	add hl,hl			;7870   ; x8
	add hl,hl			;7871   ; lo que habia debajo, en la copia del mapa
	add hl,hl			;7872   ; x32
	add hl,hl			;7873   ; x64
	add hl,bc			;7874   ; 64 por columna: la casilla
	push bc			;7875
	ld bc,0c100h		;7876   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;7879   ; el que toca
	ld a,(hl)			;787a
	cp 010h		;787b
	jp nz,quita_cofre_pon		;787d   ; quita_cofre_pon: La deja, y hay que repintar
	ld a,011h		;7880   ; si era el propio cofre, suelo
quita_cofre_pon:		; La deja, y hay que repintar
	pop bc			;7882
	ld b,000h		;7883
	ld l,e			;7885
	ld h,000h		;7886   ; el indice, en 16 bits
	add hl,hl			;7888   ; x2
	add hl,hl			;7889   ; x4
	add hl,hl			;788a   ; x8
	add hl,hl			;788b   ; x16
	add hl,hl			;788c   ; x32
	add hl,hl			;788d   ; x64
	add hl,bc			;788e   ; 64 por columna: la casilla
	ld bc,0c100h		;788f   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;7892   ; el que toca
	ld (hl),a			;7893
	ld a,001h		;7894
	ld (0e935h),a		;7896   ; 0xE935 hay que volver a pintar el sitio
	ret			;7899
abre_cofre:		; Abre un cofre: E la habilidad contra la trampa
	ld a,e			;789a
	ld (0ea6fh),a		;789b   ; 0xEA6F su habilidad
	ld (0ea6dh),hl		;789e   ; 0xEA6D quien lo abre
	push hl			;78a1
	call quita_cofre		;78a2   ; quita_cofre: Quita el cofre que se abre
	ld a,00dh		;78a5   ; sonido 13: abre un cofre
	ld (0c001h),a		;78a7   ; 0xC001 sonido que se pide
	ld a,(0e113h)		;78aa   ; 0xE113 lugar
	cp 005h		;78ad   ; compara con 5
	jp z,cofre_robo		;78af   ; en el castillo de Lord British o en un pueblo
	ld a,(0e114h)		;78b2   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 004h		;78b5   ; compara con 4
	jp nz,cofre_dentro		;78b7   ; cofre_dentro: Que lleva
cofre_robo:		; Le pueden ver
	call 041a8h		;78ba   ; azar: Un byte al azar
	and 001h		;78bd
	jp z,cofre_dentro		;78bf   ; a medias, le descubren: ya no son amigos
	ld c,01eh		;78c2
	ld e,0f7h		;78c4   ; mensaje F7: Os han descubierto.
	xor a			;78c6
	call 057b1h		;78c7   ; mensaje_y_espera: El mensaje E, y espera C cuadros
	call 0892ch		;78ca   ; b02 enfada: Desde ahora todos persiguen al grupo, y salen guardias
cofre_dentro:		; Que lleva
	pop hl			;78cd
	push hl			;78ce
	call cofre_plata		;78cf   ; cofre_plata: El pico de plata
	pop hl			;78d2
	or a			;78d3
	ret nz			;78d4
	push hl			;78d5
	call cofre_oro		;78d6   ; el pico de plata
	pop hl			;78d9
	or a			;78da
	ret nz			;78db
	push hl			;78dc
	ld a,034h		;78dd
	call 0878fh		;78df   ; el de oro
	add a,030h		;78e2
	ld e,a			;78e4
	ld d,000h		;78e5
	pop hl			;78e7   ; de 48 a 100 monedas
	call 08294h		;78e8   ; b02 suma_dinero: Lo mismo con el dinero
	ld e,010h		;78eb   ; mensaje 10: {nombre} ha conseguido {cosa} de oro.
	xor a			;78ed
	call 08231h		;78ee   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,063h		;78f1
	call 0878fh		;78f3   ; b02 dado: Un numero al azar de 0 a A
	ld h,a			;78f6
	ld a,(0ea6fh)		;78f7   ; la trampa
	cp h			;78fa
	ret nc			;78fb
	ld hl,(0ea6dh)		;78fc   ; 0xEA6D quien lo abre
	call trampa		;78ff   ; trampa: Cae en una trampa
	ret			;7902   ; salta si el azar pasa de la habilidad
cofre_plata:		; El pico de plata: calabozo 17h, en X = 1, Y = 15, y una sola vez
	ld a,(0e119h)		;7903   ; 0xE119 ya se ha cogido el pico de plata
	or a			;7906   ; es cero?
	jp nz,cofre_plata_no		;7907   ; cofre_plata_no: No es ese
	ld a,(0e113h)		;790a   ; 0xE113 lugar
	cp 017h		;790d   ; compara con 23
	jp nz,cofre_plata_no		;790f   ; cofre_plata_no: No es ese
	ld a,(0e7e5h)		;7912   ; 0xE7E5 X en el calabozo
	dec a			;7915   ; era 1?
	jp nz,cofre_plata_no		;7916   ; cofre_plata_no: No es ese
	ld a,(0e7e6h)		;7919   ; 0xE7E6 Y en el calabozo
	cp 00fh		;791c   ; compara con 15
	jp nz,cofre_plata_no		;791e   ; cofre_plata_no: No es ese
	ld e,0d4h		;7921   ; mensaje D4: {nombre} ha abierto el cofre. ¡Dentro estaba el pico de plata!
	xor a			;7923
	push hl			;7924
	call 08231h		;7925   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	pop hl			;7928
	ld bc,0002ah		;7929   ; ficha +0x2A: pico de plata
	add hl,bc			;792c   ; donde esta ese dato
	ld a,001h		;792d
	ld (hl),a			;792f
	ld (0e119h),a		;7930   ; 0xE119 ya se ha cogido el pico de plata
	ret			;7933
cofre_plata_no:		; No es ese
	xor a			;7934   ; devuelve 0
	ret			;7935
cofre_oro:		; El de oro: lugar 3, en X = 32, Y = 21, y una sola vez
	ld a,(0e118h)		;7936   ; 0xE118 ya se ha cogido el pico de oro
	or a			;7939   ; es cero?
	jp nz,cofre_oro_no		;793a   ; cofre_oro_no: No es ese
	ld a,(0e113h)		;793d   ; 0xE113 lugar
	cp 003h		;7940   ; compara con 3
	jp nz,cofre_oro_no		;7942   ; cofre_oro_no: No es ese
	ld a,(0e10dh)		;7945   ; 0xE10D X
	cp 020h		;7948   ; compara con 32
	jp nz,cofre_oro_no		;794a   ; cofre_oro_no: No es ese
	ld a,(0e10eh)		;794d   ; 0xE10E Y
	cp 015h		;7950   ; compara con 21
	jp nz,cofre_oro_no		;7952   ; cofre_oro_no: No es ese
	ld e,0d5h		;7955   ; mensaje D5: {nombre} ha abierto el cofre. ¡Dentro estaba el pico de oro!
	xor a			;7957
	push hl			;7958
	call 08231h		;7959   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	pop hl			;795c
	ld bc,0002bh		;795d   ; ficha +0x2B: pico de oro
	add hl,bc			;7960   ; donde esta ese dato
	ld a,001h		;7961
	ld (hl),a			;7963
	ld (0e118h),a		;7964   ; 0xE118 ya se ha cogido el pico de oro
	ret			;7967
cofre_oro_no:		; No es ese
	xor a			;7968   ; devuelve 0
	ret			;7969
pon_casilla_en:		; Pone la casilla C en el punto X = HL, Y = DE de la pantalla
	ld b,c			;796a
	push bc			;796b
	ld bc,00008h		;796c
	add hl,bc			;796f
	ld b,003h		;7970   ; 3 bits a la derecha
	call parte_2n_16		;7972   ; parte_2n_16: HL entre 2 elevado a B
	push hl			;7975
	ld hl,00008h		;7976
	add hl,de			;7979
	add hl,hl			;797a   ; x2
	add hl,hl			;797b   ; x4
	pop de			;797c
	add hl,de			;797d
	ld bc,017dfh		;797e
	add hl,bc			;7981
	pop af			;7982
	add a,a			;7983   ; x2
	add a,a			;7984   ; x4
	ld e,a			;7985
	call 04408h		;7986   ; pon_casilla: Cuatro letras seguidas desde E en la tabla de nombres, en HL
	ret			;7989

; ----------------------------------------------------------------------
; DATOS pal_mundo: Paleta 0: el mundo
;   0x798a..0x79aa  (32 bytes)
DATA_pal_mundo:
	defb 000h,000h,000h,000h,041h,002h,027h,004h,027h,002h,061h,001h,011h,004h,022h,006h	; 798a  ....A.'.'.a...".
	defb 044h,004h,061h,003h,075h,005h,063h,004h,051h,002h,064h,006h,062h,003h,077h,007h	; 799a  D.a.u.c.Q.d.b.w.

; ----------------------------------------------------------------------
; DATOS pal_salida: Paleta 7: la escena de salida
;   0x79aa..0x79ca  (32 bytes)
DATA_pal_salida:
	defb 000h,000h,000h,000h,041h,002h,027h,004h,027h,002h,061h,001h,004h,000h,022h,006h	; 79aa  ....A.'.'.a...".
	defb 044h,004h,061h,003h,075h,005h,063h,004h,051h,002h,064h,006h,062h,003h,077h,007h	; 79ba  D.a.u.c.Q.d.b.w.

; ----------------------------------------------------------------------
; DATOS pal_ambrosia: Paleta 1: Ambrosia
;   0x79ca..0x79ea  (32 bytes)
DATA_pal_ambrosia:
	defb 000h,000h,000h,000h,041h,002h,027h,004h,027h,002h,061h,001h,033h,003h,066h,006h	; 79ca  ....A.'.'.a.3.f.
	defb 055h,005h,034h,003h,075h,005h,063h,004h,051h,002h,044h,004h,062h,003h,077h,007h	; 79da  U.4.u.c.Q.D.b.w.

; ----------------------------------------------------------------------
; DATOS pal_portada: Paleta 6: la portada
;   0x79ea..0x7a0a  (32 bytes)
DATA_pal_portada:
	defb 000h,000h,000h,000h,005h,000h,047h,006h,007h,003h,047h,006h,047h,000h,000h,000h	; 79ea  ......G...G.G...
	defb 000h,000h,077h,005h,070h,003h,066h,006h,004h,000h,012h,001h,055h,005h,077h,007h	; 79fa  ..w.p.f.....U.w.

; ----------------------------------------------------------------------
; DATOS pal_creditos: Paleta 8: el principio y los creditos
;   0x7a0a..0x7a2a  (32 bytes)
DATA_pal_creditos:
	defb 000h,000h,000h,000h,041h,002h,027h,004h,027h,002h,061h,001h,020h,000h,022h,006h	; 7a0a  ....A.'.'.a. .".
	defb 044h,004h,005h,000h,075h,005h,063h,004h,051h,002h,064h,006h,062h,003h,077h,007h	; 7a1a  D...u.c.Q.d.b.w.

; ----------------------------------------------------------------------
; DATOS t_paletas: Las nueve paletas: 0, 2, 4 y 5 la misma, 1 Ambrosia, 3 la
;   que haya puesta (los calabozos), 6 la portada, 7 la escena de salida y 8
;   el principio
;   0x7a2a..0x7a3c  (18 bytes)
DATA_t_paletas:
	defb 08ah,079h	; 7a2a
	defb 0cah,079h	; 7a2c
	defb 08ah,079h	; 7a2e
	defb 096h,0e2h	; 7a30
	defb 08ah,079h	; 7a32
	defb 08ah,079h	; 7a34
	defb 0eah,079h	; 7a36
	defb 0aah,079h	; 7a38
	defb 00ah,07ah	; 7a3a

; ======================================================================
; CODIGO 0x7a3c..0x7a9b  (95 bytes)
; ======================================================================


pon_sitio_colores:		; Trae la paleta de la clase de sitio A
	ld l,a			;7a3c
	ld h,000h		;7a3d   ; el indice, en 16 bits
	add hl,hl			;7a3f   ; x2: dos bytes por entrada
	ld bc,07a2ah		;7a40   ; tabla t_paletas
	add hl,bc			;7a43   ; la entrada que toca
	ld a,(hl)			;7a44   ; lo que pone la tabla
	inc hl			;7a45
	ld h,(hl)			;7a46
	ld l,a			;7a47   ; en HL
	ld de,0e276h		;7a48   ; 0xE276 la paleta del sitio
	ld bc,00020h		;7a4b
	call 044aeh		;7a4e   ; copia: LDIR
	ret			;7a51
enciende_luz:		; Luz para A pasos: la vista se aclara poco a poco
	ld (0ea70h),a		;7a52   ; 0xEA70 los pasos de luz
	call 0501ah		;7a55   ; los nombres de debajo
	xor a			;7a58
enciende_luz_otra:		; Un paso
	cp 008h		;7a59
	jp nc,enciende_luz_viento		;7a5b   ; enciende_luz_viento: El viento
	push af			;7a5e
	ld a,004h		;7a5f   ; 4 cuadros
	call espera_cuadros		;7a61   ; espera_cuadros: Espera A cuadros
	pop af			;7a64
	push af			;7a65
	call luz		;7a66   ; luz: Los colores de la vista con A de luz
	pop af			;7a69
	inc a			;7a6a
	jp enciende_luz_otra		;7a6b   ; enciende_luz_otra: Un paso
enciende_luz_viento:		; El viento
	call 05025h		;7a6e   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld e,01ah		;7a71   ; mensaje 1A: Todo se ha iluminado a tu alrededor.
	xor a			;7a73
	call 08231h		;7a74   ; en una casilla de viento se apaga
	ld a,(0e7e6h)		;7a77   ; 0xE7E6 Y en el calabozo
	ld e,a			;7a7a
	ld a,(0e7e5h)		;7a7b   ; 0xE7E5 X en el calabozo
	call casilla_calabozo		;7a7e   ; casilla_calabozo: Que hay en la casilla X = A, Y = E de este piso
	cp 009h		;7a81   ; compara con 9
	jp nz,enciende_luz_ya		;7a83   ; enciende_luz_ya: Queda la cuenta
	xor a			;7a86
	ld (0e7ech),a		;7a87   ; 0xE7EC pasos que queda de luz
	call luz		;7a8a   ; luz: Los colores de la vista con A de luz
	ld e,034h		;7a8d   ; mensaje 34: Pero ha soplado un viento extraño y todo se ha quedado a oscuras.
	xor a			;7a8f
	call 08231h		;7a90   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ret			;7a93
enciende_luz_ya:		; Queda la cuenta
	ld a,(0ea70h)		;7a94   ; 0xEA70 los pasos de luz
	ld (0e7ech),a		;7a97   ; 0xE7EC pasos que queda de luz
	ret			;7a9a

; ----------------------------------------------------------------------
; DATOS pal_vista: La paleta de la vista del calabozo, con toda la luz
;   0x7a9b..0x7abb  (32 bytes)
DATA_pal_vista:
	defb 000h,000h,000h,000h,041h,002h,027h,004h,027h,002h,071h,001h,011h,004h,022h,006h	; 7a9b  ....A.'.'.q...".
	defb 020h,003h,040h,004h,070h,007h,063h,004h,061h,003h,064h,006h,052h,004h,077h,007h	; 7aab   .@.p.c.a.d.R.w.

; ======================================================================
; CODIGO 0x7abb..0x7b88  (205 bytes)
; ======================================================================


luz:		; Los colores de la vista con A de luz (0 a oscuras, 7 entera)
	ld e,a			;7abb
	xor a			;7abc
luz_color:		; Un color
	cp 00fh		;7abd
	ret nc			;7abf
	ld l,a			;7ac0
	ld h,000h		;7ac1   ; el indice, en 16 bits
	add hl,hl			;7ac3   ; x2: dos bytes por entrada
	ld bc,07a9bh		;7ac4   ; tabla pal_vista
	add hl,bc			;7ac7   ; la entrada que toca
	ld (0ea71h),a		;7ac8   ; 0xEA71 el color
	ld a,(hl)			;7acb   ; la palabra a la que apunta
	inc hl			;7acc
	ld h,(hl)			;7acd
	ld l,a			;7ace   ; en HL
	push de			;7acf
	call color_a		;7ad0   ; color_a: Recorta el rojo, el verde y el azul de un color a E
	ex de,hl			;7ad3
	ld a,(0ea71h)		;7ad4   ; 0xEA71 el color
	ld l,a			;7ad7
	ld h,000h		;7ad8   ; el indice, en 16 bits
	add hl,hl			;7ada   ; x2: dos bytes por entrada
	ld bc,0e276h		;7adb   ; 0xE276 la paleta del sitio
	add hl,bc			;7ade   ; el que toca
	ld (hl),e			;7adf   ; guarda DE
	inc hl			;7ae0
	ld (hl),d			;7ae1
	ld l,a			;7ae2
	ld h,000h		;7ae3   ; el indice, en 16 bits
	add hl,hl			;7ae5   ; x2: dos bytes por entrada
	ld bc,0e296h		;7ae6   ; 0xE296 la paleta puesta
	add hl,bc			;7ae9   ; el que toca
	ld (hl),e			;7aea   ; guarda DE
	inc hl			;7aeb
	ld (hl),d			;7aec
	push af			;7aed
	call 04446h		;7aee   ; pon_color: El color A de la paleta
	pop af			;7af1
	inc a			;7af2
	pop de			;7af3
	jp luz_color		;7af4   ; luz_color: Un color
enciende:		; Los colores, poco a poco: A = 1 se encienden, 0 se apagan
	ld (0ea72h),a		;7af7   ; 0xEA72 encender o apagar
	ld l,000h		;7afa
enciende_paso:		; Un paso de ocho
	ld a,l			;7afc
	cp 008h		;7afd
	ret nc			;7aff
enciende_espera:		; Cuatro cuadros
	ld a,(0e2b8h)		;7b00   ; 0xE2B8 cuadros pasados
	cp 004h		;7b03   ; compara con 4
	jp c,enciende_espera		;7b05   ; enciende_espera: Cuatro cuadros
	xor a			;7b08
	ld (0e2b8h),a		;7b09   ; 0xE2B8 cuadros pasados
	ld a,(0ea72h)		;7b0c   ; 0xEA72 encender o apagar
	or a			;7b0f   ; es cero?
	jp z,enciende_apaga		;7b10   ; enciende_apaga: Al reves
	ld a,l			;7b13
	jp enciende_pon		;7b14   ; enciende_pon: Los pone
enciende_apaga:		; Al reves
	ld a,007h		;7b17
	sub l			;7b19
enciende_pon:		; Los pone
	ld e,010h		;7b1a
	push hl			;7b1c
	call paleta_a		;7b1d   ; paleta_a: La paleta del sitio, con A de luz como mucho
	pop hl			;7b20
	inc l			;7b21
	jp enciende_paso		;7b22   ; enciende_paso: Un paso de ocho
paleta_a:		; La paleta del sitio, con A de luz como mucho
	ld l,a			;7b25
	xor a			;7b26
paleta_a_color:		; Un color
	cp e			;7b27
	ret nc			;7b28
	push de			;7b29
	ld e,l			;7b2a
	push af			;7b2b
	ld a,l			;7b2c
	ld (0ea73h),a		;7b2d   ; 0xEA73 el color
	pop af			;7b30
	ld l,a			;7b31
	ld h,000h		;7b32   ; el indice, en 16 bits
	add hl,hl			;7b34   ; x2: dos bytes por entrada
	ld bc,0e276h		;7b35   ; 0xE276 la paleta del sitio
	add hl,bc			;7b38   ; el que toca
	push af			;7b39
	ld a,(hl)			;7b3a   ; la palabra a la que apunta
	inc hl			;7b3b
	ld h,(hl)			;7b3c
	ld l,a			;7b3d   ; en HL
	call color_a		;7b3e   ; color_a: Recorta el rojo, el verde y el azul de un color a E
	ex de,hl			;7b41
	pop af			;7b42
	push af			;7b43
	call 04446h		;7b44   ; pon_color: El color A de la paleta
	pop af			;7b47
	inc a			;7b48
	pop de			;7b49
	ld hl,(0ea73h)		;7b4a   ; 0xEA73 el color
	jp paleta_a_color		;7b4d   ; paleta_a_color: Un color
color_a:		; Recorta el rojo, el verde y el azul de un color a E
	ld c,e			;7b50
	ld a,h			;7b51
	ld e,a			;7b52
	ld a,c			;7b53
	cp e			;7b54
	jp nc,L_7B59		;7b55
	ld e,c			;7b58
L_7B59:
	push de			;7b59
	ld a,l			;7b5a
	and 007h		;7b5b
	ld e,c			;7b5d
	ld b,a			;7b5e
	ld a,c			;7b5f
	cp b			;7b60
	jp nc,L_7B69		;7b61
	ld a,l			;7b64
	and 0f0h		;7b65
	or e			;7b67
	ld l,a			;7b68
L_7B69:
	ld a,l			;7b69
	rrca			;7b6a   ; entre 2
	rrca			;7b6b   ; entre 4
	rrca			;7b6c   ; entre 8
	rrca			;7b6d   ; entre 16
	and 00fh		;7b6e   ; de puntos a casillas
	and 007h		;7b70
	ld b,a			;7b72
	ld a,e			;7b73
	cp b			;7b74
	jp nc,L_7B83		;7b75
	ld a,e			;7b78
	add a,a			;7b79   ; x2
	add a,a			;7b7a   ; x4
	add a,a			;7b7b   ; x8
	add a,a			;7b7c
	ld b,a			;7b7d
	ld a,l			;7b7e
	and 00fh		;7b7f
	or b			;7b81
	ld l,a			;7b82
L_7B83:
	ld a,l			;7b83
	pop de			;7b84
	ld h,e			;7b85
	ld l,a			;7b86
	ret			;7b87

; ----------------------------------------------------------------------
; DATOS pal_negra: Una paleta entera a cero
;   0x7b88..0x7ba8  (32 bytes)
DATA_pal_negra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b88  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b98  ................

; ======================================================================
; CODIGO 0x7ba8..0x7e7c  (724 bytes)
; ======================================================================


pon_colores:		; De golpe: A = 0 en negro; si no, la del sitio
	or a			;7ba8
	jp z,pon_colores_negro		;7ba9   ; pon_colores_negro: Negro
	ld hl,0e276h		;7bac   ; 0xE276 la paleta del sitio
	jp pon_colores_ya		;7baf   ; pon_colores_ya: Los 16
pon_colores_negro:		; Negro
	ld hl,07b88h		;7bb2   ; tabla pal_negra
pon_colores_ya:		; Los 16
	ld e,000h		;7bb5
	ld c,010h		;7bb7
	call 04434h		;7bb9   ; pon_paleta: C colores desde el E, sacados de HL
	ret			;7bbc
espera_cuadros:		; Espera A cuadros
	ld l,a			;7bbd
	xor a			;7bbe
	ld (0e2b8h),a		;7bbf   ; 0xE2B8 cuadros pasados
espera_cuadros_mas:		; Mas
	ld a,(0e2b8h)		;7bc2   ; 0xE2B8 cuadros pasados
	cp l			;7bc5
	jp c,espera_cuadros_mas		;7bc6   ; espera_cuadros_mas: Mas
	ret			;7bc9
rumbo_repite:		; El rumbo, con repeticion a los 13 cuadros
	call 04119h		;7bca   ; rumbo: El rumbo
	ld l,a			;7bcd
	ld a,(0e2bah)		;7bce   ; 0xE2BA rumbo de antes
	cp l			;7bd1
	jp z,rumbo_repite_mira		;7bd2   ; rumbo_repite_mira: El mismo de antes
	xor a			;7bd5
	ld (0e2b9h),a		;7bd6   ; 0xE2B9 cuadros con la misma tecla
	ld a,l			;7bd9
	ld (0e2bah),a		;7bda   ; 0xE2BA rumbo de antes
	ret			;7bdd
rumbo_repite_mira:		; El mismo de antes
	ld a,(0e2bah)		;7bde   ; 0xE2BA rumbo de antes
	or a			;7be1   ; es cero?
	jp z,rumbo_repite_no		;7be2   ; rumbo_repite_no: Todavia no
	ld a,(0e2b9h)		;7be5   ; 0xE2B9 cuadros con la misma tecla
	cp 00dh		;7be8   ; compara con 13
	jp c,rumbo_repite_no		;7bea   ; rumbo_repite_no: Todavia no
	xor a			;7bed
	ld (0e2b9h),a		;7bee   ; 0xE2B9 cuadros con la misma tecla
	ld a,(0e2bah)		;7bf1   ; 0xE2BA rumbo de antes
	ret			;7bf4
rumbo_repite_no:		; Todavia no
	xor a			;7bf5   ; devuelve 0
	ret			;7bf6
boton_1_repite:		; El primer boton, con repeticion a los 19 cuadros
	call 0413bh		;7bf7   ; boton_1: El primer boton
	ld l,a			;7bfa
	ld a,(0e2bbh)		;7bfb   ; 0xE2BB boton 1 de antes
	cp l			;7bfe
	jp z,boton_1_repite_mira		;7bff   ; boton_1_repite_mira: El mismo
	xor a			;7c02
	ld (0e2b9h),a		;7c03   ; 0xE2B9 cuadros con la misma tecla
	ld a,l			;7c06
	ld (0e2bbh),a		;7c07   ; 0xE2BB boton 1 de antes
	ret			;7c0a
boton_1_repite_mira:		; El mismo
	ld a,(0e2bbh)		;7c0b   ; 0xE2BB boton 1 de antes
	or a			;7c0e   ; es cero?
	jp z,boton_1_repite_no		;7c0f   ; boton_1_repite_no: Todavia no
	ld a,(0e2b9h)		;7c12   ; 0xE2B9 cuadros con la misma tecla
	cp 013h		;7c15   ; compara con 19
	jp c,boton_1_repite_no		;7c17   ; boton_1_repite_no: Todavia no
	xor a			;7c1a
	ld (0e2b9h),a		;7c1b   ; 0xE2B9 cuadros con la misma tecla
	ld a,(0e2bbh)		;7c1e   ; 0xE2BB boton 1 de antes
	ret			;7c21
boton_1_repite_no:		; Todavia no
	xor a			;7c22   ; devuelve 0
	ret			;7c23
boton_2_repite:		; El segundo, igual. No la llama nadie
	call 047a2h		;7c24   ; boton_2: El segundo boton de cualquiera
	ld l,a			;7c27
	ld a,(0e2bch)		;7c28   ; 0xE2BC boton 2 de antes
	cp l			;7c2b
	jp z,L_7C38		;7c2c
	xor a			;7c2f
	ld (0e2b9h),a		;7c30   ; 0xE2B9 cuadros con la misma tecla
	ld a,l			;7c33
	ld (0e2bch),a		;7c34   ; 0xE2BC boton 2 de antes
	ret			;7c37
L_7C38:
	ld a,(0e2bch)		;7c38   ; 0xE2BC boton 2 de antes
	or a			;7c3b   ; es cero?
	jp z,L_7C4F		;7c3c
	ld a,(0e2b9h)		;7c3f   ; 0xE2B9 cuadros con la misma tecla
	cp 013h		;7c42   ; compara con 19
	jp c,L_7C4F		;7c44
	xor a			;7c47
	ld (0e2b9h),a		;7c48   ; 0xE2B9 cuadros con la misma tecla
	ld a,(0e2bch)		;7c4b   ; 0xE2BC boton 2 de antes
	ret			;7c4e
L_7C4F:
	xor a			;7c4f   ; devuelve 0
	ret			;7c50
a_screen_5:		; Pasa a SCREEN 5
	ld e,000h		;7c51
	ld a,006h		;7c53
	call 0419ah		;7c55   ; M4 y M3
	call 05378h		;7c58   ; apaga_pantalla: R#1 sin el bit 6
	ld e,009h		;7c5b
	ld a,080h		;7c5d
	call 0419ah		;7c5f   ; sin sprites de mas
	call 053b6h		;7c62   ; borra_pagina: Rellena de negro la SCREEN 5
	ld e,002h		;7c65
	ld a,05fh		;7c67   ; la pagina 2
	call 0419ah		;7c69   ; vdp_registro: A al registro E del VDP
	ld a,008h		;7c6c   ; paleta 8
	call pon_sitio_colores		;7c6e   ; pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld a,001h		;7c71   ; 1
	call pon_colores		;7c73   ; pon_colores: De golpe
	call 05380h		;7c76   ; enciende_pantalla: R#1 con el bit 6
	ld a,004h		;7c79
	ld (0e273h),a		;7c7b   ; 0xE273 3, SCREEN 4; 4, SCREEN 5
	ret			;7c7e
a_screen_4:		; Vuelve a SCREEN 4
	ld e,000h		;7c7f
	ld a,004h		;7c81
	call 0419ah		;7c83   ; vdp_registro: A al registro E del VDP
	ld e,009h		;7c86
	xor a			;7c88
	call 0419ah		;7c89   ; vdp_registro: A al registro E del VDP
	ld a,003h		;7c8c
	ld (0e273h),a		;7c8e   ; 0xE273 3, SCREEN 4; 4, SCREEN 5
	ret			;7c91
coloca_grupo:		; Pone a los cuatro en el sitio del grupo, y cuenta los vivos
	ld de,0e226h		;7c92   ; 0xE226 una ficha antes de la primera del grupo
	xor a			;7c95
	ld (0e933h),a		;7c96   ; 0xE933 cuantos quedan vivos
coloca_uno:		; Uno
	cp 004h		;7c99   ; compara con 4
	jp nc,coloca_vista		;7c9b   ; coloca_vista: Lo que se ve empieza siete casillas a la izquierda y cinco arriba
	ld l,a			;7c9e
	ld h,000h		;7c9f   ; el indice, en 16 bits
	ld c,l			;7ca1
	ld b,h			;7ca2
	add hl,hl			;7ca3   ; el estado
	add hl,hl			;7ca4   ; x4
	add hl,hl			;7ca5   ; x8
	add hl,hl			;7ca6   ; x16
	add hl,hl			;7ca7   ; x32
	add hl,hl			;7ca8   ; x64
	add hl,bc			;7ca9   ; x65: la ficha de un personaje
	ld bc,0e136h		;7caa   ; 0xE136 estado
	add hl,bc			;7cad   ; el que toca
	push af			;7cae
	ld a,(hl)			;7caf
	cp 003h		;7cb0
	jp nc,coloca_muerto		;7cb2   ; coloca_muerto: Muerto
	ld a,001h		;7cb5
	jp coloca_pon		;7cb7   ; coloca_pon: Su ficha
coloca_muerto:		; Muerto
	xor a			;7cba
coloca_pon:		; Su ficha
	ld hl,00008h		;7cbb
	add hl,de			;7cbe
	ld c,l			;7cbf   ; BC = HL
	ld b,h			;7cc0
	ld (bc),a			;7cc1
	ld hl,0e933h		;7cc2   ; 0xE933 cuantos quedan vivos
	add a,(hl)			;7cc5
	ld (0e933h),a		;7cc6   ; 0xE933 cuantos quedan vivos
	ld hl,0e10dh		;7cc9   ; 0xE10D X
	ld l,(hl)			;7ccc
	ld h,000h		;7ccd   ; el indice, en 16 bits
	add hl,hl			;7ccf   ; x2
	add hl,hl			;7cd0   ; x4
	add hl,hl			;7cd1   ; x8
	add hl,hl			;7cd2   ; x16
	ex de,hl			;7cd3
	ld hl,00001h		;7cd4
	add hl,bc			;7cd7   ; de casillas a puntos
	ld (hl),e			;7cd8   ; guarda DE
	inc hl			;7cd9
	ld (hl),d			;7cda
	ld hl,0e10eh		;7cdb   ; 0xE10E Y
	ld l,(hl)			;7cde
	ld h,000h		;7cdf   ; el indice, en 16 bits
	add hl,hl			;7ce1   ; x2
	add hl,hl			;7ce2   ; x4
	add hl,hl			;7ce3   ; x8
	add hl,hl			;7ce4   ; x16
	ex de,hl			;7ce5
	ld hl,00003h		;7ce6
	add hl,bc			;7ce9
	ld (hl),e			;7cea   ; guarda DE
	inc hl			;7ceb
	ld (hl),d			;7cec
	ld l,c			;7ced   ; HL = BC
	ld h,b			;7cee
	ld (0ea74h),hl		;7cef   ; 0xEA74 la ficha
	pop af			;7cf2
	ld l,a			;7cf3
	ld h,000h		;7cf4   ; el indice, en 16 bits
	ld c,l			;7cf6
	ld b,h			;7cf7
	add hl,hl			;7cf8   ; x2
	add hl,hl			;7cf9   ; x4
	add hl,hl			;7cfa   ; x8
	add hl,hl			;7cfb   ; x16
	add hl,hl			;7cfc   ; x32
	add hl,hl			;7cfd   ; x64
	add hl,bc			;7cfe   ; x65: la ficha de un personaje
	ld bc,0e131h		;7cff   ; 0xE131 oficio
	add hl,bc			;7d02   ; el que toca
	ld b,(hl)			;7d03
	ld hl,(0ea74h)		;7d04   ; 0xEA74 la ficha
	ex de,hl			;7d07
	ld hl,00005h		;7d08
	add hl,de			;7d0b
	ld (hl),b			;7d0c
	ld hl,00006h		;7d0d
	add hl,de			;7d10
	ld (hl),000h		;7d11
	ld hl,00007h		;7d13
	add hl,de			;7d16
	ld (hl),0ffh		;7d17
	ld l,a			;7d19
	ld h,000h		;7d1a   ; el indice, en 16 bits
	ld bc,0e257h		;7d1c   ; 0xE257 los tres ultimos rumbos: por ellos va la fila
	add hl,bc			;7d1f   ; el que toca
	ld (hl),000h		;7d20
	inc a			;7d22
	jp coloca_uno		;7d23   ; coloca_uno: Uno
coloca_vista:		; Lo que se ve empieza siete casillas a la izquierda y cinco arriba
	xor a			;7d26
	ld (0e24eh),a		;7d27   ; 0xE24E acaba la lista del grupo
	ld hl,(0e22fh)		;7d2a   ; 0xE22F X del grupo, en puntos
	ld bc,0ff90h		;7d2d
	add hl,bc			;7d30
	ld (0e25ch),hl		;7d31   ; 0xE25C X de lo que se ve, en puntos
	ld hl,(0e231h)		;7d34   ; 0xE231 Y del grupo, en puntos
	ld bc,0ffb0h		;7d37
	add hl,bc			;7d3a
	ld (0e25eh),hl		;7d3b   ; 0xE25E Y de lo que se ve, en puntos
	ret			;7d3e
pinta_grupo:		; Los cuatro en la pantalla
	ld a,(0e263h)		;7d3f   ; 0xE263 puntos sueltos arriba y abajo
	add a,050h		;7d42   ; el primero, en el centro
	ld c,a			;7d44
	ld a,(0e262h)		;7d45   ; 0xE262 puntos sueltos a los lados
	add a,070h		;7d48
	ld e,a			;7d4a
	xor a			;7d4b
	call 04f72h		;7d4c   ; pon_del_grupo: Uno del grupo en las dos tablas de atributos
	ld a,(0e9b6h)		;7d4f   ; 0xE9B6 van en barco
	or a			;7d52   ; es cero?
	ret nz			;7d53
	ld a,(0e236h)		;7d54   ; embarcados, solo el barco
	or a			;7d57   ; es cero?
	ret z			;7d58
	ld e,001h		;7d59
	ld hl,0e236h		;7d5b   ; 0xE236 segundo del grupo
	call pinta_uno		;7d5e   ; pinta_uno: Uno, donde diga su ficha
	ld a,(0e23eh)		;7d61   ; 0xE23E tercero del grupo
	or a			;7d64   ; es cero?
	ret z			;7d65
	ld e,002h		;7d66
	ld hl,0e23eh		;7d68   ; 0xE23E tercero del grupo
	call pinta_si_se_ve		;7d6b   ; pinta_si_se_ve: Si su casilla no esta tapada
	ld a,(0e246h)		;7d6e   ; 0xE246 cuarto del grupo
	or a			;7d71   ; es cero?
	ret z			;7d72
	ld e,003h		;7d73
	ld hl,0e246h		;7d75   ; 0xE246 cuarto del grupo
	call pinta_si_se_ve		;7d78   ; pinta_si_se_ve: Si su casilla no esta tapada
	ret			;7d7b
esconde_del_grupo:		; El A, fuera de la pantalla
	ld e,000h		;7d7c
	ld c,0d4h		;7d7e
	call 04f72h		;7d80   ; pon_del_grupo: Uno del grupo en las dos tablas de atributos
	ret			;7d83
pinta_uno:		; Uno, donde diga su ficha
	ld (0ea76h),hl		;7d84   ; 0xEA76 la ficha
	inc hl			;7d87
	ld c,(hl)			;7d88   ; la palabra, en BC
	inc hl			;7d89
	ld b,(hl)			;7d8a
	ld hl,(0e22fh)		;7d8b   ; 0xE22F X del grupo, en puntos
	ld a,c			;7d8e   ; resta de dos parejas
	sub l			;7d8f
	ld l,a			;7d90   ; la parte baja
	ld a,b			;7d91
	sbc a,h			;7d92   ; la alta, con lo que se lleve
	ld h,a			;7d93
	ld a,(0e262h)		;7d94   ; 0xE262 puntos sueltos a los lados
	add a,l			;7d97
	add a,070h		;7d98
	ld d,e			;7d9a
	push de			;7d9b
	ld e,a			;7d9c
	ld hl,(0ea76h)		;7d9d   ; 0xEA76 la ficha
	inc hl			;7da0
	inc hl			;7da1
	inc hl			;7da2
	ld c,(hl)			;7da3   ; la palabra, en BC
	inc hl			;7da4
	ld b,(hl)			;7da5
	ld hl,(0e231h)		;7da6   ; 0xE231 Y del grupo, en puntos
	ld a,c			;7da9   ; resta de dos parejas
	sub l			;7daa
	ld l,a			;7dab   ; la parte baja
	ld a,b			;7dac
	sbc a,h			;7dad   ; la alta, con lo que se lleve
	ld h,a			;7dae
	ld a,(0e263h)		;7daf   ; 0xE263 puntos sueltos arriba y abajo
	add a,l			;7db2
	add a,050h		;7db3
	ld c,a			;7db5
	pop af			;7db6
	call 04f72h		;7db7   ; pon_del_grupo: Uno del grupo en las dos tablas de atributos
	ret			;7dba
pinta_si_se_ve:		; Si su casilla no esta tapada
	ld (0ea78h),hl		;7dbb   ; 0xEA78 la ficha
	push de			;7dbe
	push hl			;7dbf
	inc hl			;7dc0
	ld a,(hl)			;7dc1   ; la palabra a la que apunta
	inc hl			;7dc2
	ld h,(hl)			;7dc3
	ld l,a			;7dc4   ; en HL
	ld b,004h		;7dc5   ; 4 bits a la derecha
	call parte_2n_16		;7dc7   ; parte_2n_16: HL entre 2 elevado a B
	ld a,l			;7dca
	ld hl,0e260h		;7dcb   ; 0xE260 columna del mapa que se ve la primera
	sub (hl)			;7dce
	ld e,a			;7dcf
	ld d,000h		;7dd0
	ld hl,(0ea78h)		;7dd2   ; 0xEA78 la ficha
	inc hl			;7dd5
	inc hl			;7dd6
	inc hl			;7dd7
	ld a,(hl)			;7dd8   ; la palabra a la que apunta
	inc hl			;7dd9
	ld h,(hl)			;7dda
	ld l,a			;7ddb   ; en HL
	ld b,004h		;7ddc   ; 4 bits a la derecha
	call parte_2n_16		;7dde   ; parte_2n_16: HL entre 2 elevado a B
	ld a,l			;7de1
	ld hl,0e261h		;7de2   ; 0xE261 fila del mapa que se ve la primera
	sub (hl)			;7de5
	ld l,a			;7de6
	ld h,000h		;7de7   ; el indice, en 16 bits
	add hl,hl			;7de9   ; x2
	add hl,hl			;7dea   ; x4
	add hl,hl			;7deb   ; x8
	add hl,hl			;7dec   ; x16
	add hl,de			;7ded
	ld bc,0e6c5h		;7dee   ; 0xE6C5 las casillas que se ven
	add hl,bc			;7df1
	ld a,(hl)			;7df2
	pop hl			;7df3
	pop de			;7df4
	cp 062h		;7df5   ; tapada
	jp nz,pinta_si_se_ve_si		;7df7   ; pinta_si_se_ve_si: Se ve
	ld a,e			;7dfa
	call esconde_del_grupo		;7dfb   ; esconde_del_grupo: El A, fuera de la pantalla
	ret			;7dfe
pinta_si_se_ve_si:		; Se ve
	call pinta_uno		;7dff   ; pinta_uno: Uno, donde diga su ficha
	ret			;7e02
mira_gema:		; El mapa entero, con la gema
	ld e,020h		;7e03   ; mensaje 20: Desplegáis el mapa.
	xor a			;7e05
	call 08231h		;7e06   ; b02 di_y_espera: Dice el mensaje E y espera un boton
	ld a,006h		;7e09   ; sonido 6: hechizo
	ld (0c001h),a		;7e0b   ; 0xC001 sonido que se pide
	ld a,(0e114h)		;7e0e   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	cp 003h		;7e11   ; compara con 3
	jp nz,mira_gema_mundo		;7e13   ; en un calabozo es otro
	call plano_calabozo		;7e16   ; plano_calabozo: El plano de este piso, de 16 x 16
	jp mira_gema_fin		;7e19   ; mira_gema_fin: Vuelve
mira_gema_mundo:		; En SCREEN 5
	call a_screen_5		;7e1c   ; a_screen_5: Pasa a SCREEN 5
	xor a			;7e1f
	call pon_colores		;7e20   ; pon_colores: De golpe
	call 053c7h		;7e23   ; esconde_todos: Los 32 sprites, fuera, en las dos tablas
	ld a,(0e114h)		;7e26   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	call pon_sitio_colores		;7e29   ; pon_sitio_colores: Trae la paleta de la clase de sitio A
	ld bc,04020h		;7e2c
	ld de,00180h		;7e2f
	ld a,(0e114h)		;7e32   ; la otra mitad de la pagina, segun sea el mundo o Ambrosia
	or a			;7e35   ; es cero?
	jp nz,mira_gema_ambrosia		;7e36   ; mira_gema_ambrosia: Los demas
	ld hl,00000h		;7e39
	jp mira_gema_pon		;7e3c   ; mira_gema_pon: Copia el dibujo
mira_gema_ambrosia:		; Los demas
	ld hl,00080h		;7e3f
mira_gema_pon:		; Copia el dibujo
	call 045a5h		;7e42   ; copia_mapa: Lo mismo con 128 x 128 puntos
	ld a,001h		;7e45   ; 1: 1 se enciende, 0 se apaga
	call enciende		;7e47   ; enciende: Los colores, poco a poco
	ld hl,(0e231h)		;7e4a   ; 0xE231 Y del grupo, en puntos
	ld bc,00007h		;7e4d
	add hl,bc			;7e50
	ld b,006h		;7e51   ; 6 bits a la derecha
	call parte_2n_16		;7e53   ; parte_2n_16: HL entre 2 elevado a B
	ld a,l			;7e56
	add a,004h		;7e57   ; donde se esta
	ld e,a			;7e59
	ld hl,(0e22fh)		;7e5a   ; 0xE22F X del grupo, en puntos
	ld bc,00007h		;7e5d
	add hl,bc			;7e60
	ld b,006h		;7e61   ; 6 bits a la derecha
	call parte_2n_16		;7e63   ; parte_2n_16: HL entre 2 elevado a B
	ld a,l			;7e66
	add a,008h		;7e67
	call espera_boton_cursor		;7e69   ; espera_boton_cursor: Espera un boton con el cursor girando
	xor a			;7e6c
	call enciende		;7e6d   ; enciende: Los colores, poco a poco
	call a_screen_4		;7e70   ; a_screen_4: Vuelve a SCREEN 4
	call 0501fh		;7e73   ; pagina_2: La de los mensajes
mira_gema_fin:		; Vuelve
	ld a,002h		;7e76
	ld (0e935h),a		;7e78   ; 0xE935 hay que volver a pintar el sitio
	ret			;7e7b

; ----------------------------------------------------------------------
; DATOS t_plano: Que letra pinta cada casilla del plano de un calabozo
;   0x7e7c..0x7e8a  (14 bytes)
DATA_t_plano:
	defb 0ceh,0d0h,0cfh,0d2h,0d1h,0d3h,0d4h,0d4h,0d4h,0d4h,0d4h,0d4h,0d4h,0e2h	; 7e7c  ..............

; ======================================================================
; CODIGO 0x7e8a..0x8000  (374 bytes)
; ======================================================================


plano_calabozo:		; El plano de este piso, de 16 x 16
	xor a			;7e8a
	call pon_colores		;7e8b   ; pon_colores: De golpe
	call 0501ah		;7e8e   ; pagina_0: La de jugar
	ld c,0e2h		;7e91
	ld de,00300h		;7e93
	ld hl,01800h		;7e96
	call 040d4h		;7e99   ; llena_vram: DE bytes de la VRAM desde HL con C
	ld hl,0e7e3h		;7e9c   ; donde empieza el piso
	ld h,(hl)			;7e9f
	ld l,000h		;7ea0
	ld bc,0c100h		;7ea2   ; 0xC100 el mapa: 64 x 64, por columnas
	add hl,bc			;7ea5   ; el que toca
	ld (0ea7dh),hl		;7ea6   ; 0xEA7D puntero al piso
	xor a			;7ea9
plano_fila:		; Una fila
	cp 010h		;7eaa
	jp nc,plano_fin		;7eac   ; plano_fin: La esquina, y el cursor donde se esta
	ld (0ea7ch),a		;7eaf   ; 0xEA7C la fila
	push af			;7eb2
	xor a			;7eb3
plano_letra:		; Una letra
	cp 010h		;7eb4
	jp nc,plano_vuelta		;7eb6   ; plano_vuelta: Y la primera columna, a la derecha
	ld (0ea7bh),a		;7eb9   ; 0xEA7B la columna
	push af			;7ebc
	ld hl,(0ea7dh)		;7ebd   ; 0xEA7D puntero al piso
	ld a,(hl)			;7ec0
	inc hl			;7ec1
	ld (0ea7dh),hl		;7ec2   ; 0xEA7D puntero al piso
	ld l,a			;7ec5
	ld h,000h		;7ec6   ; el indice, en 16 bits
	ld bc,07e7ch		;7ec8   ; tabla t_plano
	add hl,bc			;7ecb   ; la entrada que toca
	ld e,(hl)			;7ecc
	ld hl,0ea7ah		;7ecd   ; 0xEA7A la letra
	ld (hl),e			;7ed0
	ld hl,0ea7bh		;7ed1   ; 0xEA7B la columna
	ld c,(hl)			;7ed4
	ld b,000h		;7ed5   ; en 16 bits
	ld hl,(0ea7ch)		;7ed7   ; 0xEA7C la fila
	ld h,000h		;7eda
	push hl			;7edc
	add hl,hl			;7edd   ; x2
	add hl,hl			;7ede   ; x4
	add hl,hl			;7edf   ; x8
	add hl,hl			;7ee0   ; x16
	add hl,hl			;7ee1   ; x32
	add hl,bc			;7ee2
	ld bc,01888h		;7ee3
	add hl,bc			;7ee6
	call 040c3h		;7ee7   ; pon_vram: Escribe E en la VRAM, en HL
	pop hl			;7eea
	inc l			;7eeb   ; es cero?
	dec l			;7eec
	jp nz,plano_sigue		;7eed   ; plano_sigue: La siguiente
	ld a,(0ea7ah)		;7ef0   ; la primera fila se repite abajo
	ld e,a			;7ef3
	ld a,(0ea7bh)		;7ef4   ; 0xEA7B la columna
	ld c,a			;7ef7
	ld b,000h		;7ef8   ; en 16 bits
	ld hl,01a88h		;7efa
	add hl,bc			;7efd
	call 040c3h		;7efe   ; pon_vram: Escribe E en la VRAM, en HL
plano_sigue:		; La siguiente
	pop af			;7f01
	inc a			;7f02
	jp plano_letra		;7f03   ; plano_letra: Una letra
plano_vuelta:		; Y la primera columna, a la derecha: el piso da la vuelta
	ld hl,(0ea7dh)		;7f06   ; 0xEA7D puntero al piso
	ld bc,0fff0h		;7f09
	add hl,bc			;7f0c
	ld l,(hl)			;7f0d
	ld h,000h		;7f0e   ; el indice, en 16 bits
	ld bc,07e7ch		;7f10   ; tabla t_plano
	add hl,bc			;7f13   ; la entrada que toca
	ld e,(hl)			;7f14
	ld hl,(0ea7ch)		;7f15   ; 0xEA7C la fila
	ld h,000h		;7f18
	add hl,hl			;7f1a   ; x2
	add hl,hl			;7f1b   ; x4
	add hl,hl			;7f1c   ; x8
	add hl,hl			;7f1d   ; x16
	add hl,hl			;7f1e   ; x32
	ld bc,01898h		;7f1f
	add hl,bc			;7f22
	call 040c3h		;7f23   ; pon_vram: Escribe E en la VRAM, en HL
	pop af			;7f26
	inc a			;7f27
	jp plano_fila		;7f28   ; plano_fila: Una fila
plano_fin:		; La esquina, y el cursor donde se esta
	ld e,0ceh		;7f2b
	ld hl,01a98h		;7f2d
	call 040c3h		;7f30   ; pon_vram: Escribe E en la VRAM, en HL
	call 05025h		;7f33   ; a_pagina_2: Copia lo que se ve a la pagina 2, letra a letra, para escribir encima
	ld bc,0001eh		;7f36
	ld de,0e276h		;7f39   ; 0xE276 la paleta del sitio
	ld hl,07a9bh		;7f3c   ; tabla pal_vista
	call 044aeh		;7f3f   ; copia: LDIR
	ld a,001h		;7f42   ; 1: 1 se enciende, 0 se apaga
	call enciende		;7f44   ; enciende: Los colores, poco a poco
	ld a,(0e7e6h)		;7f47   ; 0xE7E6 Y en el calabozo
	add a,004h		;7f4a
	ld e,a			;7f4c
	ld a,(0e7e5h)		;7f4d   ; 0xE7E5 X en el calabozo
	add a,008h		;7f50
	call espera_boton_cursor		;7f52   ; espera_boton_cursor: Espera un boton con el cursor girando
	xor a			;7f55
	call enciende		;7f56   ; enciende: Los colores, poco a poco
	ld a,(0e114h)		;7f59   ; 0xE114 clase de lugar: 0 mundo, 1 Ambrosia, 2 castillo, 3 calabozo, 4 pueblo, 5 templo
	call pon_sitio_colores		;7f5c   ; pon_sitio_colores: Trae la paleta de la clase de sitio A
	ret			;7f5f
carga_planos:		; Al arrancar: los dibujos del mundo y de Ambrosia, a la VRAM
	ld e,000h		;7f60
carga_planos_otro:		; Uno
	ld a,e			;7f62
	cp 002h		;7f63
	jp nc,carga_planos_fin		;7f65   ; carga_planos_fin: Vuelve el banco
	inc e			;7f68   ; es cero?
	dec e			;7f69
	jp z,carga_planos_0		;7f6a   ; carga_planos_0: El primero
	ld hl,0000dh		;7f6d
	jp carga_planos_banco		;7f70   ; carga_planos_banco: Su banco
carga_planos_0:		; El primero
	ld hl,0000ch		;7f73
carga_planos_banco:		; Su banco
	ld a,l			;7f76
	ld (07800h),a		;7f77
	inc e			;7f7a   ; es cero?
	dec e			;7f7b
	jp z,carga_planos_n		;7f7c   ; carga_planos_n: Su numero
	ld hl,00000h		;7f7f
	jp carga_planos_abre		;7f82   ; carga_planos_abre: 8.192 bytes en rachas
carga_planos_n:		; Su numero
	ld hl,00004h		;7f85
carga_planos_abre:		; 8.192 bytes en rachas
	add hl,hl			;7f88   ; x2: dos bytes por entrada
	ld bc,0a000h		;7f89
	add hl,bc			;7f8c
	ld a,(hl)			;7f8d   ; la palabra a la que apunta
	inc hl			;7f8e
	ld h,(hl)			;7f8f
	ld l,a			;7f90   ; en HL
	push de			;7f91
	call abre_rachas		;7f92   ; abre_rachas: Empieza a leer rachas en HL
	ld hl,02000h		;7f95
	push hl			;7f98
	ld hl,0c100h		;7f99   ; 0xC100 el mapa: 64 x 64, por columnas
	ld (0ea7fh),hl		;7f9c   ; 0xEA7F destino
	pop hl			;7f9f
carga_planos_byte:		; A la RAM
	push hl			;7fa0
	call byte_racha		;7fa1   ; byte_racha: El byte siguiente
	ld hl,(0ea7fh)		;7fa4   ; 0xEA7F destino
	ld (hl),a			;7fa7
	inc hl			;7fa8
	ld (0ea7fh),hl		;7fa9   ; 0xEA7F destino
	pop hl			;7fac
	dec hl			;7fad
	ld a,l			;7fae
	or h			;7faf
	jp nz,carga_planos_byte		;7fb0   ; carga_planos_byte: A la RAM
	pop de			;7fb3
	inc e			;7fb4   ; es cero?
	dec e			;7fb5
	jp z,carga_planos_sitio		;7fb6   ; carga_planos_sitio: Al lado izquierdo
	ld hl,00040h		;7fb9
	jp carga_planos_pon		;7fbc   ; carga_planos_pon: A la pagina 3
carga_planos_sitio:		; Al lado izquierdo
	ld hl,00000h		;7fbf
carga_planos_pon:		; A la pagina 3
	push de			;7fc2
	ld de,0c100h		;7fc3   ; 0xC100 el mapa: 64 x 64, por columnas
	call plano_a_vram		;7fc6   ; plano_a_vram: 128 lineas de 64 bytes
	pop de			;7fc9
	inc e			;7fca
	jp carga_planos_otro		;7fcb   ; carga_planos_otro: Uno
carga_planos_fin:		; Vuelve el banco
	ld a,(0e2b6h)		;7fce   ; 0xE2B6 banco puesto en 0xA000
	ld (07800h),a		;7fd1
	ret			;7fd4
plano_a_vram:		; 128 lineas de 64 bytes
	push hl			;7fd5
	push de			;7fd6
	ld e,00eh		;7fd7
	ld a,003h		;7fd9
	call 0419ah		;7fdb   ; vdp_registro: A al registro E del VDP
	xor a			;7fde
	pop hl			;7fdf
	pop de			;7fe0
L_7FE1:
	cp 080h		;7fe1
	ret nc			;7fe3
	push af			;7fe4
	ld c,040h		;7fe5
	ld (0ea83h),hl		;7fe7   ; 0xEA83 origen
	ex de,hl			;7fea   ; guarda DE, por HL
	ld (0ea81h),hl		;7feb   ; 0xEA81 destino en la VRAM
	ex de,hl			;7fee
	call 04392h		;7fef   ; a_vram_corto: C bytes de HL a la VRAM en DE
	pop af			;7ff2
	inc a			;7ff3
	ld hl,(0ea81h)		;7ff4   ; 0xEA81 destino en la VRAM
	ex de,hl			;7ff7
	ld hl,00080h		;7ff8
	add hl,de			;7ffb
	ex de,hl			;7ffc
	ld hl,(0ea83h)		;7ffd   ; 0xEA83 origen
