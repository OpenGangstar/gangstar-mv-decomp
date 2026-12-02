/* _ZN14ScriptCommands16ActorLowerWeaponD0Ev
 * ScriptCommands::ActorLowerWeapon::~ActorLowerWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60161
 * Address: 0x002f8d8d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60161
 * Status: analysis listing
 */

002f8d8c <_ZN14ScriptCommands16ActorLowerWeaponD0Ev>:
  2f8d8c:	b510      	push	{r4, lr}
  2f8d8e:	4b0a      	ldr	r3, [pc, #40]	(2f8db8 <_ZN14ScriptCommands16ActorLowerWeaponD0Ev+0x2c>)
  2f8d90:	4a0a      	ldr	r2, [pc, #40]	(2f8dbc <_ZN14ScriptCommands16ActorLowerWeaponD0Ev+0x30>)
  2f8d92:	1c04      	adds	r4, r0, #0
  2f8d94:	447b      	add	r3, pc
  2f8d96:	589a      	ldr	r2, [r3, r2]
  2f8d98:	3208      	adds	r2, #8
  2f8d9a:	6002      	str	r2, [r0, #0]
  2f8d9c:	4a08      	ldr	r2, [pc, #32]	(2f8dc0 <_ZN14ScriptCommands16ActorLowerWeaponD0Ev+0x34>)
  2f8d9e:	589a      	ldr	r2, [r3, r2]
  2f8da0:	3208      	adds	r2, #8
  2f8da2:	6082      	str	r2, [r0, #8]
  2f8da4:	6940      	ldr	r0, [r0, #20]
  2f8da6:	2800      	cmp	r0, #0
  2f8da8:	d001      	beq.n	2f8dae <_ZN14ScriptCommands16ActorLowerWeaponD0Ev+0x22>
  2f8daa:	f788 fb35 	bl	281418 <_ZdaPv>
  2f8dae:	1c20      	adds	r0, r4, #0
  2f8db0:	f788 fb38 	bl	281424 <_ZdlPv>
  2f8db4:	1c20      	adds	r0, r4, #0
  2f8db6:	bd10      	pop	{r4, pc}
  2f8db8:	0037adf0 	.word	0x0037adf0
  2f8dbc:	000026a8 	.word	0x000026a8
  2f8dc0:	00001898 	.word	0x00001898
