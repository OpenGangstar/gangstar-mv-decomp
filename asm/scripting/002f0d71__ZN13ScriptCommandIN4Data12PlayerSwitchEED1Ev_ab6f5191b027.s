/* _ZN13ScriptCommandIN4Data12PlayerSwitchEED1Ev
 * ScriptCommand<Data::PlayerSwitch>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63519
 * Address: 0x002f0d71  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63519
 * Status: analysis listing
 */

002f0d70 <_ZN13ScriptCommandIN4Data12PlayerSwitchEED1Ev>:
  2f0d70:	b510      	push	{r4, lr}
  2f0d72:	4b09      	ldr	r3, [pc, #36]	(2f0d98 <_ZN13ScriptCommandIN4Data12PlayerSwitchEED1Ev+0x28>)
  2f0d74:	4a09      	ldr	r2, [pc, #36]	(2f0d9c <_ZN13ScriptCommandIN4Data12PlayerSwitchEED1Ev+0x2c>)
  2f0d76:	1c04      	adds	r4, r0, #0
  2f0d78:	447b      	add	r3, pc
  2f0d7a:	589a      	ldr	r2, [r3, r2]
  2f0d7c:	3208      	adds	r2, #8
  2f0d7e:	6002      	str	r2, [r0, #0]
  2f0d80:	4a07      	ldr	r2, [pc, #28]	(2f0da0 <_ZN13ScriptCommandIN4Data12PlayerSwitchEED1Ev+0x30>)
  2f0d82:	589a      	ldr	r2, [r3, r2]
  2f0d84:	3208      	adds	r2, #8
  2f0d86:	6082      	str	r2, [r0, #8]
  2f0d88:	6940      	ldr	r0, [r0, #20]
  2f0d8a:	2800      	cmp	r0, #0
  2f0d8c:	d001      	beq.n	2f0d92 <_ZN13ScriptCommandIN4Data12PlayerSwitchEED1Ev+0x22>
  2f0d8e:	f790 fb43 	bl	281418 <_ZdaPv>
  2f0d92:	1c20      	adds	r0, r4, #0
  2f0d94:	bd10      	pop	{r4, pc}
  2f0d96:	46c0      	nop			(mov r8, r8)
  2f0d98:	00382e0c 	.word	0x00382e0c
  2f0d9c:	0000321c 	.word	0x0000321c
  2f0da0:	000031f0 	.word	0x000031f0
