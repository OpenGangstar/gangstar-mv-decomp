/* _ZN14ScriptCommands15ActorStartBurstD1Ev
 * ScriptCommands::ActorStartBurst::~ActorStartBurst()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70002
 * Address: 0x002ee6c9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70002
 * Status: analysis listing
 */

002ee6c8 <_ZN14ScriptCommands15ActorStartBurstD1Ev>:
  2ee6c8:	b510      	push	{r4, lr}
  2ee6ca:	4b09      	ldr	r3, [pc, #36]	(2ee6f0 <_ZN14ScriptCommands15ActorStartBurstD1Ev+0x28>)
  2ee6cc:	4a09      	ldr	r2, [pc, #36]	(2ee6f4 <_ZN14ScriptCommands15ActorStartBurstD1Ev+0x2c>)
  2ee6ce:	1c04      	adds	r4, r0, #0
  2ee6d0:	447b      	add	r3, pc
  2ee6d2:	589a      	ldr	r2, [r3, r2]
  2ee6d4:	3208      	adds	r2, #8
  2ee6d6:	6002      	str	r2, [r0, #0]
  2ee6d8:	4a07      	ldr	r2, [pc, #28]	(2ee6f8 <_ZN14ScriptCommands15ActorStartBurstD1Ev+0x30>)
  2ee6da:	589a      	ldr	r2, [r3, r2]
  2ee6dc:	3208      	adds	r2, #8
  2ee6de:	6082      	str	r2, [r0, #8]
  2ee6e0:	6940      	ldr	r0, [r0, #20]
  2ee6e2:	2800      	cmp	r0, #0
  2ee6e4:	d001      	beq.n	2ee6ea <_ZN14ScriptCommands15ActorStartBurstD1Ev+0x22>
  2ee6e6:	f792 fe97 	bl	281418 <_ZdaPv>
  2ee6ea:	1c20      	adds	r0, r4, #0
  2ee6ec:	bd10      	pop	{r4, pc}
  2ee6ee:	46c0      	nop			(mov r8, r8)
  2ee6f0:	003854b4 	.word	0x003854b4
  2ee6f4:	000031ac 	.word	0x000031ac
  2ee6f8:	000012e0 	.word	0x000012e0
