/* _ZN4Data16ActorEquipWeaponD1Ev
 * Data::ActorEquipWeapon::~ActorEquipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71968
 * Address: 0x002ee96d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorEquipWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71968
 * Status: analysis listing
 */

002ee96c <_ZN4Data16ActorEquipWeaponD1Ev>:
  2ee96c:	b510      	push	{r4, lr}
  2ee96e:	4b07      	ldr	r3, [pc, #28]	(2ee98c <_ZN4Data16ActorEquipWeaponD1Ev+0x20>)
  2ee970:	4a07      	ldr	r2, [pc, #28]	(2ee990 <_ZN4Data16ActorEquipWeaponD1Ev+0x24>)
  2ee972:	1c04      	adds	r4, r0, #0
  2ee974:	447b      	add	r3, pc
  2ee976:	589a      	ldr	r2, [r3, r2]
  2ee978:	3208      	adds	r2, #8
  2ee97a:	6002      	str	r2, [r0, #0]
  2ee97c:	68c0      	ldr	r0, [r0, #12]
  2ee97e:	2800      	cmp	r0, #0
  2ee980:	d001      	beq.n	2ee986 <_ZN4Data16ActorEquipWeaponD1Ev+0x1a>
  2ee982:	f792 fd49 	bl	281418 <_ZdaPv>
  2ee986:	1c20      	adds	r0, r4, #0
  2ee988:	bd10      	pop	{r4, pc}
  2ee98a:	46c0      	nop			(mov r8, r8)
  2ee98c:	00385210 	.word	0x00385210
  2ee990:	00003110 	.word	0x00003110
