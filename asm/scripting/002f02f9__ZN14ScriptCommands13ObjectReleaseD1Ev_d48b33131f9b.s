/* _ZN14ScriptCommands13ObjectReleaseD1Ev
 * ScriptCommands::ObjectRelease::~ObjectRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52363
 * Address: 0x002f02f9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52363
 * Status: analysis listing
 */

002f02f8 <_ZN14ScriptCommands13ObjectReleaseD1Ev>:
  2f02f8:	b510      	push	{r4, lr}
  2f02fa:	4b09      	ldr	r3, [pc, #36]	(2f0320 <_ZN14ScriptCommands13ObjectReleaseD1Ev+0x28>)
  2f02fc:	4a09      	ldr	r2, [pc, #36]	(2f0324 <_ZN14ScriptCommands13ObjectReleaseD1Ev+0x2c>)
  2f02fe:	1c04      	adds	r4, r0, #0
  2f0300:	447b      	add	r3, pc
  2f0302:	589a      	ldr	r2, [r3, r2]
  2f0304:	3208      	adds	r2, #8
  2f0306:	6002      	str	r2, [r0, #0]
  2f0308:	4a07      	ldr	r2, [pc, #28]	(2f0328 <_ZN14ScriptCommands13ObjectReleaseD1Ev+0x30>)
  2f030a:	589a      	ldr	r2, [r3, r2]
  2f030c:	3208      	adds	r2, #8
  2f030e:	6082      	str	r2, [r0, #8]
  2f0310:	6940      	ldr	r0, [r0, #20]
  2f0312:	2800      	cmp	r0, #0
  2f0314:	d001      	beq.n	2f031a <_ZN14ScriptCommands13ObjectReleaseD1Ev+0x22>
  2f0316:	f791 f87f 	bl	281418 <_ZdaPv>
  2f031a:	1c20      	adds	r0, r4, #0
  2f031c:	bd10      	pop	{r4, pc}
  2f031e:	46c0      	nop			(mov r8, r8)
  2f0320:	00383884 	.word	0x00383884
  2f0324:	00001608 	.word	0x00001608
  2f0328:	00002664 	.word	0x00002664
