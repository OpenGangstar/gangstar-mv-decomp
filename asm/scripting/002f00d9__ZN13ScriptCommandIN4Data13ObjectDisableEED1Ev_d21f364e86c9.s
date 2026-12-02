/* _ZN13ScriptCommandIN4Data13ObjectDisableEED1Ev
 * ScriptCommand<Data::ObjectDisable>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71146
 * Address: 0x002f00d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71146
 * Status: analysis listing
 */

002f00d8 <_ZN13ScriptCommandIN4Data13ObjectDisableEED1Ev>:
  2f00d8:	b510      	push	{r4, lr}
  2f00da:	4b09      	ldr	r3, [pc, #36]	(2f0100 <_ZN13ScriptCommandIN4Data13ObjectDisableEED1Ev+0x28>)
  2f00dc:	4a09      	ldr	r2, [pc, #36]	(2f0104 <_ZN13ScriptCommandIN4Data13ObjectDisableEED1Ev+0x2c>)
  2f00de:	1c04      	adds	r4, r0, #0
  2f00e0:	447b      	add	r3, pc
  2f00e2:	589a      	ldr	r2, [r3, r2]
  2f00e4:	3208      	adds	r2, #8
  2f00e6:	6002      	str	r2, [r0, #0]
  2f00e8:	4a07      	ldr	r2, [pc, #28]	(2f0108 <_ZN13ScriptCommandIN4Data13ObjectDisableEED1Ev+0x30>)
  2f00ea:	589a      	ldr	r2, [r3, r2]
  2f00ec:	3208      	adds	r2, #8
  2f00ee:	6082      	str	r2, [r0, #8]
  2f00f0:	6940      	ldr	r0, [r0, #20]
  2f00f2:	2800      	cmp	r0, #0
  2f00f4:	d001      	beq.n	2f00fa <_ZN13ScriptCommandIN4Data13ObjectDisableEED1Ev+0x22>
  2f00f6:	f791 f98f 	bl	281418 <_ZdaPv>
  2f00fa:	1c20      	adds	r0, r4, #0
  2f00fc:	bd10      	pop	{r4, pc}
  2f00fe:	46c0      	nop			(mov r8, r8)
  2f0100:	00383aa4 	.word	0x00383aa4
  2f0104:	000019d0 	.word	0x000019d0
  2f0108:	00002b44 	.word	0x00002b44
