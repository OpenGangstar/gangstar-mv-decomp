/* _ZN4Data18ActorUnequipWeaponD1Ev
 * Data::ActorUnequipWeapon::~ActorUnequipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51812
 * Address: 0x002eeadd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUnequipWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51812
 * Status: analysis listing
 */

002eeadc <_ZN4Data18ActorUnequipWeaponD1Ev>:
  2eeadc:	b510      	push	{r4, lr}
  2eeade:	4b07      	ldr	r3, [pc, #28]	(2eeafc <_ZN4Data18ActorUnequipWeaponD1Ev+0x20>)
  2eeae0:	4a07      	ldr	r2, [pc, #28]	(2eeb00 <_ZN4Data18ActorUnequipWeaponD1Ev+0x24>)
  2eeae2:	1c04      	adds	r4, r0, #0
  2eeae4:	447b      	add	r3, pc
  2eeae6:	589a      	ldr	r2, [r3, r2]
  2eeae8:	3208      	adds	r2, #8
  2eeaea:	6002      	str	r2, [r0, #0]
  2eeaec:	68c0      	ldr	r0, [r0, #12]
  2eeaee:	2800      	cmp	r0, #0
  2eeaf0:	d001      	beq.n	2eeaf6 <_ZN4Data18ActorUnequipWeaponD1Ev+0x1a>
  2eeaf2:	f792 fc91 	bl	281418 <_ZdaPv>
  2eeaf6:	1c20      	adds	r0, r4, #0
  2eeaf8:	bd10      	pop	{r4, pc}
  2eeafa:	46c0      	nop			(mov r8, r8)
  2eeafc:	003850a0 	.word	0x003850a0
  2eeb00:	00000b10 	.word	0x00000b10
