/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD0Ev
 * ScriptCommands::PlayerWaitForTargetInSniperSight::~PlayerWaitForTargetInSniperSight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47085
 * Address: 0x002f8375  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47085
 * Status: analysis listing
 */

002f8374 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD0Ev>:
  2f8374:	b510      	push	{r4, lr}
  2f8376:	4b0a      	ldr	r3, [pc, #40]	(2f83a0 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD0Ev+0x2c>)
  2f8378:	4a0a      	ldr	r2, [pc, #40]	(2f83a4 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD0Ev+0x30>)
  2f837a:	1c04      	adds	r4, r0, #0
  2f837c:	447b      	add	r3, pc
  2f837e:	589a      	ldr	r2, [r3, r2]
  2f8380:	3208      	adds	r2, #8
  2f8382:	6002      	str	r2, [r0, #0]
  2f8384:	4a08      	ldr	r2, [pc, #32]	(2f83a8 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD0Ev+0x34>)
  2f8386:	589a      	ldr	r2, [r3, r2]
  2f8388:	3208      	adds	r2, #8
  2f838a:	6082      	str	r2, [r0, #8]
  2f838c:	6940      	ldr	r0, [r0, #20]
  2f838e:	2800      	cmp	r0, #0
  2f8390:	d001      	beq.n	2f8396 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD0Ev+0x22>
  2f8392:	f789 f841 	bl	281418 <_ZdaPv>
  2f8396:	1c20      	adds	r0, r4, #0
  2f8398:	f789 f844 	bl	281424 <_ZdlPv>
  2f839c:	1c20      	adds	r0, r4, #0
  2f839e:	bd10      	pop	{r4, pc}
  2f83a0:	0037b808 	.word	0x0037b808
  2f83a4:	00000f20 	.word	0x00000f20
  2f83a8:	0000064c 	.word	0x0000064c
