# AVRASM 2.2.8m2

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
| M8  | A variable name in code with a prefix or suffix joined by a dot is replaced by the text of its value: `r.num` -> `r30`, `num.hex8` -> `0x1E` |
| M9  | **WARNING: .cseg .db misalignment - padding zero byte** - not printed, not counted |
| M10 | `.message`, `.warning` and `.error` are printed in the second pass |
| M11 | `.error` stops the assembly; in the first pass nothing after an executed `.error` is parsed, so the lines after it give no errors |
| M12 | `.exit` from anywhere (main file, include, macro) stops the assembly: `Exiting assembly` |
| M13 | `.include`: limit **256** levels (was 16), circular include is an error with file, line and the include chain, `Including file` is printed once |
| M14 | (fix) Several parameters joined in a macro call argument (`@0@1`): the original avrasm expands only the first one, 2.2.8m2 expands all of them; a parameter that is not passed becomes `?` with `warning: macro parameter @N not passed` |
| M15 | (fix) Any error stops the assembly right after its output (with the `called here` / `included from here` chains); the original goes on and stops only after 100 errors |

```
	.macro	can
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
2. Put `patch_m2.exe` into the folder where `avrasm2.exe` is.
3. Run `patch_m2.exe` (double click). In `Program Files` run it as administrator.
   Also possible: drop `avrasm2.exe` onto `patch_m2.exe`, or run
   `patch_m2 <path to avrasm2.exe or its folder>`.

If the original is right, the patcher prints:

```
patch_m2: AVR Assembler 2.2.8 build 80 - OK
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

original saved as r_avrasm2.exe
AVR macro assembler 2.2.8m2 (by digi_cs Dec 12 2026) build 10 [1111111111111111]

press Enter
```

The original is kept next to it as `r_avrasm2.exe`, the new assembler is written as
`avrasm2.exe`, so everything that calls `avrasm2.exe` gets 2.2.8m2.

If `avrasm2.exe` is not the original 2.2.8 build 80, the patcher prints the following and
changes nothing:

```
patch_m2: not AVR Assembler 2.2.8 build 80 (SHA1 <hash>), nothing changed
```

`patch_m2.exe` checks SHA1 of the input (with the full mask also of the result) and
changes nothing if anything does not match. It works only with the original file: on an
already modified `avrasm2.exe` it prints the same message.
To undo: delete `avrasm2.exe` and rename `r_avrasm2.exe` back to `avrasm2.exe`.

### Mask

An argument can set which changes to apply: a string of `0` and `1`, the rightmost
character is M0, the next one M1 and so on up to M15. Without an argument all M are
applied. Missing characters on the left count as zeros: `patch_m2 1110` applies only
M1, M2 and M3. The mask helps to find the cause of an error in 2.2.8m2 by switching
changes off.

Some changes work only together with others: M5 requires M2, M6 requires M5, M11 requires M12, M12
requires M2 and M10. If a condition is not met, the patcher changes nothing and prints,
for example, `patch_m2: M6 requires M5`. The `.m1` section and LIB are added
automatically when an enabled M needs them. The applied mask is printed in the last
line of the patcher and at the end of the avrasm title string (if M0 is enabled).

## Files

| File | |
|------|-|
| `patch_m2.exe`, `patch_m2.c` | patcher and its source |
| `AVRASM.asm` | test source with examples |
| `AVRASM.pdf`, `AVRASM_ru.pdf` | description and the full list of changes |

## License

MIT for the files of this project. `avrasm2.exe` is Microchip software.
