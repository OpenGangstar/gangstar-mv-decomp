/* _ZN14ScriptCommands26ObjectSetRandomDestinationD0Ev
 * ScriptCommands::ObjectSetRandomDestination::~ObjectSetRandomDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54840
 * Address: 0x002f84f1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54840
 * Status: analysis listing
 */

002f84f0 <_ZN14ScriptCommands26ObjectSetRandomDestinationD0Ev>:
  2f84f0:	b510      	push	{r4, lr}
  2f84f2:	4b0a      	ldr	r3, [pc, #40]	(2f851c <_ZN14ScriptCommands26ObjectSetRandomDestinationD0Ev+0x2c>)
  2f84f4:	4a0a      	ldr	r2, [pc, #40]	(2f8520 <_ZN14ScriptCommands26ObjectSetRandomDestinationD0Ev+0x30>)
  2f84f6:	1c04      	adds	r4, r0, #0
  2f84f8:	447b      	add	r3, pc
  2f84fa:	589a      	ldr	r2, [r3, r2]
  2f84fc:	3208      	adds	r2, #8
  2f84fe:	6002      	str	r2, [r0, #0]
  2f8500:	4a08      	ldr	r2, [pc, #32]	(2f8524 <_ZN14ScriptCommands26ObjectSetRandomDestinationD0Ev+0x34>)
  2f8502:	589a      	ldr	r2, [r3, r2]
  2f8504:	3208      	adds	r2, #8
  2f8506:	6082      	str	r2, [r0, #8]
  2f8508:	6940      	ldr	r0, [r0, #20]
  2f850a:	2800      	cmp	r0, #0
  2f850c:	d001      	beq.n	2f8512 <_ZN14ScriptCommands26ObjectSetRandomDestinationD0Ev+0x22>
  2f850e:	f788 ff83 	bl	281418 <_ZdaPv>
  2f8512:	1c20      	adds	r0, r4, #0
  2f8514:	f788 ff86 	bl	281424 <_ZdlPv>
  2f8518:	1c20      	adds	r0, r4, #0
  2f851a:	bd10      	pop	{r4, pc}
  2f851c:	0037b68c 	.word	0x0037b68c
  2f8520:	00001cf8 	.word	0x00001cf8
  2f8524:	00002970 	.word	0x00002970
