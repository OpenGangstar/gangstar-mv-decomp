/* _ZN14ScriptCommands15ActorFaceTargetD0Ev
 * ScriptCommands::ActorFaceTarget::~ActorFaceTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58344
 * Address: 0x002f866d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58344
 * Status: analysis listing
 */

002f866c <_ZN14ScriptCommands15ActorFaceTargetD0Ev>:
  2f866c:	b510      	push	{r4, lr}
  2f866e:	4b0a      	ldr	r3, [pc, #40]	(2f8698 <_ZN14ScriptCommands15ActorFaceTargetD0Ev+0x2c>)
  2f8670:	4a0a      	ldr	r2, [pc, #40]	(2f869c <_ZN14ScriptCommands15ActorFaceTargetD0Ev+0x30>)
  2f8672:	1c04      	adds	r4, r0, #0
  2f8674:	447b      	add	r3, pc
  2f8676:	589a      	ldr	r2, [r3, r2]
  2f8678:	3208      	adds	r2, #8
  2f867a:	6002      	str	r2, [r0, #0]
  2f867c:	4a08      	ldr	r2, [pc, #32]	(2f86a0 <_ZN14ScriptCommands15ActorFaceTargetD0Ev+0x34>)
  2f867e:	589a      	ldr	r2, [r3, r2]
  2f8680:	3208      	adds	r2, #8
  2f8682:	6082      	str	r2, [r0, #8]
  2f8684:	6980      	ldr	r0, [r0, #24]
  2f8686:	2800      	cmp	r0, #0
  2f8688:	d001      	beq.n	2f868e <_ZN14ScriptCommands15ActorFaceTargetD0Ev+0x22>
  2f868a:	f788 fec5 	bl	281418 <_ZdaPv>
  2f868e:	1c20      	adds	r0, r4, #0
  2f8690:	f788 fec8 	bl	281424 <_ZdlPv>
  2f8694:	1c20      	adds	r0, r4, #0
  2f8696:	bd10      	pop	{r4, pc}
  2f8698:	0037b510 	.word	0x0037b510
  2f869c:	00002524 	.word	0x00002524
  2f86a0:	000009e8 	.word	0x000009e8
