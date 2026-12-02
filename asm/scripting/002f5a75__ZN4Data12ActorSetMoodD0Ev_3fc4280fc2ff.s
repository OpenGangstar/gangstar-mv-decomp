/* _ZN4Data12ActorSetMoodD0Ev
 * Data::ActorSetMood::~ActorSetMood()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68074
 * Address: 0x002f5a75  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetMood
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68074
 * Status: analysis listing
 */

002f5a74 <_ZN4Data12ActorSetMoodD0Ev>:
  2f5a74:	b510      	push	{r4, lr}
  2f5a76:	4b08      	ldr	r3, [pc, #32]	(2f5a98 <_ZN4Data12ActorSetMoodD0Ev+0x24>)
  2f5a78:	4a08      	ldr	r2, [pc, #32]	(2f5a9c <_ZN4Data12ActorSetMoodD0Ev+0x28>)
  2f5a7a:	1c04      	adds	r4, r0, #0
  2f5a7c:	447b      	add	r3, pc
  2f5a7e:	589a      	ldr	r2, [r3, r2]
  2f5a80:	3208      	adds	r2, #8
  2f5a82:	6002      	str	r2, [r0, #0]
  2f5a84:	6900      	ldr	r0, [r0, #16]
  2f5a86:	2800      	cmp	r0, #0
  2f5a88:	d001      	beq.n	2f5a8e <_ZN4Data12ActorSetMoodD0Ev+0x1a>
  2f5a8a:	f78b fcc5 	bl	281418 <_ZdaPv>
  2f5a8e:	1c20      	adds	r0, r4, #0
  2f5a90:	f78b fcc8 	bl	281424 <_ZdlPv>
  2f5a94:	1c20      	adds	r0, r4, #0
  2f5a96:	bd10      	pop	{r4, pc}
  2f5a98:	0037e108 	.word	0x0037e108
  2f5a9c:	0000268c 	.word	0x0000268c
