/* _ZN14ScriptCommands16ActorLowerWeaponD1Ev
 * ScriptCommands::ActorLowerWeapon::~ActorLowerWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51858
 * Address: 0x002ee1c1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51858
 * Status: analysis listing
 */

002ee1c0 <_ZN14ScriptCommands16ActorLowerWeaponD1Ev>:
  2ee1c0:	b510      	push	{r4, lr}
  2ee1c2:	4b09      	ldr	r3, [pc, #36]	(2ee1e8 <_ZN14ScriptCommands16ActorLowerWeaponD1Ev+0x28>)
  2ee1c4:	4a09      	ldr	r2, [pc, #36]	(2ee1ec <_ZN14ScriptCommands16ActorLowerWeaponD1Ev+0x2c>)
  2ee1c6:	1c04      	adds	r4, r0, #0
  2ee1c8:	447b      	add	r3, pc
  2ee1ca:	589a      	ldr	r2, [r3, r2]
  2ee1cc:	3208      	adds	r2, #8
  2ee1ce:	6002      	str	r2, [r0, #0]
  2ee1d0:	4a07      	ldr	r2, [pc, #28]	(2ee1f0 <_ZN14ScriptCommands16ActorLowerWeaponD1Ev+0x30>)
  2ee1d2:	589a      	ldr	r2, [r3, r2]
  2ee1d4:	3208      	adds	r2, #8
  2ee1d6:	6082      	str	r2, [r0, #8]
  2ee1d8:	6940      	ldr	r0, [r0, #20]
  2ee1da:	2800      	cmp	r0, #0
  2ee1dc:	d001      	beq.n	2ee1e2 <_ZN14ScriptCommands16ActorLowerWeaponD1Ev+0x22>
  2ee1de:	f793 f91b 	bl	281418 <_ZdaPv>
  2ee1e2:	1c20      	adds	r0, r4, #0
  2ee1e4:	bd10      	pop	{r4, pc}
  2ee1e6:	46c0      	nop			(mov r8, r8)
  2ee1e8:	003859bc 	.word	0x003859bc
  2ee1ec:	000026a8 	.word	0x000026a8
  2ee1f0:	00001898 	.word	0x00001898
