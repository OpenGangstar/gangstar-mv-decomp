/* _ZN14ScriptCommands14StoryWaitPhotoD0Ev
 * ScriptCommands::StoryWaitPhoto::~StoryWaitPhoto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64356
 * Address: 0x002f8161  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64356
 * Status: analysis listing
 */

002f8160 <_ZN14ScriptCommands14StoryWaitPhotoD0Ev>:
  2f8160:	b510      	push	{r4, lr}
  2f8162:	4b0a      	ldr	r3, [pc, #40]	(2f818c <_ZN14ScriptCommands14StoryWaitPhotoD0Ev+0x2c>)
  2f8164:	4a0a      	ldr	r2, [pc, #40]	(2f8190 <_ZN14ScriptCommands14StoryWaitPhotoD0Ev+0x30>)
  2f8166:	1c04      	adds	r4, r0, #0
  2f8168:	447b      	add	r3, pc
  2f816a:	589a      	ldr	r2, [r3, r2]
  2f816c:	3208      	adds	r2, #8
  2f816e:	6002      	str	r2, [r0, #0]
  2f8170:	4a08      	ldr	r2, [pc, #32]	(2f8194 <_ZN14ScriptCommands14StoryWaitPhotoD0Ev+0x34>)
  2f8172:	589a      	ldr	r2, [r3, r2]
  2f8174:	3208      	adds	r2, #8
  2f8176:	6082      	str	r2, [r0, #8]
  2f8178:	6940      	ldr	r0, [r0, #20]
  2f817a:	2800      	cmp	r0, #0
  2f817c:	d001      	beq.n	2f8182 <_ZN14ScriptCommands14StoryWaitPhotoD0Ev+0x22>
  2f817e:	f789 f94b 	bl	281418 <_ZdaPv>
  2f8182:	1c20      	adds	r0, r4, #0
  2f8184:	f789 f94e 	bl	281424 <_ZdlPv>
  2f8188:	1c20      	adds	r0, r4, #0
  2f818a:	bd10      	pop	{r4, pc}
  2f818c:	0037ba1c 	.word	0x0037ba1c
  2f8190:	00002ef0 	.word	0x00002ef0
  2f8194:	00000cc4 	.word	0x00000cc4
