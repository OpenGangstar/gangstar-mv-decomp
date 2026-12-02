/* _ZN14ScriptCommands18ActorAcquireTargetD0Ev
 * ScriptCommands::ActorAcquireTarget::~ActorAcquireTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65346
 * Address: 0x002f9591  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65346
 * Status: analysis listing
 */

002f9590 <_ZN14ScriptCommands18ActorAcquireTargetD0Ev>:
  2f9590:	b510      	push	{r4, lr}
  2f9592:	4b0a      	ldr	r3, [pc, #40]	(2f95bc <_ZN14ScriptCommands18ActorAcquireTargetD0Ev+0x2c>)
  2f9594:	4a0a      	ldr	r2, [pc, #40]	(2f95c0 <_ZN14ScriptCommands18ActorAcquireTargetD0Ev+0x30>)
  2f9596:	1c04      	adds	r4, r0, #0
  2f9598:	447b      	add	r3, pc
  2f959a:	589a      	ldr	r2, [r3, r2]
  2f959c:	3208      	adds	r2, #8
  2f959e:	6002      	str	r2, [r0, #0]
  2f95a0:	4a08      	ldr	r2, [pc, #32]	(2f95c4 <_ZN14ScriptCommands18ActorAcquireTargetD0Ev+0x34>)
  2f95a2:	589a      	ldr	r2, [r3, r2]
  2f95a4:	3208      	adds	r2, #8
  2f95a6:	6082      	str	r2, [r0, #8]
  2f95a8:	6940      	ldr	r0, [r0, #20]
  2f95aa:	2800      	cmp	r0, #0
  2f95ac:	d001      	beq.n	2f95b2 <_ZN14ScriptCommands18ActorAcquireTargetD0Ev+0x22>
  2f95ae:	f787 ff33 	bl	281418 <_ZdaPv>
  2f95b2:	1c20      	adds	r0, r4, #0
  2f95b4:	f787 ff36 	bl	281424 <_ZdlPv>
  2f95b8:	1c20      	adds	r0, r4, #0
  2f95ba:	bd10      	pop	{r4, pc}
  2f95bc:	0037a5ec 	.word	0x0037a5ec
  2f95c0:	00001150 	.word	0x00001150
  2f95c4:	00003020 	.word	0x00003020
