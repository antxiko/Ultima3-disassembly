# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `ultima3.rom` (262,144 bytes, sha1 `18be429f8b5c7bc4775c99292110aa09341cd644`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the byte for byte rebuild and the checks
    make test         # the tests (the ones on the game need gcc and the ROM of an MSX2)
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes | 262,144 |
| of them, code | 48,636 |
| and data, with a name | 213,508 |
| unidentified bytes | 0 |
| instructions | 26,392 |
| commented instructions | 12,472 (47.3%) |
| routines and labels | 2,020 |

There are 32 banks, and each has its listing. It is written in C.

**Compared with the cartridge running**, and the same: 27 maps, 348 figures, 4,491 dungeon views, the title, the eleven portraits and the ten battlefields. Everything is measured on our emulator, not on an MSX2.

**What we have not tried:** the church with some ashes, the doctor healing, selling in the shops, winning at the casino, the thefts and most of the spells. That is read in the program.

## How to die without dying

When all four fall, the program does not go to any screen of defeat. It calls `tras_la_muerte`, 0xA2C3, which brings the first one back to life, gives them 100 rations and puts them before the king.

## Who made it

According to the credits of the cartridge:

| | |
|---|---|
| Original design | Richard A. Garriott |
| MSX2 program | Hiroyuki Fujiwara, Satoru Miki |
| Famicom program | Takaaki Ushiki, Yoshihiko Nakazawa, Tomohiro Hori, Naoki Koga, Saeko Suda |
| Texts | Yasushi Akimoto |
| Music | Tsugutoshi Goto |
| Characters | Atsushi Fujimori |
| Illustration | Tadashi Tsukada |
| Direction | Kunihiko Kagawa, Junichi Ishii |
| Production | Masaichiro Hirano, Yasuo Hattori; Newtopia Planning |

Fujiwara and Miki also made [Project A2](https://antxiko.github.io/ProjectA2-disassembly/) and [Super Runner](https://antxiko.github.io/SuperRunner-disassembly/).

**The cartridge carries no year.** 1987 comes from the [openMSX database](https://github.com/openMSX/openMSX/blob/master/share/softwaredb.xml).

## The other dumps

- One only changes **the padding at the end**, which is not used. We do not know which of the two is the original.
- There is a partial translation into English, made by a fan.
