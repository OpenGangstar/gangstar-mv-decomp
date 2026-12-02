/* _ZN16CollisionBodyDef5AllocEv
 * CollisionBodyDef::Alloc()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69419
 * Address: 0x0028f8b9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionBodyDef; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69419
 * Status: analysis listing
 */

0028f8b8 <_ZN16CollisionBodyDef5AllocEv>:
  28f8b8:	b570      	push	{r4, r5, r6, lr}
  28f8ba:	4b0d      	ldr	r3, [pc, #52]	(28f8f0 <_ZN16CollisionBodyDef5AllocEv+0x38>)
  28f8bc:	4a0d      	ldr	r2, [pc, #52]	(28f8f4 <_ZN16CollisionBodyDef5AllocEv+0x3c>)
  28f8be:	480e      	ldr	r0, [pc, #56]	(28f8f8 <_ZN16CollisionBodyDef5AllocEv+0x40>)
  28f8c0:	447b      	add	r3, pc
  28f8c2:	589a      	ldr	r2, [r3, r2]
  28f8c4:	4d0d      	ldr	r5, [pc, #52]	(28f8fc <_ZN16CollisionBodyDef5AllocEv+0x44>)
  28f8c6:	5818      	ldr	r0, [r3, r0]
  28f8c8:	6811      	ldr	r1, [r2, #0]
  28f8ca:	3101      	adds	r1, #1
  28f8cc:	6011      	str	r1, [r2, #0]
  28f8ce:	4a0c      	ldr	r2, [pc, #48]	(28f900 <_ZN16CollisionBodyDef5AllocEv+0x48>)
  28f8d0:	589a      	ldr	r2, [r3, r2]
  28f8d2:	595b      	ldr	r3, [r3, r5]
  28f8d4:	6811      	ldr	r1, [r2, #0]
  28f8d6:	681b      	ldr	r3, [r3, #0]
  28f8d8:	1840      	adds	r0, r0, r1
  28f8da:	1c04      	adds	r4, r0, #0
  28f8dc:	3480      	adds	r4, #128
  28f8de:	42a3      	cmp	r3, r4
  28f8e0:	d902      	bls.n	28f8e8 <_ZN16CollisionBodyDef5AllocEv+0x30>
  28f8e2:	3180      	adds	r1, #128
  28f8e4:	6011      	str	r1, [r2, #0]
  28f8e6:	bd70      	pop	{r4, r5, r6, pc}
  28f8e8:	2080      	movs	r0, #128
  28f8ea:	f7f1 fedd 	bl	2816a8 <_Z11CustomAllocj>
  28f8ee:	e7fa      	b.n	28f8e6 <_ZN16CollisionBodyDef5AllocEv+0x2e>
  28f8f0:	003e42c4 	.word	0x003e42c4
  28f8f4:	00002f5c 	.word	0x00002f5c
  28f8f8:	000010c0 	.word	0x000010c0
  28f8fc:	00000ad4 	.word	0x00000ad4
  28f900:	00001aec 	.word	0x00001aec
