/* _ZN14ScriptCommands19StoryWaitCheckpointD1Ev
 * ScriptCommands::StoryWaitCheckpoint::~StoryWaitCheckpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46698
 * Address: 0x002f1141  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46698
 * Status: analysis listing
 */

002f1140 <_ZN14ScriptCommands19StoryWaitCheckpointD1Ev>:
  2f1140:	b510      	push	{r4, lr}
  2f1142:	4b09      	ldr	r3, [pc, #36]	(2f1168 <_ZN14ScriptCommands19StoryWaitCheckpointD1Ev+0x28>)
  2f1144:	4a09      	ldr	r2, [pc, #36]	(2f116c <_ZN14ScriptCommands19StoryWaitCheckpointD1Ev+0x2c>)
  2f1146:	1c04      	adds	r4, r0, #0
  2f1148:	447b      	add	r3, pc
  2f114a:	589a      	ldr	r2, [r3, r2]
  2f114c:	3208      	adds	r2, #8
  2f114e:	6002      	str	r2, [r0, #0]
  2f1150:	4a07      	ldr	r2, [pc, #28]	(2f1170 <_ZN14ScriptCommands19StoryWaitCheckpointD1Ev+0x30>)
  2f1152:	589a      	ldr	r2, [r3, r2]
  2f1154:	3208      	adds	r2, #8
  2f1156:	6082      	str	r2, [r0, #8]
  2f1158:	6940      	ldr	r0, [r0, #20]
  2f115a:	2800      	cmp	r0, #0
  2f115c:	d001      	beq.n	2f1162 <_ZN14ScriptCommands19StoryWaitCheckpointD1Ev+0x22>
  2f115e:	f790 f95b 	bl	281418 <_ZdaPv>
  2f1162:	1c20      	adds	r0, r4, #0
  2f1164:	bd10      	pop	{r4, pc}
  2f1166:	46c0      	nop			(mov r8, r8)
  2f1168:	00382a3c 	.word	0x00382a3c
  2f116c:	00000b74 	.word	0x00000b74
  2f1170:	00001d4c 	.word	0x00001d4c
