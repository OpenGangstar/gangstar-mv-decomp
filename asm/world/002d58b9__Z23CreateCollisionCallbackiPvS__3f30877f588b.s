/* _Z23CreateCollisionCallbackiPvS_
 * CreateCollisionCallback(int, void*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58904
 * Address: 0x002d58b9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CreateCollisionCallback; source-marker subsystem differs:rendering
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58904
 * Status: analysis listing
 */

002d58b8 <_Z23CreateCollisionCallbackiPvS_>:
  2d58b8:	b500      	push	{lr}
  2d58ba:	4b0d      	ldr	r3, [pc, #52]	(2d58f0 <_Z23CreateCollisionCallbackiPvS_+0x38>)
  2d58bc:	4a0d      	ldr	r2, [pc, #52]	(2d58f4 <_Z23CreateCollisionCallbackiPvS_+0x3c>)
  2d58be:	b083      	sub	sp, #12
  2d58c0:	447b      	add	r3, pc
  2d58c2:	589a      	ldr	r2, [r3, r2]
  2d58c4:	9101      	str	r1, [sp, #4]
  2d58c6:	7812      	ldrb	r2, [r2, #0]
  2d58c8:	2a00      	cmp	r2, #0
  2d58ca:	d101      	bne.n	2d58d0 <_Z23CreateCollisionCallbackiPvS_+0x18>
  2d58cc:	b003      	add	sp, #12
  2d58ce:	bd00      	pop	{pc}
  2d58d0:	4a09      	ldr	r2, [pc, #36]	(2d58f8 <_Z23CreateCollisionCallbackiPvS_+0x40>)
  2d58d2:	5898      	ldr	r0, [r3, r2]
  2d58d4:	6982      	ldr	r2, [r0, #24]
  2d58d6:	6903      	ldr	r3, [r0, #16]
  2d58d8:	3a04      	subs	r2, #4
  2d58da:	4293      	cmp	r3, r2
  2d58dc:	d004      	beq.n	2d58e8 <_Z23CreateCollisionCallbackiPvS_+0x30>
  2d58de:	6019      	str	r1, [r3, #0]
  2d58e0:	6903      	ldr	r3, [r0, #16]
  2d58e2:	3304      	adds	r3, #4
  2d58e4:	6103      	str	r3, [r0, #16]
  2d58e6:	e7f1      	b.n	2d58cc <_Z23CreateCollisionCallbackiPvS_+0x14>
  2d58e8:	a901      	add	r1, sp, #4
  2d58ea:	f7ff fca9 	bl	2d5240 <_ZNSt5dequeIPvSaIS0_EE18_M_push_back_aux_vERKS0_>
  2d58ee:	e7ed      	b.n	2d58cc <_Z23CreateCollisionCallbackiPvS_+0x14>
  2d58f0:	0039e2c4 	.word	0x0039e2c4
  2d58f4:	00001e90 	.word	0x00001e90
  2d58f8:	0000293c 	.word	0x0000293c
