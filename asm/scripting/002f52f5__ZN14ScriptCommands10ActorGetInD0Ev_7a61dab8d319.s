/* _ZN14ScriptCommands10ActorGetInD0Ev
 * ScriptCommands::ActorGetIn::~ActorGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72542
 * Address: 0x002f52f5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72542
 * Status: analysis listing
 */

002f52f4 <_ZN14ScriptCommands10ActorGetInD0Ev>:
  2f52f4:	b510      	push	{r4, lr}
  2f52f6:	4b09      	ldr	r3, [pc, #36]	(2f531c <_ZN14ScriptCommands10ActorGetInD0Ev+0x28>)
  2f52f8:	4a09      	ldr	r2, [pc, #36]	(2f5320 <_ZN14ScriptCommands10ActorGetInD0Ev+0x2c>)
  2f52fa:	1c04      	adds	r4, r0, #0
  2f52fc:	447b      	add	r3, pc
  2f52fe:	589a      	ldr	r2, [r3, r2]
  2f5300:	1c13      	adds	r3, r2, #0
  2f5302:	3308      	adds	r3, #8
  2f5304:	323c      	adds	r2, #60
  2f5306:	6003      	str	r3, [r0, #0]
  2f5308:	6082      	str	r2, [r0, #8]
  2f530a:	3008      	adds	r0, #8
  2f530c:	f7f7 fa5a 	bl	2ec7c4 <_ZN4Data10ActorGetInD2Ev>
  2f5310:	1c20      	adds	r0, r4, #0
  2f5312:	f78c f887 	bl	281424 <_ZdlPv>
  2f5316:	1c20      	adds	r0, r4, #0
  2f5318:	bd10      	pop	{r4, pc}
  2f531a:	46c0      	nop			(mov r8, r8)
  2f531c:	0037e888 	.word	0x0037e888
  2f5320:	00002580 	.word	0x00002580
