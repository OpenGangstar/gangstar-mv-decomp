/* _ZN14ScriptCommands10ActorRunToD0Ev
 * ScriptCommands::ActorRunTo::~ActorRunTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71602
 * Address: 0x002f5229  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71602
 * Status: analysis listing
 */

002f5228 <_ZN14ScriptCommands10ActorRunToD0Ev>:
  2f5228:	b510      	push	{r4, lr}
  2f522a:	4b09      	ldr	r3, [pc, #36]	(2f5250 <_ZN14ScriptCommands10ActorRunToD0Ev+0x28>)
  2f522c:	4a09      	ldr	r2, [pc, #36]	(2f5254 <_ZN14ScriptCommands10ActorRunToD0Ev+0x2c>)
  2f522e:	1c04      	adds	r4, r0, #0
  2f5230:	447b      	add	r3, pc
  2f5232:	589a      	ldr	r2, [r3, r2]
  2f5234:	1c13      	adds	r3, r2, #0
  2f5236:	3308      	adds	r3, #8
  2f5238:	323c      	adds	r2, #60
  2f523a:	6003      	str	r3, [r0, #0]
  2f523c:	6082      	str	r2, [r0, #8]
  2f523e:	3008      	adds	r0, #8
  2f5240:	f7f8 f90c 	bl	2ed45c <_ZN4Data10ActorRunToD2Ev>
  2f5244:	1c20      	adds	r0, r4, #0
  2f5246:	f78c f8ed 	bl	281424 <_ZdlPv>
  2f524a:	1c20      	adds	r0, r4, #0
  2f524c:	bd10      	pop	{r4, pc}
  2f524e:	46c0      	nop			(mov r8, r8)
  2f5250:	0037e954 	.word	0x0037e954
  2f5254:	00002584 	.word	0x00002584
