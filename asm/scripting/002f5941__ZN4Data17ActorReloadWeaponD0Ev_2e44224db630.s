/* _ZN4Data17ActorReloadWeaponD0Ev
 * Data::ActorReloadWeapon::~ActorReloadWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70534
 * Address: 0x002f5941  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReloadWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70534
 * Status: analysis listing
 */

002f5940 <_ZN4Data17ActorReloadWeaponD0Ev>:
  2f5940:	b510      	push	{r4, lr}
  2f5942:	4b08      	ldr	r3, [pc, #32]	(2f5964 <_ZN4Data17ActorReloadWeaponD0Ev+0x24>)
  2f5944:	4a08      	ldr	r2, [pc, #32]	(2f5968 <_ZN4Data17ActorReloadWeaponD0Ev+0x28>)
  2f5946:	1c04      	adds	r4, r0, #0
  2f5948:	447b      	add	r3, pc
  2f594a:	589a      	ldr	r2, [r3, r2]
  2f594c:	3208      	adds	r2, #8
  2f594e:	6002      	str	r2, [r0, #0]
  2f5950:	68c0      	ldr	r0, [r0, #12]
  2f5952:	2800      	cmp	r0, #0
  2f5954:	d001      	beq.n	2f595a <_ZN4Data17ActorReloadWeaponD0Ev+0x1a>
  2f5956:	f78b fd5f 	bl	281418 <_ZdaPv>
  2f595a:	1c20      	adds	r0, r4, #0
  2f595c:	f78b fd62 	bl	281424 <_ZdlPv>
  2f5960:	1c20      	adds	r0, r4, #0
  2f5962:	bd10      	pop	{r4, pc}
  2f5964:	0037e23c 	.word	0x0037e23c
  2f5968:	00002cb8 	.word	0x00002cb8
