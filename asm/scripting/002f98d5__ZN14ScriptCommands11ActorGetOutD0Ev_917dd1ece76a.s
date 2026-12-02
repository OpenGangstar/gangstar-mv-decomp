/* _ZN14ScriptCommands11ActorGetOutD0Ev
 * ScriptCommands::ActorGetOut::~ActorGetOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52584
 * Address: 0x002f98d5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52584
 * Status: analysis listing
 */

002f98d4 <_ZN14ScriptCommands11ActorGetOutD0Ev>:
  2f98d4:	b510      	push	{r4, lr}
  2f98d6:	4b0a      	ldr	r3, [pc, #40]	(2f9900 <_ZN14ScriptCommands11ActorGetOutD0Ev+0x2c>)
  2f98d8:	4a0a      	ldr	r2, [pc, #40]	(2f9904 <_ZN14ScriptCommands11ActorGetOutD0Ev+0x30>)
  2f98da:	1c04      	adds	r4, r0, #0
  2f98dc:	447b      	add	r3, pc
  2f98de:	589a      	ldr	r2, [r3, r2]
  2f98e0:	3208      	adds	r2, #8
  2f98e2:	6002      	str	r2, [r0, #0]
  2f98e4:	4a08      	ldr	r2, [pc, #32]	(2f9908 <_ZN14ScriptCommands11ActorGetOutD0Ev+0x34>)
  2f98e6:	589a      	ldr	r2, [r3, r2]
  2f98e8:	3208      	adds	r2, #8
  2f98ea:	6082      	str	r2, [r0, #8]
  2f98ec:	6980      	ldr	r0, [r0, #24]
  2f98ee:	2800      	cmp	r0, #0
  2f98f0:	d001      	beq.n	2f98f6 <_ZN14ScriptCommands11ActorGetOutD0Ev+0x22>
  2f98f2:	f787 fd91 	bl	281418 <_ZdaPv>
  2f98f6:	1c20      	adds	r0, r4, #0
  2f98f8:	f787 fd94 	bl	281424 <_ZdlPv>
  2f98fc:	1c20      	adds	r0, r4, #0
  2f98fe:	bd10      	pop	{r4, pc}
  2f9900:	0037a2a8 	.word	0x0037a2a8
  2f9904:	00001098 	.word	0x00001098
  2f9908:	00001ffc 	.word	0x00001ffc
