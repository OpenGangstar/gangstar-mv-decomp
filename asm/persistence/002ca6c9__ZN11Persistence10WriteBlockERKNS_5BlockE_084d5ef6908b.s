/* _ZN11Persistence10WriteBlockERKNS_5BlockE
 * Persistence::WriteBlock(Persistence::Block const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71324
 * Address: 0x002ca6c9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71324
 * Status: analysis listing
 */

002ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>:
  2ca6c8:	b570      	push	{r4, r5, r6, lr}
  2ca6ca:	1c04      	adds	r4, r0, #0
  2ca6cc:	6840      	ldr	r0, [r0, #4]
  2ca6ce:	1c0d      	adds	r5, r1, #0
  2ca6d0:	2800      	cmp	r0, #0
  2ca6d2:	d002      	beq.n	2ca6da <_ZN11Persistence10WriteBlockERKNS_5BlockE+0x12>
  2ca6d4:	7903      	ldrb	r3, [r0, #4]
  2ca6d6:	2b00      	cmp	r3, #0
  2ca6d8:	d101      	bne.n	2ca6de <_ZN11Persistence10WriteBlockERKNS_5BlockE+0x16>
  2ca6da:	2000      	movs	r0, #0
  2ca6dc:	bd70      	pop	{r4, r5, r6, pc}
  2ca6de:	6803      	ldr	r3, [r0, #0]
  2ca6e0:	699b      	ldr	r3, [r3, #24]
  2ca6e2:	4798      	blx	r3
  2ca6e4:	682b      	ldr	r3, [r5, #0]
  2ca6e6:	6861      	ldr	r1, [r4, #4]
  2ca6e8:	1c06      	adds	r6, r0, #0
  2ca6ea:	68db      	ldr	r3, [r3, #12]
  2ca6ec:	1c28      	adds	r0, r5, #0
  2ca6ee:	4798      	blx	r3
  2ca6f0:	6860      	ldr	r0, [r4, #4]
  2ca6f2:	6803      	ldr	r3, [r0, #0]
  2ca6f4:	699b      	ldr	r3, [r3, #24]
  2ca6f6:	4798      	blx	r3
  2ca6f8:	682b      	ldr	r3, [r5, #0]
  2ca6fa:	1c04      	adds	r4, r0, #0
  2ca6fc:	1c28      	adds	r0, r5, #0
  2ca6fe:	691b      	ldr	r3, [r3, #16]
  2ca700:	4798      	blx	r3
  2ca702:	1ba6      	subs	r6, r4, r6
  2ca704:	1a30      	subs	r0, r6, r0
  2ca706:	4244      	negs	r4, r0
  2ca708:	4160      	adcs	r0, r4
  2ca70a:	e7e7      	b.n	2ca6dc <_ZN11Persistence10WriteBlockERKNS_5BlockE+0x14>
