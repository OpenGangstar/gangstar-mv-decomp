/* _ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED1Ev
 * ScriptCommand<Data::ObjectSetRandomDestination>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53483
 * Address: 0x002f0621  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53483
 * Status: analysis listing
 */

002f0620 <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED1Ev>:
  2f0620:	b510      	push	{r4, lr}
  2f0622:	4b09      	ldr	r3, [pc, #36]	(2f0648 <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED1Ev+0x28>)
  2f0624:	4a09      	ldr	r2, [pc, #36]	(2f064c <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED1Ev+0x2c>)
  2f0626:	1c04      	adds	r4, r0, #0
  2f0628:	447b      	add	r3, pc
  2f062a:	589a      	ldr	r2, [r3, r2]
  2f062c:	3208      	adds	r2, #8
  2f062e:	6002      	str	r2, [r0, #0]
  2f0630:	4a07      	ldr	r2, [pc, #28]	(2f0650 <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED1Ev+0x30>)
  2f0632:	589a      	ldr	r2, [r3, r2]
  2f0634:	3208      	adds	r2, #8
  2f0636:	6082      	str	r2, [r0, #8]
  2f0638:	6940      	ldr	r0, [r0, #20]
  2f063a:	2800      	cmp	r0, #0
  2f063c:	d001      	beq.n	2f0642 <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED1Ev+0x22>
  2f063e:	f790 feeb 	bl	281418 <_ZdaPv>
  2f0642:	1c20      	adds	r0, r4, #0
  2f0644:	bd10      	pop	{r4, pc}
  2f0646:	46c0      	nop			(mov r8, r8)
  2f0648:	0038355c 	.word	0x0038355c
  2f064c:	00001cf8 	.word	0x00001cf8
  2f0650:	00002970 	.word	0x00002970
