/* _ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED0Ev
 * ScriptCommand<Data::ActorUnequipWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46200
 * Address: 0x002f678d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46200
 * Status: analysis listing
 */

002f678c <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED0Ev>:
  2f678c:	b510      	push	{r4, lr}
  2f678e:	4b0a      	ldr	r3, [pc, #40]	(2f67b8 <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED0Ev+0x2c>)
  2f6790:	4a0a      	ldr	r2, [pc, #40]	(2f67bc <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED0Ev+0x30>)
  2f6792:	1c04      	adds	r4, r0, #0
  2f6794:	447b      	add	r3, pc
  2f6796:	589a      	ldr	r2, [r3, r2]
  2f6798:	3208      	adds	r2, #8
  2f679a:	6002      	str	r2, [r0, #0]
  2f679c:	4a08      	ldr	r2, [pc, #32]	(2f67c0 <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED0Ev+0x34>)
  2f679e:	589a      	ldr	r2, [r3, r2]
  2f67a0:	3208      	adds	r2, #8
  2f67a2:	6082      	str	r2, [r0, #8]
  2f67a4:	6940      	ldr	r0, [r0, #20]
  2f67a6:	2800      	cmp	r0, #0
  2f67a8:	d001      	beq.n	2f67ae <_ZN13ScriptCommandIN4Data18ActorUnequipWeaponEED0Ev+0x22>
  2f67aa:	f78a fe35 	bl	281418 <_ZdaPv>
  2f67ae:	1c20      	adds	r0, r4, #0
  2f67b0:	f78a fe38 	bl	281424 <_ZdlPv>
  2f67b4:	1c20      	adds	r0, r4, #0
  2f67b6:	bd10      	pop	{r4, pc}
  2f67b8:	0037d3f0 	.word	0x0037d3f0
  2f67bc:	00002a3c 	.word	0x00002a3c
  2f67c0:	00000b10 	.word	0x00000b10
