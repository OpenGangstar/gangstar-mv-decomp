/* _ZN14ScriptCommands11ActorReloadD0Ev
 * ScriptCommands::ActorReload::~ActorReload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51291
 * Address: 0x002f970d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51291
 * Status: analysis listing
 */

002f970c <_ZN14ScriptCommands11ActorReloadD0Ev>:
  2f970c:	b510      	push	{r4, lr}
  2f970e:	4b0a      	ldr	r3, [pc, #40]	(2f9738 <_ZN14ScriptCommands11ActorReloadD0Ev+0x2c>)
  2f9710:	4a0a      	ldr	r2, [pc, #40]	(2f973c <_ZN14ScriptCommands11ActorReloadD0Ev+0x30>)
  2f9712:	1c04      	adds	r4, r0, #0
  2f9714:	447b      	add	r3, pc
  2f9716:	589a      	ldr	r2, [r3, r2]
  2f9718:	3208      	adds	r2, #8
  2f971a:	6002      	str	r2, [r0, #0]
  2f971c:	4a08      	ldr	r2, [pc, #32]	(2f9740 <_ZN14ScriptCommands11ActorReloadD0Ev+0x34>)
  2f971e:	589a      	ldr	r2, [r3, r2]
  2f9720:	3208      	adds	r2, #8
  2f9722:	6082      	str	r2, [r0, #8]
  2f9724:	6940      	ldr	r0, [r0, #20]
  2f9726:	2800      	cmp	r0, #0
  2f9728:	d001      	beq.n	2f972e <_ZN14ScriptCommands11ActorReloadD0Ev+0x22>
  2f972a:	f787 fe75 	bl	281418 <_ZdaPv>
  2f972e:	1c20      	adds	r0, r4, #0
  2f9730:	f787 fe78 	bl	281424 <_ZdlPv>
  2f9734:	1c20      	adds	r0, r4, #0
  2f9736:	bd10      	pop	{r4, pc}
  2f9738:	0037a470 	.word	0x0037a470
  2f973c:	00001af0 	.word	0x00001af0
  2f9740:	00002780 	.word	0x00002780
