/* _ZN14ScriptCommands13ObjectReleaseD0Ev
 * ScriptCommands::ObjectRelease::~ObjectRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70836
 * Address: 0x002f8459  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70836
 * Status: analysis listing
 */

002f8458 <_ZN14ScriptCommands13ObjectReleaseD0Ev>:
  2f8458:	b510      	push	{r4, lr}
  2f845a:	4b0a      	ldr	r3, [pc, #40]	(2f8484 <_ZN14ScriptCommands13ObjectReleaseD0Ev+0x2c>)
  2f845c:	4a0a      	ldr	r2, [pc, #40]	(2f8488 <_ZN14ScriptCommands13ObjectReleaseD0Ev+0x30>)
  2f845e:	1c04      	adds	r4, r0, #0
  2f8460:	447b      	add	r3, pc
  2f8462:	589a      	ldr	r2, [r3, r2]
  2f8464:	3208      	adds	r2, #8
  2f8466:	6002      	str	r2, [r0, #0]
  2f8468:	4a08      	ldr	r2, [pc, #32]	(2f848c <_ZN14ScriptCommands13ObjectReleaseD0Ev+0x34>)
  2f846a:	589a      	ldr	r2, [r3, r2]
  2f846c:	3208      	adds	r2, #8
  2f846e:	6082      	str	r2, [r0, #8]
  2f8470:	6940      	ldr	r0, [r0, #20]
  2f8472:	2800      	cmp	r0, #0
  2f8474:	d001      	beq.n	2f847a <_ZN14ScriptCommands13ObjectReleaseD0Ev+0x22>
  2f8476:	f788 ffcf 	bl	281418 <_ZdaPv>
  2f847a:	1c20      	adds	r0, r4, #0
  2f847c:	f788 ffd2 	bl	281424 <_ZdlPv>
  2f8480:	1c20      	adds	r0, r4, #0
  2f8482:	bd10      	pop	{r4, pc}
  2f8484:	0037b724 	.word	0x0037b724
  2f8488:	00001608 	.word	0x00001608
  2f848c:	00002664 	.word	0x00002664
