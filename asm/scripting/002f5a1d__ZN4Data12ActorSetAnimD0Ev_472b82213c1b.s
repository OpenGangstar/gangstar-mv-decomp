/* _ZN4Data12ActorSetAnimD0Ev
 * Data::ActorSetAnim::~ActorSetAnim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68212
 * Address: 0x002f5a1d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetAnim
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68212
 * Status: analysis listing
 */

002f5a1c <_ZN4Data12ActorSetAnimD0Ev>:
  2f5a1c:	b510      	push	{r4, lr}
  2f5a1e:	4b08      	ldr	r3, [pc, #32]	(2f5a40 <_ZN4Data12ActorSetAnimD0Ev+0x24>)
  2f5a20:	4a08      	ldr	r2, [pc, #32]	(2f5a44 <_ZN4Data12ActorSetAnimD0Ev+0x28>)
  2f5a22:	1c04      	adds	r4, r0, #0
  2f5a24:	447b      	add	r3, pc
  2f5a26:	589a      	ldr	r2, [r3, r2]
  2f5a28:	3208      	adds	r2, #8
  2f5a2a:	6002      	str	r2, [r0, #0]
  2f5a2c:	6980      	ldr	r0, [r0, #24]
  2f5a2e:	2800      	cmp	r0, #0
  2f5a30:	d001      	beq.n	2f5a36 <_ZN4Data12ActorSetAnimD0Ev+0x1a>
  2f5a32:	f78b fcf1 	bl	281418 <_ZdaPv>
  2f5a36:	1c20      	adds	r0, r4, #0
  2f5a38:	f78b fcf4 	bl	281424 <_ZdlPv>
  2f5a3c:	1c20      	adds	r0, r4, #0
  2f5a3e:	bd10      	pop	{r4, pc}
  2f5a40:	0037e160 	.word	0x0037e160
  2f5a44:	00001734 	.word	0x00001734
