/* _ZN13ScriptCommandIN4Data12PlayerSwitchEED0Ev
 * ScriptCommand<Data::PlayerSwitch>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50356
 * Address: 0x002f8031  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50356
 * Status: analysis listing
 */

002f8030 <_ZN13ScriptCommandIN4Data12PlayerSwitchEED0Ev>:
  2f8030:	b510      	push	{r4, lr}
  2f8032:	4b0a      	ldr	r3, [pc, #40]	(2f805c <_ZN13ScriptCommandIN4Data12PlayerSwitchEED0Ev+0x2c>)
  2f8034:	4a0a      	ldr	r2, [pc, #40]	(2f8060 <_ZN13ScriptCommandIN4Data12PlayerSwitchEED0Ev+0x30>)
  2f8036:	1c04      	adds	r4, r0, #0
  2f8038:	447b      	add	r3, pc
  2f803a:	589a      	ldr	r2, [r3, r2]
  2f803c:	3208      	adds	r2, #8
  2f803e:	6002      	str	r2, [r0, #0]
  2f8040:	4a08      	ldr	r2, [pc, #32]	(2f8064 <_ZN13ScriptCommandIN4Data12PlayerSwitchEED0Ev+0x34>)
  2f8042:	589a      	ldr	r2, [r3, r2]
  2f8044:	3208      	adds	r2, #8
  2f8046:	6082      	str	r2, [r0, #8]
  2f8048:	6940      	ldr	r0, [r0, #20]
  2f804a:	2800      	cmp	r0, #0
  2f804c:	d001      	beq.n	2f8052 <_ZN13ScriptCommandIN4Data12PlayerSwitchEED0Ev+0x22>
  2f804e:	f789 f9e3 	bl	281418 <_ZdaPv>
  2f8052:	1c20      	adds	r0, r4, #0
  2f8054:	f789 f9e6 	bl	281424 <_ZdlPv>
  2f8058:	1c20      	adds	r0, r4, #0
  2f805a:	bd10      	pop	{r4, pc}
  2f805c:	0037bb4c 	.word	0x0037bb4c
  2f8060:	0000321c 	.word	0x0000321c
  2f8064:	000031f0 	.word	0x000031f0
