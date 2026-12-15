#include <riscv.h>
	.data
TV__vtable:
	.word TV__Start

	.data
Tree__vtable:
	.word Tree__Init
	.word Tree__SetRight
	.word Tree__SetLeft
	.word Tree__GetRight
	.word Tree__GetLeft
	.word Tree__GetKey
	.word Tree__SetKey
	.word Tree__GetHas_Right
	.word Tree__GetHas_Left
	.word Tree__SetHas_Left
	.word Tree__SetHas_Right
	.word Tree__Compare
	.word Tree__Insert
	.word Tree__Delete
	.word Tree__Remove
	.word Tree__RemoveRight
	.word Tree__RemoveLeft
	.word Tree__Search
	.word Tree__Print
	.word Tree__RecPrint
	.word Tree__accept

	.data
Visitor__vtable:
	.word Visitor__visit

	.data
MyVisitor__vtable:
	.word MyVisitor__visit

	.text
	.align	4
	.globl	main
main:
main_framesize=4
	addi	sp,	sp,	-main_framesize
	sw	ra,	-4+main_framesize(sp)
L0:
	la	a1,	TV__vtable
	mv	a0,	zero
	call	_new
	// Call sink
	beq	a0,	zero,	_BADPTR
L1:
	lw	a1,	-4(a0)
	lw	a1,	0(a1)
	jalr	a1
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	zero
	j	L2
L2:
	lw	ra,	-4+main_framesize(sp)
	// return from main
	addi	sp,	sp,	main_framesize
	jr	ra
	.text
	.align	4
	.globl	TV__Start
TV__Start:
TV__Start_framesize=20
	addi	sp,	sp,	-TV__Start_framesize
	sw	ra,	-20+TV__Start_framesize(sp)
	sw	s1,	-16+TV__Start_framesize(sp)
	sw	s2,	-12+TV__Start_framesize(sp)
	sw	s3,	-8+TV__Start_framesize(sp)
	sw	s4,	-4+TV__Start_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
L3:
	mv	s2,	zero
	mv	a0,	zero
	mv	a0,	zero
	mv	s1,	zero
	li	a0,	6
	la	a1,	Tree__vtable
	call	_new
	// Call sink
	mv	s2,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L4:
	li	a1,	16
	lw	a2,	-4(a0)
	lw	a2,	0(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L5:
	lw	a1,	-4(a0)
	lw	a1,	72(a1)
	jalr	a1
	// Call sink
	li	a0,	100000000
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L6:
	li	a1,	8
	lw	a2,	-4(a0)
	lw	a2,	48(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L7:
	li	a1,	24
	lw	a2,	-4(a0)
	lw	a2,	48(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L8:
	li	a1,	4
	lw	a2,	-4(a0)
	lw	a2,	48(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L9:
	li	a1,	12
	lw	a2,	-4(a0)
	lw	a2,	48(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L10:
	li	a1,	20
	lw	a2,	-4(a0)
	lw	a2,	48(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L11:
	li	a1,	28
	lw	a2,	-4(a0)
	lw	a2,	48(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L12:
	li	a1,	14
	lw	a2,	-4(a0)
	lw	a2,	48(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L13:
	lw	a1,	-4(a0)
	lw	a1,	72(a1)
	jalr	a1
	// Call sink
	li	a0,	100000000
	call	_printint
	// Call sink
	li	a0,	2
	la	a1,	MyVisitor__vtable
	call	_new
	// Call sink
	mv	s1,	a0
	li	a0,	50000000
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L14:
	lw	a1,	-4(a0)
	lw	a2,	80(a1)
	mv	a1,	s1
	jalr	a2
	// Call sink
	li	a0,	100000000
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L15:
	li	a1,	24
	lw	a2,	-4(a0)
	lw	a2,	68(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L16:
	li	a1,	12
	lw	a2,	-4(a0)
	lw	a2,	68(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L17:
	li	a1,	16
	lw	a2,	-4(a0)
	lw	a2,	68(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L18:
	li	a1,	50
	lw	a2,	-4(a0)
	lw	a2,	68(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L19:
	li	a1,	12
	lw	a2,	-4(a0)
	lw	a2,	68(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L20:
	li	a1,	12
	lw	a2,	-4(a0)
	lw	a2,	52(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L21:
	lw	a1,	-4(a0)
	lw	a1,	72(a1)
	jalr	a1
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L22:
	li	a1,	12
	lw	a2,	-4(a0)
	lw	a2,	68(a2)
	jalr	a2
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	zero
	j	L23
L23:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+TV__Start_framesize(sp)
	lw	s3,	-8+TV__Start_framesize(sp)
	lw	s2,	-12+TV__Start_framesize(sp)
	lw	s1,	-16+TV__Start_framesize(sp)
	lw	ra,	-20+TV__Start_framesize(sp)
	// return from TV__Start
	addi	sp,	sp,	TV__Start_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__Init
Tree__Init:
Tree__Init_framesize=0
L24:
	beq	a0,	zero,	_BADPTR
L25:
	sw	a1,	8(a0)
	beq	a0,	zero,	_BADPTR
L26:
	sw	zero,	12(a0)
	beq	a0,	zero,	_BADPTR
L27:
	sw	zero,	16(a0)
	li	a0,	1
	j	L28
L28:
	// return from Tree__Init
	jr	ra
	.text
	.align	4
	.globl	Tree__SetRight
Tree__SetRight:
Tree__SetRight_framesize=0
L29:
	beq	a0,	zero,	_BADPTR
L30:
	sw	a1,	4(a0)
	li	a0,	1
	j	L31
L31:
	// return from Tree__SetRight
	jr	ra
	.text
	.align	4
	.globl	Tree__SetLeft
Tree__SetLeft:
Tree__SetLeft_framesize=0
L32:
	beq	a0,	zero,	_BADPTR
L33:
	sw	a1,	0(a0)
	li	a0,	1
	j	L34
L34:
	// return from Tree__SetLeft
	jr	ra
	.text
	.align	4
	.globl	Tree__GetRight
Tree__GetRight:
Tree__GetRight_framesize=0
L35:
	beq	a0,	zero,	_BADPTR
L36:
	lw	a0,	4(a0)
	j	L37
L37:
	// return from Tree__GetRight
	jr	ra
	.text
	.align	4
	.globl	Tree__GetLeft
Tree__GetLeft:
Tree__GetLeft_framesize=0
L38:
	beq	a0,	zero,	_BADPTR
L39:
	lw	a0,	0(a0)
	j	L40
L40:
	// return from Tree__GetLeft
	jr	ra
	.text
	.align	4
	.globl	Tree__GetKey
Tree__GetKey:
Tree__GetKey_framesize=0
L41:
	beq	a0,	zero,	_BADPTR
L42:
	lw	a0,	8(a0)
	j	L43
L43:
	// return from Tree__GetKey
	jr	ra
	.text
	.align	4
	.globl	Tree__SetKey
Tree__SetKey:
Tree__SetKey_framesize=0
L44:
	beq	a0,	zero,	_BADPTR
L45:
	sw	a1,	8(a0)
	li	a0,	1
	j	L46
L46:
	// return from Tree__SetKey
	jr	ra
	.text
	.align	4
	.globl	Tree__GetHas_Right
Tree__GetHas_Right:
Tree__GetHas_Right_framesize=0
L47:
	beq	a0,	zero,	_BADPTR
L48:
	lw	a0,	16(a0)
	j	L49
L49:
	// return from Tree__GetHas_Right
	jr	ra
	.text
	.align	4
	.globl	Tree__GetHas_Left
Tree__GetHas_Left:
Tree__GetHas_Left_framesize=0
L50:
	beq	a0,	zero,	_BADPTR
L51:
	lw	a0,	12(a0)
	j	L52
L52:
	// return from Tree__GetHas_Left
	jr	ra
	.text
	.align	4
	.globl	Tree__SetHas_Left
Tree__SetHas_Left:
Tree__SetHas_Left_framesize=0
L53:
	beq	a0,	zero,	_BADPTR
L54:
	sw	a1,	12(a0)
	li	a0,	1
	j	L55
L55:
	// return from Tree__SetHas_Left
	jr	ra
	.text
	.align	4
	.globl	Tree__SetHas_Right
Tree__SetHas_Right:
Tree__SetHas_Right_framesize=0
L56:
	beq	a0,	zero,	_BADPTR
L57:
	sw	a1,	16(a0)
	li	a0,	1
	j	L58
L58:
	// return from Tree__SetHas_Right
	jr	ra
	.text
	.align	4
	.globl	Tree__Compare
Tree__Compare:
Tree__Compare_framesize=0
L59:
	mv	a0,	zero
	mv	a0,	zero
	mv	a0,	zero
	addi	a0,	a2,	1
	blt	a1,	a2,	L60
L61:
	blt	a1,	a0,	L62
L63:
	mv	a0,	zero
L64:
L65:
	j	L66
L60:
	mv	a0,	zero
	j	L65
L62:
	li	a0,	1
	j	L64
L66:
	// return from Tree__Compare
	jr	ra
	.text
	.align	4
	.globl	Tree__Insert
Tree__Insert:
Tree__Insert_framesize=32
	addi	sp,	sp,	-Tree__Insert_framesize
	sw	ra,	-32+Tree__Insert_framesize(sp)
	sw	s1,	-28+Tree__Insert_framesize(sp)
	sw	s2,	-24+Tree__Insert_framesize(sp)
	sw	s3,	-20+Tree__Insert_framesize(sp)
	sw	s4,	-16+Tree__Insert_framesize(sp)
	sw	s5,	-12+Tree__Insert_framesize(sp)
	sw	s6,	-8+Tree__Insert_framesize(sp)
	sw	s7,	-4+Tree__Insert_framesize(sp)
	mv	s7,	s8
	mv	s6,	s9
	mv	s5,	a0
	mv	s4,	a1
L67:
	mv	s3,	zero
	mv	a0,	zero
	mv	s2,	zero
	mv	s1,	zero
	mv	a0,	zero
	li	a0,	6
	la	a1,	Tree__vtable
	call	_new
	// Call sink
	mv	s3,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L68:
	lw	a1,	-4(a0)
	lw	a2,	0(a1)
	mv	a1,	s4
	jalr	a2
	// Call sink
	mv	s2,	s5
	li	a0,	1
	mv	s1,	a0
L69:
	bne	s1,	zero,	L70
L71:
	li	a0,	1
	j	L72
L70:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L73:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	blt	s4,	a0,	L74
L75:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L76:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L77
L78:
	mv	s1,	zero
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L79:
	li	a1,	1
	lw	a2,	-4(a0)
	lw	a2,	40(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L80:
	lw	a1,	-4(a0)
	lw	a2,	4(a1)
	mv	a1,	s3
	jalr	a2
	// Call sink
L81:
L82:
	j	L69
L74:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L83:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L84
L85:
	mv	s1,	zero
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L86:
	li	a1,	1
	lw	a2,	-4(a0)
	lw	a2,	36(a2)
	jalr	a2
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L87:
	lw	a1,	-4(a0)
	lw	a2,	8(a1)
	mv	a1,	s3
	jalr	a2
	// Call sink
L88:
	j	L82
L84:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L89:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	mv	s2,	a0
	j	L88
L77:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L90:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	mv	s2,	a0
	j	L81
L72:
	mv	s9,	s6
	mv	s8,	s7
	lw	s7,	-4+Tree__Insert_framesize(sp)
	lw	s6,	-8+Tree__Insert_framesize(sp)
	lw	s5,	-12+Tree__Insert_framesize(sp)
	lw	s4,	-16+Tree__Insert_framesize(sp)
	lw	s3,	-20+Tree__Insert_framesize(sp)
	lw	s2,	-24+Tree__Insert_framesize(sp)
	lw	s1,	-28+Tree__Insert_framesize(sp)
	lw	ra,	-32+Tree__Insert_framesize(sp)
	// return from Tree__Insert
	addi	sp,	sp,	Tree__Insert_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__Delete
Tree__Delete:
Tree__Delete_framesize=40
	addi	sp,	sp,	-Tree__Delete_framesize
	sw	ra,	-40+Tree__Delete_framesize(sp)
	sw	s1,	-36+Tree__Delete_framesize(sp)
	sw	s2,	-32+Tree__Delete_framesize(sp)
	sw	s3,	-28+Tree__Delete_framesize(sp)
	sw	s4,	-24+Tree__Delete_framesize(sp)
	sw	s5,	-20+Tree__Delete_framesize(sp)
	sw	s6,	-16+Tree__Delete_framesize(sp)
	sw	s7,	-12+Tree__Delete_framesize(sp)
	sw	s8,	-8+Tree__Delete_framesize(sp)
	sw	s9,	-4+Tree__Delete_framesize(sp)
	mv	s9,	s10
	mv	s8,	s11
	mv	s7,	a0
	mv	s6,	a1
L91:
	mv	s5,	zero
	mv	s4,	zero
	mv	s3,	zero
	mv	s2,	zero
	mv	a0,	zero
	mv	s1,	zero
	mv	a0,	zero
	mv	s5,	s7
	mv	s4,	s7
	li	a0,	1
	mv	s3,	a0
	mv	s2,	zero
	li	a0,	1
	mv	s1,	a0
L92:
	bne	s3,	zero,	L93
L94:
	mv	a0,	s2
	j	L95
L93:
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L96:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	blt	s6,	a0,	L97
L98:
	blt	a0,	s6,	L99
L100:
	bne	s1,	zero,	L101
L102:
	mv	a0,	s7
	beq	a0,	zero,	_BADPTR
L103:
	lw	a1,	-4(a0)
	lw	a3,	56(a1)
	mv	a1,	s4
	mv	a2,	s5
	jalr	a3
	// Call sink
L104:
	li	a0,	1
	mv	s2,	a0
	mv	s3,	zero
L105:
L106:
	mv	s1,	zero
	j	L92
L97:
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L107:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L108
L109:
	mv	s3,	zero
L110:
	j	L106
L108:
	mv	s4,	s5
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L111:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	mv	s5,	a0
	j	L110
L99:
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L112:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L113
L114:
	mv	s3,	zero
L115:
	j	L105
L113:
	mv	s4,	s5
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L116:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	mv	s5,	a0
	j	L115
L101:
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L117:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L118
L119:
	mv	a0,	s5
	beq	a0,	zero,	_BADPTR
L120:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L118
L121:
	li	a0,	1
L122:
	j	L104
L118:
	mv	a0,	s7
	beq	a0,	zero,	_BADPTR
L123:
	lw	a1,	-4(a0)
	lw	a3,	56(a1)
	mv	a1,	s4
	mv	a2,	s5
	jalr	a3
	// Call sink
	j	L122
L95:
	mv	s11,	s8
	mv	s10,	s9
	lw	s9,	-4+Tree__Delete_framesize(sp)
	lw	s8,	-8+Tree__Delete_framesize(sp)
	lw	s7,	-12+Tree__Delete_framesize(sp)
	lw	s6,	-16+Tree__Delete_framesize(sp)
	lw	s5,	-20+Tree__Delete_framesize(sp)
	lw	s4,	-24+Tree__Delete_framesize(sp)
	lw	s3,	-28+Tree__Delete_framesize(sp)
	lw	s2,	-32+Tree__Delete_framesize(sp)
	lw	s1,	-36+Tree__Delete_framesize(sp)
	lw	ra,	-40+Tree__Delete_framesize(sp)
	// return from Tree__Delete
	addi	sp,	sp,	Tree__Delete_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__Remove
Tree__Remove:
Tree__Remove_framesize=28
	addi	sp,	sp,	-Tree__Remove_framesize
	sw	ra,	-28+Tree__Remove_framesize(sp)
	sw	s1,	-24+Tree__Remove_framesize(sp)
	sw	s2,	-20+Tree__Remove_framesize(sp)
	sw	s3,	-16+Tree__Remove_framesize(sp)
	sw	s4,	-12+Tree__Remove_framesize(sp)
	sw	s5,	-8+Tree__Remove_framesize(sp)
	sw	s6,	-4+Tree__Remove_framesize(sp)
	mv	s6,	s7
	mv	s5,	s8
	mv	s4,	a0
	mv	s3,	a1
	mv	s2,	a2
L124:
	mv	a0,	zero
	mv	s1,	zero
	mv	a2,	zero
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L125:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L126
L127:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L128:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L129
L130:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L131:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	mv	s1,	a0
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L132:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	beq	a0,	zero,	_BADPTR
L133:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	mv	a2,	a0
	mv	a0,	s4
	beq	a0,	zero,	_BADPTR
L134:
	lw	a1,	-4(a0)
	lw	a3,	44(a1)
	mv	a1,	s1
	jalr	a3
	// Call sink
	bne	a0,	zero,	L135
L136:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L137:
	lw	a1,	-4(a0)
	lw	a2,	4(a1)
	mv	a1,	s4
	beq	a1,	zero,	_BADPTR
L138:
	lw	a1,	20(a1)
	jalr	a2
	// Call sink
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L139:
	lw	a1,	-4(a0)
	lw	a2,	40(a1)
	mv	a1,	zero
	jalr	a2
	// Call sink
L140:
L141:
L142:
	li	a0,	1
	j	L143
L126:
	mv	a0,	s4
	beq	a0,	zero,	_BADPTR
L144:
	lw	a1,	-4(a0)
	lw	a3,	64(a1)
	mv	a1,	s3
	mv	a2,	s2
	jalr	a3
	// Call sink
	j	L142
L129:
	mv	a0,	s4
	beq	a0,	zero,	_BADPTR
L145:
	lw	a1,	-4(a0)
	lw	a3,	60(a1)
	mv	a1,	s3
	mv	a2,	s2
	jalr	a3
	// Call sink
	j	L141
L135:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L146:
	lw	a1,	-4(a0)
	lw	a2,	8(a1)
	mv	a1,	s4
	beq	a1,	zero,	_BADPTR
L147:
	lw	a1,	20(a1)
	jalr	a2
	// Call sink
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L148:
	lw	a1,	-4(a0)
	lw	a2,	36(a1)
	mv	a1,	zero
	jalr	a2
	// Call sink
	j	L140
L143:
	mv	s8,	s5
	mv	s7,	s6
	lw	s6,	-4+Tree__Remove_framesize(sp)
	lw	s5,	-8+Tree__Remove_framesize(sp)
	lw	s4,	-12+Tree__Remove_framesize(sp)
	lw	s3,	-16+Tree__Remove_framesize(sp)
	lw	s2,	-20+Tree__Remove_framesize(sp)
	lw	s1,	-24+Tree__Remove_framesize(sp)
	lw	ra,	-28+Tree__Remove_framesize(sp)
	// return from Tree__Remove
	addi	sp,	sp,	Tree__Remove_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__RemoveRight
Tree__RemoveRight:
Tree__RemoveRight_framesize=28
	addi	sp,	sp,	-Tree__RemoveRight_framesize
	sw	ra,	-28+Tree__RemoveRight_framesize(sp)
	sw	s1,	-24+Tree__RemoveRight_framesize(sp)
	sw	s2,	-20+Tree__RemoveRight_framesize(sp)
	sw	s3,	-16+Tree__RemoveRight_framesize(sp)
	sw	s4,	-12+Tree__RemoveRight_framesize(sp)
	sw	s5,	-8+Tree__RemoveRight_framesize(sp)
	sw	s6,	-4+Tree__RemoveRight_framesize(sp)
	mv	s6,	s7
	mv	s5,	s8
	mv	s4,	a0
	mv	s1,	a1
	mv	s3,	a2
L149:
	mv	a0,	zero
L150:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L151:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L152
L153:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L154:
	lw	a1,	-4(a0)
	lw	a2,	4(a1)
	mv	a1,	s4
	beq	a1,	zero,	_BADPTR
L155:
	lw	a1,	20(a1)
	jalr	a2
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L156:
	lw	a1,	-4(a0)
	lw	a2,	40(a1)
	mv	a1,	zero
	jalr	a2
	// Call sink
	li	a0,	1
	j	L157
L152:
	mv	a1,	s3
	beq	a1,	zero,	_BADPTR
L158:
	lw	a0,	-4(a1)
	lw	a0,	24(a0)
	mv	s2,	a0
	mv	s1,	a1
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L159:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	beq	a0,	zero,	_BADPTR
L160:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	mv	a1,	a0
	mv	a0,	s1
	jalr	s2
	// Call sink
	mv	s1,	s3
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L161:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	mv	s3,	a0
	j	L150
L157:
	mv	s8,	s5
	mv	s7,	s6
	lw	s6,	-4+Tree__RemoveRight_framesize(sp)
	lw	s5,	-8+Tree__RemoveRight_framesize(sp)
	lw	s4,	-12+Tree__RemoveRight_framesize(sp)
	lw	s3,	-16+Tree__RemoveRight_framesize(sp)
	lw	s2,	-20+Tree__RemoveRight_framesize(sp)
	lw	s1,	-24+Tree__RemoveRight_framesize(sp)
	lw	ra,	-28+Tree__RemoveRight_framesize(sp)
	// return from Tree__RemoveRight
	addi	sp,	sp,	Tree__RemoveRight_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__RemoveLeft
Tree__RemoveLeft:
Tree__RemoveLeft_framesize=28
	addi	sp,	sp,	-Tree__RemoveLeft_framesize
	sw	ra,	-28+Tree__RemoveLeft_framesize(sp)
	sw	s1,	-24+Tree__RemoveLeft_framesize(sp)
	sw	s2,	-20+Tree__RemoveLeft_framesize(sp)
	sw	s3,	-16+Tree__RemoveLeft_framesize(sp)
	sw	s4,	-12+Tree__RemoveLeft_framesize(sp)
	sw	s5,	-8+Tree__RemoveLeft_framesize(sp)
	sw	s6,	-4+Tree__RemoveLeft_framesize(sp)
	mv	s6,	s7
	mv	s5,	s8
	mv	s4,	a0
	mv	s1,	a1
	mv	s3,	a2
L162:
	mv	a0,	zero
L163:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L164:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L165
L166:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L167:
	lw	a1,	-4(a0)
	lw	a2,	8(a1)
	mv	a1,	s4
	beq	a1,	zero,	_BADPTR
L168:
	lw	a1,	20(a1)
	jalr	a2
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L169:
	lw	a1,	-4(a0)
	lw	a2,	36(a1)
	mv	a1,	zero
	jalr	a2
	// Call sink
	li	a0,	1
	j	L170
L165:
	mv	a1,	s3
	beq	a1,	zero,	_BADPTR
L171:
	lw	a0,	-4(a1)
	lw	a0,	24(a0)
	mv	s2,	a0
	mv	s1,	a1
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L172:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	beq	a0,	zero,	_BADPTR
L173:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	mv	a1,	a0
	mv	a0,	s1
	jalr	s2
	// Call sink
	mv	s1,	s3
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L174:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	mv	s3,	a0
	j	L163
L170:
	mv	s8,	s5
	mv	s7,	s6
	lw	s6,	-4+Tree__RemoveLeft_framesize(sp)
	lw	s5,	-8+Tree__RemoveLeft_framesize(sp)
	lw	s4,	-12+Tree__RemoveLeft_framesize(sp)
	lw	s3,	-16+Tree__RemoveLeft_framesize(sp)
	lw	s2,	-20+Tree__RemoveLeft_framesize(sp)
	lw	s1,	-24+Tree__RemoveLeft_framesize(sp)
	lw	ra,	-28+Tree__RemoveLeft_framesize(sp)
	// return from Tree__RemoveLeft
	addi	sp,	sp,	Tree__RemoveLeft_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__Search
Tree__Search:
Tree__Search_framesize=28
	addi	sp,	sp,	-Tree__Search_framesize
	sw	ra,	-28+Tree__Search_framesize(sp)
	sw	s1,	-24+Tree__Search_framesize(sp)
	sw	s2,	-20+Tree__Search_framesize(sp)
	sw	s3,	-16+Tree__Search_framesize(sp)
	sw	s4,	-12+Tree__Search_framesize(sp)
	sw	s5,	-8+Tree__Search_framesize(sp)
	sw	s6,	-4+Tree__Search_framesize(sp)
	mv	s6,	s7
	mv	s5,	s8
	mv	a2,	a0
	mv	s4,	a1
L175:
	mv	s3,	zero
	mv	s2,	zero
	mv	s1,	zero
	mv	a0,	zero
	mv	s3,	a2
	li	a0,	1
	mv	s1,	a0
	mv	s2,	zero
L176:
	bne	s1,	zero,	L177
L178:
	mv	a0,	s2
	j	L179
L177:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L180:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	blt	s4,	a0,	L181
L182:
	blt	a0,	s4,	L183
L184:
	li	a0,	1
	mv	s2,	a0
	mv	s1,	zero
L185:
L186:
	j	L176
L181:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L187:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L188
L189:
	mv	s1,	zero
L190:
	j	L186
L188:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L191:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	mv	s3,	a0
	j	L190
L183:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L192:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L193
L194:
	mv	s1,	zero
L195:
	j	L185
L193:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L196:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	mv	s3,	a0
	j	L195
L179:
	mv	s8,	s5
	mv	s7,	s6
	lw	s6,	-4+Tree__Search_framesize(sp)
	lw	s5,	-8+Tree__Search_framesize(sp)
	lw	s4,	-12+Tree__Search_framesize(sp)
	lw	s3,	-16+Tree__Search_framesize(sp)
	lw	s2,	-20+Tree__Search_framesize(sp)
	lw	s1,	-24+Tree__Search_framesize(sp)
	lw	ra,	-28+Tree__Search_framesize(sp)
	// return from Tree__Search
	addi	sp,	sp,	Tree__Search_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__Print
Tree__Print:
Tree__Print_framesize=4
	addi	sp,	sp,	-Tree__Print_framesize
	sw	ra,	-4+Tree__Print_framesize(sp)
	mv	a2,	a0
L197:
	mv	a0,	zero
	mv	a1,	zero
	mv	a1,	a2
	mv	a0,	a2
	beq	a0,	zero,	_BADPTR
L198:
	lw	a2,	-4(a0)
	lw	a2,	76(a2)
	jalr	a2
	// Call sink
	li	a0,	1
	j	L199
L199:
	lw	ra,	-4+Tree__Print_framesize(sp)
	// return from Tree__Print
	addi	sp,	sp,	Tree__Print_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__RecPrint
Tree__RecPrint:
Tree__RecPrint_framesize=28
	addi	sp,	sp,	-Tree__RecPrint_framesize
	sw	ra,	-28+Tree__RecPrint_framesize(sp)
	sw	s1,	-24+Tree__RecPrint_framesize(sp)
	sw	s2,	-20+Tree__RecPrint_framesize(sp)
	sw	s3,	-16+Tree__RecPrint_framesize(sp)
	sw	s4,	-12+Tree__RecPrint_framesize(sp)
	sw	s5,	-8+Tree__RecPrint_framesize(sp)
	sw	s6,	-4+Tree__RecPrint_framesize(sp)
	mv	s6,	s7
	mv	s5,	s8
	mv	s4,	a0
	mv	s3,	a1
L200:
	mv	a0,	zero
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L201:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L202
L203:
	li	a0,	1
L204:
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L205:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L206:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L207
L208:
	li	a0,	1
L209:
	li	a0,	1
	j	L210
L202:
	mv	a1,	s4
	beq	a1,	zero,	_BADPTR
L211:
	lw	a0,	-4(a1)
	lw	a0,	76(a0)
	mv	s2,	a0
	mv	s1,	a1
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L212:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	mv	a1,	a0
	mv	a0,	s1
	jalr	s2
	// Call sink
	j	L204
L207:
	mv	a1,	s4
	beq	a1,	zero,	_BADPTR
L213:
	lw	a0,	-4(a1)
	lw	a0,	76(a0)
	mv	s2,	a0
	mv	s1,	a1
	mv	a0,	s3
	beq	a0,	zero,	_BADPTR
L214:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	mv	a1,	a0
	mv	a0,	s1
	jalr	s2
	// Call sink
	j	L209
L210:
	mv	s8,	s5
	mv	s7,	s6
	lw	s6,	-4+Tree__RecPrint_framesize(sp)
	lw	s5,	-8+Tree__RecPrint_framesize(sp)
	lw	s4,	-12+Tree__RecPrint_framesize(sp)
	lw	s3,	-16+Tree__RecPrint_framesize(sp)
	lw	s2,	-20+Tree__RecPrint_framesize(sp)
	lw	s1,	-24+Tree__RecPrint_framesize(sp)
	lw	ra,	-28+Tree__RecPrint_framesize(sp)
	// return from Tree__RecPrint
	addi	sp,	sp,	Tree__RecPrint_framesize
	jr	ra
	.text
	.align	4
	.globl	Tree__accept
Tree__accept:
Tree__accept_framesize=20
	addi	sp,	sp,	-Tree__accept_framesize
	sw	ra,	-20+Tree__accept_framesize(sp)
	sw	s1,	-16+Tree__accept_framesize(sp)
	sw	s2,	-12+Tree__accept_framesize(sp)
	sw	s3,	-8+Tree__accept_framesize(sp)
	sw	s4,	-4+Tree__accept_framesize(sp)
	mv	s4,	s5
	mv	s3,	s6
	mv	s2,	a0
	mv	s1,	a1
L215:
	mv	a0,	zero
	li	a0,	333
	call	_printint
	// Call sink
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L216:
	lw	a1,	-4(a0)
	lw	a2,	0(a1)
	mv	a1,	s2
	jalr	a2
	// Call sink
	mv	a0,	zero
	j	L217
L217:
	mv	s6,	s3
	mv	s5,	s4
	lw	s4,	-4+Tree__accept_framesize(sp)
	lw	s3,	-8+Tree__accept_framesize(sp)
	lw	s2,	-12+Tree__accept_framesize(sp)
	lw	s1,	-16+Tree__accept_framesize(sp)
	lw	ra,	-20+Tree__accept_framesize(sp)
	// return from Tree__accept
	addi	sp,	sp,	Tree__accept_framesize
	jr	ra
	.text
	.align	4
	.globl	Visitor__visit
Visitor__visit:
Visitor__visit_framesize=24
	addi	sp,	sp,	-Visitor__visit_framesize
	sw	ra,	-24+Visitor__visit_framesize(sp)
	sw	s1,	-20+Visitor__visit_framesize(sp)
	sw	s2,	-16+Visitor__visit_framesize(sp)
	sw	s3,	-12+Visitor__visit_framesize(sp)
	sw	s4,	-8+Visitor__visit_framesize(sp)
	sw	s5,	-4+Visitor__visit_framesize(sp)
	mv	s5,	s6
	mv	s4,	s7
	mv	s1,	a0
	mv	s2,	a1
L218:
	mv	a0,	zero
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L219:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L220
L221:
	mv	a0,	zero
L222:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L223:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L224
L225:
	mv	a0,	zero
L226:
	mv	a0,	zero
	j	L227
L220:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L228:
	addi	a0,	a0,	4
	mv	s3,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L229:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	sw	a0,	(s3)
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L230:
	lw	a0,	4(a0)
	beq	a0,	zero,	_BADPTR
L231:
	lw	a1,	-4(a0)
	lw	a2,	80(a1)
	mv	a1,	s1
	jalr	a2
	// Call sink
	j	L222
L224:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L232:
	addi	a0,	a0,	0
	mv	s3,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L233:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	sw	a0,	(s3)
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L234:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L235:
	lw	a1,	-4(a0)
	lw	a2,	80(a1)
	mv	a1,	s1
	jalr	a2
	// Call sink
	j	L226
L227:
	mv	s7,	s4
	mv	s6,	s5
	lw	s5,	-4+Visitor__visit_framesize(sp)
	lw	s4,	-8+Visitor__visit_framesize(sp)
	lw	s3,	-12+Visitor__visit_framesize(sp)
	lw	s2,	-16+Visitor__visit_framesize(sp)
	lw	s1,	-20+Visitor__visit_framesize(sp)
	lw	ra,	-24+Visitor__visit_framesize(sp)
	// return from Visitor__visit
	addi	sp,	sp,	Visitor__visit_framesize
	jr	ra
	.text
	.align	4
	.globl	MyVisitor__visit
MyVisitor__visit:
MyVisitor__visit_framesize=24
	addi	sp,	sp,	-MyVisitor__visit_framesize
	sw	ra,	-24+MyVisitor__visit_framesize(sp)
	sw	s1,	-20+MyVisitor__visit_framesize(sp)
	sw	s2,	-16+MyVisitor__visit_framesize(sp)
	sw	s3,	-12+MyVisitor__visit_framesize(sp)
	sw	s4,	-8+MyVisitor__visit_framesize(sp)
	sw	s5,	-4+MyVisitor__visit_framesize(sp)
	mv	s5,	s6
	mv	s4,	s7
	mv	s1,	a0
	mv	s2,	a1
L236:
	mv	a0,	zero
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L237:
	lw	a1,	-4(a0)
	lw	a1,	28(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L238
L239:
	mv	a0,	zero
L240:
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L241:
	lw	a1,	-4(a0)
	lw	a1,	20(a1)
	jalr	a1
	// Call sink
	call	_printint
	// Call sink
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L242:
	lw	a1,	-4(a0)
	lw	a1,	32(a1)
	jalr	a1
	// Call sink
	bne	a0,	zero,	L243
L244:
	mv	a0,	zero
L245:
	mv	a0,	zero
	j	L246
L238:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L247:
	addi	a0,	a0,	4
	mv	s3,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L248:
	lw	a1,	-4(a0)
	lw	a1,	12(a1)
	jalr	a1
	// Call sink
	sw	a0,	(s3)
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L249:
	lw	a0,	4(a0)
	beq	a0,	zero,	_BADPTR
L250:
	lw	a1,	-4(a0)
	lw	a2,	80(a1)
	mv	a1,	s1
	jalr	a2
	// Call sink
	j	L240
L243:
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L251:
	addi	a0,	a0,	0
	mv	s3,	a0
	mv	a0,	s2
	beq	a0,	zero,	_BADPTR
L252:
	lw	a1,	-4(a0)
	lw	a1,	16(a1)
	jalr	a1
	// Call sink
	sw	a0,	(s3)
	mv	a0,	s1
	beq	a0,	zero,	_BADPTR
L253:
	lw	a0,	0(a0)
	beq	a0,	zero,	_BADPTR
L254:
	lw	a1,	-4(a0)
	lw	a2,	80(a1)
	mv	a1,	s1
	jalr	a2
	// Call sink
	j	L245
L246:
	mv	s7,	s4
	mv	s6,	s5
	lw	s5,	-4+MyVisitor__visit_framesize(sp)
	lw	s4,	-8+MyVisitor__visit_framesize(sp)
	lw	s3,	-12+MyVisitor__visit_framesize(sp)
	lw	s2,	-16+MyVisitor__visit_framesize(sp)
	lw	s1,	-20+MyVisitor__visit_framesize(sp)
	lw	ra,	-24+MyVisitor__visit_framesize(sp)
	// return from MyVisitor__visit
	addi	sp,	sp,	MyVisitor__visit_framesize
	jr	ra
