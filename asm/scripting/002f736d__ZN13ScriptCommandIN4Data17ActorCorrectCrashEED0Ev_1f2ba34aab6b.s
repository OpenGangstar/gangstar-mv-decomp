/* _ZN13ScriptCommandIN4Data17ActorCorrectCrashEED0Ev
 * ScriptCommand<Data::ActorCorrectCrash>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60213
 * Address: 0x002f736d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60213
 * Status: analysis listing
 */

002f736c <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED0Ev>:
  2f736c:	b510      	push	{r4, lr}
  2f736e:	4b0a      	ldr	r3, [pc, #40]	(2f7398 <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED0Ev+0x2c>)
  2f7370:	4a0a      	ldr	r2, [pc, #40]	(2f739c <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED0Ev+0x30>)
  2f7372:	1c04      	adds	r4, r0, #0
  2f7374:	447b      	add	r3, pc
  2f7376:	589a      	ldr	r2, [r3, r2]
  2f7378:	3208      	adds	r2, #8
  2f737a:	6002      	str	r2, [r0, #0]
  2f737c:	4a08      	ldr	r2, [pc, #32]	(2f73a0 <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED0Ev+0x34>)
  2f737e:	589a      	ldr	r2, [r3, r2]
  2f7380:	3208      	adds	r2, #8
  2f7382:	6082      	str	r2, [r0, #8]
  2f7384:	6940      	ldr	r0, [r0, #20]
  2f7386:	2800      	cmp	r0, #0
  2f7388:	d001      	beq.n	2f738e <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED0Ev+0x22>
  2f738a:	f78a f845 	bl	281418 <_ZdaPv>
  2f738e:	1c20      	adds	r0, r4, #0
  2f7390:	f78a f848 	bl	281424 <_ZdlPv>
  2f7394:	1c20      	adds	r0, r4, #0
  2f7396:	bd10      	pop	{r4, pc}
  2f7398:	0037c810 	.word	0x0037c810
  2f739c:	00001814 	.word	0x00001814
  2f73a0:	00001770 	.word	0x00001770
