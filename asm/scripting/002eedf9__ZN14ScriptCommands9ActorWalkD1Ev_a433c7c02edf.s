/* _ZN14ScriptCommands9ActorWalkD1Ev
 * ScriptCommands::ActorWalk::~ActorWalk()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70047
 * Address: 0x002eedf9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70047
 * Status: analysis listing
 */

002eedf8 <_ZN14ScriptCommands9ActorWalkD1Ev>:
  2eedf8:	b510      	push	{r4, lr}
  2eedfa:	4b09      	ldr	r3, [pc, #36]	(2eee20 <_ZN14ScriptCommands9ActorWalkD1Ev+0x28>)
  2eedfc:	4a09      	ldr	r2, [pc, #36]	(2eee24 <_ZN14ScriptCommands9ActorWalkD1Ev+0x2c>)
  2eedfe:	1c04      	adds	r4, r0, #0
  2eee00:	447b      	add	r3, pc
  2eee02:	589a      	ldr	r2, [r3, r2]
  2eee04:	3208      	adds	r2, #8
  2eee06:	6002      	str	r2, [r0, #0]
  2eee08:	4a07      	ldr	r2, [pc, #28]	(2eee28 <_ZN14ScriptCommands9ActorWalkD1Ev+0x30>)
  2eee0a:	589a      	ldr	r2, [r3, r2]
  2eee0c:	3208      	adds	r2, #8
  2eee0e:	6082      	str	r2, [r0, #8]
  2eee10:	6980      	ldr	r0, [r0, #24]
  2eee12:	2800      	cmp	r0, #0
  2eee14:	d001      	beq.n	2eee1a <_ZN14ScriptCommands9ActorWalkD1Ev+0x22>
  2eee16:	f792 faff 	bl	281418 <_ZdaPv>
  2eee1a:	1c20      	adds	r0, r4, #0
  2eee1c:	bd10      	pop	{r4, pc}
  2eee1e:	46c0      	nop			(mov r8, r8)
  2eee20:	00384d84 	.word	0x00384d84
  2eee24:	00001c60 	.word	0x00001c60
  2eee28:	00002e34 	.word	0x00002e34
