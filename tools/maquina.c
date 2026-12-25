/* Un MSX2 minimo para ejecutar Ultima - Kyoufu no Exodus: Z80 por ciclos, cartucho ASCII de 8 KB con 8 KB de SRAM en la ranura 1,
   V9938 en SCREEN 4 y SCREEN 5 (lo que usa el juego) con sprites de modo 2 y las ordenes HMMV y HMMM, y registro de lo que se
   escribe al PSG. Las entradas de la BIOS se atrapan por direccion; su
   ROM solo hace falta para leerla. Lo usa tools/maquina.py con ctypes. */
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32; typedef int64_t i64;
#define EXP __declspec(dllexport)
#define CICLOS_LINEA 228
#define LINEAS 262
EXP u8 ram[65536], rom[262144], sram[8192], bios_rom[0x8000], vram[131072], vr[64], pal[16][3], psg[16], teclas[16];
EXP int stick[3], boton[5];
EXP int banco[4];
EXP i64 reloj, cuadro;
EXP u32 sonido[1 << 20]; EXP int n_sonido;          /* cuadro << 16 | chip << 15.. : ver apunta() */
EXP u32 sonido_t[1 << 20];
EXP int paradas[64], n_paradas, parado, desconocida = -1;
EXP u8 pisado[262144 >> 3]; EXP int cobertura;       /* que bytes de la ROM se han ejecutado, si se pide */
EXP u8 fue[65536];                                   /* RAM ejecutada */
EXP struct { u16 pc, sp, ix, iy; u8 a, f, b, c, d, e, h, l; u8 a2, f2, b2, c2, d2, e2, h2, l2; u8 iff, im, halt, r; } z;
static u8 a8 = 0, psgr, rr, fh;
EXP u8 lin_r[212][8];                                /* R#0, 1, 2, 6, 8 y 23 de cada linea que se ve */
EXP int de_mas;                                      /* lineas con mas de ocho sprites, del ultimo cuadro */
static u8 med, hay_med, palm, hay_palm; static u32 vdir; static u8 vf;
static u8 cola[40], antes[16]; static int n_cola;      /* el teclado de la BIOS */

static void apunta(int chip, int reg, int v) {
    if (n_sonido < (1 << 20)) { sonido_t[n_sonido] = (u32)reloj; sonido[n_sonido++] = chip << 16 | reg << 8 | v; }
}
static int pag(u16 d) { return a8 >> (d >> 14) * 2 & 3; }
static u8 lee_r(int s, u16 d) {
    s &= 3;
    if (s == 3) return ram[d];
    if (s == 1 && d >= 0x4000 && d < 0xC000) { int b = banco[(d - 0x4000) >> 13]; return b & 0x20 ? sram[d & 0x1FFF] : rom[(b & 31) * 0x2000 + (d & 0x1FFF)]; }
    if (s == 0 && d < 0x8000) return bios_rom[d];                      /* se lee: la musica se sale de sus fichas y va a parar ahi (b12:642C) */
    return 0xFF;
}
static void pon_r(int s, u16 d, u8 v) {
    s &= 3;
    if (s == 3) ram[d] = v;
    else if (s == 1 && d >= 0x6000 && d < 0x8000) banco[(d - 0x6000) >> 11] = v & 63;
    else if (s == 1 && d >= 0x8000 && d < 0xC000 && banco[(d - 0x4000) >> 13] & 0x20) sram[d & 0x1FFF] = v;
}
static u8 rd(u16 d) { return lee_r(pag(d), d); }
static void wr(u16 d, u8 v) { pon_r(pag(d), d, v); }
static u16 rd16(u16 d) { return rd(d) | rd(d + 1) << 8; }
static void wr16(u16 d, u16 v) { wr(d, v); wr(d + 1, v >> 8); }

/* ---------------------------------------------------------------- V9938 */
static i64 fin_orden;                                /* cuando acaba la orden del VDP */
static void orden(u8 v) {
    int dx = vr[36] | (vr[37] & 1) << 8, dy = vr[38] | (vr[39] & 3) << 8, sx = vr[32] | (vr[33] & 1) << 8, sy = vr[34] | (vr[35] & 3) << 8;
    int nx = vr[40] | (vr[41] & 3) << 8, ny = vr[42] | (vr[43] & 3) << 8, x, y, ix = vr[45] & 4 ? -1 : 1, iy = vr[45] & 8 ? -1 : 1;
    if (!nx) nx = 512; if (!ny) ny = 1024;
    dx = (dx & 255) >> 1; sx = (sx & 255) >> 1; nx >>= 1;                  /* de SCREEN 5: dos puntos por byte, 128 bytes por linea */
    switch (v >> 4) {
    case 0: return;
    case 0xC: for (y = 0; y < ny; y++) for (x = 0; x < nx; x++) { int q = dx + ix * x; if (q < 0 || q > 127) break; vram[(((dy + iy * y) & 1023) << 7 | q) & 0x1FFFF] = vr[44]; }
              fin_orden = reloj + (i64)nx * ny * 9; break;
    case 0xD: for (y = 0; y < ny; y++) for (x = 0; x < nx; x++) { int q = dx + ix * x, p = sx + ix * x; if (q < 0 || q > 127 || p < 0 || p > 127) break;
              vram[(((dy + iy * y) & 1023) << 7 | q) & 0x1FFFF] = vram[(((sy + iy * y) & 1023) << 7 | p) & 0x1FFFF]; }
              fin_orden = reloj + (i64)nx * ny * 16; break;
    default: desconocida = 0x30000 | v; }
}
static void vreg(int n, u8 v) { vr[n] = v; if (n == 46) orden(v); }
static void sale(u8 p, u8 v) {
    switch (p) {
    case 0x98: hay_med = 0; vram[((vr[14] & 7) << 14 | (vdir & 0x3FFF)) & 0x1FFFF] = v; vdir++; if (!(vdir & 0x3FFF)) vr[14] = (vr[14] + 1) & 7; break;     /* R#14 cuenta en el momento de escribir */
    case 0x99: if (!hay_med) { med = v; hay_med = 1; break; } hay_med = 0;
               if (v & 0x80) vreg(v & 63, med); else vdir = (vr[14] & 7) << 14 | (v & 63) << 8 | med; break;
    case 0x9A: if (!hay_palm) { palm = v; hay_palm = 1; break; } hay_palm = 0;
               { u8 *q = pal[vr[16] & 15]; q[0] = palm >> 4 & 7; q[1] = v & 7; q[2] = palm & 7; vr[16] = (vr[16] + 1) & 15; } break;
    case 0x9B: { int n = vr[17] & 63; if (!(vr[17] & 0x80)) vr[17] = (vr[17] & 0xC0) | ((n + 1) & 63); if (n != 17) vreg(n, v); } break;
    case 0xA0: psgr = v & 15; break;
    case 0xA1: psg[psgr] = v; apunta(0, psgr, v); break;
    case 0xA8: a8 = v; break;
    }
}
static u8 entra(u8 p) {
    u8 v;
    switch (p) {
    case 0x98: hay_med = 0; v = vram[((vr[14] & 7) << 14 | (vdir & 0x3FFF)) & 0x1FFFF]; vdir++; if (!(vdir & 0x3FFF)) vr[14] = (vr[14] + 1) & 7; return v;
    case 0x99: hay_med = 0; switch (vr[15] & 15) {
        case 0: v = vf; vf = 0; return v;
        case 1: v = fh; fh = 0; return v;
        case 2: { int l = (int)(reloj % (CICLOS_LINEA * LINEAS) / CICLOS_LINEA), h = (int)(reloj % CICLOS_LINEA);
                  return (reloj < fin_orden) | 0x0C | (l < LINEAS - 212 ? 0x40 : 0) | (h > 170 ? 0x20 : 0); }
        default: return 0; }
    case 0xA2: return psg[psgr];
    case 0xA8: return a8;
    }
    return 0xFF;
}

/* ---------------------------------------------------------------- Z80 */
#define SF 128
#define ZF 64
#define YF 32
#define HF 16
#define XF 8
#define PF 4
#define NF 2
#define CF 1
static u8 szp[256], sz[256];
#define BC (z.b << 8 | z.c)
#define DE (z.d << 8 | z.e)
#define HL (z.h << 8 | z.l)
static void sBC(u16 v) { z.b = v >> 8; z.c = v; }
static void sDE(u16 v) { z.d = v >> 8; z.e = v; }
static void sHL(u16 v) { z.h = v >> 8; z.l = v; }
static u8 sig(void) { return rd(z.pc++); }
static u8 opc(void) { rr = (rr & 128) | ((rr + 1) & 127); return rd(z.pc++); }
static u16 sig16(void) { u16 v = rd16(z.pc); z.pc += 2; return v; }
static void push(u16 v) { z.sp -= 2; wr16(z.sp, v); }
static u16 pop(void) { u16 v = rd16(z.sp); z.sp += 2; return v; }
static void add8(u8 v, int c) { int r = z.a + v + c; z.f = sz[r & 255] | (r >> 8 & 1) | ((z.a ^ v ^ r) & HF) | (((z.a ^ ~v) & (z.a ^ r) & 0x80) >> 5); z.a = r; }
static u8 sub8(u8 v, int c) { int r = z.a - v - c; z.f = sz[r & 255] | NF | (r >> 8 & 1) | ((z.a ^ v ^ r) & HF) | (((z.a ^ v) & (z.a ^ r) & 0x80) >> 5); return r; }
static u8 inc8(u8 v) { v++; z.f = (z.f & CF) | sz[v] | (v == 0x80 ? PF : 0) | ((v & 15) ? 0 : HF); return v; }
static u8 dec8(u8 v) { v--; z.f = (z.f & CF) | NF | sz[v] | (v == 0x7F ? PF : 0) | ((v & 15) == 15 ? HF : 0); return v; }
static u16 add16(u16 a, u16 b) { u32 r = a + b; z.f = (z.f & (SF | ZF | PF)) | (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (XF | YF)); return r; }
static void adc16(u16 b) { u32 a = HL, r = a + b + (z.f & 1); z.f = (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (SF | XF | YF)) | ((r & 0xFFFF) ? 0 : ZF) | (((a ^ ~b) & (a ^ r) & 0x8000) >> 13); sHL(r); }
static void sbc16(u16 b) { u32 a = HL, r = a - b - (z.f & 1); z.f = NF | (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (SF | XF | YF)) | ((r & 0xFFFF) ? 0 : ZF) | (((a ^ b) & (a ^ r) & 0x8000) >> 13); sHL(r); }
static void alu(int o, u8 v) {
    switch (o) {
    case 0: add8(v, 0); break; case 1: add8(v, z.f & 1); break; case 2: z.a = sub8(v, 0); break; case 3: z.a = sub8(v, z.f & 1); break;
    case 4: z.a &= v; z.f = szp[z.a] | HF; break; case 5: z.a ^= v; z.f = szp[z.a]; break; case 6: z.a |= v; z.f = szp[z.a]; break;
    case 7: sub8(v, 0); z.f = (z.f & ~(XF | YF)) | (v & (XF | YF)); }
}
static u8 rota(int o, u8 v) {
    u8 c, r;
    switch (o) {
    case 0: c = v >> 7; r = v << 1 | c; break; case 1: c = v & 1; r = v >> 1 | c << 7; break;
    case 2: c = v >> 7; r = v << 1 | (z.f & 1); break; case 3: c = v & 1; r = v >> 1 | (z.f & 1) << 7; break;
    case 4: c = v >> 7; r = v << 1; break; case 5: c = v & 1; r = v >> 1 | (v & 0x80); break;
    case 6: c = v >> 7; r = v << 1 | 1; break; default: c = v & 1; r = v >> 1; }
    z.f = szp[r] | c; return r;
}
static int cond(int n) { static const u8 m[4] = {ZF, CF, PF, SF}; int s = (z.f & m[n >> 1]) != 0; return n & 1 ? s : !s; }
static u8 *reg8(int n) { switch (n) { case 0: return &z.b; case 1: return &z.c; case 2: return &z.d; case 3: return &z.e; case 4: return &z.h; case 5: return &z.l; case 7: return &z.a; } return 0; }
static u16 rp(int n, u16 *ii) { return n == 0 ? BC : n == 1 ? DE : n == 2 ? (ii ? *ii : HL) : z.sp; }
static void srp(int n, u16 *ii, u16 v) { if (n == 0) sBC(v); else if (n == 1) sDE(v); else if (n == 2) { if (ii) *ii = v; else sHL(v); } else z.sp = v; }

static int ed(void) {
    u8 op = opc(); int x = op >> 6, y = op >> 3 & 7, zz = op & 7, p = y >> 1, q = y & 1; u16 a; u8 v;
    if (x == 1) switch (zz) {
        case 0: v = entra(z.c); if (y != 6) *reg8(y) = v; z.f = (z.f & CF) | szp[v]; return 12;
        case 1: sale(z.c, y == 6 ? 0 : *reg8(y)); return 12;
        case 2: if (q) adc16(rp(p, 0)); else sbc16(rp(p, 0)); return 15;
        case 3: a = sig16(); if (q) srp(p, 0, rd16(a)); else wr16(a, rp(p, 0)); return 20;
        case 4: v = z.a; z.a = 0; z.a = sub8(v, 0); return 8;
        case 5: z.pc = pop(); return 14;
        case 6: z.im = y > 2 ? y - 1 : y > 1 ? 1 : 0; if (op == 0x5E) z.im = 2; if (op == 0x56) z.im = 1; return 8;
        case 7: switch (y) {
            case 0: return 9; case 1: rr = z.a; return 9;
            case 2: z.a = 0; z.f = (z.f & CF) | sz[0]; return 9; case 3: z.a = rr; z.f = (z.f & CF) | sz[z.a] | (z.iff ? PF : 0); return 9;
            case 4: v = rd(HL); wr(HL, z.a << 4 | v >> 4); z.a = (z.a & 0xF0) | (v & 15); z.f = (z.f & CF) | szp[z.a]; return 18;
            case 5: v = rd(HL); wr(HL, v << 4 | (z.a & 15)); z.a = (z.a & 0xF0) | v >> 4; z.f = (z.f & CF) | szp[z.a]; return 18; } return 8; }
    if (x == 2 && y >= 4 && zz < 4) {
        int d = y & 1 ? -1 : 1, rep = y >= 6, r = 0;
        switch (zz) {
        case 0: v = rd(HL); wr(DE, v); sHL(HL + d); sDE(DE + d); sBC(BC - 1); z.f = (z.f & (SF | ZF | CF)) | (BC ? PF : 0); r = BC != 0; break;
        case 1: v = rd(HL); { u8 c = z.f & CF, k = z.a - v; sHL(HL + d); sBC(BC - 1); z.f = c | NF | (sz[k] & (SF | ZF)) | ((z.a ^ v ^ k) & HF) | (BC ? PF : 0); r = BC && k; } break;
        case 2: v = entra(z.c); wr(HL, v); sHL(HL + d); z.b--; z.f = sz[z.b] | NF; r = z.b != 0; break;
        case 3: v = rd(HL); z.b--; sale(z.c, v); sHL(HL + d); z.f = sz[z.b] | NF; r = z.b != 0; break; }
        if (rep && r) { z.pc -= 2; return 21; } return 16;
    }
    desconocida = 0xED00 | op; return 8;
}
static int cb(u16 *ii) {
    u16 a = HL; int t = 8; if (ii) { a = *ii + (int8_t)sig(); t = 23; }
    u8 op = ii ? sig() : opc(); int x = op >> 6, y = op >> 3 & 7, n = op & 7; int m = ii || n == 6; u8 v = m ? rd(a) : *reg8(n);
    if (m && !ii) t = 15;
    if (x == 1) { u8 k = v & 1 << y; z.f = (z.f & CF) | HF | (k ? k & SF : ZF | PF) | (v & (XF | YF)); return ii ? 20 : m ? 12 : 8; }
    v = x == 0 ? rota(y, v) : x == 2 ? v & ~(1 << y) : v | 1 << y;
    if (m) wr(a, v); if (!ii || n != 6) if (n != 6) *reg8(n) = v;
    return t;
}
static int una(u16 *ii) {
    u8 op = opc(); int x = op >> 6, y = op >> 3 & 7, n = op & 7, p = y >> 1, q = y & 1, t; u16 a, w; u8 v;
#define M() (ii ? (u16)(*ii + (int8_t)sig()) : (u16)HL)
#define TI (ii ? 12 : 0)
    if (op == 0xCB) return cb(ii); if (op == 0xED) return ed();
    if (op == 0xDD) return 4 + una(&z.ix); if (op == 0xFD) return 4 + una(&z.iy);
#define IH ((u8 *)ii + 1)
#define IL ((u8 *)ii)
#define RG(k) (ii && (k) == 4 ? IH : ii && (k) == 5 ? IL : reg8(k))
    if (x == 1) {
        if (op == 0x76) { z.halt = 1; z.pc--; return 4; }
        if (n == 6) { a = M(); *reg8(y) = rd(a); return 7 + (ii ? 8 : 0); }
        if (y == 6) { a = M(); wr(a, *reg8(n)); return 7 + (ii ? 8 : 0); }
        *RG(y) = *RG(n); return 4;
    }
    if (x == 2) { if (n == 6) { alu(y, rd(M())); return 7 + (ii ? 8 : 0); } alu(y, *RG(n)); return 4; }
    if (x == 0) switch (n) {
        case 0: if (y == 0) return 4;
                if (y == 1) { v = z.a; z.a = z.a2; z.a2 = v; v = z.f; z.f = z.f2; z.f2 = v; return 4; }
                v = sig(); if (y == 2) { if (--z.b) { z.pc += (int8_t)v; return 13; } return 8; }
                if (y == 3 || cond(y - 4)) { z.pc += (int8_t)v; return 12; } return 7;
        case 1: if (!q) { srp(p, ii, sig16()); return 10; } if (ii) *ii = add16(*ii, rp(p, ii)); else sHL(add16(HL, rp(p, 0))); return 11;
        case 2: switch (y) {
            case 0: wr(BC, z.a); return 7; case 1: z.a = rd(BC); return 7; case 2: wr(DE, z.a); return 7; case 3: z.a = rd(DE); return 7;
            case 4: a = sig16(); wr16(a, rp(2, ii)); return 16; case 5: a = sig16(); srp(2, ii, rd16(a)); return 16;
            case 6: a = sig16(); wr(a, z.a); return 13; default: a = sig16(); z.a = rd(a); return 13; }
        case 3: srp(p, ii, rp(p, ii) + (q ? -1 : 1)); return 6;
        case 4: if (y == 6) { a = M(); wr(a, inc8(rd(a))); return 11 + (ii ? 8 : 0); } *RG(y) = inc8(*RG(y)); return 4;
        case 5: if (y == 6) { a = M(); wr(a, dec8(rd(a))); return 11 + (ii ? 8 : 0); } *RG(y) = dec8(*RG(y)); return 4;
        case 6: if (y == 6) { a = M(); v = sig(); wr(a, v); return 10 + (ii ? 5 : 0); } *RG(y) = sig(); return 7;
        case 7: switch (y) {
            case 0: case 1: case 2: case 3: { u8 k = z.f & (SF | ZF | PF); z.a = rota(y, z.a); z.f = k | (z.f & CF) | (z.a & (XF | YF)); return 4; }
            case 4: { int c = z.f & CF, d = 0; if ((z.a & 15) > 9 || (z.f & HF)) d = 6; if (z.a > 0x99 || c) { d |= 0x60; c = 1; }
                      if (z.f & NF) z.a -= d; else z.a += d; z.f = (z.f & NF) | szp[z.a] | c; return 4; }
            case 5: z.a = ~z.a; z.f |= HF | NF; return 4;
            case 6: z.f = (z.f & (SF | ZF | PF)) | CF; return 4; default: z.f = (z.f & (SF | ZF | PF)) | (z.f & CF ? HF : CF); return 4; } }
    switch (n) {
    case 0: if (cond(y)) { z.pc = pop(); return 11; } return 5;
    case 1: if (!q) { w = pop(); if (p == 3) { z.a = w >> 8; z.f = w; } else srp(p, ii, w); return 10; }
            if (p == 0) { z.pc = pop(); return 10; }
            if (p == 1) { u8 k[6] = {z.b, z.c, z.d, z.e, z.h, z.l}; z.b = z.b2; z.c = z.c2; z.d = z.d2; z.e = z.e2; z.h = z.h2; z.l = z.l2;
                          z.b2 = k[0]; z.c2 = k[1]; z.d2 = k[2]; z.e2 = k[3]; z.h2 = k[4]; z.l2 = k[5]; return 4; }
            if (p == 2) { z.pc = rp(2, ii); return 4; } z.sp = rp(2, ii); return 6;
    case 2: a = sig16(); if (cond(y)) z.pc = a; return 10;
    case 3: switch (y) {
        case 0: z.pc = sig16(); return 10; case 2: sale(sig(), z.a); return 11; case 3: z.a = entra(sig()); return 11;
        case 4: w = rd16(z.sp); wr16(z.sp, rp(2, ii)); srp(2, ii, w); return 19;
        case 5: w = DE; sDE(HL); sHL(w); return 4; case 6: z.iff = 0; return 4; default: z.iff = 2; return 4; }
    case 4: a = sig16(); if (cond(y)) { push(z.pc); z.pc = a; return 17; } return 10;
    case 5: if (!q) { if (p == 3) push(z.a << 8 | z.f); else push(rp(p, ii)); return 11; } a = sig16(); push(z.pc); z.pc = a; return 17;
    case 6: alu(y, sig()); return 7;
    default: push(z.pc); z.pc = y * 8; return 11; }
}

/* ---------------------------------------------------------------- BIOS */
static const char LETRAS[9][9] = {"01234567", "89-=\\[];", "'`,./\1ab", "cdefghij", "klmnopqr", "stuvwxyz", "\1\1\1\1\1\1\1\1", "\1\1\x1b\t\1\b\x18\r", " \x0c\x12\x7f\x1d\x1e\x1f\x1c"};
static void teclado(void) {                 /* lo que la BIOS mete en su cola al apretar una tecla */
    int f, b; for (f = 0; f < 9; f++) { u8 n = antes[f] & ~teclas[f]; antes[f] = teclas[f];
        for (b = 0; b < 8; b++) if (n >> b & 1 && LETRAS[f][b] != 1 && n_cola < 39) cola[n_cola++] = LETRAS[f][b]; }
}
static int palanca(int p) { static const u8 t[16] = {0, 1, 5, 0, 7, 8, 6, 7, 3, 2, 4, 3, 0, 1, 5, 0};    /* arriba 1, abajo 2, izquierda 4, derecha 8 */
    if (p) return stick[p]; { u8 k = ~teclas[8]; return t[(k >> 5 & 1) | (k >> 6 & 1) << 1 | (k >> 4 & 1) << 2 | (k >> 7 & 1) << 3]; } }
static void llena(u32 a, int n, u8 v) { while (n--) vram[a++ & 0x1FFFF] = v; }
static void modo(int m) {                   /* CHGMOD: solo los tres que pide el juego */
    int i; static const u8 r2[] = {0x02, 0xE2, 0x06, 0xFF, 0x03, 0x36, 0x07}, r4[] = {0x04, 0xE2, 0x06, 0xFF, 0x03, 0x3F, 0x07}, r8[] = {0x0E, 0xE2, 0x1F, 0x80, 0x00, 0xF7, 0x1E};
    const u8 *q = m == 2 ? r2 : m == 4 ? r4 : m == 8 ? r8 : 0; if (!q) { desconocida = 0x20000 | m; return; }
    for (i = 0; i < 7; i++) vr[i] = q[i]; vr[8] = 8; vr[9] = m == 8 ? 0x80 : 0; vr[10] = 0; vr[11] = m == 8 ? 1 : 0; vr[14] = 0; ram[0xFCAF] = m;
    if (m == 8) { llena(0, 0xD400, ram[0xF3EA]); llena(0xFA00, 128, 217); }
    else { llena(0, 0x1800, 0); llena(0x2000, 0x1800, ram[0xF3EA]); for (i = 0; i < 768; i++) vram[0x1800 + i] = i; for (i = 0; i < 32; i++) vram[(m == 2 ? 0x1B00 : 0x1E00) + 4 * i] = m == 2 ? 209 : 217; }
}
static int bios(int pc, int slot) {          /* hace la funcion; ciclos que cuesta */
    switch (pc) {
    case 0x0024: z.iff = 0; { int g = z.h >> 6; a8 = (a8 & ~(3 << g * 2)) | (z.a & 3) << g * 2; } return 250;
    case 0x0030: { u16 v = rd16(z.sp), d = rd16(v + 1); wr16(z.sp, v + 3); push(0x3FF0); z.pc = d; return -1; }      /* CALLF: rst 30h / ranura / direccion */
    case 0x3FF0: return 40;                                                                            /* vuelta de CALLF */
    case 0x0038: push(HL); push(DE); push(BC); push(z.a << 8 | z.f); push(z.ix); push(z.iy); vf = 0; fh = 0; teclado();
                 push(0x3FF2); z.pc = 0xFD9F; return -1;
    case 0x3FF2: { u16 v; z.iy = pop(); z.ix = pop(); v = pop(); z.a = v >> 8; z.f = v; v = pop(); sBC(v); v = pop(); sDE(v); v = pop(); sHL(v); z.iff = 2; return 120; }
    case 0x003B: return 200;                                                                           /* INITIO */
    case 0x005F: modo(z.a); z.iff = 2; return 60000;                                                   /* CHGMOD */
    case 0x0062: vr[7] = ram[0xF3E9] << 4 | (ram[0xF3EB] & 15); if (ram[0xFCAF] == 8) vr[7] = ram[0xF3EB]; z.iff = 2; return 200;     /* CHGCLR */
    case 0x0069: return 5000;                                                                          /* CLRSPR: detras viene CHGMOD */
    case 0x0072: modo(2); z.iff = 2; return 60000;                                                     /* INIGRP */
    case 0x007E: return 300;                                                                           /* SETGRP */
    case 0x00C3: return 60000;                                                                         /* CLS: ya limpio */
    case 0x0090: { int i; for (i = 0; i < 14; i++) { u8 v = i == 7 ? 0xB8 : i == 11 ? 0x0B : 0; psg[i] = v; apunta(0, i, v); } z.iff = 2; return 900; }
    case 0x0093: psg[z.a & 15] = z.e; apunta(0, z.a & 15, z.e); z.iff = 2; return 70;
    case 0x0096: { int r = z.a & 15; z.a = psg[r]; if (r == 14) { int p = psg[15] & 0x40 ? 2 : 1, d = stick[p], k = 0; static const u8 t[9] = {0, 1, 9, 8, 10, 2, 6, 4, 5};
                   k = t[d]; if (boton[p]) k |= 16; if (boton[p + 2]) k |= 32; z.a = ~k & 0x3F; } return 60; }
    case 0x009C: z.f = n_cola ? 0 : ZF; return 60;                                                     /* CHSNS */
    case 0x009F: z.a = n_cola ? cola[0] : 0; if (n_cola) memmove(cola, cola + 1, --n_cola); return 200; /* CHGET */
    case 0x00D5: z.a = palanca(z.a); z.iff = 2; return 300;                                            /* GTSTCK */
    case 0x00D8: z.a = (z.a == 0 ? !(teclas[8] & 1) : z.a < 5 && boton[z.a]) ? 255 : 0; z.iff = 2; return 200;     /* GTTRIG: 0, espacio */
    case 0x0138: z.a = a8; return 40;
    case 0x0141: z.a = teclas[z.a & 15]; return 60;
    }
    desconocida = pc; return 50;
}
EXP void prepara(void) {
    extern void pon_cero(void); pon_cero();
    int i, j; for (i = 0; i < 256; i++) { int p = 0; for (j = 0; j < 8; j++) p ^= i >> j & 1; sz[i] = (i & (SF | XF | YF)) | (i ? 0 : ZF); szp[i] = sz[i] | (p ? 0 : PF); }
    memset(&z, 0, sizeof z); memset(ram, 0, sizeof ram); memset(vram, 0, sizeof vram); memset(vr, 0, sizeof vr); memset(teclas, 255, sizeof teclas);
    memset(banco, 0, sizeof banco); reloj = cuadro = 0; n_sonido = 0; vf = 0; memset(antes, 255, sizeof antes); n_cola = 0; memset(stick, 0, sizeof stick); memset(boton, 0, sizeof boton); hay_med = hay_palm = 0; rr = 0; fh = 0; de_mas = 0; memset(psg, 0, sizeof psg); memset(pal, 0, sizeof pal); memset(lin_r, 0, sizeof lin_r); desconocida = -1; n_paradas = 0; memset(fue, 0, sizeof fue);
    ram[0xFCC0] = 0; ram[0xFCC1] = 0; for (i = 0xFD9A; i < 0xFFCA; i++) ram[i] = 0xC9; a8 = 0xC0 | 1 << 2;    /* BIOS, cartucho, nada, RAM */
    ram[0xF3E9] = 15; ram[0xF3EA] = 4; ram[0xF3EB] = 4; vr[1] = 0x60; z.sp = 0xF380; z.pc = 0x4010; z.im = 1;
}
/* corre hasta que acaben n cuadros o pase por una parada; devuelve los cuadros que ha hecho. El cuadro empieza en el borde de abajo:
   las primeras 50 lineas no se ven y las otras 212, si */
static i64 lineas_hechas;
static void linea(int l) {
    if (!(vr[0] & 0x10)) fh = 0;                     /* con la interrupcion de linea quitada, FH solo dura esa linea */
    if (l == 0) {                                    /* fin de la imagen: la interrupcion de cuadro, y sobran sprites? */
        int y, i, k; static u8 n[256]; u32 at = ((vr[11] & 3) << 15 | (vr[5] & 0xF8) << 7) + 0x200; memset(n, 0, 256); de_mas = 0;
        for (i = 0; i < 32; i++) { y = vram[at + 4 * i]; if (y == 216) break; for (k = 1; k <= 16; k++) n[(y + k - vr[23]) & 255]++; }
        for (i = 0; i < 212; i++) if (n[i] > 8) de_mas++;
        vf |= 0x80 | (de_mas ? 0x40 : 0);
    }
    if (l >= LINEAS - 212) {
        int v = l - (LINEAS - 212); u8 *q = lin_r[v]; q[0] = vr[0]; q[1] = vr[1]; q[2] = vr[2]; q[3] = vr[6]; q[4] = vr[8]; q[5] = vr[23];
        if (v && ((v - 1 + vr[23]) & 255) == vr[19]) fh = 1;      /* salta al acabar la linea */
    } else if (l == 0 && ((211 + vr[23]) & 255) == vr[19]) fh = 1;
}
EXP int corre(int n) {
    i64 fin = cuadro + n; int hechos = 0; parado = 0;
    while (cuadro < fin && desconocida < 0) {
        int t = 0;
        if (z.pc < 0x4000 && pag(z.pc) == 0) {
            int k = bios(z.pc, 0); if (k < 0) t = 170; else { t = k; z.pc = pop(); }
        } else {
            if (n_paradas) { int i, aqui = z.pc | (z.pc >= 0xA000 && z.pc < 0xC000 ? banco[3] << 16 : z.pc >= 0x8000 && z.pc < 0xA000 ? banco[2] << 16 : z.pc >= 0x6000 && z.pc < 0x8000 ? banco[1] << 16 : 0); for (i = 0; i < n_paradas; i++) if (paradas[i] == aqui) parado = aqui;
                if (parado > 0 && !(z.r & 1)) { z.r |= 1; return hechos; } z.r &= ~1; parado = 0; }
            if (pag(z.pc) == 3) fue[z.pc] = 1;
            if (cobertura && pag(z.pc) == 1 && z.pc >= 0x4000 && z.pc < 0xC000 && !(banco[(z.pc - 0x4000) >> 13] & 32)) { int o = banco[(z.pc - 0x4000) >> 13] * 0x2000 + (z.pc & 0x1FFF); pisado[o >> 3] |= 1 << (o & 7); }
            int ei = z.iff; t = una(0) + 1;
            if (ei == 0 && z.iff == 2) { z.iff = 1; reloj += t; goto fuera; }
            if (z.iff) z.iff = 2;
        }
        reloj += t;
        if (z.iff == 2 && ((vf & 0x80 && vr[1] & 0x20) || (fh && vr[0] & 0x10))) { z.iff = 0; if (z.halt) { z.halt = 0; z.pc++; } push(z.pc); z.pc = 0x38; reloj += 13; }
fuera:
        while (lineas_hechas < reloj / CICLOS_LINEA) { lineas_hechas++; linea((int)(lineas_hechas % LINEAS)); if (lineas_hechas % LINEAS == 0) { cuadro++; hechos++; } }
    }
    return hechos;
}
/* guardar y recuperar la maquina entera */
typedef struct { u8 ram[0x4000], vram[131072], vr[64], pal[16][3], psg[16], teclas[16], antes[16], cola[40], lin[212][8]; int banco[4], n_cola, stick[3], boton[5]; i64 reloj, cuadro, lh; u8 zz[sizeof z];
    u8 a8, psgr, rr, fh, med, hay_med, palm, hay_palm, vf; u32 vdir; int de_mas; i64 fo; u8 sram[8192]; } Copia;
EXP int tam_copia(void) { return sizeof(Copia); }
EXP void guarda(Copia *c) {
    memcpy(c->ram, ram + 0xC000, 0x4000); memcpy(c->vram, vram, 131072); memcpy(c->vr, vr, 64); memcpy(c->pal, pal, 48); memcpy(c->psg, psg, 16); memcpy(c->teclas, teclas, 16);
    memcpy(c->antes, antes, 16); memcpy(c->cola, cola, 40); memcpy(c->lin, lin_r, sizeof lin_r); memcpy(c->banco, banco, sizeof banco); c->n_cola = n_cola; memcpy(c->stick, stick, sizeof stick);
    memcpy(c->boton, boton, sizeof boton); c->reloj = reloj; c->cuadro = cuadro; c->lh = lineas_hechas; memcpy(c->zz, &z, sizeof z);
    c->a8 = a8; c->psgr = psgr; c->rr = rr; c->fh = fh; c->med = med; c->hay_med = hay_med; c->palm = palm; c->hay_palm = hay_palm; c->vf = vf; c->vdir = vdir; c->de_mas = de_mas; c->fo = fin_orden; memcpy(c->sram, sram, 8192);
}
EXP void carga(Copia *c) {
    desconocida = -1;
    memcpy(ram + 0xC000, c->ram, 0x4000); memcpy(vram, c->vram, 131072); memcpy(vr, c->vr, 64); memcpy(pal, c->pal, 48); memcpy(psg, c->psg, 16); memcpy(teclas, c->teclas, 16);
    memcpy(antes, c->antes, 16); memcpy(cola, c->cola, 40); memcpy(lin_r, c->lin, sizeof lin_r); memcpy(banco, c->banco, sizeof banco); n_cola = c->n_cola; memcpy(stick, c->stick, sizeof stick);
    memcpy(boton, c->boton, sizeof boton); reloj = c->reloj; cuadro = c->cuadro; lineas_hechas = c->lh; memcpy(&z, c->zz, sizeof z);
    a8 = c->a8; psgr = c->psgr; rr = c->rr; fh = c->fh; med = c->med; hay_med = c->hay_med; palm = c->palm; hay_palm = c->hay_palm; vf = c->vf; vdir = c->vdir; de_mas = c->de_mas; fin_orden = c->fo; memcpy(sram, c->sram, 8192); n_sonido = 0;
}
/* la pantalla: 256 x 212 indices de color, SCREEN 4 o 5, con los sprites de modo 2. R#18 (el temblor) corre la imagen */
EXP int temblor = 1;
static void raya(u8 *out, int y, int sprites) {          /* la linea y de la imagen, sin ajuste */
    static u8 sp[256]; int x, i; u8 fondo = vr[7] & 15;
    u32 at = (vr[11] & 3) << 15 | (vr[5] & 0xF8) << 7, col, pt = (vr[6] & 0x3F) << 11; at = (at & ~0x3FF) | 0x200; col = at - 0x200;
    memset(out, fondo, 256); if (!(vr[1] & 0x40)) return; memset(sp, 0, 256);
    if ((vr[0] & 0x0E) == 6) { u32 b = ((vr[2] >> 5) & 3) << 15 | ((y + vr[23]) & 255) << 7; for (x = 0; x < 256; x++) { u8 k = vram[b + (x >> 1)] >> (x & 1 ? 0 : 4) & 15; out[x] = k ? k : fondo; } }
    else { u32 nom = (vr[2] & 0x7F) << 10, pb = (vr[4] & 0x3C) << 11, cb = (vr[10] & 7) << 14 | (vr[3] & 0x80) << 6; int t = y >> 6; if (y >= 192) return;
        for (x = 0; x < 256; x++) { int n = vram[nom + (y >> 3) * 32 + (x >> 3)], o = (t << 11) + n * 8 + (y & 7); u8 c = vram[cb + o], k = vram[pb + o] >> (7 - (x & 7)) & 1 ? c >> 4 : c & 15; out[x] = k ? k : fondo; } }
    if (!sprites || (vr[8] & 2)) return;
    int vistos = 0, ng = -1; static u8 tapa[256], gr[256]; memset(tapa, 0, 256); memset(gr, 0, 256);
    for (i = 0; i < 32; i++) {
        u8 sy = vram[at + 4 * i]; if (sy == 216) break;
        int f = (y + vr[23] - sy - 1) & 255; if (f >= 16) continue;
        if (vistos++ >= 8) break;
        u8 c = vram[col + 16 * i + f]; int px = vram[at + 4 * i + 1] - (c & 0x80 ? 32 : 0), d = vram[at + 4 * i + 2] & 0xFC;
        if (!(c & 0x40)) { for (x = 0; x < 256; x++) if (gr[x] && !tapa[x]) { sp[x] = gr[x]; tapa[x] = 1; } memset(gr, 0, 256); ng = i; }
        else if (ng < 0) continue;
        for (x = 0; x < 16; x++) { u8 b = vram[pt + 8 * d + (x >> 3) * 16 + f]; if (b >> (7 - (x & 7)) & 1) { int q = px + x; if (q >= 0 && q < 256) gr[q] |= c & 15; } }
    }
    for (x = 0; x < 256; x++) if (gr[x] && !tapa[x]) sp[x] = gr[x];
    for (x = 0; x < 256; x++) if (sp[x]) out[x] = sp[x];
}
EXP void pantalla(u8 *out, int sprites) {
    int y, x, h = temblor ? vr[18] & 15 : 0, v = temblor ? vr[18] >> 4 : 0; static u8 l[256]; if (h > 7) h -= 16; if (v > 7) v -= 16;
    for (y = 0; y < 212; y++) { int yy = y - v; u8 *o = out + y * 256; memset(o, vr[7] & 15, 256); if (yy < 0 || yy > 211) continue; raya(l, yy, sprites); for (x = 0; x < 256; x++) if (x + h >= 0 && x + h < 256) o[x] = l[x + h]; }
}
EXP int modo8(void) { return 0; }
void pon_cero(void) { lineas_hechas = 0; fin_orden = 0; }
EXP int tam_z(void) { return sizeof z; }

