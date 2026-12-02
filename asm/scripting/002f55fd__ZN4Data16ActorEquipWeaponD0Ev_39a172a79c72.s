/* _ZN4Data16ActorEquipWeaponD0Ev
 * Data::ActorEquipWeapon::~ActorEquipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66815
 * Address: 0x002f55fd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorEquipWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66815
 * Status: analysis listing
 */

002f55fc <_ZN4Data16ActorEquipWeaponD0Ev>:
  2f55fc:	b510      	push	{r4, lr}
  2f55fe:	4b08      	ldr	r3, [pc, #32]	(2f5620 <_ZN4Data16ActorEquipWeaponD0Ev+0x24>)
  2f5600:	4a08      	ldr	r2, [pc, #32]	(2f5624 <_ZN4Data16ActorEquipWeaponD0Ev+0x28>)
  2f5602:	1c04      	adds	r4, r0, #0
  2f5604:	447b      	add	r3, pc
  2f5606:	589a      	ldr	r2, [r3, r2]
  2f5608:	3208      	adds	r2, #8
  2f560a:	6002      	str	r2, [r0, #0]
  2f560c:	68c0      	ldr	r0, [r0, #12]
  2f560e:	2800      	cmp	r0, #0
  2f5610:	d001      	beq.n	2f5616 <_ZN4Data16ActorEquipWeaponD0Ev+0x1a>
  2f5612:	f78b ff01 	bl	281418 <_ZdaPv>
  2f5616:	1c20      	adds	r0, r4, #0
  2f5618:	f78b ff04 	bl	281424 <_ZdlPv>
  2f561c:	1c20      	adds	r0, r4, #0
  2f561e:	bd10      	pop	{r4, pc}
  2f5620:	0037e580 	.word	0x0037e580
  2f5624:	00003110 	.word	0x00003110
