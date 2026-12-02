/* _ZN14ScriptCommands12ActorSetAnimD0Ev
 * ScriptCommands::ActorSetAnim::~ActorSetAnim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72211
 * Address: 0x002f87e9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72211
 * Status: analysis listing
 */

002f87e8 <_ZN14ScriptCommands12ActorSetAnimD0Ev>:
  2f87e8:	b510      	push	{r4, lr}
  2f87ea:	4b0a      	ldr	r3, [pc, #40]	(2f8814 <_ZN14ScriptCommands12ActorSetAnimD0Ev+0x2c>)
  2f87ec:	4a0a      	ldr	r2, [pc, #40]	(2f8818 <_ZN14ScriptCommands12ActorSetAnimD0Ev+0x30>)
  2f87ee:	1c04      	adds	r4, r0, #0
  2f87f0:	447b      	add	r3, pc
  2f87f2:	589a      	ldr	r2, [r3, r2]
  2f87f4:	3208      	adds	r2, #8
  2f87f6:	6002      	str	r2, [r0, #0]
  2f87f8:	4a08      	ldr	r2, [pc, #32]	(2f881c <_ZN14ScriptCommands12ActorSetAnimD0Ev+0x34>)
  2f87fa:	589a      	ldr	r2, [r3, r2]
  2f87fc:	3208      	adds	r2, #8
  2f87fe:	6082      	str	r2, [r0, #8]
  2f8800:	6a00      	ldr	r0, [r0, #32]
  2f8802:	2800      	cmp	r0, #0
  2f8804:	d001      	beq.n	2f880a <_ZN14ScriptCommands12ActorSetAnimD0Ev+0x22>
  2f8806:	f788 fe07 	bl	281418 <_ZdaPv>
  2f880a:	1c20      	adds	r0, r4, #0
  2f880c:	f788 fe0a 	bl	281424 <_ZdlPv>
  2f8810:	1c20      	adds	r0, r4, #0
  2f8812:	bd10      	pop	{r4, pc}
  2f8814:	0037b394 	.word	0x0037b394
  2f8818:	00002b40 	.word	0x00002b40
  2f881c:	00001734 	.word	0x00001734
