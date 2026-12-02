/* _ZN11Persistence9ReadBlockERNS_5BlockE
 * Persistence::ReadBlock(Persistence::Block&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65773
 * Address: 0x002ca75d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65773
 * Status: analysis listing
 */

002ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>:
  2ca75c:	b570      	push	{r4, r5, r6, lr}
  2ca75e:	1c04      	adds	r4, r0, #0
  2ca760:	6840      	ldr	r0, [r0, #4]
  2ca762:	1c0d      	adds	r5, r1, #0
  2ca764:	2800      	cmp	r0, #0
  2ca766:	d002      	beq.n	2ca76e <_ZN11Persistence9ReadBlockERNS_5BlockE+0x12>
  2ca768:	7903      	ldrb	r3, [r0, #4]
  2ca76a:	2b00      	cmp	r3, #0
  2ca76c:	d101      	bne.n	2ca772 <_ZN11Persistence9ReadBlockERNS_5BlockE+0x16>
  2ca76e:	2000      	movs	r0, #0
  2ca770:	bd70      	pop	{r4, r5, r6, pc}
  2ca772:	6803      	ldr	r3, [r0, #0]
  2ca774:	699b      	ldr	r3, [r3, #24]
  2ca776:	4798      	blx	r3
  2ca778:	682b      	ldr	r3, [r5, #0]
  2ca77a:	6861      	ldr	r1, [r4, #4]
  2ca77c:	1c06      	adds	r6, r0, #0
  2ca77e:	689b      	ldr	r3, [r3, #8]
  2ca780:	1c28      	adds	r0, r5, #0
  2ca782:	4798      	blx	r3
  2ca784:	6860      	ldr	r0, [r4, #4]
  2ca786:	6803      	ldr	r3, [r0, #0]
  2ca788:	699b      	ldr	r3, [r3, #24]
  2ca78a:	4798      	blx	r3
  2ca78c:	682b      	ldr	r3, [r5, #0]
  2ca78e:	1c04      	adds	r4, r0, #0
  2ca790:	1c28      	adds	r0, r5, #0
  2ca792:	691b      	ldr	r3, [r3, #16]
  2ca794:	4798      	blx	r3
  2ca796:	1ba6      	subs	r6, r4, r6
  2ca798:	1a30      	subs	r0, r6, r0
  2ca79a:	4244      	negs	r4, r0
  2ca79c:	4160      	adcs	r0, r4
  2ca79e:	e7e7      	b.n	2ca770 <_ZN11Persistence9ReadBlockERNS_5BlockE+0x14>
