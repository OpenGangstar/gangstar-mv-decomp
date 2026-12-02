/* _ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED0Ev
 * ScriptCommand<Data::ActorSteerTowardDeepWater>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57512
 * Address: 0x002f7749  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57512
 * Status: analysis listing
 */

002f7748 <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED0Ev>:
  2f7748:	b510      	push	{r4, lr}
  2f774a:	4b0a      	ldr	r3, [pc, #40]	(2f7774 <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED0Ev+0x2c>)
  2f774c:	4a0a      	ldr	r2, [pc, #40]	(2f7778 <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED0Ev+0x30>)
  2f774e:	1c04      	adds	r4, r0, #0
  2f7750:	447b      	add	r3, pc
  2f7752:	589a      	ldr	r2, [r3, r2]
  2f7754:	3208      	adds	r2, #8
  2f7756:	6002      	str	r2, [r0, #0]
  2f7758:	4a08      	ldr	r2, [pc, #32]	(2f777c <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED0Ev+0x34>)
  2f775a:	589a      	ldr	r2, [r3, r2]
  2f775c:	3208      	adds	r2, #8
  2f775e:	6082      	str	r2, [r0, #8]
  2f7760:	6940      	ldr	r0, [r0, #20]
  2f7762:	2800      	cmp	r0, #0
  2f7764:	d001      	beq.n	2f776a <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED0Ev+0x22>
  2f7766:	f789 fe57 	bl	281418 <_ZdaPv>
  2f776a:	1c20      	adds	r0, r4, #0
  2f776c:	f789 fe5a 	bl	281424 <_ZdlPv>
  2f7770:	1c20      	adds	r0, r4, #0
  2f7772:	bd10      	pop	{r4, pc}
  2f7774:	0037c434 	.word	0x0037c434
  2f7778:	00000a60 	.word	0x00000a60
  2f777c:	00002edc 	.word	0x00002edc
