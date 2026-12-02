/* _ZN4Data21ActorEquipMeleeWeaponD1Ev
 * Data::ActorEquipMeleeWeapon::~ActorEquipMeleeWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63474
 * Address: 0x002eea25  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorEquipMeleeWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63474
 * Status: analysis listing
 */

002eea24 <_ZN4Data21ActorEquipMeleeWeaponD1Ev>:
  2eea24:	b510      	push	{r4, lr}
  2eea26:	4b07      	ldr	r3, [pc, #28]	(2eea44 <_ZN4Data21ActorEquipMeleeWeaponD1Ev+0x20>)
  2eea28:	4a07      	ldr	r2, [pc, #28]	(2eea48 <_ZN4Data21ActorEquipMeleeWeaponD1Ev+0x24>)
  2eea2a:	1c04      	adds	r4, r0, #0
  2eea2c:	447b      	add	r3, pc
  2eea2e:	589a      	ldr	r2, [r3, r2]
  2eea30:	3208      	adds	r2, #8
  2eea32:	6002      	str	r2, [r0, #0]
  2eea34:	68c0      	ldr	r0, [r0, #12]
  2eea36:	2800      	cmp	r0, #0
  2eea38:	d001      	beq.n	2eea3e <_ZN4Data21ActorEquipMeleeWeaponD1Ev+0x1a>
  2eea3a:	f792 fced 	bl	281418 <_ZdaPv>
  2eea3e:	1c20      	adds	r0, r4, #0
  2eea40:	bd10      	pop	{r4, pc}
  2eea42:	46c0      	nop			(mov r8, r8)
  2eea44:	00385158 	.word	0x00385158
  2eea48:	000012b0 	.word	0x000012b0
