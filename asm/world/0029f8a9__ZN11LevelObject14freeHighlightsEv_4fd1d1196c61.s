/* _ZN11LevelObject14freeHighlightsEv
 * LevelObject::freeHighlights()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69242
 * Address: 0x0029f8a9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69242
 * Status: analysis listing
 */

0029f8a8 <_ZN11LevelObject14freeHighlightsEv>:
  29f8a8:	b570      	push	{r4, r5, r6, lr}
  29f8aa:	4c0b      	ldr	r4, [pc, #44]	(29f8d8 <_ZN11LevelObject14freeHighlightsEv+0x30>)
  29f8ac:	4d0b      	ldr	r5, [pc, #44]	(29f8dc <_ZN11LevelObject14freeHighlightsEv+0x34>)
  29f8ae:	447c      	add	r4, pc
  29f8b0:	5963      	ldr	r3, [r4, r5]
  29f8b2:	6818      	ldr	r0, [r3, #0]
  29f8b4:	2800      	cmp	r0, #0
  29f8b6:	d001      	beq.n	29f8bc <_ZN11LevelObject14freeHighlightsEv+0x14>
  29f8b8:	f7e1 fdae 	bl	281418 <_ZdaPv>
  29f8bc:	5963      	ldr	r3, [r4, r5]
  29f8be:	4d08      	ldr	r5, [pc, #32]	(29f8e0 <_ZN11LevelObject14freeHighlightsEv+0x38>)
  29f8c0:	2200      	movs	r2, #0
  29f8c2:	601a      	str	r2, [r3, #0]
  29f8c4:	5963      	ldr	r3, [r4, r5]
  29f8c6:	6818      	ldr	r0, [r3, #0]
  29f8c8:	2800      	cmp	r0, #0
  29f8ca:	d001      	beq.n	29f8d0 <_ZN11LevelObject14freeHighlightsEv+0x28>
  29f8cc:	f7e1 fda4 	bl	281418 <_ZdaPv>
  29f8d0:	5963      	ldr	r3, [r4, r5]
  29f8d2:	2200      	movs	r2, #0
  29f8d4:	601a      	str	r2, [r3, #0]
  29f8d6:	bd70      	pop	{r4, r5, r6, pc}
  29f8d8:	003d42d6 	.word	0x003d42d6
  29f8dc:	000030b4 	.word	0x000030b4
  29f8e0:	00000ecc 	.word	0x00000ecc
