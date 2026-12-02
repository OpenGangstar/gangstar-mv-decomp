/* _ZN4Item7animateEbbb
 * Item::animate(bool, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50770
 * Address: 0x00322071  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50770
 * Status: analysis listing
 */

00322070 <_ZN4Item7animateEbbb>:
  322070:	b5f0      	push	{r4, r5, r6, r7, lr}
  322072:	4647      	mov	r7, r8
  322074:	b480      	push	{r7}
  322076:	4c19      	ldr	r4, [pc, #100]	(3220dc <_ZN4Item7animateEbbb+0x6c>)
  322078:	1c05      	adds	r5, r0, #0
  32207a:	4690      	mov	r8, r2
  32207c:	447c      	add	r4, pc
  32207e:	1c1f      	adds	r7, r3, #0
  322080:	6900      	ldr	r0, [r0, #16]
  322082:	2900      	cmp	r1, #0
  322084:	d01c      	beq.n	3220c0 <_ZN4Item7animateEbbb+0x50>
  322086:	2800      	cmp	r0, #0
  322088:	d01a      	beq.n	3220c0 <_ZN4Item7animateEbbb+0x50>
  32208a:	f0c7 fa33 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  32208e:	6802      	ldr	r2, [r0, #0]
  322090:	4282      	cmp	r2, r0
  322092:	d015      	beq.n	3220c0 <_ZN4Item7animateEbbb+0x50>
  322094:	1c13      	adds	r3, r2, #0
  322096:	681b      	ldr	r3, [r3, #0]
  322098:	4298      	cmp	r0, r3
  32209a:	d1fc      	bne.n	322096 <_ZN4Item7animateEbbb+0x26>
  32209c:	6890      	ldr	r0, [r2, #8]
  32209e:	6803      	ldr	r3, [r0, #0]
  3220a0:	6c5b      	ldr	r3, [r3, #68]
  3220a2:	4798      	blx	r3
  3220a4:	1e06      	subs	r6, r0, #0
  3220a6:	d00b      	beq.n	3220c0 <_ZN4Item7animateEbbb+0x50>
  3220a8:	2f00      	cmp	r7, #0
  3220aa:	d10c      	bne.n	3220c6 <_ZN4Item7animateEbbb+0x56>
  3220ac:	6833      	ldr	r3, [r6, #0]
  3220ae:	1c30      	adds	r0, r6, #0
  3220b0:	4641      	mov	r1, r8
  3220b2:	6c1b      	ldr	r3, [r3, #64]
  3220b4:	4798      	blx	r3
  3220b6:	6833      	ldr	r3, [r6, #0]
  3220b8:	6931      	ldr	r1, [r6, #16]
  3220ba:	1c30      	adds	r0, r6, #0
  3220bc:	68db      	ldr	r3, [r3, #12]
  3220be:	4798      	blx	r3
  3220c0:	bc04      	pop	{r2}
  3220c2:	4690      	mov	r8, r2
  3220c4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3220c6:	6833      	ldr	r3, [r6, #0]
  3220c8:	1c30      	adds	r0, r6, #0
  3220ca:	2100      	movs	r1, #0
  3220cc:	6c1b      	ldr	r3, [r3, #64]
  3220ce:	4798      	blx	r3
  3220d0:	4b03      	ldr	r3, [pc, #12]	(3220e0 <_ZN4Item7animateEbbb+0x70>)
  3220d2:	60f5      	str	r5, [r6, #12]
  3220d4:	58e3      	ldr	r3, [r4, r3]
  3220d6:	60b3      	str	r3, [r6, #8]
  3220d8:	e7ed      	b.n	3220b6 <_ZN4Item7animateEbbb+0x46>
  3220da:	46c0      	nop			(mov r8, r8)
  3220dc:	00351b08 	.word	0x00351b08
  3220e0:	00002bb4 	.word	0x00002bb4
