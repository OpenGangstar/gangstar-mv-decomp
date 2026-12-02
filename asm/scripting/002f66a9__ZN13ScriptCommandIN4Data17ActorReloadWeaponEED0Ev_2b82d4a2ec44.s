/* _ZN13ScriptCommandIN4Data17ActorReloadWeaponEED0Ev
 * ScriptCommand<Data::ActorReloadWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55481
 * Address: 0x002f66a9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55481
 * Status: analysis listing
 */

002f66a8 <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED0Ev>:
  2f66a8:	b510      	push	{r4, lr}
  2f66aa:	4b0a      	ldr	r3, [pc, #40]	(2f66d4 <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED0Ev+0x2c>)
  2f66ac:	4a0a      	ldr	r2, [pc, #40]	(2f66d8 <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED0Ev+0x30>)
  2f66ae:	1c04      	adds	r4, r0, #0
  2f66b0:	447b      	add	r3, pc
  2f66b2:	589a      	ldr	r2, [r3, r2]
  2f66b4:	3208      	adds	r2, #8
  2f66b6:	6002      	str	r2, [r0, #0]
  2f66b8:	4a08      	ldr	r2, [pc, #32]	(2f66dc <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED0Ev+0x34>)
  2f66ba:	589a      	ldr	r2, [r3, r2]
  2f66bc:	3208      	adds	r2, #8
  2f66be:	6082      	str	r2, [r0, #8]
  2f66c0:	6940      	ldr	r0, [r0, #20]
  2f66c2:	2800      	cmp	r0, #0
  2f66c4:	d001      	beq.n	2f66ca <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED0Ev+0x22>
  2f66c6:	f78a fea7 	bl	281418 <_ZdaPv>
  2f66ca:	1c20      	adds	r0, r4, #0
  2f66cc:	f78a feaa 	bl	281424 <_ZdlPv>
  2f66d0:	1c20      	adds	r0, r4, #0
  2f66d2:	bd10      	pop	{r4, pc}
  2f66d4:	0037d4d4 	.word	0x0037d4d4
  2f66d8:	00002d30 	.word	0x00002d30
  2f66dc:	00002cb8 	.word	0x00002cb8
