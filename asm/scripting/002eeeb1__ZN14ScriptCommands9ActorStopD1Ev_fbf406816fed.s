/* _ZN14ScriptCommands9ActorStopD1Ev
 * ScriptCommands::ActorStop::~ActorStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58644
 * Address: 0x002eeeb1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58644
 * Status: analysis listing
 */

002eeeb0 <_ZN14ScriptCommands9ActorStopD1Ev>:
  2eeeb0:	b510      	push	{r4, lr}
  2eeeb2:	4b09      	ldr	r3, [pc, #36]	(2eeed8 <_ZN14ScriptCommands9ActorStopD1Ev+0x28>)
  2eeeb4:	4a09      	ldr	r2, [pc, #36]	(2eeedc <_ZN14ScriptCommands9ActorStopD1Ev+0x2c>)
  2eeeb6:	1c04      	adds	r4, r0, #0
  2eeeb8:	447b      	add	r3, pc
  2eeeba:	589a      	ldr	r2, [r3, r2]
  2eeebc:	3208      	adds	r2, #8
  2eeebe:	6002      	str	r2, [r0, #0]
  2eeec0:	4a07      	ldr	r2, [pc, #28]	(2eeee0 <_ZN14ScriptCommands9ActorStopD1Ev+0x30>)
  2eeec2:	589a      	ldr	r2, [r3, r2]
  2eeec4:	3208      	adds	r2, #8
  2eeec6:	6082      	str	r2, [r0, #8]
  2eeec8:	6940      	ldr	r0, [r0, #20]
  2eeeca:	2800      	cmp	r0, #0
  2eeecc:	d001      	beq.n	2eeed2 <_ZN14ScriptCommands9ActorStopD1Ev+0x22>
  2eeece:	f792 faa3 	bl	281418 <_ZdaPv>
  2eeed2:	1c20      	adds	r0, r4, #0
  2eeed4:	bd10      	pop	{r4, pc}
  2eeed6:	46c0      	nop			(mov r8, r8)
  2eeed8:	00384ccc 	.word	0x00384ccc
  2eeedc:	00002140 	.word	0x00002140
  2eeee0:	000021c4 	.word	0x000021c4
