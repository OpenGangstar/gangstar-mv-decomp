/* _ZN14ScriptCommands25ActorSteerTowardDeepWaterD1Ev
 * ScriptCommands::ActorSteerTowardDeepWater::~ActorSteerTowardDeepWater()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51874
 * Address: 0x002ecbb1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51874
 * Status: analysis listing
 */

002ecbb0 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD1Ev>:
  2ecbb0:	b510      	push	{r4, lr}
  2ecbb2:	4b09      	ldr	r3, [pc, #36]	(2ecbd8 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD1Ev+0x28>)
  2ecbb4:	4a09      	ldr	r2, [pc, #36]	(2ecbdc <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD1Ev+0x2c>)
  2ecbb6:	1c04      	adds	r4, r0, #0
  2ecbb8:	447b      	add	r3, pc
  2ecbba:	589a      	ldr	r2, [r3, r2]
  2ecbbc:	3208      	adds	r2, #8
  2ecbbe:	6002      	str	r2, [r0, #0]
  2ecbc0:	4a07      	ldr	r2, [pc, #28]	(2ecbe0 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD1Ev+0x30>)
  2ecbc2:	589a      	ldr	r2, [r3, r2]
  2ecbc4:	3208      	adds	r2, #8
  2ecbc6:	6082      	str	r2, [r0, #8]
  2ecbc8:	6940      	ldr	r0, [r0, #20]
  2ecbca:	2800      	cmp	r0, #0
  2ecbcc:	d001      	beq.n	2ecbd2 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD1Ev+0x22>
  2ecbce:	f794 fc23 	bl	281418 <_ZdaPv>
  2ecbd2:	1c20      	adds	r0, r4, #0
  2ecbd4:	bd10      	pop	{r4, pc}
  2ecbd6:	46c0      	nop			(mov r8, r8)
  2ecbd8:	00386fcc 	.word	0x00386fcc
  2ecbdc:	00000a60 	.word	0x00000a60
  2ecbe0:	00002edc 	.word	0x00002edc
