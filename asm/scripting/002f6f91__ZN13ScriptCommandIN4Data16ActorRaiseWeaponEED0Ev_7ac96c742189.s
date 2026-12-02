/* _ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED0Ev
 * ScriptCommand<Data::ActorRaiseWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70517
 * Address: 0x002f6f91  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70517
 * Status: analysis listing
 */

002f6f90 <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED0Ev>:
  2f6f90:	b510      	push	{r4, lr}
  2f6f92:	4b0a      	ldr	r3, [pc, #40]	(2f6fbc <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED0Ev+0x2c>)
  2f6f94:	4a0a      	ldr	r2, [pc, #40]	(2f6fc0 <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED0Ev+0x30>)
  2f6f96:	1c04      	adds	r4, r0, #0
  2f6f98:	447b      	add	r3, pc
  2f6f9a:	589a      	ldr	r2, [r3, r2]
  2f6f9c:	3208      	adds	r2, #8
  2f6f9e:	6002      	str	r2, [r0, #0]
  2f6fa0:	4a08      	ldr	r2, [pc, #32]	(2f6fc4 <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED0Ev+0x34>)
  2f6fa2:	589a      	ldr	r2, [r3, r2]
  2f6fa4:	3208      	adds	r2, #8
  2f6fa6:	6082      	str	r2, [r0, #8]
  2f6fa8:	6940      	ldr	r0, [r0, #20]
  2f6faa:	2800      	cmp	r0, #0
  2f6fac:	d001      	beq.n	2f6fb2 <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED0Ev+0x22>
  2f6fae:	f78a fa33 	bl	281418 <_ZdaPv>
  2f6fb2:	1c20      	adds	r0, r4, #0
  2f6fb4:	f78a fa36 	bl	281424 <_ZdlPv>
  2f6fb8:	1c20      	adds	r0, r4, #0
  2f6fba:	bd10      	pop	{r4, pc}
  2f6fbc:	0037cbec 	.word	0x0037cbec
  2f6fc0:	00002a7c 	.word	0x00002a7c
  2f6fc4:	00002f04 	.word	0x00002f04
