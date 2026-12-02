/* _ZN4Data4PropD1Ev
 * Data::Prop::~Prop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63557
 * Address: 0x00307741  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:Prop:Data::Prop
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63557
 * Status: analysis listing
 */

00307740 <_ZN4Data4PropD1Ev>:
  307740:	b510      	push	{r4, lr}
  307742:	4b0c      	ldr	r3, [pc, #48]	(307774 <_ZN4Data4PropD1Ev+0x34>)
  307744:	4a0c      	ldr	r2, [pc, #48]	(307778 <_ZN4Data4PropD1Ev+0x38>)
  307746:	1c04      	adds	r4, r0, #0
  307748:	447b      	add	r3, pc
  30774a:	589a      	ldr	r2, [r3, r2]
  30774c:	3208      	adds	r2, #8
  30774e:	6002      	str	r2, [r0, #0]
  307750:	6880      	ldr	r0, [r0, #8]
  307752:	2800      	cmp	r0, #0
  307754:	d001      	beq.n	30775a <_ZN4Data4PropD1Ev+0x1a>
  307756:	f779 fe5f 	bl	281418 <_ZdaPv>
  30775a:	6920      	ldr	r0, [r4, #16]
  30775c:	2800      	cmp	r0, #0
  30775e:	d001      	beq.n	307764 <_ZN4Data4PropD1Ev+0x24>
  307760:	f779 fe5a 	bl	281418 <_ZdaPv>
  307764:	69a0      	ldr	r0, [r4, #24]
  307766:	2800      	cmp	r0, #0
  307768:	d001      	beq.n	30776e <_ZN4Data4PropD1Ev+0x2e>
  30776a:	f779 fe55 	bl	281418 <_ZdaPv>
  30776e:	1c20      	adds	r0, r4, #0
  307770:	bd10      	pop	{r4, pc}
  307772:	46c0      	nop			(mov r8, r8)
  307774:	0036c43c 	.word	0x0036c43c
  307778:	00000e04 	.word	0x00000e04
