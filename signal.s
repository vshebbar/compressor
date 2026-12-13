	.seg	"data"
	.seg	"data"
	.seg	"bss"
	.seg	"data"
	.align 8
! 6 i l6
	.seg	"bss"
	.align	8
	.reserve	VAR_SEG1,12,"bss"
	.seg	"bss"
	.align	8
	.reserve	ARR_SEG1,4,"bss"
	.seg	"text"
	.proc	020
	.global	_MAIN_

	.align	4
_MAIN_:
	!#PROLOGUE# 0
	sethi	%hi(LF1),%g1
	add	%g1,%lo(LF1),%g1
	save	%sp,%g1,%sp
	!#PROLOGUE# 1
L22:
	sethi	%hi(VAR_SEG1+4096),%l7
	add	%l7,%lo(VAR_SEG1+4096),%l7
	ld	[%l7+-4088],%l6
L11:
	.seg	"data"
	.align	4
L1D3:
	.single	0R0.
	.seg	"text"
	sethi	%hi(L1D3),%o0
	ld	[%o0+%lo(L1D3)],%o0
	st	%o0,[%l7+-0x1000]
	call	_setsig_,0
	nop
	.seg	"data"
	.align	4
L1D8:
	.single	0R1.
	.seg	"text"
	sethi	%hi(L1D8),%o0
	ld	[%o0+%lo(L1D8)],%f0
	ld	[%l7+-0x1000],%f1
	fdivs	%f0,%f1,%f2
	st	%f2,[%l7+-0xffc]
	mov	0x1,%l6
L18:
L16:
	sll	%l6,0x2,%o0
	set	ARR_SEG1+-0x4,%o1
	sll	%l6,0x2,%o2
	set	ARR_SEG1+-0x4,%o3
	ld	[%o2+%o3],%o4
	st	%o4,[%o0+%o1]
	add	%l6,0x1,%l6
	set	0x40000000,%o0
	cmp	%l6,%o0
	bg	L21
	nop
	b	L18
	nop
L21:
L17:
	.seg	"data"
L1D24:
	.byte	0x0
	.seg	"text"
	set	L1D24,%o0
	mov	0,%o1
	call	_s_stop,2
	nop
L12:
L13:
	st	%l6,[%l7+-4088]
	b	LE1
	nop
LE1:
	ret
	restore
	.optim	"-O~Q~R~S"
       LF1 = -112
	LP1 = 96
	LST1 = 96
	LT1 = 96
	.seg	"data"
