/* _ZN11SSegmentExt4FreeEPv
 * SSegmentExt::Free(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59826
 * Address: 0x0028f561  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59826
 * Status: analysis listing
 */

0028f560 <_ZN11SSegmentExt4FreeEPv>:
  28f560:	b510      	push	{r4, lr}
  28f562:	4b07      	ldr	r3, [pc, #28]	(28f580 <_ZN11SSegmentExt4FreeEPv+0x20>)
  28f564:	4a07      	ldr	r2, [pc, #28]	(28f584 <_ZN11SSegmentExt4FreeEPv+0x24>)
  28f566:	447b      	add	r3, pc
  28f568:	589a      	ldr	r2, [r3, r2]
  28f56a:	4290      	cmp	r0, r2
  28f56c:	d304      	bcc.n	28f578 <_ZN11SSegmentExt4FreeEPv+0x18>
  28f56e:	4a06      	ldr	r2, [pc, #24]	(28f588 <_ZN11SSegmentExt4FreeEPv+0x28>)
  28f570:	589b      	ldr	r3, [r3, r2]
  28f572:	681b      	ldr	r3, [r3, #0]
  28f574:	4298      	cmp	r0, r3
  28f576:	d302      	bcc.n	28f57e <_ZN11SSegmentExt4FreeEPv+0x1e>
  28f578:	2100      	movs	r1, #0
  28f57a:	f7f1 ff1d 	bl	2813b8 <_Z10CustomFreePvi>
  28f57e:	bd10      	pop	{r4, pc}
  28f580:	003e461e 	.word	0x003e461e
  28f584:	00002a1c 	.word	0x00002a1c
  28f588:	00002d20 	.word	0x00002d20
