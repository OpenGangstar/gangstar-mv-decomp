/* _ZN4Data17ActorReloadWeaponD1Ev
 * Data::ActorReloadWeapon::~ActorReloadWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51856
 * Address: 0x002ee8b5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReloadWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51856
 * Status: analysis listing
 */

002ee8b4 <_ZN4Data17ActorReloadWeaponD1Ev>:
  2ee8b4:	b510      	push	{r4, lr}
  2ee8b6:	4b07      	ldr	r3, [pc, #28]	(2ee8d4 <_ZN4Data17ActorReloadWeaponD1Ev+0x20>)
  2ee8b8:	4a07      	ldr	r2, [pc, #28]	(2ee8d8 <_ZN4Data17ActorReloadWeaponD1Ev+0x24>)
  2ee8ba:	1c04      	adds	r4, r0, #0
  2ee8bc:	447b      	add	r3, pc
  2ee8be:	589a      	ldr	r2, [r3, r2]
  2ee8c0:	3208      	adds	r2, #8
  2ee8c2:	6002      	str	r2, [r0, #0]
  2ee8c4:	68c0      	ldr	r0, [r0, #12]
  2ee8c6:	2800      	cmp	r0, #0
  2ee8c8:	d001      	beq.n	2ee8ce <_ZN4Data17ActorReloadWeaponD1Ev+0x1a>
  2ee8ca:	f792 fda5 	bl	281418 <_ZdaPv>
  2ee8ce:	1c20      	adds	r0, r4, #0
  2ee8d0:	bd10      	pop	{r4, pc}
  2ee8d2:	46c0      	nop			(mov r8, r8)
  2ee8d4:	003852c8 	.word	0x003852c8
  2ee8d8:	00002cb8 	.word	0x00002cb8
