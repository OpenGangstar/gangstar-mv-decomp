/* _ZN14ScriptCommands15StoryWaitKilledD1Ev
 * ScriptCommands::StoryWaitKilled::~StoryWaitKilled()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72106
 * Address: 0x002f1321  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72106
 * Status: analysis listing
 */

002f1320 <_ZN14ScriptCommands15StoryWaitKilledD1Ev>:
  2f1320:	b510      	push	{r4, lr}
  2f1322:	4b07      	ldr	r3, [pc, #28]	(2f1340 <_ZN14ScriptCommands15StoryWaitKilledD1Ev+0x20>)
  2f1324:	4a07      	ldr	r2, [pc, #28]	(2f1344 <_ZN14ScriptCommands15StoryWaitKilledD1Ev+0x24>)
  2f1326:	1c04      	adds	r4, r0, #0
  2f1328:	447b      	add	r3, pc
  2f132a:	589a      	ldr	r2, [r3, r2]
  2f132c:	1c13      	adds	r3, r2, #0
  2f132e:	3308      	adds	r3, #8
  2f1330:	323c      	adds	r2, #60
  2f1332:	6003      	str	r3, [r0, #0]
  2f1334:	6082      	str	r2, [r0, #8]
  2f1336:	3008      	adds	r0, #8
  2f1338:	f7ff ffc0 	bl	2f12bc <_ZN4Data15StoryWaitKilledD2Ev>
  2f133c:	1c20      	adds	r0, r4, #0
  2f133e:	bd10      	pop	{r4, pc}
  2f1340:	0038285c 	.word	0x0038285c
  2f1344:	000031d0 	.word	0x000031d0
