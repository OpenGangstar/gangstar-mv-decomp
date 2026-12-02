/* _ZN13ScriptCommandIN4Data16ActorEquipWeaponEED0Ev
 * ScriptCommand<Data::ActorEquipWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64958
 * Address: 0x002f66f5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64958
 * Status: analysis listing
 */

002f66f4 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED0Ev>:
  2f66f4:	b510      	push	{r4, lr}
  2f66f6:	4b0a      	ldr	r3, [pc, #40]	(2f6720 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED0Ev+0x2c>)
  2f66f8:	4a0a      	ldr	r2, [pc, #40]	(2f6724 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED0Ev+0x30>)
  2f66fa:	1c04      	adds	r4, r0, #0
  2f66fc:	447b      	add	r3, pc
  2f66fe:	589a      	ldr	r2, [r3, r2]
  2f6700:	3208      	adds	r2, #8
  2f6702:	6002      	str	r2, [r0, #0]
  2f6704:	4a08      	ldr	r2, [pc, #32]	(2f6728 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED0Ev+0x34>)
  2f6706:	589a      	ldr	r2, [r3, r2]
  2f6708:	3208      	adds	r2, #8
  2f670a:	6082      	str	r2, [r0, #8]
  2f670c:	6940      	ldr	r0, [r0, #20]
  2f670e:	2800      	cmp	r0, #0
  2f6710:	d001      	beq.n	2f6716 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED0Ev+0x22>
  2f6712:	f78a fe81 	bl	281418 <_ZdaPv>
  2f6716:	1c20      	adds	r0, r4, #0
  2f6718:	f78a fe84 	bl	281424 <_ZdlPv>
  2f671c:	1c20      	adds	r0, r4, #0
  2f671e:	bd10      	pop	{r4, pc}
  2f6720:	0037d488 	.word	0x0037d488
  2f6724:	00000af4 	.word	0x00000af4
  2f6728:	00003110 	.word	0x00003110
