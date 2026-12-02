/* _ZN11AnalogStick6updateEd
 * AnalogStick::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67135
 * Address: 0x002b85d1  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67135
 * Status: analysis listing
 */

002b85d0 <_ZN11AnalogStick6updateEd>:
  2b85d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b85d2:	4647      	mov	r7, r8
  2b85d4:	b480      	push	{r7}
  2b85d6:	b086      	sub	sp, #24
  2b85d8:	1c04      	adds	r4, r0, #0
  2b85da:	f7c9 ff15 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b85de:	2300      	movs	r3, #0
  2b85e0:	a905      	add	r1, sp, #20
  2b85e2:	aa04      	add	r2, sp, #16
  2b85e4:	9305      	str	r3, [sp, #20]
  2b85e6:	9304      	str	r3, [sp, #16]
  2b85e8:	4d1b      	ldr	r5, [pc, #108]	(2b8658 <_ZN11AnalogStick6updateEd+0x88>)
  2b85ea:	f7cb f87d 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2b85ee:	68e3      	ldr	r3, [r4, #12]
  2b85f0:	447d      	add	r5, pc
  2b85f2:	07da      	lsls	r2, r3, #31
  2b85f4:	d526      	bpl.n	2b8644 <_ZN11AnalogStick6updateEd+0x74>
  2b85f6:	4b19      	ldr	r3, [pc, #100]	(2b865c <_ZN11AnalogStick6updateEd+0x8c>)
  2b85f8:	9f05      	ldr	r7, [sp, #20]
  2b85fa:	6921      	ldr	r1, [r4, #16]
  2b85fc:	58eb      	ldr	r3, [r5, r3]
  2b85fe:	1c38      	adds	r0, r7, #0
  2b8600:	466d      	mov	r5, sp
  2b8602:	681e      	ldr	r6, [r3, #0]
  2b8604:	f7c6 edc2 	blx	27f18c <_stack+0x1ff18c>
  2b8608:	9b04      	ldr	r3, [sp, #16]
  2b860a:	6961      	ldr	r1, [r4, #20]
  2b860c:	9000      	str	r0, [sp, #0]
  2b860e:	1c18      	adds	r0, r3, #0
  2b8610:	4698      	mov	r8, r3
  2b8612:	f7c6 edbc 	blx	27f18c <_stack+0x1ff18c>
  2b8616:	69a1      	ldr	r1, [r4, #24]
  2b8618:	6068      	str	r0, [r5, #4]
  2b861a:	1c38      	adds	r0, r7, #0
  2b861c:	f7c6 edb6 	blx	27f18c <_stack+0x1ff18c>
  2b8620:	69e1      	ldr	r1, [r4, #28]
  2b8622:	60a8      	str	r0, [r5, #8]
  2b8624:	4640      	mov	r0, r8
  2b8626:	f7c6 edb2 	blx	27f18c <_stack+0x1ff18c>
  2b862a:	60e8      	str	r0, [r5, #12]
  2b862c:	6833      	ldr	r3, [r6, #0]
  2b862e:	4669      	mov	r1, sp
  2b8630:	1c30      	adds	r0, r6, #0
  2b8632:	6b9b      	ldr	r3, [r3, #56]
  2b8634:	4798      	blx	r3
  2b8636:	1c01      	adds	r1, r0, #0
  2b8638:	1c42      	adds	r2, r0, #1
  2b863a:	d007      	beq.n	2b864c <_ZN11AnalogStick6updateEd+0x7c>
  2b863c:	6823      	ldr	r3, [r4, #0]
  2b863e:	1c20      	adds	r0, r4, #0
  2b8640:	6a9b      	ldr	r3, [r3, #40]
  2b8642:	4798      	blx	r3
  2b8644:	b006      	add	sp, #24
  2b8646:	bc04      	pop	{r2}
  2b8648:	4690      	mov	r8, r2
  2b864a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b864c:	6823      	ldr	r3, [r4, #0]
  2b864e:	1c20      	adds	r0, r4, #0
  2b8650:	6adb      	ldr	r3, [r3, #44]
  2b8652:	4798      	blx	r3
  2b8654:	e7f6      	b.n	2b8644 <_ZN11AnalogStick6updateEd+0x74>
  2b8656:	46c0      	nop			(mov r8, r8)
  2b8658:	003bb594 	.word	0x003bb594
  2b865c:	00000554 	.word	0x00000554
