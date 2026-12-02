/* _ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED0Ev
 * ScriptCommand<Data::ActorMeleeFlinch>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46004
 * Address: 0x002f70c1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46004
 * Status: analysis listing
 */

002f70c0 <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED0Ev>:
  2f70c0:	b510      	push	{r4, lr}
  2f70c2:	4b0a      	ldr	r3, [pc, #40]	(2f70ec <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED0Ev+0x2c>)
  2f70c4:	4a0a      	ldr	r2, [pc, #40]	(2f70f0 <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED0Ev+0x30>)
  2f70c6:	1c04      	adds	r4, r0, #0
  2f70c8:	447b      	add	r3, pc
  2f70ca:	589a      	ldr	r2, [r3, r2]
  2f70cc:	3208      	adds	r2, #8
  2f70ce:	6002      	str	r2, [r0, #0]
  2f70d0:	4a08      	ldr	r2, [pc, #32]	(2f70f4 <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED0Ev+0x34>)
  2f70d2:	589a      	ldr	r2, [r3, r2]
  2f70d4:	3208      	adds	r2, #8
  2f70d6:	6082      	str	r2, [r0, #8]
  2f70d8:	6940      	ldr	r0, [r0, #20]
  2f70da:	2800      	cmp	r0, #0
  2f70dc:	d001      	beq.n	2f70e2 <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED0Ev+0x22>
  2f70de:	f78a f99b 	bl	281418 <_ZdaPv>
  2f70e2:	1c20      	adds	r0, r4, #0
  2f70e4:	f78a f99e 	bl	281424 <_ZdlPv>
  2f70e8:	1c20      	adds	r0, r4, #0
  2f70ea:	bd10      	pop	{r4, pc}
  2f70ec:	0037cabc 	.word	0x0037cabc
  2f70f0:	00002be8 	.word	0x00002be8
  2f70f4:	00000884 	.word	0x00000884
