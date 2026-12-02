/* _ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED0Ev
 * ScriptCommand<Data::ActorEquipMeleeWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62850
 * Address: 0x002f6741  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62850
 * Status: analysis listing
 */

002f6740 <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED0Ev>:
  2f6740:	b510      	push	{r4, lr}
  2f6742:	4b0a      	ldr	r3, [pc, #40]	(2f676c <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED0Ev+0x2c>)
  2f6744:	4a0a      	ldr	r2, [pc, #40]	(2f6770 <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED0Ev+0x30>)
  2f6746:	1c04      	adds	r4, r0, #0
  2f6748:	447b      	add	r3, pc
  2f674a:	589a      	ldr	r2, [r3, r2]
  2f674c:	3208      	adds	r2, #8
  2f674e:	6002      	str	r2, [r0, #0]
  2f6750:	4a08      	ldr	r2, [pc, #32]	(2f6774 <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED0Ev+0x34>)
  2f6752:	589a      	ldr	r2, [r3, r2]
  2f6754:	3208      	adds	r2, #8
  2f6756:	6082      	str	r2, [r0, #8]
  2f6758:	6940      	ldr	r0, [r0, #20]
  2f675a:	2800      	cmp	r0, #0
  2f675c:	d001      	beq.n	2f6762 <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED0Ev+0x22>
  2f675e:	f78a fe5b 	bl	281418 <_ZdaPv>
  2f6762:	1c20      	adds	r0, r4, #0
  2f6764:	f78a fe5e 	bl	281424 <_ZdlPv>
  2f6768:	1c20      	adds	r0, r4, #0
  2f676a:	bd10      	pop	{r4, pc}
  2f676c:	0037d43c 	.word	0x0037d43c
  2f6770:	00001cdc 	.word	0x00001cdc
  2f6774:	000012b0 	.word	0x000012b0
