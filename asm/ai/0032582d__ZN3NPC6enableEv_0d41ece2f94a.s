/* _ZN3NPC6enableEv
 * NPC::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66911
 * Address: 0x0032582d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66911
 * Status: analysis listing
 */

0032582c <_ZN3NPC6enableEv>:
  32582c:	b510      	push	{r4, lr}
  32582e:	1c04      	adds	r4, r0, #0
  325830:	f7eb fb0c 	bl	310e4c <_ZN9Character6enableEv>
  325834:	4a0d      	ldr	r2, [pc, #52]	(32586c <_ZN3NPC6enableEv+0x40>)
  325836:	2300      	movs	r3, #0
  325838:	2101      	movs	r1, #1
  32583a:	54a3      	strb	r3, [r4, r2]
  32583c:	320e      	adds	r2, #14
  32583e:	54a1      	strb	r1, [r4, r2]
  325840:	324e      	adds	r2, #78
  325842:	32ff      	adds	r2, #255
  325844:	50a3      	str	r3, [r4, r2]
  325846:	3a06      	subs	r2, #6
  325848:	54a3      	strb	r3, [r4, r2]
  32584a:	3257      	adds	r2, #87
  32584c:	32ff      	adds	r2, #255
  32584e:	50a3      	str	r3, [r4, r2]
  325850:	3a89      	subs	r2, #137
  325852:	3aff      	subs	r2, #255
  325854:	58a2      	ldr	r2, [r4, r2]
  325856:	23af      	movs	r3, #175
  325858:	00db      	lsls	r3, r3, #3
  32585a:	50e2      	str	r2, [r4, r3]
  32585c:	4b04      	ldr	r3, [pc, #16]	(325870 <_ZN3NPC6enableEv+0x44>)
  32585e:	6822      	ldr	r2, [r4, #0]
  325860:	1c20      	adds	r0, r4, #0
  325862:	58e1      	ldr	r1, [r4, r3]
  325864:	23f8      	movs	r3, #248
  325866:	58d3      	ldr	r3, [r2, r3]
  325868:	4798      	blx	r3
  32586a:	bd10      	pop	{r4, pc}
  32586c:	00000451 	.word	0x00000451
  325870:	000006b4 	.word	0x000006b4
