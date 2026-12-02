/* _ZN14ScriptCommands12ActorCopStopD1Ev
 * ScriptCommands::ActorCopStop::~ActorCopStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64265
 * Address: 0x002ed171  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64265
 * Status: analysis listing
 */

002ed170 <_ZN14ScriptCommands12ActorCopStopD1Ev>:
  2ed170:	b510      	push	{r4, lr}
  2ed172:	4b09      	ldr	r3, [pc, #36]	(2ed198 <_ZN14ScriptCommands12ActorCopStopD1Ev+0x28>)
  2ed174:	4a09      	ldr	r2, [pc, #36]	(2ed19c <_ZN14ScriptCommands12ActorCopStopD1Ev+0x2c>)
  2ed176:	1c04      	adds	r4, r0, #0
  2ed178:	447b      	add	r3, pc
  2ed17a:	589a      	ldr	r2, [r3, r2]
  2ed17c:	3208      	adds	r2, #8
  2ed17e:	6002      	str	r2, [r0, #0]
  2ed180:	4a07      	ldr	r2, [pc, #28]	(2ed1a0 <_ZN14ScriptCommands12ActorCopStopD1Ev+0x30>)
  2ed182:	589a      	ldr	r2, [r3, r2]
  2ed184:	3208      	adds	r2, #8
  2ed186:	6082      	str	r2, [r0, #8]
  2ed188:	6940      	ldr	r0, [r0, #20]
  2ed18a:	2800      	cmp	r0, #0
  2ed18c:	d001      	beq.n	2ed192 <_ZN14ScriptCommands12ActorCopStopD1Ev+0x22>
  2ed18e:	f794 f943 	bl	281418 <_ZdaPv>
  2ed192:	1c20      	adds	r0, r4, #0
  2ed194:	bd10      	pop	{r4, pc}
  2ed196:	46c0      	nop			(mov r8, r8)
  2ed198:	00386a0c 	.word	0x00386a0c
  2ed19c:	00001b50 	.word	0x00001b50
  2ed1a0:	00002ce0 	.word	0x00002ce0
