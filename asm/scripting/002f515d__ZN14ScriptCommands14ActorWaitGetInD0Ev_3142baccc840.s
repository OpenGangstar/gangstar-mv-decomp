/* _ZN14ScriptCommands14ActorWaitGetInD0Ev
 * ScriptCommands::ActorWaitGetIn::~ActorWaitGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69267
 * Address: 0x002f515d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69267
 * Status: analysis listing
 */

002f515c <_ZN14ScriptCommands14ActorWaitGetInD0Ev>:
  2f515c:	b510      	push	{r4, lr}
  2f515e:	4b09      	ldr	r3, [pc, #36]	(2f5184 <_ZN14ScriptCommands14ActorWaitGetInD0Ev+0x28>)
  2f5160:	4a09      	ldr	r2, [pc, #36]	(2f5188 <_ZN14ScriptCommands14ActorWaitGetInD0Ev+0x2c>)
  2f5162:	1c04      	adds	r4, r0, #0
  2f5164:	447b      	add	r3, pc
  2f5166:	589a      	ldr	r2, [r3, r2]
  2f5168:	1c13      	adds	r3, r2, #0
  2f516a:	3308      	adds	r3, #8
  2f516c:	323c      	adds	r2, #60
  2f516e:	6003      	str	r3, [r0, #0]
  2f5170:	6082      	str	r2, [r0, #8]
  2f5172:	3008      	adds	r0, #8
  2f5174:	f7fa f85e 	bl	2ef234 <_ZN4Data14ActorWaitGetInD2Ev>
  2f5178:	1c20      	adds	r0, r4, #0
  2f517a:	f78c f953 	bl	281424 <_ZdlPv>
  2f517e:	1c20      	adds	r0, r4, #0
  2f5180:	bd10      	pop	{r4, pc}
  2f5182:	46c0      	nop			(mov r8, r8)
  2f5184:	0037ea20 	.word	0x0037ea20
  2f5188:	00001e40 	.word	0x00001e40
