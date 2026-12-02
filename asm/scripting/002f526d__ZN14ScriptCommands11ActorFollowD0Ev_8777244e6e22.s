/* _ZN14ScriptCommands11ActorFollowD0Ev
 * ScriptCommands::ActorFollow::~ActorFollow()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49747
 * Address: 0x002f526d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49747
 * Status: analysis listing
 */

002f526c <_ZN14ScriptCommands11ActorFollowD0Ev>:
  2f526c:	b510      	push	{r4, lr}
  2f526e:	4b09      	ldr	r3, [pc, #36]	(2f5294 <_ZN14ScriptCommands11ActorFollowD0Ev+0x28>)
  2f5270:	4a09      	ldr	r2, [pc, #36]	(2f5298 <_ZN14ScriptCommands11ActorFollowD0Ev+0x2c>)
  2f5272:	1c04      	adds	r4, r0, #0
  2f5274:	447b      	add	r3, pc
  2f5276:	589a      	ldr	r2, [r3, r2]
  2f5278:	1c13      	adds	r3, r2, #0
  2f527a:	3308      	adds	r3, #8
  2f527c:	323c      	adds	r2, #60
  2f527e:	6003      	str	r3, [r0, #0]
  2f5280:	6082      	str	r2, [r0, #8]
  2f5282:	3008      	adds	r0, #8
  2f5284:	f7f7 ffc6 	bl	2ed214 <_ZN4Data11ActorFollowD2Ev>
  2f5288:	1c20      	adds	r0, r4, #0
  2f528a:	f78c f8cb 	bl	281424 <_ZdlPv>
  2f528e:	1c20      	adds	r0, r4, #0
  2f5290:	bd10      	pop	{r4, pc}
  2f5292:	46c0      	nop			(mov r8, r8)
  2f5294:	0037e910 	.word	0x0037e910
  2f5298:	00000e00 	.word	0x00000e00
