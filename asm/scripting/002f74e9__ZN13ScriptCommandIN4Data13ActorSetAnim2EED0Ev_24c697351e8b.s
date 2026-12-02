/* _ZN13ScriptCommandIN4Data13ActorSetAnim2EED0Ev
 * ScriptCommand<Data::ActorSetAnim2>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72515
 * Address: 0x002f74e9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72515
 * Status: analysis listing
 */

002f74e8 <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED0Ev>:
  2f74e8:	b510      	push	{r4, lr}
  2f74ea:	4b0a      	ldr	r3, [pc, #40]	(2f7514 <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED0Ev+0x2c>)
  2f74ec:	4a0a      	ldr	r2, [pc, #40]	(2f7518 <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED0Ev+0x30>)
  2f74ee:	1c04      	adds	r4, r0, #0
  2f74f0:	447b      	add	r3, pc
  2f74f2:	589a      	ldr	r2, [r3, r2]
  2f74f4:	3208      	adds	r2, #8
  2f74f6:	6002      	str	r2, [r0, #0]
  2f74f8:	4a08      	ldr	r2, [pc, #32]	(2f751c <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED0Ev+0x34>)
  2f74fa:	589a      	ldr	r2, [r3, r2]
  2f74fc:	3208      	adds	r2, #8
  2f74fe:	6082      	str	r2, [r0, #8]
  2f7500:	69c0      	ldr	r0, [r0, #28]
  2f7502:	2800      	cmp	r0, #0
  2f7504:	d001      	beq.n	2f750a <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED0Ev+0x22>
  2f7506:	f789 ff87 	bl	281418 <_ZdaPv>
  2f750a:	1c20      	adds	r0, r4, #0
  2f750c:	f789 ff8a 	bl	281424 <_ZdlPv>
  2f7510:	1c20      	adds	r0, r4, #0
  2f7512:	bd10      	pop	{r4, pc}
  2f7514:	0037c694 	.word	0x0037c694
  2f7518:	00002e8c 	.word	0x00002e8c
  2f751c:	00002c40 	.word	0x00002c40
