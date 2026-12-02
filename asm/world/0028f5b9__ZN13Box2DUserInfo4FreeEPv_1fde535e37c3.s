/* _ZN13Box2DUserInfo4FreeEPv
 * Box2DUserInfo::Free(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66600
 * Address: 0x0028f5b9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Box2DUserInfo; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66600
 * Status: analysis listing
 */

0028f5b8 <_ZN13Box2DUserInfo4FreeEPv>:
  28f5b8:	b510      	push	{r4, lr}
  28f5ba:	4b07      	ldr	r3, [pc, #28]	(28f5d8 <_ZN13Box2DUserInfo4FreeEPv+0x20>)
  28f5bc:	4a07      	ldr	r2, [pc, #28]	(28f5dc <_ZN13Box2DUserInfo4FreeEPv+0x24>)
  28f5be:	447b      	add	r3, pc
  28f5c0:	589a      	ldr	r2, [r3, r2]
  28f5c2:	4290      	cmp	r0, r2
  28f5c4:	d304      	bcc.n	28f5d0 <_ZN13Box2DUserInfo4FreeEPv+0x18>
  28f5c6:	4a06      	ldr	r2, [pc, #24]	(28f5e0 <_ZN13Box2DUserInfo4FreeEPv+0x28>)
  28f5c8:	589b      	ldr	r3, [r3, r2]
  28f5ca:	681b      	ldr	r3, [r3, #0]
  28f5cc:	4298      	cmp	r0, r3
  28f5ce:	d302      	bcc.n	28f5d6 <_ZN13Box2DUserInfo4FreeEPv+0x1e>
  28f5d0:	2100      	movs	r1, #0
  28f5d2:	f7f1 fef1 	bl	2813b8 <_Z10CustomFreePvi>
  28f5d6:	bd10      	pop	{r4, pc}
  28f5d8:	003e45c6 	.word	0x003e45c6
  28f5dc:	000027ec 	.word	0x000027ec
  28f5e0:	000020f8 	.word	0x000020f8
