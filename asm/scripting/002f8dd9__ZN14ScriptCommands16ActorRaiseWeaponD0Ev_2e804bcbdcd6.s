/* _ZN14ScriptCommands16ActorRaiseWeaponD0Ev
 * ScriptCommands::ActorRaiseWeapon::~ActorRaiseWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58846
 * Address: 0x002f8dd9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58846
 * Status: analysis listing
 */

002f8dd8 <_ZN14ScriptCommands16ActorRaiseWeaponD0Ev>:
  2f8dd8:	b510      	push	{r4, lr}
  2f8dda:	4b0a      	ldr	r3, [pc, #40]	(2f8e04 <_ZN14ScriptCommands16ActorRaiseWeaponD0Ev+0x2c>)
  2f8ddc:	4a0a      	ldr	r2, [pc, #40]	(2f8e08 <_ZN14ScriptCommands16ActorRaiseWeaponD0Ev+0x30>)
  2f8dde:	1c04      	adds	r4, r0, #0
  2f8de0:	447b      	add	r3, pc
  2f8de2:	589a      	ldr	r2, [r3, r2]
  2f8de4:	3208      	adds	r2, #8
  2f8de6:	6002      	str	r2, [r0, #0]
  2f8de8:	4a08      	ldr	r2, [pc, #32]	(2f8e0c <_ZN14ScriptCommands16ActorRaiseWeaponD0Ev+0x34>)
  2f8dea:	589a      	ldr	r2, [r3, r2]
  2f8dec:	3208      	adds	r2, #8
  2f8dee:	6082      	str	r2, [r0, #8]
  2f8df0:	6940      	ldr	r0, [r0, #20]
  2f8df2:	2800      	cmp	r0, #0
  2f8df4:	d001      	beq.n	2f8dfa <_ZN14ScriptCommands16ActorRaiseWeaponD0Ev+0x22>
  2f8df6:	f788 fb0f 	bl	281418 <_ZdaPv>
  2f8dfa:	1c20      	adds	r0, r4, #0
  2f8dfc:	f788 fb12 	bl	281424 <_ZdlPv>
  2f8e00:	1c20      	adds	r0, r4, #0
  2f8e02:	bd10      	pop	{r4, pc}
  2f8e04:	0037ada4 	.word	0x0037ada4
  2f8e08:	00002a7c 	.word	0x00002a7c
  2f8e0c:	00002f04 	.word	0x00002f04
