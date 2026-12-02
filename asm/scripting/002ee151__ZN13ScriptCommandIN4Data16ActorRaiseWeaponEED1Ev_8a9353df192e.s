/* _ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED1Ev
 * ScriptCommand<Data::ActorRaiseWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62906
 * Address: 0x002ee151  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62906
 * Status: analysis listing
 */

002ee150 <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED1Ev>:
  2ee150:	b510      	push	{r4, lr}
  2ee152:	4b09      	ldr	r3, [pc, #36]	(2ee178 <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED1Ev+0x28>)
  2ee154:	4a09      	ldr	r2, [pc, #36]	(2ee17c <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED1Ev+0x2c>)
  2ee156:	1c04      	adds	r4, r0, #0
  2ee158:	447b      	add	r3, pc
  2ee15a:	589a      	ldr	r2, [r3, r2]
  2ee15c:	3208      	adds	r2, #8
  2ee15e:	6002      	str	r2, [r0, #0]
  2ee160:	4a07      	ldr	r2, [pc, #28]	(2ee180 <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED1Ev+0x30>)
  2ee162:	589a      	ldr	r2, [r3, r2]
  2ee164:	3208      	adds	r2, #8
  2ee166:	6082      	str	r2, [r0, #8]
  2ee168:	6940      	ldr	r0, [r0, #20]
  2ee16a:	2800      	cmp	r0, #0
  2ee16c:	d001      	beq.n	2ee172 <_ZN13ScriptCommandIN4Data16ActorRaiseWeaponEED1Ev+0x22>
  2ee16e:	f793 f953 	bl	281418 <_ZdaPv>
  2ee172:	1c20      	adds	r0, r4, #0
  2ee174:	bd10      	pop	{r4, pc}
  2ee176:	46c0      	nop			(mov r8, r8)
  2ee178:	00385a2c 	.word	0x00385a2c
  2ee17c:	00002a7c 	.word	0x00002a7c
  2ee180:	00002f04 	.word	0x00002f04
