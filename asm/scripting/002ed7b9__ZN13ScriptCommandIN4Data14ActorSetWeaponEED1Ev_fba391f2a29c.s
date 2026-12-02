/* _ZN13ScriptCommandIN4Data14ActorSetWeaponEED1Ev
 * ScriptCommand<Data::ActorSetWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68493
 * Address: 0x002ed7b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68493
 * Status: analysis listing
 */

002ed7b8 <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED1Ev>:
  2ed7b8:	b510      	push	{r4, lr}
  2ed7ba:	4b09      	ldr	r3, [pc, #36]	(2ed7e0 <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED1Ev+0x28>)
  2ed7bc:	4a09      	ldr	r2, [pc, #36]	(2ed7e4 <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED1Ev+0x2c>)
  2ed7be:	1c04      	adds	r4, r0, #0
  2ed7c0:	447b      	add	r3, pc
  2ed7c2:	589a      	ldr	r2, [r3, r2]
  2ed7c4:	3208      	adds	r2, #8
  2ed7c6:	6002      	str	r2, [r0, #0]
  2ed7c8:	4a07      	ldr	r2, [pc, #28]	(2ed7e8 <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED1Ev+0x30>)
  2ed7ca:	589a      	ldr	r2, [r3, r2]
  2ed7cc:	3208      	adds	r2, #8
  2ed7ce:	6082      	str	r2, [r0, #8]
  2ed7d0:	6980      	ldr	r0, [r0, #24]
  2ed7d2:	2800      	cmp	r0, #0
  2ed7d4:	d001      	beq.n	2ed7da <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED1Ev+0x22>
  2ed7d6:	f793 fe1f 	bl	281418 <_ZdaPv>
  2ed7da:	1c20      	adds	r0, r4, #0
  2ed7dc:	bd10      	pop	{r4, pc}
  2ed7de:	46c0      	nop			(mov r8, r8)
  2ed7e0:	003863c4 	.word	0x003863c4
  2ed7e4:	0000311c 	.word	0x0000311c
  2ed7e8:	000012d4 	.word	0x000012d4
