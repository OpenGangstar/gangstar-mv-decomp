/* _ZN14ScriptCommands12ObjectMoveToD1Ev
 * ScriptCommands::ObjectMoveTo::~ObjectMoveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59716
 * Address: 0x002f0251  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59716
 * Status: analysis listing
 */

002f0250 <_ZN14ScriptCommands12ObjectMoveToD1Ev>:
  2f0250:	b510      	push	{r4, lr}
  2f0252:	4b07      	ldr	r3, [pc, #28]	(2f0270 <_ZN14ScriptCommands12ObjectMoveToD1Ev+0x20>)
  2f0254:	4a07      	ldr	r2, [pc, #28]	(2f0274 <_ZN14ScriptCommands12ObjectMoveToD1Ev+0x24>)
  2f0256:	1c04      	adds	r4, r0, #0
  2f0258:	447b      	add	r3, pc
  2f025a:	589a      	ldr	r2, [r3, r2]
  2f025c:	1c13      	adds	r3, r2, #0
  2f025e:	3308      	adds	r3, #8
  2f0260:	323c      	adds	r2, #60
  2f0262:	6003      	str	r3, [r0, #0]
  2f0264:	6082      	str	r2, [r0, #8]
  2f0266:	3008      	adds	r0, #8
  2f0268:	f7ff ffd0 	bl	2f020c <_ZN4Data12ObjectMoveToD2Ev>
  2f026c:	1c20      	adds	r0, r4, #0
  2f026e:	bd10      	pop	{r4, pc}
  2f0270:	0038392c 	.word	0x0038392c
  2f0274:	000007d4 	.word	0x000007d4
