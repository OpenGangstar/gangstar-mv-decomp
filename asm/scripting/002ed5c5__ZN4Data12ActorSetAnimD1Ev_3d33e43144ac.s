/* _ZN4Data12ActorSetAnimD1Ev
 * Data::ActorSetAnim::~ActorSetAnim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62270
 * Address: 0x002ed5c5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetAnim
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62270
 * Status: analysis listing
 */

002ed5c4 <_ZN4Data12ActorSetAnimD1Ev>:
  2ed5c4:	b510      	push	{r4, lr}
  2ed5c6:	4b07      	ldr	r3, [pc, #28]	(2ed5e4 <_ZN4Data12ActorSetAnimD1Ev+0x20>)
  2ed5c8:	4a07      	ldr	r2, [pc, #28]	(2ed5e8 <_ZN4Data12ActorSetAnimD1Ev+0x24>)
  2ed5ca:	1c04      	adds	r4, r0, #0
  2ed5cc:	447b      	add	r3, pc
  2ed5ce:	589a      	ldr	r2, [r3, r2]
  2ed5d0:	3208      	adds	r2, #8
  2ed5d2:	6002      	str	r2, [r0, #0]
  2ed5d4:	6980      	ldr	r0, [r0, #24]
  2ed5d6:	2800      	cmp	r0, #0
  2ed5d8:	d001      	beq.n	2ed5de <_ZN4Data12ActorSetAnimD1Ev+0x1a>
  2ed5da:	f793 ff1d 	bl	281418 <_ZdaPv>
  2ed5de:	1c20      	adds	r0, r4, #0
  2ed5e0:	bd10      	pop	{r4, pc}
  2ed5e2:	46c0      	nop			(mov r8, r8)
  2ed5e4:	003865b8 	.word	0x003865b8
  2ed5e8:	00001734 	.word	0x00001734
