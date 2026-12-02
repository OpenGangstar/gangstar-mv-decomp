/* _ZN14ScriptCommands13ActorSetAnim2D1Ev
 * ScriptCommands::ActorSetAnim2::~ActorSetAnim2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53628
 * Address: 0x002ed601  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53628
 * Status: analysis listing
 */

002ed600 <_ZN14ScriptCommands13ActorSetAnim2D1Ev>:
  2ed600:	b510      	push	{r4, lr}
  2ed602:	4b09      	ldr	r3, [pc, #36]	(2ed628 <_ZN14ScriptCommands13ActorSetAnim2D1Ev+0x28>)
  2ed604:	4a09      	ldr	r2, [pc, #36]	(2ed62c <_ZN14ScriptCommands13ActorSetAnim2D1Ev+0x2c>)
  2ed606:	1c04      	adds	r4, r0, #0
  2ed608:	447b      	add	r3, pc
  2ed60a:	589a      	ldr	r2, [r3, r2]
  2ed60c:	3208      	adds	r2, #8
  2ed60e:	6002      	str	r2, [r0, #0]
  2ed610:	4a07      	ldr	r2, [pc, #28]	(2ed630 <_ZN14ScriptCommands13ActorSetAnim2D1Ev+0x30>)
  2ed612:	589a      	ldr	r2, [r3, r2]
  2ed614:	3208      	adds	r2, #8
  2ed616:	6082      	str	r2, [r0, #8]
  2ed618:	69c0      	ldr	r0, [r0, #28]
  2ed61a:	2800      	cmp	r0, #0
  2ed61c:	d001      	beq.n	2ed622 <_ZN14ScriptCommands13ActorSetAnim2D1Ev+0x22>
  2ed61e:	f793 fefb 	bl	281418 <_ZdaPv>
  2ed622:	1c20      	adds	r0, r4, #0
  2ed624:	bd10      	pop	{r4, pc}
  2ed626:	46c0      	nop			(mov r8, r8)
  2ed628:	0038657c 	.word	0x0038657c
  2ed62c:	00002e8c 	.word	0x00002e8c
  2ed630:	00002c40 	.word	0x00002c40
