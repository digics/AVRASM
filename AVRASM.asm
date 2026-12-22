
	



	.macro huj

		; 0 		- counter

		nop

		.if 127 > @0

			huj	@0 + 1

			.endif

		.endm



	huj	0





.macro can

		.set	aa = defined( @0 )

		.if aa

			.message "DEFINED!!!!"

		.else

			.message "NOT DEFINED"

			.endif

	.endm

.set	zhopa = 1

can	zhopa

can	zhopa+

can	-zhopa

can	1234














	.macro abc

		.set	a = defined( @0 )

		.set	b = TYPEOF

		.message b

		.endm


	.equ name = 5

	.set	namee		= 6

	.message "______________________________________"
	.message ""


	abc	name

	abc	name+

	abc	-name

	.message "__________________________"
	.message ""



	abc	1234

	abc	-5

	abc	+5

	abc	0x1F

	abc	$1F

	abc	0b101

	abc	'a'

	.message "__________________________"
	.message ""




	abc	name+1

	abc	+name

	abc	name-

	abc	9zz

	.message "________________________________"
	.message ""


	abc	namee

	abc	namee+

	abc	-namee

	.message "__________________________"
	.message ""



	abc	1234

	abc	-5

	abc	+5

	abc	0x1F

	abc	$1F

	abc	0b101

	abc	'a'


	.message "__________________________"
	.message ""




	abc	namee+1

	abc	+namee

	abc	namee-

	abc	9zz








 







.macro number_in_str

		.set	b = @0

		.message "____________________"
		.message	b

		.message	b.bin8
		.message	b.bin80

		.message	b.bin16
		.message	b.bin160

		.message	b.bin32
		.message	b.bin320

		.message	b.hex8
		.message	b.hex800

		.message	b.hex16
		.message	b.hex160

		.message	b.hex32
		.message	b.hex320

	.endm



number_in_str	15
number_in_str	0xEDB0
number_in_str	0xF376AA55



.macro abz

		.set	a = defined( @0 )

		.set	t = TYPEOF
		.set	v = DATAOF

		.if t == 4

			.message "parameter is number: " DATAOF

			.endif

	.endm

abz	300



	.message "________________________________"
	.message ""

	.set	a = 19
	.set	b = 16

	ldi	r.a, b 

	.message "ldi   r" a ", " b




	.message "______________________________________"
	.message ""





	.message "__________________________ M17"
	.message ""

;_____________________________________________________
.macro t_count ;######################################

		.set	i = 0

		.while i < 3

			.message "count: i = " i

			ldi	r20, i

			.set	i = i + 1

			.endw

	.endm

;_____________________________________________________
.macro t_none ;#######################################

		.while 0

			.message "none: must not be printed"

			.endw

		.message "none: loop skipped"

		ldi	r20, 0xEE

	.endm

;_____________________________________________________
.macro t_nest ;#######################################

		.set	i = 0

		.while i < 2

			.set	j = 0

			.while j < 2

				.message "nest: i = " i ", j = " j

				ldi	r20, i * 16 + j

				.set	j = j + 1

				.endw

			.set	i = i + 1

			.endw

	.endm

;_____________________________________________________
.macro t_param ;######################################

		; 0	- count

		.set	i = 0

		.while i < @0

			.message "param: i = " i

			ldi	r20, i

			.set	i = i + 1

			.endw

	.endm

;_____________________________________________________
.macro t_break ;######################################

		.set	i = 0

		.while i < 10

			.if i == 2

				.break

				.endif

			.message "break: i = " i

			ldi	r20, i

			.set	i = i + 1

			.endw

		.message "break: after loop i = " i

		ldi	r21, i

	.endm

;_____________________________________________________
.macro t_cont ;#######################################

		.set	i = 0

		.while i < 4

			.set	i = i + 1

			.if i == 2

				.continue

				.endif

			.message "continue: i = " i

			ldi	r20, i

			.endw

	.endm



	t_count
	t_none
	t_nest
	t_param	2
	t_break
	t_cont


	.message "__________________________ M2"
	.message ""

;_____________________________________________________
.macro t_m2 ;#########################################

		; 0	- long expression (1+1+...+1, 150 ones)

		ldi	r16, @0+@0-298

		.message "m2: long macro line expanded"

	.endm

	t_m2	1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1



	.message "__________________________ M4"
	.message ""

	.def	m4a = r18
	.def	m4b = r18

	ldi	m4b, 4

	.message "m4: second .def of r18 - no warning"



	.message "__________________________ M9"
	.message ""

	.db	9

	.message "m9: single .db - no warning"



	.message "__________________________ M14"
	.message ""

;_____________________________________________________
.macro t_m14in ;######################################

		.set	m14v = @0

		ldi	r17, @0

		.message "m14: argument = " m14v

	.endm

;_____________________________________________________
.macro t_m14 ;########################################

		t_m14in	@0@1

	.endm

	t_m14	1, 2

	t_m14	1



	.message "__________________________ M16"
	.message ""

	.set	KGL_	= 1

;_____________________________________________________
.macro t_m16 ;########################################

		.if defined( KGL_@0 )

			.message "m16: @0 empty"

			ldi	r19, 0xE0

		.else

			.set	m16v = @0

			.message "m16: @0 = " m16v

			ldi	r19, @0

			.endif

	.endm

;_____________________________________________________
.macro t_m16b ;#######################################

		.if defined( KGL_@1 )

			.message "m16: @1 empty"

			ldi	r19, 0xE1

			.endif

	.endm

	t_m16
	t_m16	,
	t_m16	5
	t_m16b	1,



	.message "__________________________ M18"
	.message ""

	nset = 5

	ldi	r22, nset

	.message "nset = " nset

	nset=6

	ldi	r22, nset

	.if nset == 6

		.message "nset == 6"

		.endif

;_____________________________________________________
.macro t_nset ;#######################################

		mv = @0 + 1

		ldi	r23, mv

		i = 0

		.while i < 3

			ldi	r24, i

			i = i + 1

			.endw

		.message "t_nset: mv = " mv ", i = " i

	.endm

	t_nset	7



	.message "__________________________ M20"
	.message ""

;_____________________________________________________
.macro t_hb2 ;########################################

		.message "`" str( @0 ) "'"

		.db	@1

	.endm

;_____________________________________________________
.macro t_hb1 ;########################################

		t_hb2	@0, 5

	.endm


t_hb1	abc

.message str( abc + 1 )



	.message "__________________________ M21"
	.message ""

	sv = 2

	.switch sv

		.case 1:

			.message "switch: case 1 (must not be printed)"

			ldi	r16, 1

			.break

		.case 2:

			.message "switch: case 2"

			ldi	r16, 2

		.case 3:

			.message "switch: case 3 (fall through from 2)"

			ldi	r17, 3

			.break

		.default:

			.message "switch: default (must not be printed)"

			ldi	r16, 0xFF

		.endsw

	.switch 9

		.case 1:

			.message "switch: case 1 (must not be printed)"

			.break

		.default:

			.message "switch: default"

			ldi	r18, 9

		.endsw

	.switch 1

		.case 1:

			.switch 5

				.case 5:

					.message "switch: inner case 5"
					ldi	r19, 5
					.break

				.default:

					.message "switch: inner default (must not be printed)"

				.endsw

			.message "switch: after inner switch"
			.break

		.case 2:

			.message "switch: outer case 2 (must not be printed)"

		.endsw

	.switch 3

		.case 3:

			.if 1

				.message "switch: break inside if"
				ldi	r20, 3
				.break

			.else

				.message "switch: else branch (must not be printed)"

				.endif

			.message "switch: after if (must not be printed)"

		.case 4:

			.message "switch: case 4 (must not be printed)"

		.endsw

;_____________________________________________________
.macro t_swl ;########################################

		; 0	- value for the inner switch

		i = 0

		.while i < 5

			i = i + 1

			.switch i

				.case 2:

					.message "switch in while: continue at i = " i
					.continue

				.case 4:

					.message "switch in while: break (switch) at i = " i
					.break

				.case 5:

					.message "switch in while: case 5, i = " i

					.switch @0

						.case 7:

							.message "switch in while: inner case 7"
							ldi	r21, 7
							.break

						.endsw

				.default:

					.message "switch in while: default, i = " i

				.endsw

			.message "switch in while: loop end, i = " i
			ldi	r22, i

			.if i == 5

				.break

				.endif

			.endw

		.message "switch in while: after while, i = " i

	.endm

	t_swl	7





	.message "__________________________ extended: M17 + M21"
	.message ""

;_____________________________________________________
.macro t_x1 ;##########################################

		i = 0
		s = 0

		.while i < 6

			i = i + 1

			.switch i % 3

				.case 0:

					.continue

				.case 1:

					s = s + 10
					.break

				.default:

					s = s + 1

				.endsw

			s = s + 100

			.endw

		.message "x1: continue from switch: s = " s " (expect 422)"

	.endm

	t_x1

;_____________________________________________________
.macro t_x2 ;##########################################

		i = 0
		n = 0

		.while i < 10

			i = i + 1

			.switch i

				.case 3:

					.break

				.default:

					n = n + 1

				.endsw

			.if i == 5

				.break

				.endif

			.endw

		.message "x2: break in switch keeps the loop: i = " i ", n = " n " (expect i = 5, n = 4)"

	.endm

	t_x2

;_____________________________________________________
.macro t_x3 ;##########################################

		a = 0
		c = 0

		.while a < 3

			a = a + 1
			b = 0

			.while b < 4

				b = b + 1

				.switch b

					.case 2:

						.continue

					.case 4:

						.break

					.default:

						c = c + 1

					.endsw

				.endw

			.endw

		.message "x3: switch in inner loop: a = " a ", c = " c " (expect a = 3, c = 6)"

	.endm

	t_x3

;_____________________________________________________
.macro t_x4 ;##########################################

		i = 0
		r = 0

		.while i < 4

			i = i + 1

			.switch i & 1

				.case 1:

					.switch i

						.case 1:

							r = r + 1
							.break

						.case 3:

							.continue

						.endsw

					r = r + 10
					.break

				.case 0:

					r = r + 100

				.endsw

			r = r + 1000

			.endw

		.message "x4: switch in switch in loop: r = " r " (expect 3211)"

	.endm

	t_x4

;_____________________________________________________
.macro t_x5 ;##########################################

		i = 0
		f = 0

		.while i < 5

			i = i + 1

			.switch i

				.case 1:

					f = f + 1

				.case 2:

					f = f + 2

				.case 3:

					f = f + 4
					.break

				.default:

					.continue

				.endsw

			f = f + 100

			.endw

		.message "x5: fall through and continue in default: f = " f " (expect 317)"

	.endm

	t_x5

	.switch 42

		.case 1:

			.message "x6: case 1 (must not be printed)"

		.endsw

	.message "x6: no match, no default"

;_____________________________________________________
.macro t_x7s ;#########################################

		.switch @0

			.case 2:

				.break

			.default:

				x7 = x7 + 1

			.endsw

	.endm

;_____________________________________________________
.macro t_x7 ;##########################################

		x7 = 0
		i = 0

		.while i < 4

			i = i + 1

			t_x7s	i

			.endw

		.message "x7: switch in a called macro: x7 = " x7 ", i = " i " (expect x7 = 3, i = 4)"

	.endm

	t_x7

;_____________________________________________________
.macro t_x8 ;##########################################

		a = 0
		t = 0

		.while a < 3

			a = a + 1
			b = 0

			.while 1

				b = b + 1

				.if b > a

					.break

					.endif

				t = t + 1

				.endw

			.endw

		.message "x8: break of the inner loop only: t = " t " (expect 6)"

	.endm

	t_x8

	.message "__________________________ extended: M7, M8, M14, M18, M20"
	.message ""

;_____________________________________________________
.macro t_x9 ;##########################################

		@0_cnt = 0

		.while @0_cnt < @1

			@0_cnt = @0_cnt + 1

			.endw

		.message "x9: " str( @0 ) "_cnt = " @0_cnt " (expect 4)"

	.endm

	t_x9	qq, 4

;_____________________________________________________
.macro t_x10b ;########################################

		.message "x10: " str( @0 ) " = " @0 " (expect x10abc = 7)"

	.endm

;_____________________________________________________
.macro t_x10 ;#########################################

		t_x10b	@0@1@2

	.endm

	x10abc = 7

	t_x10	x10, ab, c

;_____________________________________________________
.macro t_x12 ;#########################################

		ldi	r.@0, @1

		.message "x12: ldi r" @0 ", " @1 " (expect ldi r20, 3)"

	.endm

	x12r = 20
	x12v = 3

	t_x12	x12r, x12v

;_____________________________________________________
.macro t_x13 ;#########################################

		i = 0

		.while i < 3

			v = 1 << ( i * 4 )

			.message "x13: v = " v.hex16

			i = i + 1

			.endw

	.endm

	t_x13



;_____________________________________________________
.macro t_x14 ;#########################################

		a = 0
		c = 0

		.while a < 2

			a = a + 1
			b = 0

			.while b < 3

				b = b + 1

				.switch b

					.case 3:

						.continue

					.endsw

				c = c + 1

				.endw

			c = c + 100

			.endw

		.message "x14: continue from switch on the last pass of the inner loop: c = " c " (expect 204)"

	.endm

	t_x14

;_____________________________________________________
.macro t_x15 ;#########################################

		i = 0
		s = 0

		.while i < 2

			i = i + 1

			.switch 1

				.case 1:

					.switch i

						.case 2:

							.continue

						.endsw

					s = s + 10

				.endsw

			s = s + 100

			.endw

		.message "x15: continue from switch in switch on the last pass: s = " s " (expect 110)"

	.endm

	t_x15

;_____________________________________________________
.macro t_x16 ;#########################################

		i = 0
		s = 0

		.while i < 3

			i = i + 1

			.switch i

				.case 3:

					.break

				.endsw

			s = s + 100

			.endw

		.message "x16: break from switch on the last pass: s = " s " (expect 300)"

	.endm

	t_x16



; Tests below stop the assembly. Uncomment one block at a time.

	.message "__________________________ M3 (device dependent)"

;	st	x+, r26

	.message "__________________________ M11"

;	.error "m11: .error stops the assembly"
;	ldi	r16, 11

	.message "__________________________ M12"

;.macro t_m12
;		.exit
;	.endm
;	t_m12
;	ldi	r16, 12

	.message "__________________________ M13"

;	.include "AVRASM.asm"

	.message "__________________________ M15"

;	ldi	r16, m15_undefined
;	ldi	r16, 15


	.message "__________________________ M27"

;.macro t_m27
;		t_m27
;	.endm
;	t_m27
