/* _ZN13ScriptCommandIN4Data14ActorSetWeaponEED0Ev
 * ScriptCommand<Data::ActorSetWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62885
 * Address: 0x002f7581  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62885
 * Status: analysis listing
 */

002f7580 <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED0Ev>:
  2f7580:	b510      	push	{r4, lr}
  2f7582:	4b0a      	ldr	r3, [pc, #40]	(2f75ac <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED0Ev+0x2c>)
  2f7584:	4a0a      	ldr	r2, [pc, #40]	(2f75b0 <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED0Ev+0x30>)
  2f7586:	1c04      	adds	r4, r0, #0
  2f7588:	447b      	add	r3, pc
  2f758a:	589a      	ldr	r2, [r3, r2]
  2f758c:	3208      	adds	r2, #8
  2f758e:	6002      	str	r2, [r0, #0]
  2f7590:	4a08      	ldr	r2, [pc, #32]	(2f75b4 <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED0Ev+0x34>)
  2f7592:	589a      	ldr	r2, [r3, r2]
  2f7594:	3208      	adds	r2, #8
  2f7596:	6082      	str	r2, [r0, #8]
  2f7598:	6980      	ldr	r0, [r0, #24]
  2f759a:	2800      	cmp	r0, #0
  2f759c:	d001      	beq.n	2f75a2 <_ZN13ScriptCommandIN4Data14ActorSetWeaponEED0Ev+0x22>
  2f759e:	f789 ff3b 	bl	281418 <_ZdaPv>
  2f75a2:	1c20      	adds	r0, r4, #0
  2f75a4:	f789 ff3e 	bl	281424 <_ZdlPv>
  2f75a8:	1c20      	adds	r0, r4, #0
  2f75aa:	bd10      	pop	{r4, pc}
  2f75ac:	0037c5fc 	.word	0x0037c5fc
  2f75b0:	0000311c 	.word	0x0000311c
  2f75b4:	000012d4 	.word	0x000012d4
