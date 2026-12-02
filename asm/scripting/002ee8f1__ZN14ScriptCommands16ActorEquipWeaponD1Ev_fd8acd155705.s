/* _ZN14ScriptCommands16ActorEquipWeaponD1Ev
 * ScriptCommands::ActorEquipWeapon::~ActorEquipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53528
 * Address: 0x002ee8f1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53528
 * Status: analysis listing
 */

002ee8f0 <_ZN14ScriptCommands16ActorEquipWeaponD1Ev>:
  2ee8f0:	b510      	push	{r4, lr}
  2ee8f2:	4b09      	ldr	r3, [pc, #36]	(2ee918 <_ZN14ScriptCommands16ActorEquipWeaponD1Ev+0x28>)
  2ee8f4:	4a09      	ldr	r2, [pc, #36]	(2ee91c <_ZN14ScriptCommands16ActorEquipWeaponD1Ev+0x2c>)
  2ee8f6:	1c04      	adds	r4, r0, #0
  2ee8f8:	447b      	add	r3, pc
  2ee8fa:	589a      	ldr	r2, [r3, r2]
  2ee8fc:	3208      	adds	r2, #8
  2ee8fe:	6002      	str	r2, [r0, #0]
  2ee900:	4a07      	ldr	r2, [pc, #28]	(2ee920 <_ZN14ScriptCommands16ActorEquipWeaponD1Ev+0x30>)
  2ee902:	589a      	ldr	r2, [r3, r2]
  2ee904:	3208      	adds	r2, #8
  2ee906:	6082      	str	r2, [r0, #8]
  2ee908:	6940      	ldr	r0, [r0, #20]
  2ee90a:	2800      	cmp	r0, #0
  2ee90c:	d001      	beq.n	2ee912 <_ZN14ScriptCommands16ActorEquipWeaponD1Ev+0x22>
  2ee90e:	f792 fd83 	bl	281418 <_ZdaPv>
  2ee912:	1c20      	adds	r0, r4, #0
  2ee914:	bd10      	pop	{r4, pc}
  2ee916:	46c0      	nop			(mov r8, r8)
  2ee918:	0038528c 	.word	0x0038528c
  2ee91c:	00000af4 	.word	0x00000af4
  2ee920:	00003110 	.word	0x00003110
