/* _ZN11SSegmentExt5AllocEv
 * SSegmentExt::Alloc()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47316
 * Address: 0x0028f86d  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47316
 * Status: analysis listing
 */

0028f86c <_ZN11SSegmentExt5AllocEv>:
  28f86c:	b570      	push	{r4, r5, r6, lr}
  28f86e:	4b0d      	ldr	r3, [pc, #52]	(28f8a4 <_ZN11SSegmentExt5AllocEv+0x38>)
  28f870:	4a0d      	ldr	r2, [pc, #52]	(28f8a8 <_ZN11SSegmentExt5AllocEv+0x3c>)
  28f872:	480e      	ldr	r0, [pc, #56]	(28f8ac <_ZN11SSegmentExt5AllocEv+0x40>)
  28f874:	447b      	add	r3, pc
  28f876:	589a      	ldr	r2, [r3, r2]
  28f878:	4d0d      	ldr	r5, [pc, #52]	(28f8b0 <_ZN11SSegmentExt5AllocEv+0x44>)
  28f87a:	5818      	ldr	r0, [r3, r0]
  28f87c:	6811      	ldr	r1, [r2, #0]
  28f87e:	3101      	adds	r1, #1
  28f880:	6011      	str	r1, [r2, #0]
  28f882:	4a0c      	ldr	r2, [pc, #48]	(28f8b4 <_ZN11SSegmentExt5AllocEv+0x48>)
  28f884:	589a      	ldr	r2, [r3, r2]
  28f886:	595b      	ldr	r3, [r3, r5]
  28f888:	6811      	ldr	r1, [r2, #0]
  28f88a:	681b      	ldr	r3, [r3, #0]
  28f88c:	1840      	adds	r0, r0, r1
  28f88e:	1c04      	adds	r4, r0, #0
  28f890:	3418      	adds	r4, #24
  28f892:	42a3      	cmp	r3, r4
  28f894:	d902      	bls.n	28f89c <_ZN11SSegmentExt5AllocEv+0x30>
  28f896:	3118      	adds	r1, #24
  28f898:	6011      	str	r1, [r2, #0]
  28f89a:	bd70      	pop	{r4, r5, r6, pc}
  28f89c:	2018      	movs	r0, #24
  28f89e:	f7f1 ff03 	bl	2816a8 <_Z11CustomAllocj>
  28f8a2:	e7fa      	b.n	28f89a <_ZN11SSegmentExt5AllocEv+0x2e>
  28f8a4:	003e4310 	.word	0x003e4310
  28f8a8:	00003340 	.word	0x00003340
  28f8ac:	00002a1c 	.word	0x00002a1c
  28f8b0:	00002d20 	.word	0x00002d20
  28f8b4:	00002418 	.word	0x00002418
