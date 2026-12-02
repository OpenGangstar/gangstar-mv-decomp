/* _ZN14ScriptCommands20ActorSearchForWantedD1Ev
 * ScriptCommands::ActorSearchForWanted::~ActorSearchForWanted()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70528
 * Address: 0x002ef0d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70528
 * Status: analysis listing
 */

002ef0d8 <_ZN14ScriptCommands20ActorSearchForWantedD1Ev>:
  2ef0d8:	b510      	push	{r4, lr}
  2ef0da:	4b09      	ldr	r3, [pc, #36]	(2ef100 <_ZN14ScriptCommands20ActorSearchForWantedD1Ev+0x28>)
  2ef0dc:	4a09      	ldr	r2, [pc, #36]	(2ef104 <_ZN14ScriptCommands20ActorSearchForWantedD1Ev+0x2c>)
  2ef0de:	1c04      	adds	r4, r0, #0
  2ef0e0:	447b      	add	r3, pc
  2ef0e2:	589a      	ldr	r2, [r3, r2]
  2ef0e4:	3208      	adds	r2, #8
  2ef0e6:	6002      	str	r2, [r0, #0]
  2ef0e8:	4a07      	ldr	r2, [pc, #28]	(2ef108 <_ZN14ScriptCommands20ActorSearchForWantedD1Ev+0x30>)
  2ef0ea:	589a      	ldr	r2, [r3, r2]
  2ef0ec:	3208      	adds	r2, #8
  2ef0ee:	6082      	str	r2, [r0, #8]
  2ef0f0:	6940      	ldr	r0, [r0, #20]
  2ef0f2:	2800      	cmp	r0, #0
  2ef0f4:	d001      	beq.n	2ef0fa <_ZN14ScriptCommands20ActorSearchForWantedD1Ev+0x22>
  2ef0f6:	f792 f98f 	bl	281418 <_ZdaPv>
  2ef0fa:	1c20      	adds	r0, r4, #0
  2ef0fc:	bd10      	pop	{r4, pc}
  2ef0fe:	46c0      	nop			(mov r8, r8)
  2ef100:	00384aa4 	.word	0x00384aa4
  2ef104:	000018fc 	.word	0x000018fc
  2ef108:	000010f4 	.word	0x000010f4
