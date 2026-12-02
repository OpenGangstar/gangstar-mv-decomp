/* _ZN13ScriptCommandIN4Data15StoryWaitKilledEED1Ev
 * ScriptCommand<Data::StoryWaitKilled>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65912
 * Address: 0x002f135d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65912
 * Status: analysis listing
 */

002f135c <_ZN13ScriptCommandIN4Data15StoryWaitKilledEED1Ev>:
  2f135c:	b510      	push	{r4, lr}
  2f135e:	4b07      	ldr	r3, [pc, #28]	(2f137c <_ZN13ScriptCommandIN4Data15StoryWaitKilledEED1Ev+0x20>)
  2f1360:	4a07      	ldr	r2, [pc, #28]	(2f1380 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEED1Ev+0x24>)
  2f1362:	1c04      	adds	r4, r0, #0
  2f1364:	447b      	add	r3, pc
  2f1366:	589a      	ldr	r2, [r3, r2]
  2f1368:	1c13      	adds	r3, r2, #0
  2f136a:	3308      	adds	r3, #8
  2f136c:	323c      	adds	r2, #60
  2f136e:	6003      	str	r3, [r0, #0]
  2f1370:	6082      	str	r2, [r0, #8]
  2f1372:	3008      	adds	r0, #8
  2f1374:	f7ff ffa2 	bl	2f12bc <_ZN4Data15StoryWaitKilledD2Ev>
  2f1378:	1c20      	adds	r0, r4, #0
  2f137a:	bd10      	pop	{r4, pc}
  2f137c:	00382820 	.word	0x00382820
  2f1380:	000031d0 	.word	0x000031d0
