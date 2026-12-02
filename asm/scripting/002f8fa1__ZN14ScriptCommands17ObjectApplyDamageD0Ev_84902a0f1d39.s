/* _ZN14ScriptCommands17ObjectApplyDamageD0Ev
 * ScriptCommands::ObjectApplyDamage::~ObjectApplyDamage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69876
 * Address: 0x002f8fa1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69876
 * Status: analysis listing
 */

002f8fa0 <_ZN14ScriptCommands17ObjectApplyDamageD0Ev>:
  2f8fa0:	b510      	push	{r4, lr}
  2f8fa2:	4b0a      	ldr	r3, [pc, #40]	(2f8fcc <_ZN14ScriptCommands17ObjectApplyDamageD0Ev+0x2c>)
  2f8fa4:	4a0a      	ldr	r2, [pc, #40]	(2f8fd0 <_ZN14ScriptCommands17ObjectApplyDamageD0Ev+0x30>)
  2f8fa6:	1c04      	adds	r4, r0, #0
  2f8fa8:	447b      	add	r3, pc
  2f8faa:	589a      	ldr	r2, [r3, r2]
  2f8fac:	3208      	adds	r2, #8
  2f8fae:	6002      	str	r2, [r0, #0]
  2f8fb0:	4a08      	ldr	r2, [pc, #32]	(2f8fd4 <_ZN14ScriptCommands17ObjectApplyDamageD0Ev+0x34>)
  2f8fb2:	589a      	ldr	r2, [r3, r2]
  2f8fb4:	3208      	adds	r2, #8
  2f8fb6:	6082      	str	r2, [r0, #8]
  2f8fb8:	69c0      	ldr	r0, [r0, #28]
  2f8fba:	2800      	cmp	r0, #0
  2f8fbc:	d001      	beq.n	2f8fc2 <_ZN14ScriptCommands17ObjectApplyDamageD0Ev+0x22>
  2f8fbe:	f788 fa2b 	bl	281418 <_ZdaPv>
  2f8fc2:	1c20      	adds	r0, r4, #0
  2f8fc4:	f788 fa2e 	bl	281424 <_ZdlPv>
  2f8fc8:	1c20      	adds	r0, r4, #0
  2f8fca:	bd10      	pop	{r4, pc}
  2f8fcc:	0037abdc 	.word	0x0037abdc
  2f8fd0:	00001fac 	.word	0x00001fac
  2f8fd4:	000023ec 	.word	0x000023ec
