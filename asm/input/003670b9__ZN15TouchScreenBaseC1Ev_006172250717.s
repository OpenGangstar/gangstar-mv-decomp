/* _ZN15TouchScreenBaseC1Ev
 * TouchScreenBase::TouchScreenBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61994
 * Address: 0x003670b9  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61994
 * Status: analysis listing
 */

003670b8 <_ZN15TouchScreenBaseC1Ev>:
  3670b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3670ba:	4647      	mov	r7, r8
  3670bc:	b480      	push	{r7}
  3670be:	4b1e      	ldr	r3, [pc, #120]	(367138 <_ZN15TouchScreenBaseC1Ev+0x80>)
  3670c0:	4a1e      	ldr	r2, [pc, #120]	(36713c <_ZN15TouchScreenBaseC1Ev+0x84>)
  3670c2:	491f      	ldr	r1, [pc, #124]	(367140 <_ZN15TouchScreenBaseC1Ev+0x88>)
  3670c4:	447b      	add	r3, pc
  3670c6:	589a      	ldr	r2, [r3, r2]
  3670c8:	5859      	ldr	r1, [r3, r1]
  3670ca:	2400      	movs	r4, #0
  3670cc:	3208      	adds	r2, #8
  3670ce:	6002      	str	r2, [r0, #0]
  3670d0:	26e0      	movs	r6, #224
  3670d2:	1c02      	adds	r2, r0, #0
  3670d4:	4684      	mov	ip, r0
  3670d6:	3208      	adds	r2, #8
  3670d8:	3108      	adds	r1, #8
  3670da:	46a0      	mov	r8, r4
  3670dc:	2700      	movs	r7, #0
  3670de:	0076      	lsls	r6, r6, #1
  3670e0:	1c15      	adds	r5, r2, #0
  3670e2:	3520      	adds	r5, #32
  3670e4:	2300      	movs	r3, #0
  3670e6:	4640      	mov	r0, r8
  3670e8:	702f      	strb	r7, [r5, #0]
  3670ea:	3438      	adds	r4, #56
  3670ec:	350c      	adds	r5, #12
  3670ee:	6011      	str	r1, [r2, #0]
  3670f0:	8090      	strh	r0, [r2, #4]
  3670f2:	80d3      	strh	r3, [r2, #6]
  3670f4:	6091      	str	r1, [r2, #8]
  3670f6:	8193      	strh	r3, [r2, #12]
  3670f8:	81d3      	strh	r3, [r2, #14]
  3670fa:	6111      	str	r1, [r2, #16]
  3670fc:	8293      	strh	r3, [r2, #20]
  3670fe:	82d3      	strh	r3, [r2, #22]
  367100:	702b      	strb	r3, [r5, #0]
  367102:	3238      	adds	r2, #56
  367104:	42b4      	cmp	r4, r6
  367106:	d1eb      	bne.n	3670e0 <_ZN15TouchScreenBaseC1Ev+0x28>
  367108:	22e8      	movs	r2, #232
  36710a:	4660      	mov	r0, ip
  36710c:	0052      	lsls	r2, r2, #1
  36710e:	2101      	movs	r1, #1
  367110:	5481      	strb	r1, [r0, r2]
  367112:	22ea      	movs	r2, #234
  367114:	0052      	lsls	r2, r2, #1
  367116:	5083      	str	r3, [r0, r2]
  367118:	4663      	mov	r3, ip
  36711a:	33c9      	adds	r3, #201
  36711c:	33ff      	adds	r3, #255
  36711e:	4a05      	ldr	r2, [pc, #20]	(367134 <_ZN15TouchScreenBaseC1Ev+0x7c>)
  367120:	4903      	ldr	r1, [pc, #12]	(367130 <_ZN15TouchScreenBaseC1Ev+0x78>)
  367122:	6019      	str	r1, [r3, #0]
  367124:	605a      	str	r2, [r3, #4]
  367126:	bc04      	pop	{r2}
  367128:	4690      	mov	r8, r2
  36712a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36712c:	46c0      	nop			(mov r8, r8)
  36712e:	46c0      	nop			(mov r8, r8)
  367130:	00000000 	.word	0x00000000
  367134:	00000000 	.word	0x00000000
  367138:	0030cac0 	.word	0x0030cac0
  36713c:	00002a30 	.word	0x00002a30
  367140:	00001940 	.word	0x00001940
