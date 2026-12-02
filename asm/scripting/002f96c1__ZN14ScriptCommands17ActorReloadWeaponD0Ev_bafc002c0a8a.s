/* _ZN14ScriptCommands17ActorReloadWeaponD0Ev
 * ScriptCommands::ActorReloadWeapon::~ActorReloadWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45959
 * Address: 0x002f96c1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45959
 * Status: analysis listing
 */

002f96c0 <_ZN14ScriptCommands17ActorReloadWeaponD0Ev>:
  2f96c0:	b510      	push	{r4, lr}
  2f96c2:	4b0a      	ldr	r3, [pc, #40]	(2f96ec <_ZN14ScriptCommands17ActorReloadWeaponD0Ev+0x2c>)
  2f96c4:	4a0a      	ldr	r2, [pc, #40]	(2f96f0 <_ZN14ScriptCommands17ActorReloadWeaponD0Ev+0x30>)
  2f96c6:	1c04      	adds	r4, r0, #0
  2f96c8:	447b      	add	r3, pc
  2f96ca:	589a      	ldr	r2, [r3, r2]
  2f96cc:	3208      	adds	r2, #8
  2f96ce:	6002      	str	r2, [r0, #0]
  2f96d0:	4a08      	ldr	r2, [pc, #32]	(2f96f4 <_ZN14ScriptCommands17ActorReloadWeaponD0Ev+0x34>)
  2f96d2:	589a      	ldr	r2, [r3, r2]
  2f96d4:	3208      	adds	r2, #8
  2f96d6:	6082      	str	r2, [r0, #8]
  2f96d8:	6940      	ldr	r0, [r0, #20]
  2f96da:	2800      	cmp	r0, #0
  2f96dc:	d001      	beq.n	2f96e2 <_ZN14ScriptCommands17ActorReloadWeaponD0Ev+0x22>
  2f96de:	f787 fe9b 	bl	281418 <_ZdaPv>
  2f96e2:	1c20      	adds	r0, r4, #0
  2f96e4:	f787 fe9e 	bl	281424 <_ZdlPv>
  2f96e8:	1c20      	adds	r0, r4, #0
  2f96ea:	bd10      	pop	{r4, pc}
  2f96ec:	0037a4bc 	.word	0x0037a4bc
  2f96f0:	00002d30 	.word	0x00002d30
  2f96f4:	00002cb8 	.word	0x00002cb8
