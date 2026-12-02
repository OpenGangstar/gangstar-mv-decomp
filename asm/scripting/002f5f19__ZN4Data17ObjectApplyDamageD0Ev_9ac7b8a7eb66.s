/* _ZN4Data17ObjectApplyDamageD0Ev
 * Data::ObjectApplyDamage::~ObjectApplyDamage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68750
 * Address: 0x002f5f19  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectApplyDamage
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68750
 * Status: analysis listing
 */

002f5f18 <_ZN4Data17ObjectApplyDamageD0Ev>:
  2f5f18:	b510      	push	{r4, lr}
  2f5f1a:	4b08      	ldr	r3, [pc, #32]	(2f5f3c <_ZN4Data17ObjectApplyDamageD0Ev+0x24>)
  2f5f1c:	4a08      	ldr	r2, [pc, #32]	(2f5f40 <_ZN4Data17ObjectApplyDamageD0Ev+0x28>)
  2f5f1e:	1c04      	adds	r4, r0, #0
  2f5f20:	447b      	add	r3, pc
  2f5f22:	589a      	ldr	r2, [r3, r2]
  2f5f24:	3208      	adds	r2, #8
  2f5f26:	6002      	str	r2, [r0, #0]
  2f5f28:	6940      	ldr	r0, [r0, #20]
  2f5f2a:	2800      	cmp	r0, #0
  2f5f2c:	d001      	beq.n	2f5f32 <_ZN4Data17ObjectApplyDamageD0Ev+0x1a>
  2f5f2e:	f78b fa73 	bl	281418 <_ZdaPv>
  2f5f32:	1c20      	adds	r0, r4, #0
  2f5f34:	f78b fa76 	bl	281424 <_ZdlPv>
  2f5f38:	1c20      	adds	r0, r4, #0
  2f5f3a:	bd10      	pop	{r4, pc}
  2f5f3c:	0037dc64 	.word	0x0037dc64
  2f5f40:	000023ec 	.word	0x000023ec
