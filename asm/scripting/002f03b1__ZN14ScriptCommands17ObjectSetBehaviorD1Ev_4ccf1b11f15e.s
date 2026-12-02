/* _ZN14ScriptCommands17ObjectSetBehaviorD1Ev
 * ScriptCommands::ObjectSetBehavior::~ObjectSetBehavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61687
 * Address: 0x002f03b1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61687
 * Status: analysis listing
 */

002f03b0 <_ZN14ScriptCommands17ObjectSetBehaviorD1Ev>:
  2f03b0:	b510      	push	{r4, lr}
  2f03b2:	4b09      	ldr	r3, [pc, #36]	(2f03d8 <_ZN14ScriptCommands17ObjectSetBehaviorD1Ev+0x28>)
  2f03b4:	4a09      	ldr	r2, [pc, #36]	(2f03dc <_ZN14ScriptCommands17ObjectSetBehaviorD1Ev+0x2c>)
  2f03b6:	1c04      	adds	r4, r0, #0
  2f03b8:	447b      	add	r3, pc
  2f03ba:	589a      	ldr	r2, [r3, r2]
  2f03bc:	3208      	adds	r2, #8
  2f03be:	6002      	str	r2, [r0, #0]
  2f03c0:	4a07      	ldr	r2, [pc, #28]	(2f03e0 <_ZN14ScriptCommands17ObjectSetBehaviorD1Ev+0x30>)
  2f03c2:	589a      	ldr	r2, [r3, r2]
  2f03c4:	3208      	adds	r2, #8
  2f03c6:	6082      	str	r2, [r0, #8]
  2f03c8:	6980      	ldr	r0, [r0, #24]
  2f03ca:	2800      	cmp	r0, #0
  2f03cc:	d001      	beq.n	2f03d2 <_ZN14ScriptCommands17ObjectSetBehaviorD1Ev+0x22>
  2f03ce:	f791 f823 	bl	281418 <_ZdaPv>
  2f03d2:	1c20      	adds	r0, r4, #0
  2f03d4:	bd10      	pop	{r4, pc}
  2f03d6:	46c0      	nop			(mov r8, r8)
  2f03d8:	003837cc 	.word	0x003837cc
  2f03dc:	00001764 	.word	0x00001764
  2f03e0:	00001a2c 	.word	0x00001a2c
