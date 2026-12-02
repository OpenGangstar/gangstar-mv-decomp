/* _ZN4Data16ActorRaiseWeaponD0Ev
 * Data::ActorRaiseWeapon::~ActorRaiseWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67633
 * Address: 0x002f58e9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRaiseWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67633
 * Status: analysis listing
 */

002f58e8 <_ZN4Data16ActorRaiseWeaponD0Ev>:
  2f58e8:	b510      	push	{r4, lr}
  2f58ea:	4b08      	ldr	r3, [pc, #32]	(2f590c <_ZN4Data16ActorRaiseWeaponD0Ev+0x24>)
  2f58ec:	4a08      	ldr	r2, [pc, #32]	(2f5910 <_ZN4Data16ActorRaiseWeaponD0Ev+0x28>)
  2f58ee:	1c04      	adds	r4, r0, #0
  2f58f0:	447b      	add	r3, pc
  2f58f2:	589a      	ldr	r2, [r3, r2]
  2f58f4:	3208      	adds	r2, #8
  2f58f6:	6002      	str	r2, [r0, #0]
  2f58f8:	68c0      	ldr	r0, [r0, #12]
  2f58fa:	2800      	cmp	r0, #0
  2f58fc:	d001      	beq.n	2f5902 <_ZN4Data16ActorRaiseWeaponD0Ev+0x1a>
  2f58fe:	f78b fd8b 	bl	281418 <_ZdaPv>
  2f5902:	1c20      	adds	r0, r4, #0
  2f5904:	f78b fd8e 	bl	281424 <_ZdlPv>
  2f5908:	1c20      	adds	r0, r4, #0
  2f590a:	bd10      	pop	{r4, pc}
  2f590c:	0037e294 	.word	0x0037e294
  2f5910:	00002f04 	.word	0x00002f04
