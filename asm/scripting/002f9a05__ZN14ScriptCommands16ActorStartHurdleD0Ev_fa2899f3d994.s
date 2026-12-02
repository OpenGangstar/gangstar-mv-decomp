/* _ZN14ScriptCommands16ActorStartHurdleD0Ev
 * ScriptCommands::ActorStartHurdle::~ActorStartHurdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55684
 * Address: 0x002f9a05  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55684
 * Status: analysis listing
 */

002f9a04 <_ZN14ScriptCommands16ActorStartHurdleD0Ev>:
  2f9a04:	b510      	push	{r4, lr}
  2f9a06:	4b0a      	ldr	r3, [pc, #40]	(2f9a30 <_ZN14ScriptCommands16ActorStartHurdleD0Ev+0x2c>)
  2f9a08:	4a0a      	ldr	r2, [pc, #40]	(2f9a34 <_ZN14ScriptCommands16ActorStartHurdleD0Ev+0x30>)
  2f9a0a:	1c04      	adds	r4, r0, #0
  2f9a0c:	447b      	add	r3, pc
  2f9a0e:	589a      	ldr	r2, [r3, r2]
  2f9a10:	3208      	adds	r2, #8
  2f9a12:	6002      	str	r2, [r0, #0]
  2f9a14:	4a08      	ldr	r2, [pc, #32]	(2f9a38 <_ZN14ScriptCommands16ActorStartHurdleD0Ev+0x34>)
  2f9a16:	589a      	ldr	r2, [r3, r2]
  2f9a18:	3208      	adds	r2, #8
  2f9a1a:	6082      	str	r2, [r0, #8]
  2f9a1c:	6940      	ldr	r0, [r0, #20]
  2f9a1e:	2800      	cmp	r0, #0
  2f9a20:	d001      	beq.n	2f9a26 <_ZN14ScriptCommands16ActorStartHurdleD0Ev+0x22>
  2f9a22:	f787 fcf9 	bl	281418 <_ZdaPv>
  2f9a26:	1c20      	adds	r0, r4, #0
  2f9a28:	f787 fcfc 	bl	281424 <_ZdlPv>
  2f9a2c:	1c20      	adds	r0, r4, #0
  2f9a2e:	bd10      	pop	{r4, pc}
  2f9a30:	0037a178 	.word	0x0037a178
  2f9a34:	00002028 	.word	0x00002028
  2f9a38:	00001520 	.word	0x00001520
