/* _ZN13ScriptCommandIN4Data17ActorReloadWeaponEED1Ev
 * ScriptCommand<Data::ActorReloadWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60311
 * Address: 0x002ee881  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60311
 * Status: analysis listing
 */

002ee880 <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED1Ev>:
  2ee880:	b510      	push	{r4, lr}
  2ee882:	4b09      	ldr	r3, [pc, #36]	(2ee8a8 <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED1Ev+0x28>)
  2ee884:	4a09      	ldr	r2, [pc, #36]	(2ee8ac <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED1Ev+0x2c>)
  2ee886:	1c04      	adds	r4, r0, #0
  2ee888:	447b      	add	r3, pc
  2ee88a:	589a      	ldr	r2, [r3, r2]
  2ee88c:	3208      	adds	r2, #8
  2ee88e:	6002      	str	r2, [r0, #0]
  2ee890:	4a07      	ldr	r2, [pc, #28]	(2ee8b0 <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED1Ev+0x30>)
  2ee892:	589a      	ldr	r2, [r3, r2]
  2ee894:	3208      	adds	r2, #8
  2ee896:	6082      	str	r2, [r0, #8]
  2ee898:	6940      	ldr	r0, [r0, #20]
  2ee89a:	2800      	cmp	r0, #0
  2ee89c:	d001      	beq.n	2ee8a2 <_ZN13ScriptCommandIN4Data17ActorReloadWeaponEED1Ev+0x22>
  2ee89e:	f792 fdbb 	bl	281418 <_ZdaPv>
  2ee8a2:	1c20      	adds	r0, r4, #0
  2ee8a4:	bd10      	pop	{r4, pc}
  2ee8a6:	46c0      	nop			(mov r8, r8)
  2ee8a8:	003852fc 	.word	0x003852fc
  2ee8ac:	00002d30 	.word	0x00002d30
  2ee8b0:	00002cb8 	.word	0x00002cb8
