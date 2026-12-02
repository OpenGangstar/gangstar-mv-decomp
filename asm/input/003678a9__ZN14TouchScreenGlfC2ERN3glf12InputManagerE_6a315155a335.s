/* _ZN14TouchScreenGlfC2ERN3glf12InputManagerE
 * TouchScreenGlf::TouchScreenGlf(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67409
 * Address: 0x003678a9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67409
 * Status: analysis listing
 */

003678a8 <_ZN14TouchScreenGlfC2ERN3glf12InputManagerE>:
  3678a8:	b570      	push	{r4, r5, r6, lr}
  3678aa:	4d0b      	ldr	r5, [pc, #44]	(3678d8 <_ZN14TouchScreenGlfC2ERN3glf12InputManagerE+0x30>)
  3678ac:	1c04      	adds	r4, r0, #0
  3678ae:	1c0e      	adds	r6, r1, #0
  3678b0:	f7ff fbba 	bl	367028 <_ZN15TouchScreenBaseC2Ev>
  3678b4:	4b09      	ldr	r3, [pc, #36]	(3678dc <_ZN14TouchScreenGlfC2ERN3glf12InputManagerE+0x34>)
  3678b6:	447d      	add	r5, pc
  3678b8:	2200      	movs	r2, #0
  3678ba:	58eb      	ldr	r3, [r5, r3]
  3678bc:	1c20      	adds	r0, r4, #0
  3678be:	3308      	adds	r3, #8
  3678c0:	6023      	str	r3, [r4, #0]
  3678c2:	23ec      	movs	r3, #236
  3678c4:	005b      	lsls	r3, r3, #1
  3678c6:	50e6      	str	r6, [r4, r3]
  3678c8:	4b05      	ldr	r3, [pc, #20]	(3678e0 <_ZN14TouchScreenGlfC2ERN3glf12InputManagerE+0x38>)
  3678ca:	58eb      	ldr	r3, [r5, r3]
  3678cc:	601c      	str	r4, [r3, #0]
  3678ce:	23ea      	movs	r3, #234
  3678d0:	005b      	lsls	r3, r3, #1
  3678d2:	50e2      	str	r2, [r4, r3]
  3678d4:	bd70      	pop	{r4, r5, r6, pc}
  3678d6:	46c0      	nop			(mov r8, r8)
  3678d8:	0030c2ce 	.word	0x0030c2ce
  3678dc:	00002e5c 	.word	0x00002e5c
  3678e0:	00000554 	.word	0x00000554
