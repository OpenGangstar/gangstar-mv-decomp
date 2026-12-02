/* _ZN4Data14ActorMeleeKickD0Ev
 * Data::ActorMeleeKick::~ActorMeleeKick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48986
 * Address: 0x002f5865  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeKick
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48986
 * Status: analysis listing
 */

002f5864 <_ZN4Data14ActorMeleeKickD0Ev>:
  2f5864:	b510      	push	{r4, lr}
  2f5866:	4b08      	ldr	r3, [pc, #32]	(2f5888 <_ZN4Data14ActorMeleeKickD0Ev+0x24>)
  2f5868:	4a08      	ldr	r2, [pc, #32]	(2f588c <_ZN4Data14ActorMeleeKickD0Ev+0x28>)
  2f586a:	1c04      	adds	r4, r0, #0
  2f586c:	447b      	add	r3, pc
  2f586e:	589a      	ldr	r2, [r3, r2]
  2f5870:	3208      	adds	r2, #8
  2f5872:	6002      	str	r2, [r0, #0]
  2f5874:	68c0      	ldr	r0, [r0, #12]
  2f5876:	2800      	cmp	r0, #0
  2f5878:	d001      	beq.n	2f587e <_ZN4Data14ActorMeleeKickD0Ev+0x1a>
  2f587a:	f78b fdcd 	bl	281418 <_ZdaPv>
  2f587e:	1c20      	adds	r0, r4, #0
  2f5880:	f78b fdd0 	bl	281424 <_ZdlPv>
  2f5884:	1c20      	adds	r0, r4, #0
  2f5886:	bd10      	pop	{r4, pc}
  2f5888:	0037e318 	.word	0x0037e318
  2f588c:	00002f48 	.word	0x00002f48
