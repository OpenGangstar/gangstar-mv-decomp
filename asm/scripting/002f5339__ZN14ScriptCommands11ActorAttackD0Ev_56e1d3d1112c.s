/* _ZN14ScriptCommands11ActorAttackD0Ev
 * ScriptCommands::ActorAttack::~ActorAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62979
 * Address: 0x002f5339  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62979
 * Status: analysis listing
 */

002f5338 <_ZN14ScriptCommands11ActorAttackD0Ev>:
  2f5338:	b510      	push	{r4, lr}
  2f533a:	4b09      	ldr	r3, [pc, #36]	(2f5360 <_ZN14ScriptCommands11ActorAttackD0Ev+0x28>)
  2f533c:	4a09      	ldr	r2, [pc, #36]	(2f5364 <_ZN14ScriptCommands11ActorAttackD0Ev+0x2c>)
  2f533e:	1c04      	adds	r4, r0, #0
  2f5340:	447b      	add	r3, pc
  2f5342:	589a      	ldr	r2, [r3, r2]
  2f5344:	1c13      	adds	r3, r2, #0
  2f5346:	3308      	adds	r3, #8
  2f5348:	323c      	adds	r2, #60
  2f534a:	6003      	str	r3, [r0, #0]
  2f534c:	6082      	str	r2, [r0, #8]
  2f534e:	3008      	adds	r0, #8
  2f5350:	f7f6 ff48 	bl	2ec1e4 <_ZN4Data11ActorAttackD2Ev>
  2f5354:	1c20      	adds	r0, r4, #0
  2f5356:	f78c f865 	bl	281424 <_ZdlPv>
  2f535a:	1c20      	adds	r0, r4, #0
  2f535c:	bd10      	pop	{r4, pc}
  2f535e:	46c0      	nop			(mov r8, r8)
  2f5360:	0037e844 	.word	0x0037e844
  2f5364:	00000af8 	.word	0x00000af8
