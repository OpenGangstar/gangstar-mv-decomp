/* _ZN4PathD2Ev
 * Path::~Path()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49804
 * Address: 0x00327185  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49804
 * Status: analysis listing
 */

00327184 <_ZN4PathD2Ev>:
  327184:	b510      	push	{r4, lr}
  327186:	4b17      	ldr	r3, [pc, #92]	(3271e4 <_ZN4PathD2Ev+0x60>)
  327188:	4a17      	ldr	r2, [pc, #92]	(3271e8 <_ZN4PathD2Ev+0x64>)
  32718a:	1c04      	adds	r4, r0, #0
  32718c:	447b      	add	r3, pc
  32718e:	589a      	ldr	r2, [r3, r2]
  327190:	6ee3      	ldr	r3, [r4, #108]
  327192:	3208      	adds	r2, #8
  327194:	6002      	str	r2, [r0, #0]
  327196:	6e80      	ldr	r0, [r0, #104]
  327198:	4298      	cmp	r0, r3
  32719a:	d000      	beq.n	32719e <_ZN4PathD2Ev+0x1a>
  32719c:	66e0      	str	r0, [r4, #108]
  32719e:	6f63      	ldr	r3, [r4, #116]
  3271a0:	2b00      	cmp	r3, #0
  3271a2:	d004      	beq.n	3271ae <_ZN4PathD2Ev+0x2a>
  3271a4:	1c18      	adds	r0, r3, #0
  3271a6:	2100      	movs	r1, #0
  3271a8:	f75a f906 	bl	2813b8 <_Z10CustomFreePvi>
  3271ac:	6ea0      	ldr	r0, [r4, #104]
  3271ae:	6ee3      	ldr	r3, [r4, #108]
  3271b0:	4283      	cmp	r3, r0
  3271b2:	d00c      	beq.n	3271ce <_ZN4PathD2Ev+0x4a>
  3271b4:	1c19      	adds	r1, r3, #0
  3271b6:	4a0d      	ldr	r2, [pc, #52]	(3271ec <_ZN4PathD2Ev+0x68>)
  3271b8:	390c      	subs	r1, #12
  3271ba:	1a09      	subs	r1, r1, r0
  3271bc:	0889      	lsrs	r1, r1, #2
  3271be:	4351      	muls	r1, r2
  3271c0:	4a0b      	ldr	r2, [pc, #44]	(3271f0 <_ZN4PathD2Ev+0x6c>)
  3271c2:	4011      	ands	r1, r2
  3271c4:	220c      	movs	r2, #12
  3271c6:	4252      	negs	r2, r2
  3271c8:	434a      	muls	r2, r1
  3271ca:	3a0c      	subs	r2, #12
  3271cc:	189b      	adds	r3, r3, r2
  3271ce:	2b00      	cmp	r3, #0
  3271d0:	d002      	beq.n	3271d8 <_ZN4PathD2Ev+0x54>
  3271d2:	2100      	movs	r1, #0
  3271d4:	f75a f8f0 	bl	2813b8 <_Z10CustomFreePvi>
  3271d8:	1c20      	adds	r0, r4, #0
  3271da:	f008 fd55 	bl	32fc88 <_ZN14TransformationD2Ev>
  3271de:	1c20      	adds	r0, r4, #0
  3271e0:	bd10      	pop	{r4, pc}
  3271e2:	46c0      	nop			(mov r8, r8)
  3271e4:	0034c9f8 	.word	0x0034c9f8
  3271e8:	0000051c 	.word	0x0000051c
  3271ec:	2aaaaaab 	.word	0x2aaaaaab
  3271f0:	3fffffff 	.word	0x3fffffff
