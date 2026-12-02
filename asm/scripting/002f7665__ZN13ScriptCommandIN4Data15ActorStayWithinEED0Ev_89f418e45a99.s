/* _ZN13ScriptCommandIN4Data15ActorStayWithinEED0Ev
 * ScriptCommand<Data::ActorStayWithin>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65776
 * Address: 0x002f7665  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65776
 * Status: analysis listing
 */

002f7664 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED0Ev>:
  2f7664:	b510      	push	{r4, lr}
  2f7666:	4b0a      	ldr	r3, [pc, #40]	(2f7690 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED0Ev+0x2c>)
  2f7668:	4a0a      	ldr	r2, [pc, #40]	(2f7694 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED0Ev+0x30>)
  2f766a:	1c04      	adds	r4, r0, #0
  2f766c:	447b      	add	r3, pc
  2f766e:	589a      	ldr	r2, [r3, r2]
  2f7670:	3208      	adds	r2, #8
  2f7672:	6002      	str	r2, [r0, #0]
  2f7674:	4a08      	ldr	r2, [pc, #32]	(2f7698 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED0Ev+0x34>)
  2f7676:	589a      	ldr	r2, [r3, r2]
  2f7678:	3208      	adds	r2, #8
  2f767a:	6082      	str	r2, [r0, #8]
  2f767c:	69c0      	ldr	r0, [r0, #28]
  2f767e:	2800      	cmp	r0, #0
  2f7680:	d001      	beq.n	2f7686 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED0Ev+0x22>
  2f7682:	f789 fec9 	bl	281418 <_ZdaPv>
  2f7686:	1c20      	adds	r0, r4, #0
  2f7688:	f789 fecc 	bl	281424 <_ZdlPv>
  2f768c:	1c20      	adds	r0, r4, #0
  2f768e:	bd10      	pop	{r4, pc}
  2f7690:	0037c518 	.word	0x0037c518
  2f7694:	00000b04 	.word	0x00000b04
  2f7698:	0000289c 	.word	0x0000289c
