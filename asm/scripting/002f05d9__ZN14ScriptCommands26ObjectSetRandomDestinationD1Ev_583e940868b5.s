/* _ZN14ScriptCommands26ObjectSetRandomDestinationD1Ev
 * ScriptCommands::ObjectSetRandomDestination::~ObjectSetRandomDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47083
 * Address: 0x002f05d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47083
 * Status: analysis listing
 */

002f05d8 <_ZN14ScriptCommands26ObjectSetRandomDestinationD1Ev>:
  2f05d8:	b510      	push	{r4, lr}
  2f05da:	4b09      	ldr	r3, [pc, #36]	(2f0600 <_ZN14ScriptCommands26ObjectSetRandomDestinationD1Ev+0x28>)
  2f05dc:	4a09      	ldr	r2, [pc, #36]	(2f0604 <_ZN14ScriptCommands26ObjectSetRandomDestinationD1Ev+0x2c>)
  2f05de:	1c04      	adds	r4, r0, #0
  2f05e0:	447b      	add	r3, pc
  2f05e2:	589a      	ldr	r2, [r3, r2]
  2f05e4:	3208      	adds	r2, #8
  2f05e6:	6002      	str	r2, [r0, #0]
  2f05e8:	4a07      	ldr	r2, [pc, #28]	(2f0608 <_ZN14ScriptCommands26ObjectSetRandomDestinationD1Ev+0x30>)
  2f05ea:	589a      	ldr	r2, [r3, r2]
  2f05ec:	3208      	adds	r2, #8
  2f05ee:	6082      	str	r2, [r0, #8]
  2f05f0:	6940      	ldr	r0, [r0, #20]
  2f05f2:	2800      	cmp	r0, #0
  2f05f4:	d001      	beq.n	2f05fa <_ZN14ScriptCommands26ObjectSetRandomDestinationD1Ev+0x22>
  2f05f6:	f790 ff0f 	bl	281418 <_ZdaPv>
  2f05fa:	1c20      	adds	r0, r4, #0
  2f05fc:	bd10      	pop	{r4, pc}
  2f05fe:	46c0      	nop			(mov r8, r8)
  2f0600:	003835a4 	.word	0x003835a4
  2f0604:	00001cf8 	.word	0x00001cf8
  2f0608:	00002970 	.word	0x00002970
