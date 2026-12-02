/* _ZN13ScriptCommandIN4Data13ActorSetAnim2EED1Ev
 * ScriptCommand<Data::ActorSetAnim2>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60078
 * Address: 0x002ed649  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60078
 * Status: analysis listing
 */

002ed648 <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED1Ev>:
  2ed648:	b510      	push	{r4, lr}
  2ed64a:	4b09      	ldr	r3, [pc, #36]	(2ed670 <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED1Ev+0x28>)
  2ed64c:	4a09      	ldr	r2, [pc, #36]	(2ed674 <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED1Ev+0x2c>)
  2ed64e:	1c04      	adds	r4, r0, #0
  2ed650:	447b      	add	r3, pc
  2ed652:	589a      	ldr	r2, [r3, r2]
  2ed654:	3208      	adds	r2, #8
  2ed656:	6002      	str	r2, [r0, #0]
  2ed658:	4a07      	ldr	r2, [pc, #28]	(2ed678 <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED1Ev+0x30>)
  2ed65a:	589a      	ldr	r2, [r3, r2]
  2ed65c:	3208      	adds	r2, #8
  2ed65e:	6082      	str	r2, [r0, #8]
  2ed660:	69c0      	ldr	r0, [r0, #28]
  2ed662:	2800      	cmp	r0, #0
  2ed664:	d001      	beq.n	2ed66a <_ZN13ScriptCommandIN4Data13ActorSetAnim2EED1Ev+0x22>
  2ed666:	f793 fed7 	bl	281418 <_ZdaPv>
  2ed66a:	1c20      	adds	r0, r4, #0
  2ed66c:	bd10      	pop	{r4, pc}
  2ed66e:	46c0      	nop			(mov r8, r8)
  2ed670:	00386534 	.word	0x00386534
  2ed674:	00002e8c 	.word	0x00002e8c
  2ed678:	00002c40 	.word	0x00002c40
