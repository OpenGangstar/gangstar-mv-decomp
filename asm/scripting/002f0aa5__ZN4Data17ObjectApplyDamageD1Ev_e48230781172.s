/* _ZN4Data17ObjectApplyDamageD1Ev
 * Data::ObjectApplyDamage::~ObjectApplyDamage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64991
 * Address: 0x002f0aa5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectApplyDamage
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64991
 * Status: analysis listing
 */

002f0aa4 <_ZN4Data17ObjectApplyDamageD1Ev>:
  2f0aa4:	b510      	push	{r4, lr}
  2f0aa6:	4b07      	ldr	r3, [pc, #28]	(2f0ac4 <_ZN4Data17ObjectApplyDamageD1Ev+0x20>)
  2f0aa8:	4a07      	ldr	r2, [pc, #28]	(2f0ac8 <_ZN4Data17ObjectApplyDamageD1Ev+0x24>)
  2f0aaa:	1c04      	adds	r4, r0, #0
  2f0aac:	447b      	add	r3, pc
  2f0aae:	589a      	ldr	r2, [r3, r2]
  2f0ab0:	3208      	adds	r2, #8
  2f0ab2:	6002      	str	r2, [r0, #0]
  2f0ab4:	6940      	ldr	r0, [r0, #20]
  2f0ab6:	2800      	cmp	r0, #0
  2f0ab8:	d001      	beq.n	2f0abe <_ZN4Data17ObjectApplyDamageD1Ev+0x1a>
  2f0aba:	f790 fcad 	bl	281418 <_ZdaPv>
  2f0abe:	1c20      	adds	r0, r4, #0
  2f0ac0:	bd10      	pop	{r4, pc}
  2f0ac2:	46c0      	nop			(mov r8, r8)
  2f0ac4:	003830d8 	.word	0x003830d8
  2f0ac8:	000023ec 	.word	0x000023ec
