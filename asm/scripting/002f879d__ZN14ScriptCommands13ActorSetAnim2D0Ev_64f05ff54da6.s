/* _ZN14ScriptCommands13ActorSetAnim2D0Ev
 * ScriptCommands::ActorSetAnim2::~ActorSetAnim2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72005
 * Address: 0x002f879d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72005
 * Status: analysis listing
 */

002f879c <_ZN14ScriptCommands13ActorSetAnim2D0Ev>:
  2f879c:	b510      	push	{r4, lr}
  2f879e:	4b0a      	ldr	r3, [pc, #40]	(2f87c8 <_ZN14ScriptCommands13ActorSetAnim2D0Ev+0x2c>)
  2f87a0:	4a0a      	ldr	r2, [pc, #40]	(2f87cc <_ZN14ScriptCommands13ActorSetAnim2D0Ev+0x30>)
  2f87a2:	1c04      	adds	r4, r0, #0
  2f87a4:	447b      	add	r3, pc
  2f87a6:	589a      	ldr	r2, [r3, r2]
  2f87a8:	3208      	adds	r2, #8
  2f87aa:	6002      	str	r2, [r0, #0]
  2f87ac:	4a08      	ldr	r2, [pc, #32]	(2f87d0 <_ZN14ScriptCommands13ActorSetAnim2D0Ev+0x34>)
  2f87ae:	589a      	ldr	r2, [r3, r2]
  2f87b0:	3208      	adds	r2, #8
  2f87b2:	6082      	str	r2, [r0, #8]
  2f87b4:	69c0      	ldr	r0, [r0, #28]
  2f87b6:	2800      	cmp	r0, #0
  2f87b8:	d001      	beq.n	2f87be <_ZN14ScriptCommands13ActorSetAnim2D0Ev+0x22>
  2f87ba:	f788 fe2d 	bl	281418 <_ZdaPv>
  2f87be:	1c20      	adds	r0, r4, #0
  2f87c0:	f788 fe30 	bl	281424 <_ZdlPv>
  2f87c4:	1c20      	adds	r0, r4, #0
  2f87c6:	bd10      	pop	{r4, pc}
  2f87c8:	0037b3e0 	.word	0x0037b3e0
  2f87cc:	00002e8c 	.word	0x00002e8c
  2f87d0:	00002c40 	.word	0x00002c40
