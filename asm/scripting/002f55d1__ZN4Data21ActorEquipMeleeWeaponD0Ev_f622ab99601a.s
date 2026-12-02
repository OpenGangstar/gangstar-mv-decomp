/* _ZN4Data21ActorEquipMeleeWeaponD0Ev
 * Data::ActorEquipMeleeWeapon::~ActorEquipMeleeWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59202
 * Address: 0x002f55d1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorEquipMeleeWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59202
 * Status: analysis listing
 */

002f55d0 <_ZN4Data21ActorEquipMeleeWeaponD0Ev>:
  2f55d0:	b510      	push	{r4, lr}
  2f55d2:	4b08      	ldr	r3, [pc, #32]	(2f55f4 <_ZN4Data21ActorEquipMeleeWeaponD0Ev+0x24>)
  2f55d4:	4a08      	ldr	r2, [pc, #32]	(2f55f8 <_ZN4Data21ActorEquipMeleeWeaponD0Ev+0x28>)
  2f55d6:	1c04      	adds	r4, r0, #0
  2f55d8:	447b      	add	r3, pc
  2f55da:	589a      	ldr	r2, [r3, r2]
  2f55dc:	3208      	adds	r2, #8
  2f55de:	6002      	str	r2, [r0, #0]
  2f55e0:	68c0      	ldr	r0, [r0, #12]
  2f55e2:	2800      	cmp	r0, #0
  2f55e4:	d001      	beq.n	2f55ea <_ZN4Data21ActorEquipMeleeWeaponD0Ev+0x1a>
  2f55e6:	f78b ff17 	bl	281418 <_ZdaPv>
  2f55ea:	1c20      	adds	r0, r4, #0
  2f55ec:	f78b ff1a 	bl	281424 <_ZdlPv>
  2f55f0:	1c20      	adds	r0, r4, #0
  2f55f2:	bd10      	pop	{r4, pc}
  2f55f4:	0037e5ac 	.word	0x0037e5ac
  2f55f8:	000012b0 	.word	0x000012b0
