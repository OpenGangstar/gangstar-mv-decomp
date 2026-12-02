/* _ZN4Data18ActorUnequipWeaponD0Ev
 * Data::ActorUnequipWeapon::~ActorUnequipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46815
 * Address: 0x002f5d61  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUnequipWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46815
 * Status: analysis listing
 */

002f5d60 <_ZN4Data18ActorUnequipWeaponD0Ev>:
  2f5d60:	b510      	push	{r4, lr}
  2f5d62:	4b08      	ldr	r3, [pc, #32]	(2f5d84 <_ZN4Data18ActorUnequipWeaponD0Ev+0x24>)
  2f5d64:	4a08      	ldr	r2, [pc, #32]	(2f5d88 <_ZN4Data18ActorUnequipWeaponD0Ev+0x28>)
  2f5d66:	1c04      	adds	r4, r0, #0
  2f5d68:	447b      	add	r3, pc
  2f5d6a:	589a      	ldr	r2, [r3, r2]
  2f5d6c:	3208      	adds	r2, #8
  2f5d6e:	6002      	str	r2, [r0, #0]
  2f5d70:	68c0      	ldr	r0, [r0, #12]
  2f5d72:	2800      	cmp	r0, #0
  2f5d74:	d001      	beq.n	2f5d7a <_ZN4Data18ActorUnequipWeaponD0Ev+0x1a>
  2f5d76:	f78b fb4f 	bl	281418 <_ZdaPv>
  2f5d7a:	1c20      	adds	r0, r4, #0
  2f5d7c:	f78b fb52 	bl	281424 <_ZdlPv>
  2f5d80:	1c20      	adds	r0, r4, #0
  2f5d82:	bd10      	pop	{r4, pc}
  2f5d84:	0037de1c 	.word	0x0037de1c
  2f5d88:	00000b10 	.word	0x00000b10
