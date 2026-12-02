/* _ZN5Wheel6updateEd
 * Wheel::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63348
 * Address: 0x002c0921  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63348
 * Status: analysis listing
 */

002c0920 <_ZN5Wheel6updateEd>:
  2c0920:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c0922:	4647      	mov	r7, r8
  2c0924:	b480      	push	{r7}
  2c0926:	b086      	sub	sp, #24
  2c0928:	1c04      	adds	r4, r0, #0
  2c092a:	f7c1 fd6d 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c092e:	2300      	movs	r3, #0
  2c0930:	a905      	add	r1, sp, #20
  2c0932:	aa04      	add	r2, sp, #16
  2c0934:	9305      	str	r3, [sp, #20]
  2c0936:	9304      	str	r3, [sp, #16]
  2c0938:	4d1b      	ldr	r5, [pc, #108]	(2c09a8 <_ZN5Wheel6updateEd+0x88>)
  2c093a:	f7c2 fed5 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2c093e:	68e3      	ldr	r3, [r4, #12]
  2c0940:	447d      	add	r5, pc
  2c0942:	07da      	lsls	r2, r3, #31
  2c0944:	d526      	bpl.n	2c0994 <_ZN5Wheel6updateEd+0x74>
  2c0946:	4b19      	ldr	r3, [pc, #100]	(2c09ac <_ZN5Wheel6updateEd+0x8c>)
  2c0948:	9f05      	ldr	r7, [sp, #20]
  2c094a:	6921      	ldr	r1, [r4, #16]
  2c094c:	58eb      	ldr	r3, [r5, r3]
  2c094e:	1c38      	adds	r0, r7, #0
  2c0950:	466d      	mov	r5, sp
  2c0952:	681e      	ldr	r6, [r3, #0]
  2c0954:	f7be ec1a 	blx	27f18c <_stack+0x1ff18c>
  2c0958:	9b04      	ldr	r3, [sp, #16]
  2c095a:	6961      	ldr	r1, [r4, #20]
  2c095c:	9000      	str	r0, [sp, #0]
  2c095e:	1c18      	adds	r0, r3, #0
  2c0960:	4698      	mov	r8, r3
  2c0962:	f7be ec14 	blx	27f18c <_stack+0x1ff18c>
  2c0966:	69a1      	ldr	r1, [r4, #24]
  2c0968:	6068      	str	r0, [r5, #4]
  2c096a:	1c38      	adds	r0, r7, #0
  2c096c:	f7be ec0e 	blx	27f18c <_stack+0x1ff18c>
  2c0970:	69e1      	ldr	r1, [r4, #28]
  2c0972:	60a8      	str	r0, [r5, #8]
  2c0974:	4640      	mov	r0, r8
  2c0976:	f7be ec0a 	blx	27f18c <_stack+0x1ff18c>
  2c097a:	60e8      	str	r0, [r5, #12]
  2c097c:	6833      	ldr	r3, [r6, #0]
  2c097e:	4669      	mov	r1, sp
  2c0980:	1c30      	adds	r0, r6, #0
  2c0982:	6b9b      	ldr	r3, [r3, #56]
  2c0984:	4798      	blx	r3
  2c0986:	1c01      	adds	r1, r0, #0
  2c0988:	1c42      	adds	r2, r0, #1
  2c098a:	d007      	beq.n	2c099c <_ZN5Wheel6updateEd+0x7c>
  2c098c:	6823      	ldr	r3, [r4, #0]
  2c098e:	1c20      	adds	r0, r4, #0
  2c0990:	6a9b      	ldr	r3, [r3, #40]
  2c0992:	4798      	blx	r3
  2c0994:	b006      	add	sp, #24
  2c0996:	bc04      	pop	{r2}
  2c0998:	4690      	mov	r8, r2
  2c099a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c099c:	6823      	ldr	r3, [r4, #0]
  2c099e:	1c20      	adds	r0, r4, #0
  2c09a0:	6adb      	ldr	r3, [r3, #44]
  2c09a2:	4798      	blx	r3
  2c09a4:	e7f6      	b.n	2c0994 <_ZN5Wheel6updateEd+0x74>
  2c09a6:	46c0      	nop			(mov r8, r8)
  2c09a8:	003b3244 	.word	0x003b3244
  2c09ac:	00000554 	.word	0x00000554
