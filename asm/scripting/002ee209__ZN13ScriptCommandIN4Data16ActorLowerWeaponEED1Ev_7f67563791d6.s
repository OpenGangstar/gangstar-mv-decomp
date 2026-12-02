/* _ZN13ScriptCommandIN4Data16ActorLowerWeaponEED1Ev
 * ScriptCommand<Data::ActorLowerWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69258
 * Address: 0x002ee209  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69258
 * Status: analysis listing
 */

002ee208 <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED1Ev>:
  2ee208:	b510      	push	{r4, lr}
  2ee20a:	4b09      	ldr	r3, [pc, #36]	(2ee230 <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED1Ev+0x28>)
  2ee20c:	4a09      	ldr	r2, [pc, #36]	(2ee234 <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED1Ev+0x2c>)
  2ee20e:	1c04      	adds	r4, r0, #0
  2ee210:	447b      	add	r3, pc
  2ee212:	589a      	ldr	r2, [r3, r2]
  2ee214:	3208      	adds	r2, #8
  2ee216:	6002      	str	r2, [r0, #0]
  2ee218:	4a07      	ldr	r2, [pc, #28]	(2ee238 <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED1Ev+0x30>)
  2ee21a:	589a      	ldr	r2, [r3, r2]
  2ee21c:	3208      	adds	r2, #8
  2ee21e:	6082      	str	r2, [r0, #8]
  2ee220:	6940      	ldr	r0, [r0, #20]
  2ee222:	2800      	cmp	r0, #0
  2ee224:	d001      	beq.n	2ee22a <_ZN13ScriptCommandIN4Data16ActorLowerWeaponEED1Ev+0x22>
  2ee226:	f793 f8f7 	bl	281418 <_ZdaPv>
  2ee22a:	1c20      	adds	r0, r4, #0
  2ee22c:	bd10      	pop	{r4, pc}
  2ee22e:	46c0      	nop			(mov r8, r8)
  2ee230:	00385974 	.word	0x00385974
  2ee234:	000026a8 	.word	0x000026a8
  2ee238:	00001898 	.word	0x00001898
