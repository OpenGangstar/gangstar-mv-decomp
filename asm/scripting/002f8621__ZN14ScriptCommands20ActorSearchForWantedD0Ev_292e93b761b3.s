/* _ZN14ScriptCommands20ActorSearchForWantedD0Ev
 * ScriptCommands::ActorSearchForWanted::~ActorSearchForWanted()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66021
 * Address: 0x002f8621  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66021
 * Status: analysis listing
 */

002f8620 <_ZN14ScriptCommands20ActorSearchForWantedD0Ev>:
  2f8620:	b510      	push	{r4, lr}
  2f8622:	4b0a      	ldr	r3, [pc, #40]	(2f864c <_ZN14ScriptCommands20ActorSearchForWantedD0Ev+0x2c>)
  2f8624:	4a0a      	ldr	r2, [pc, #40]	(2f8650 <_ZN14ScriptCommands20ActorSearchForWantedD0Ev+0x30>)
  2f8626:	1c04      	adds	r4, r0, #0
  2f8628:	447b      	add	r3, pc
  2f862a:	589a      	ldr	r2, [r3, r2]
  2f862c:	3208      	adds	r2, #8
  2f862e:	6002      	str	r2, [r0, #0]
  2f8630:	4a08      	ldr	r2, [pc, #32]	(2f8654 <_ZN14ScriptCommands20ActorSearchForWantedD0Ev+0x34>)
  2f8632:	589a      	ldr	r2, [r3, r2]
  2f8634:	3208      	adds	r2, #8
  2f8636:	6082      	str	r2, [r0, #8]
  2f8638:	6940      	ldr	r0, [r0, #20]
  2f863a:	2800      	cmp	r0, #0
  2f863c:	d001      	beq.n	2f8642 <_ZN14ScriptCommands20ActorSearchForWantedD0Ev+0x22>
  2f863e:	f788 feeb 	bl	281418 <_ZdaPv>
  2f8642:	1c20      	adds	r0, r4, #0
  2f8644:	f788 feee 	bl	281424 <_ZdlPv>
  2f8648:	1c20      	adds	r0, r4, #0
  2f864a:	bd10      	pop	{r4, pc}
  2f864c:	0037b55c 	.word	0x0037b55c
  2f8650:	000018fc 	.word	0x000018fc
  2f8654:	000010f4 	.word	0x000010f4
