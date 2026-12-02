/* _ZN18GSBlockingTutorial4dtorEPK12StateMachine
 * GSBlockingTutorial::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56460
 * Address: 0x00298f1d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: GSBlockingTutorial.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56460
 * Status: analysis listing
 */

00298f1c <_ZN18GSBlockingTutorial4dtorEPK12StateMachine>:
  298f1c:	b510      	push	{r4, lr}
  298f1e:	f7ec f83d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  298f22:	f0d5 fc3d 	bl	36e7a0 <_ZN12SoundManager11endCutsceneEv>
  298f26:	4c08      	ldr	r4, [pc, #32]	(298f48 <_ZN18GSBlockingTutorial4dtorEPK12StateMachine+0x2c>)
  298f28:	f0bc ffd8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  298f2c:	f0bb ff2c 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  298f30:	4b06      	ldr	r3, [pc, #24]	(298f4c <_ZN18GSBlockingTutorial4dtorEPK12StateMachine+0x30>)
  298f32:	447c      	add	r4, pc
  298f34:	58e3      	ldr	r3, [r4, r3]
  298f36:	6818      	ldr	r0, [r3, #0]
  298f38:	f01c fc08 	bl	2b574c <_ZN11CHudManager6unlockEv>
  298f3c:	f06f ff24 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  298f40:	f06d fed6 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  298f44:	bd10      	pop	{r4, pc}
  298f46:	46c0      	nop			(mov r8, r8)
  298f48:	003dac52 	.word	0x003dac52
  298f4c:	000034a4 	.word	0x000034a4
