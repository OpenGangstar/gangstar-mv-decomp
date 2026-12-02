/* _ZN14ScriptCommands16ActorRaiseWeaponD1Ev
 * ScriptCommands::ActorRaiseWeapon::~ActorRaiseWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50098
 * Address: 0x002ee109  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50098
 * Status: analysis listing
 */

002ee108 <_ZN14ScriptCommands16ActorRaiseWeaponD1Ev>:
  2ee108:	b510      	push	{r4, lr}
  2ee10a:	4b09      	ldr	r3, [pc, #36]	(2ee130 <_ZN14ScriptCommands16ActorRaiseWeaponD1Ev+0x28>)
  2ee10c:	4a09      	ldr	r2, [pc, #36]	(2ee134 <_ZN14ScriptCommands16ActorRaiseWeaponD1Ev+0x2c>)
  2ee10e:	1c04      	adds	r4, r0, #0
  2ee110:	447b      	add	r3, pc
  2ee112:	589a      	ldr	r2, [r3, r2]
  2ee114:	3208      	adds	r2, #8
  2ee116:	6002      	str	r2, [r0, #0]
  2ee118:	4a07      	ldr	r2, [pc, #28]	(2ee138 <_ZN14ScriptCommands16ActorRaiseWeaponD1Ev+0x30>)
  2ee11a:	589a      	ldr	r2, [r3, r2]
  2ee11c:	3208      	adds	r2, #8
  2ee11e:	6082      	str	r2, [r0, #8]
  2ee120:	6940      	ldr	r0, [r0, #20]
  2ee122:	2800      	cmp	r0, #0
  2ee124:	d001      	beq.n	2ee12a <_ZN14ScriptCommands16ActorRaiseWeaponD1Ev+0x22>
  2ee126:	f793 f977 	bl	281418 <_ZdaPv>
  2ee12a:	1c20      	adds	r0, r4, #0
  2ee12c:	bd10      	pop	{r4, pc}
  2ee12e:	46c0      	nop			(mov r8, r8)
  2ee130:	00385a74 	.word	0x00385a74
  2ee134:	00002a7c 	.word	0x00002a7c
  2ee138:	00002f04 	.word	0x00002f04
