
	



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



