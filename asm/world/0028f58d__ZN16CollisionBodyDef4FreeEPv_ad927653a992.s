/* _ZN16CollisionBodyDef4FreeEPv
 * CollisionBodyDef::Free(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59443
 * Address: 0x0028f58d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionBodyDef; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59443
 * Status: analysis listing
 */

0028f58c <_ZN16CollisionBodyDef4FreeEPv>:
  28f58c:	b510      	push	{r4, lr}
  28f58e:	4b07      	ldr	r3, [pc, #28]	(28f5ac <_ZN16CollisionBodyDef4FreeEPv+0x20>)
  28f590:	4a07      	ldr	r2, [pc, #28]	(28f5b0 <_ZN16CollisionBodyDef4FreeEPv+0x24>)
  28f592:	447b      	add	r3, pc
  28f594:	589a      	ldr	r2, [r3, r2]
  28f596:	4290      	cmp	r0, r2
  28f598:	d304      	bcc.n	28f5a4 <_ZN16CollisionBodyDef4FreeEPv+0x18>
  28f59a:	4a06      	ldr	r2, [pc, #24]	(28f5b4 <_ZN16CollisionBodyDef4FreeEPv+0x28>)
  28f59c:	589b      	ldr	r3, [r3, r2]
  28f59e:	681b      	ldr	r3, [r3, #0]
  28f5a0:	4298      	cmp	r0, r3
  28f5a2:	d302      	bcc.n	28f5aa <_ZN16CollisionBodyDef4FreeEPv+0x1e>
  28f5a4:	2100      	movs	r1, #0
  28f5a6:	f7f1 ff07 	bl	2813b8 <_Z10CustomFreePvi>
  28f5aa:	bd10      	pop	{r4, pc}
  28f5ac:	003e45f2 	.word	0x003e45f2
  28f5b0:	000010c0 	.word	0x000010c0
  28f5b4:	00000ad4 	.word	0x00000ad4
