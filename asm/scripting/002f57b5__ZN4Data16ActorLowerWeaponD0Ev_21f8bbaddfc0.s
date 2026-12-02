/* _ZN4Data16ActorLowerWeaponD0Ev
 * Data::ActorLowerWeapon::~ActorLowerWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55168
 * Address: 0x002f57b5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorLowerWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55168
 * Status: analysis listing
 */

002f57b4 <_ZN4Data16ActorLowerWeaponD0Ev>:
  2f57b4:	b510      	push	{r4, lr}
  2f57b6:	4b08      	ldr	r3, [pc, #32]	(2f57d8 <_ZN4Data16ActorLowerWeaponD0Ev+0x24>)
  2f57b8:	4a08      	ldr	r2, [pc, #32]	(2f57dc <_ZN4Data16ActorLowerWeaponD0Ev+0x28>)
  2f57ba:	1c04      	adds	r4, r0, #0
  2f57bc:	447b      	add	r3, pc
  2f57be:	589a      	ldr	r2, [r3, r2]
  2f57c0:	3208      	adds	r2, #8
  2f57c2:	6002      	str	r2, [r0, #0]
  2f57c4:	68c0      	ldr	r0, [r0, #12]
  2f57c6:	2800      	cmp	r0, #0
  2f57c8:	d001      	beq.n	2f57ce <_ZN4Data16ActorLowerWeaponD0Ev+0x1a>
  2f57ca:	f78b fe25 	bl	281418 <_ZdaPv>
  2f57ce:	1c20      	adds	r0, r4, #0
  2f57d0:	f78b fe28 	bl	281424 <_ZdlPv>
  2f57d4:	1c20      	adds	r0, r4, #0
  2f57d6:	bd10      	pop	{r4, pc}
  2f57d8:	0037e3c8 	.word	0x0037e3c8
  2f57dc:	00001898 	.word	0x00001898
