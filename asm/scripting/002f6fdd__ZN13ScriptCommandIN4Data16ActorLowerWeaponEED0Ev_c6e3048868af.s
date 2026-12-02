/* _ZN13ScriptCommandIN4Data16ActorLowerWeaponEED0Ev
 * ScriptCommand<Data::ActorLowerWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52105
 * Address: 0x002f6fdd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52105
 * Status: analysis listing
 */

002f6fdc <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED0Ev>:
  2f6fdc:	b510      	push	{r4, lr}
  2f6fde:	4b0a      	ldr	r3, [pc, #40]	(2f7008 <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED0Ev+0x2c>)
  2f6fe0:	4a0a      	ldr	r2, [pc, #40]	(2f700c <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED0Ev+0x30>)
  2f6fe2:	1c04      	adds	r4, r0, #0
  2f6fe4:	447b      	add	r3, pc
  2f6fe6:	589a      	ldr	r2, [r3, r2]
  2f6fe8:	3208      	adds	r2, #8
  2f6fea:	6002      	str	r2, [r0, #0]
  2f6fec:	4a08      	ldr	r2, [pc, #32]	(2f7010 <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED0Ev+0x34>)
  2f6fee:	589a      	ldr	r2, [r3, r2]
  2f6ff0:	3208      	adds	r2, #8
  2f6ff2:	6082      	str	r2, [r0, #8]
  2f6ff4:	6940      	ldr	r0, [r0, #20]
  2f6ff6:	2800      	cmp	r0, #0
  2f6ff8:	d001      	beq.n	2f6ffe <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED0Ev+0x22>
  2f6ffa:	f78a fa0d 	bl	281418 <_ZdaPv>
  2f6ffe:	1c20      	adds	r0, r4, #0
  2f7000:	f78a fa10 	bl	281424 <_ZdlPv>
  2f7004:	1c20      	adds	r0, r4, #0
  2f7006:	bd10      	pop	{r4, pc}
  2f7008:	0037cba0 	.word	0x0037cba0
  2f700c:	000026a8 	.word	0x000026a8
  2f7010:	00001898 	.word	0x00001898
