#include <riscv.h>
	.text
	.align	4
	.globl	main
main:
main_framesize=144
	addi	sp,	sp,	-144
	sd	s0,	136(sp)
	addi	s0,	sp,	144
	mv	t2,	ra
	sd	t2,	0(sp)
	mv	t2,	s1
	sd	t2,	8(sp)
	mv	t2,	s2
	sd	t2,	16(sp)
	mv	t2,	s3
	sd	t2,	24(sp)
	mv	t2,	s4
	sd	t2,	32(sp)
	mv	t2,	s5
	sd	t2,	40(sp)
	mv	t2,	s6
	sd	t2,	48(sp)
	mv	t2,	s7
	sd	t2,	56(sp)
	mv	t2,	s8
	sd	t2,	64(sp)
	mv	t2,	s9
	sd	t2,	72(sp)
	mv	t2,	s10
	sd	t2,	80(sp)
	mv	t2,	s11
	sd	t2,	88(sp)
	mv	t2,	a0
	sd	t2,	96(sp)
	mv	t2,	a1
	sd	t2,	104(sp)
L1:
	li	t2,	1
	sd	t2,	112(sp)
	ld	t0,	112(sp)
	mv	a0,	t0
	call	_printint
	// Call sink
	li	t2,	2
	sd	t2,	120(sp)
	ld	t0,	120(sp)
	mv	a0,	t0
	call	_printint
	// Call sink
	li	t2,	3
	sd	t2,	128(sp)
	ld	t0,	128(sp)
	mv	a0,	t0
	call	_printint
	// Call sink
	mv	a0,	zero
L0:
	ld	t0,	88(sp)
	mv	s11,	t0
	ld	t0,	80(sp)
	mv	s10,	t0
	ld	t0,	72(sp)
	mv	s9,	t0
	ld	t0,	64(sp)
	mv	s8,	t0
	ld	t0,	56(sp)
	mv	s7,	t0
	ld	t0,	48(sp)
	mv	s6,	t0
	ld	t0,	40(sp)
	mv	s5,	t0
	ld	t0,	32(sp)
	mv	s4,	t0
	ld	t0,	24(sp)
	mv	s3,	t0
	ld	t0,	16(sp)
	mv	s2,	t0
	ld	t0,	8(sp)
	mv	s1,	t0
	ld	t0,	0(sp)
	mv	ra,	t0
	// return from main
	ld	s0,	136(sp)
	addi	sp,	sp,	144
	jr	ra
