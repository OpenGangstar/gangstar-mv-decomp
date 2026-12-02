/* _ZN14ScriptCommands11ActorGetOutD1Ev
 * ScriptCommands::ActorGetOut::~ActorGetOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47882
 * Address: 0x002ec8b1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47882
 * Status: analysis listing
 */

002ec8b0 <_ZN14ScriptCommands11ActorGetOutD1Ev>:
  2ec8b0:	b510      	push	{r4, lr}
  2ec8b2:	4b09      	ldr	r3, [pc, #36]	(2ec8d8 <_ZN14ScriptCommands11ActorGetOutD1Ev+0x28>)
  2ec8b4:	4a09      	ldr	r2, [pc, #36]	(2ec8dc <_ZN14ScriptCommands11ActorGetOutD1Ev+0x2c>)
  2ec8b6:	1c04      	adds	r4, r0, #0
  2ec8b8:	447b      	add	r3, pc
  2ec8ba:	589a      	ldr	r2, [r3, r2]
  2ec8bc:	3208      	adds	r2, #8
  2ec8be:	6002      	str	r2, [r0, #0]
  2ec8c0:	4a07      	ldr	r2, [pc, #28]	(2ec8e0 <_ZN14ScriptCommands11ActorGetOutD1Ev+0x30>)
  2ec8c2:	589a      	ldr	r2, [r3, r2]
  2ec8c4:	3208      	adds	r2, #8
  2ec8c6:	6082      	str	r2, [r0, #8]
  2ec8c8:	6980      	ldr	r0, [r0, #24]
  2ec8ca:	2800      	cmp	r0, #0
  2ec8cc:	d001      	beq.n	2ec8d2 <_ZN14ScriptCommands11ActorGetOutD1Ev+0x22>
  2ec8ce:	f794 fda3 	bl	281418 <_ZdaPv>
  2ec8d2:	1c20      	adds	r0, r4, #0
  2ec8d4:	bd10      	pop	{r4, pc}
  2ec8d6:	46c0      	nop			(mov r8, r8)
  2ec8d8:	003872cc 	.word	0x003872cc
  2ec8dc:	00001098 	.word	0x00001098
  2ec8e0:	00001ffc 	.word	0x00001ffc
