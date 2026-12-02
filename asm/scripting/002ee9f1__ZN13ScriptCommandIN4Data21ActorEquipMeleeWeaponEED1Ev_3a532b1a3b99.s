/* _ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED1Ev
 * ScriptCommand<Data::ActorEquipMeleeWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61372
 * Address: 0x002ee9f1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61372
 * Status: analysis listing
 */

002ee9f0 <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED1Ev>:
  2ee9f0:	b510      	push	{r4, lr}
  2ee9f2:	4b09      	ldr	r3, [pc, #36]	(2eea18 <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED1Ev+0x28>)
  2ee9f4:	4a09      	ldr	r2, [pc, #36]	(2eea1c <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED1Ev+0x2c>)
  2ee9f6:	1c04      	adds	r4, r0, #0
  2ee9f8:	447b      	add	r3, pc
  2ee9fa:	589a      	ldr	r2, [r3, r2]
  2ee9fc:	3208      	adds	r2, #8
  2ee9fe:	6002      	str	r2, [r0, #0]
  2eea00:	4a07      	ldr	r2, [pc, #28]	(2eea20 <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED1Ev+0x30>)
  2eea02:	589a      	ldr	r2, [r3, r2]
  2eea04:	3208      	adds	r2, #8
  2eea06:	6082      	str	r2, [r0, #8]
  2eea08:	6940      	ldr	r0, [r0, #20]
  2eea0a:	2800      	cmp	r0, #0
  2eea0c:	d001      	beq.n	2eea12 <_ZN13ScriptCommandIN4Data21ActorEquipMeleeWeaponEED1Ev+0x22>
  2eea0e:	f792 fd03 	bl	281418 <_ZdaPv>
  2eea12:	1c20      	adds	r0, r4, #0
  2eea14:	bd10      	pop	{r4, pc}
  2eea16:	46c0      	nop			(mov r8, r8)
  2eea18:	0038518c 	.word	0x0038518c
  2eea1c:	00001cdc 	.word	0x00001cdc
  2eea20:	000012b0 	.word	0x000012b0
