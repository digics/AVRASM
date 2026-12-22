# AVRASM 2.2.8m3

- **2.2.8m3** - [release AVRASM_2.2.8m3](https://github.com/digics/AVRASM/releases/tag/AVRASM_2.2.8m3), files in this folder
- **Previous version:** 2.2.8m2 - [release AVRASM_2.2.8m2](https://github.com/digics/AVRASM/releases/tag/AVRASM_2.2.8m2), files in [`m2/`](m2/)

Modified Atmel / Microchip AVR Assembler **2.2.8** (`avrasm2.exe`, build 80).
Sources assemble as before; the changes only remove limits and messages.

## What is new

| ID  | Change |
|-----|--------|
| M1  | Macro nesting: **1024** levels (was 16). Deeper: `FATAL ERROR: Too deeply nested macro calls(1024)` |
| M2  | Macro line after parameter substitution: **2046** characters (was 510) |
| M3  | **warning: Operands may cause undefined behaviour** - not printed, not counted |
| M4  | **warning: Register %s already defined by the .DEF directive** - not printed, not counted |
| M5  | `.if defined( ... )` in a macro: if a macro parameter puts a number or anything other than a name into the parentheses, the result is false instead of a syntax error |
| M6  | Variable `TYPEOF` - type of the `defined( @n )` argument in a macro; for numbers `DATAOF` - the value |
| M7  | A name in a string (`.message`, `.warning`, `.error` ...) is replaced by the text of its value; formats `.hex8/16/32`, `.bin8/16/32`, `0` at the end - leading zeros; an undeclared name gives `error: Undefined symbol: name` |
| M8  | A variable name in code with a prefix or suffix joined by a dot is replaced by the text of its value: `r.num` -> `r30`, `num.hex8` -> `0x1E`; the name after the dot may contain `@` and macro parameters (`r.@b`, `r.@0`) |
| M9  | **WARNING: .cseg .db misalignment - padding zero byte** - not printed, not counted |
| M10 | `.message`, `.warning` and `.error` are printed in the second pass |
| M11 | `.error` stops the assembly; in the first pass nothing after an executed `.error` is parsed, so the lines after it give no errors |
| M12 | `.exit` from anywhere (main file, include, macro) stops the assembly: `Exiting assembly` |
| M13 | `.include`: limit **256** levels (was 16), circular include is an error with file, line and the include chain, `Including file` is printed once |
| M14 | (fix) Several parameters joined in a macro call argument (`@0@1`): the original avrasm expands only the first one, 2.2.8m3 expands all of them; a parameter that is not passed is substituted as empty without a message |
| M15 | (fix) Any error stops the assembly right after its output (with the `called here` / `included from here` chains); the original goes on and stops only after 100 errors |
| M16 | Empty macro parameters: an empty parameter may be the last and the only one (`aa`, `aa ,`, `ab 1,`); a parameter that is not passed is substituted as empty without a message |
| M17 | Loop `.while` / `.continue` / `.break` inside macros; the condition works like `.if`; nesting; limit of passes set by `WHILE_LIMIT` (default 65536, 0 - no limit) |
| M18 | Assignment without `.set` (name = expression): `n = 5`, `n=n+1` are assembled as `.set`; the name must be the first in the line; in a macro it may be built from parameters (`@0 = 5`, `@0_k = 1`) and may start with `@`; requires M8 |
| M20 | Function `str( ... )`: the text between the brackets as a string, `@n` replaced by the argument text; works wherever a string is allowed |
| M21 | Switch-case statements: `.switch` / `.case value:` / `.default:` / `.break` by the rules of C (fall-through without `.break`, `:` after `.case` and `.default` is required); works in a file, a macro and a loop; requires M17 |
| M27 | `FATAL ERROR: Too deeply nested macro calls(1024)` is printed with file and line and the chain of calls: the 10 nearest and the 10 farthest macro calls, between them the number of skipped calls |

```
.macro can

		.if defined( @0 )

			.message "DEFINED"

		.else

			.message "NOT DEFINED"

			.endif

	.endm

	.set	zhopa = 1

	can	zhopa		; DEFINED
	can	zhopa+		; NOT DEFINED
	can	1234		; NOT DEFINED
```

## How to Use the Patcher

1. Find `avrasm2.exe` 2.2.8 build 80. It comes with Microchip Studio 7.0, usually in the
   installation folder under `toolchain\avr8\avrassembler`.
2. Put `patch_m3.exe` into the folder where `avrasm2.exe` is.
3. Run `patch_m3.exe` (double click). In `Program Files` run it as administrator.
   Also possible: drop `avrasm2.exe` onto `patch_m3.exe`, or run
   `patch_m3 <path to avrasm2.exe or its folder>`.

If the original is right, the patcher prints:

```
patch_m3: AVR Assembler 2.2.8 build 80 - OK
applying patches:

	M0 applied
	M1 applied
	M2 applied
	M3 applied
	M4 applied
	M5 applied
	M6 applied
	M7 applied
	M8 applied
	M9 applied
	M10 applied
	M11 applied
	M12 applied
	M13 applied
	M14 applied
	M15 applied
	M16 applied
	M17 applied
	M18 applied
	M20 applied
	M21 applied
	M27 applied

original saved as r_avrasm2.exe
AVR macro assembler 2.2.8m3 (by digi_cs Dec 22 2026)

press Enter
```

The original is kept next to it as `r_avrasm2.exe`, the new assembler is written as
`avrasm2.exe`, so everything that calls `avrasm2.exe` gets 2.2.8m3.

If `avrasm2.exe` is not the original 2.2.8 build 80, the patcher prints the following and
changes nothing:

```
patch_m3: not AVR Assembler 2.2.8 build 80 (SHA1 <hash>), nothing changed
```

`patch_m3.exe` checks SHA1 of the input and of the result and
changes nothing if anything does not match. It works only with the original file: on an
already modified `avrasm2.exe` it prints the same message.
To undo: delete `avrasm2.exe` and rename `r_avrasm2.exe` back to `avrasm2.exe`.

## Files

| File | |
|------|-|
| `patch_m3.exe`, `patch_m3.c` | patcher and its source |
| `avrasm2.exe` | the ready modified assembler 2.2.8m3 (the same file the patcher produces) |
| `AVRASM.pdf`, `AVRASM_ru.pdf` | description and the full list of changes |
| `AVRASM.asm` | tests: one or more cases for every change; assemble with `avrasm2 -c -fI AVRASM.asm` |

## License

MIT for the files of this project. `avrasm2.exe` is Microchip software.
