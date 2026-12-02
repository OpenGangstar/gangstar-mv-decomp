/* _ZN14ScriptCommands16ActorEquipWeaponD0Ev
 * ScriptCommands::ActorEquipWeapon::~ActorEquipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65308
 * Address: 0x002f9675  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65308
 * Status: analysis listing
 */

002f9674 <_ZN14ScriptCommands16ActorEquipWeaponD0Ev>:
  2f9674:	b510      	push	{r4, lr}
  2f9676:	4b0a      	ldr	r3, [pc, #40]	(2f96a0 <_ZN14ScriptCommands16ActorEquipWeaponD0Ev+0x2c>)
  2f9678:	4a0a      	ldr	r2, [pc, #40]	(2f96a4 <_ZN14ScriptCommands16ActorEquipWeaponD0Ev+0x30>)
  2f967a:	1c04      	adds	r4, r0, #0
  2f967c:	447b      	add	r3, pc
  2f967e:	589a      	ldr	r2, [r3, r2]
  2f9680:	3208      	adds	r2, #8
  2f9682:	6002      	str	r2, [r0, #0]
  2f9684:	4a08      	ldr	r2, [pc, #32]	(2f96a8 <_ZN14ScriptCommands16ActorEquipWeaponD0Ev+0x34>)
  2f9686:	589a      	ldr	r2, [r3, r2]
  2f9688:	3208      	adds	r2, #8
  2f968a:	6082      	str	r2, [r0, #8]
  2f968c:	6940      	ldr	r0, [r0, #20]
  2f968e:	2800      	cmp	r0, #0
  2f9690:	d001      	beq.n	2f9696 <_ZN14ScriptCommands16ActorEquipWeaponD0Ev+0x22>
  2f9692:	f787 fec1 	bl	281418 <_ZdaPv>
  2f9696:	1c20      	adds	r0, r4, #0
  2f9698:	f787 fec4 	bl	281424 <_ZdlPv>
  2f969c:	1c20      	adds	r0, r4, #0
  2f969e:	bd10      	pop	{r4, pc}
  2f96a0:	0037a508 	.word	0x0037a508
  2f96a4:	00000af4 	.word	0x00000af4
  2f96a8:	00003110 	.word	0x00003110
