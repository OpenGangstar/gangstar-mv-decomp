/* _ZN4Data14ActorSetWeaponD0Ev
 * Data::ActorSetWeapon::~ActorSetWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54033
 * Address: 0x002f5acd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54033
 * Status: analysis listing
 */

002f5acc <_ZN4Data14ActorSetWeaponD0Ev>:
  2f5acc:	b510      	push	{r4, lr}
  2f5ace:	4b08      	ldr	r3, [pc, #32]	(2f5af0 <_ZN4Data14ActorSetWeaponD0Ev+0x24>)
  2f5ad0:	4a08      	ldr	r2, [pc, #32]	(2f5af4 <_ZN4Data14ActorSetWeaponD0Ev+0x28>)
  2f5ad2:	1c04      	adds	r4, r0, #0
  2f5ad4:	447b      	add	r3, pc
  2f5ad6:	589a      	ldr	r2, [r3, r2]
  2f5ad8:	3208      	adds	r2, #8
  2f5ada:	6002      	str	r2, [r0, #0]
  2f5adc:	6900      	ldr	r0, [r0, #16]
  2f5ade:	2800      	cmp	r0, #0
  2f5ae0:	d001      	beq.n	2f5ae6 <_ZN4Data14ActorSetWeaponD0Ev+0x1a>
  2f5ae2:	f78b fc99 	bl	281418 <_ZdaPv>
  2f5ae6:	1c20      	adds	r0, r4, #0
  2f5ae8:	f78b fc9c 	bl	281424 <_ZdlPv>
  2f5aec:	1c20      	adds	r0, r4, #0
  2f5aee:	bd10      	pop	{r4, pc}
  2f5af0:	0037e0b0 	.word	0x0037e0b0
  2f5af4:	000012d4 	.word	0x000012d4
