/* _ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED1Ev
 * ScriptCommand<Data::ActorUnequipWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56552
 * Address: 0x002eeaa9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56552
 * Status: analysis listing
 */

002eeaa8 <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED1Ev>:
  2eeaa8:	b510      	push	{r4, lr}
  2eeaaa:	4b09      	ldr	r3, [pc, #36]	(2eead0 <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED1Ev+0x28>)
  2eeaac:	4a09      	ldr	r2, [pc, #36]	(2eead4 <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED1Ev+0x2c>)
  2eeaae:	1c04      	adds	r4, r0, #0
  2eeab0:	447b      	add	r3, pc
  2eeab2:	589a      	ldr	r2, [r3, r2]
  2eeab4:	3208      	adds	r2, #8
  2eeab6:	6002      	str	r2, [r0, #0]
  2eeab8:	4a07      	ldr	r2, [pc, #28]	(2eead8 <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED1Ev+0x30>)
  2eeaba:	589a      	ldr	r2, [r3, r2]
  2eeabc:	3208      	adds	r2, #8
  2eeabe:	6082      	str	r2, [r0, #8]
  2eeac0:	6940      	ldr	r0, [r0, #20]
  2eeac2:	2800      	cmp	r0, #0
  2eeac4:	d001      	beq.n	2eeaca <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED1Ev+0x22>
  2eeac6:	f792 fca7 	bl	281418 <_ZdaPv>
  2eeaca:	1c20      	adds	r0, r4, #0
  2eeacc:	bd10      	pop	{r4, pc}
  2eeace:	46c0      	nop			(mov r8, r8)
  2eead0:	003850d4 	.word	0x003850d4
  2eead4:	00002a3c 	.word	0x00002a3c
  2eead8:	00000b10 	.word	0x00000b10
