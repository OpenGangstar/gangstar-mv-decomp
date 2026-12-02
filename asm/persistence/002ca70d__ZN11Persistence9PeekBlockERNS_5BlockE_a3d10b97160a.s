/* _ZN11Persistence9PeekBlockERNS_5BlockE
 * Persistence::PeekBlock(Persistence::Block&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72274
 * Address: 0x002ca70d  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72274
 * Status: analysis listing
 */

002ca70c <_ZN11Persistence9PeekBlockERNS_5BlockE>:
  2ca70c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2ca70e:	1c04      	adds	r4, r0, #0
  2ca710:	6840      	ldr	r0, [r0, #4]
  2ca712:	1c0d      	adds	r5, r1, #0
  2ca714:	2800      	cmp	r0, #0
  2ca716:	d002      	beq.n	2ca71e <_ZN11Persistence9PeekBlockERNS_5BlockE+0x12>
  2ca718:	7903      	ldrb	r3, [r0, #4]
  2ca71a:	2b00      	cmp	r3, #0
  2ca71c:	d101      	bne.n	2ca722 <_ZN11Persistence9PeekBlockERNS_5BlockE+0x16>
  2ca71e:	2000      	movs	r0, #0
  2ca720:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2ca722:	6803      	ldr	r3, [r0, #0]
  2ca724:	699b      	ldr	r3, [r3, #24]
  2ca726:	4798      	blx	r3
  2ca728:	682b      	ldr	r3, [r5, #0]
  2ca72a:	1c07      	adds	r7, r0, #0
  2ca72c:	6861      	ldr	r1, [r4, #4]
  2ca72e:	689b      	ldr	r3, [r3, #8]
  2ca730:	1c28      	adds	r0, r5, #0
  2ca732:	4798      	blx	r3
  2ca734:	6860      	ldr	r0, [r4, #4]
  2ca736:	6803      	ldr	r3, [r0, #0]
  2ca738:	699b      	ldr	r3, [r3, #24]
  2ca73a:	4798      	blx	r3
  2ca73c:	1c06      	adds	r6, r0, #0
  2ca73e:	6860      	ldr	r0, [r4, #4]
  2ca740:	1bb9      	subs	r1, r7, r6
  2ca742:	2201      	movs	r2, #1
  2ca744:	6803      	ldr	r3, [r0, #0]
  2ca746:	1bf6      	subs	r6, r6, r7
  2ca748:	695b      	ldr	r3, [r3, #20]
  2ca74a:	4798      	blx	r3
  2ca74c:	682b      	ldr	r3, [r5, #0]
  2ca74e:	1c28      	adds	r0, r5, #0
  2ca750:	691b      	ldr	r3, [r3, #16]
  2ca752:	4798      	blx	r3
  2ca754:	1b80      	subs	r0, r0, r6
  2ca756:	4246      	negs	r6, r0
  2ca758:	4170      	adcs	r0, r6
  2ca75a:	e7e1      	b.n	2ca720 <_ZN11Persistence9PeekBlockERNS_5BlockE+0x14>
