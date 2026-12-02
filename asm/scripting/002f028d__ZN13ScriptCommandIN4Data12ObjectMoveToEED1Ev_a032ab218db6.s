/* _ZN13ScriptCommandIN4Data12ObjectMoveToEED1Ev
 * ScriptCommand<Data::ObjectMoveTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65001
 * Address: 0x002f028d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65001
 * Status: analysis listing
 */

002f028c <_ZN13ScriptCommandIN4Data12ObjectMoveToEED1Ev>:
  2f028c:	b510      	push	{r4, lr}
  2f028e:	4b07      	ldr	r3, [pc, #28]	(2f02ac <_ZN13ScriptCommandIN4Data12ObjectMoveToEED1Ev+0x20>)
  2f0290:	4a07      	ldr	r2, [pc, #28]	(2f02b0 <_ZN13ScriptCommandIN4Data12ObjectMoveToEED1Ev+0x24>)
  2f0292:	1c04      	adds	r4, r0, #0
  2f0294:	447b      	add	r3, pc
  2f0296:	589a      	ldr	r2, [r3, r2]
  2f0298:	1c13      	adds	r3, r2, #0
  2f029a:	3308      	adds	r3, #8
  2f029c:	323c      	adds	r2, #60
  2f029e:	6003      	str	r3, [r0, #0]
  2f02a0:	6082      	str	r2, [r0, #8]
  2f02a2:	3008      	adds	r0, #8
  2f02a4:	f7ff ffb2 	bl	2f020c <_ZN4Data12ObjectMoveToD2Ev>
  2f02a8:	1c20      	adds	r0, r4, #0
  2f02aa:	bd10      	pop	{r4, pc}
  2f02ac:	003838f0 	.word	0x003838f0
  2f02b0:	000007d4 	.word	0x000007d4
