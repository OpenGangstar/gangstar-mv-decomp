/* _ZN14ScriptCommands17ActorReloadWeaponD1Ev
 * ScriptCommands::ActorReloadWeapon::~ActorReloadWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67201
 * Address: 0x002ee839  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67201
 * Status: analysis listing
 */

002ee838 <_ZN14ScriptCommands17ActorReloadWeaponD1Ev>:
  2ee838:	b510      	push	{r4, lr}
  2ee83a:	4b09      	ldr	r3, [pc, #36]	(2ee860 <_ZN14ScriptCommands17ActorReloadWeaponD1Ev+0x28>)
  2ee83c:	4a09      	ldr	r2, [pc, #36]	(2ee864 <_ZN14ScriptCommands17ActorReloadWeaponD1Ev+0x2c>)
  2ee83e:	1c04      	adds	r4, r0, #0
  2ee840:	447b      	add	r3, pc
  2ee842:	589a      	ldr	r2, [r3, r2]
  2ee844:	3208      	adds	r2, #8
  2ee846:	6002      	str	r2, [r0, #0]
  2ee848:	4a07      	ldr	r2, [pc, #28]	(2ee868 <_ZN14ScriptCommands17ActorReloadWeaponD1Ev+0x30>)
  2ee84a:	589a      	ldr	r2, [r3, r2]
  2ee84c:	3208      	adds	r2, #8
  2ee84e:	6082      	str	r2, [r0, #8]
  2ee850:	6940      	ldr	r0, [r0, #20]
  2ee852:	2800      	cmp	r0, #0
  2ee854:	d001      	beq.n	2ee85a <_ZN14ScriptCommands17ActorReloadWeaponD1Ev+0x22>
  2ee856:	f792 fddf 	bl	281418 <_ZdaPv>
  2ee85a:	1c20      	adds	r0, r4, #0
  2ee85c:	bd10      	pop	{r4, pc}
  2ee85e:	46c0      	nop			(mov r8, r8)
  2ee860:	00385344 	.word	0x00385344
  2ee864:	00002d30 	.word	0x00002d30
  2ee868:	00002cb8 	.word	0x00002cb8
