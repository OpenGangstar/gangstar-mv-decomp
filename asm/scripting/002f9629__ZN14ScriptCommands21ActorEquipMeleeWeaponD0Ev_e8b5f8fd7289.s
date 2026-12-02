/* _ZN14ScriptCommands21ActorEquipMeleeWeaponD0Ev
 * ScriptCommands::ActorEquipMeleeWeapon::~ActorEquipMeleeWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56091
 * Address: 0x002f9629  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56091
 * Status: analysis listing
 */

002f9628 <_ZN14ScriptCommands21ActorEquipMeleeWeaponD0Ev>:
  2f9628:	b510      	push	{r4, lr}
  2f962a:	4b0a      	ldr	r3, [pc, #40]	(2f9654 <_ZN14ScriptCommands21ActorEquipMeleeWeaponD0Ev+0x2c>)
  2f962c:	4a0a      	ldr	r2, [pc, #40]	(2f9658 <_ZN14ScriptCommands21ActorEquipMeleeWeaponD0Ev+0x30>)
  2f962e:	1c04      	adds	r4, r0, #0
  2f9630:	447b      	add	r3, pc
  2f9632:	589a      	ldr	r2, [r3, r2]
  2f9634:	3208      	adds	r2, #8
  2f9636:	6002      	str	r2, [r0, #0]
  2f9638:	4a08      	ldr	r2, [pc, #32]	(2f965c <_ZN14ScriptCommands21ActorEquipMeleeWeaponD0Ev+0x34>)
  2f963a:	589a      	ldr	r2, [r3, r2]
  2f963c:	3208      	adds	r2, #8
  2f963e:	6082      	str	r2, [r0, #8]
  2f9640:	6940      	ldr	r0, [r0, #20]
  2f9642:	2800      	cmp	r0, #0
  2f9644:	d001      	beq.n	2f964a <_ZN14ScriptCommands21ActorEquipMeleeWeaponD0Ev+0x22>
  2f9646:	f787 fee7 	bl	281418 <_ZdaPv>
  2f964a:	1c20      	adds	r0, r4, #0
  2f964c:	f787 feea 	bl	281424 <_ZdlPv>
  2f9650:	1c20      	adds	r0, r4, #0
  2f9652:	bd10      	pop	{r4, pc}
  2f9654:	0037a554 	.word	0x0037a554
  2f9658:	00001cdc 	.word	0x00001cdc
  2f965c:	000012b0 	.word	0x000012b0
