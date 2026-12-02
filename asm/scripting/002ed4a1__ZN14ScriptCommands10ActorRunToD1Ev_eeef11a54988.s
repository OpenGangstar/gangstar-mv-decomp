/* _ZN14ScriptCommands10ActorRunToD1Ev
 * ScriptCommands::ActorRunTo::~ActorRunTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50840
 * Address: 0x002ed4a1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50840
 * Status: analysis listing
 */

002ed4a0 <_ZN14ScriptCommands10ActorRunToD1Ev>:
  2ed4a0:	b510      	push	{r4, lr}
  2ed4a2:	4b07      	ldr	r3, [pc, #28]	(2ed4c0 <_ZN14ScriptCommands10ActorRunToD1Ev+0x20>)
  2ed4a4:	4a07      	ldr	r2, [pc, #28]	(2ed4c4 <_ZN14ScriptCommands10ActorRunToD1Ev+0x24>)
  2ed4a6:	1c04      	adds	r4, r0, #0
  2ed4a8:	447b      	add	r3, pc
  2ed4aa:	589a      	ldr	r2, [r3, r2]
  2ed4ac:	1c13      	adds	r3, r2, #0
  2ed4ae:	3308      	adds	r3, #8
  2ed4b0:	323c      	adds	r2, #60
  2ed4b2:	6003      	str	r3, [r0, #0]
  2ed4b4:	6082      	str	r2, [r0, #8]
  2ed4b6:	3008      	adds	r0, #8
  2ed4b8:	f7ff ffd0 	bl	2ed45c <_ZN4Data10ActorRunToD2Ev>
  2ed4bc:	1c20      	adds	r0, r4, #0
  2ed4be:	bd10      	pop	{r4, pc}
  2ed4c0:	003866dc 	.word	0x003866dc
  2ed4c4:	00002584 	.word	0x00002584
