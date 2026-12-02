/* _ZN13ScriptCommandIN4Data11ActorReloadEED0Ev
 * ScriptCommand<Data::ActorReload>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71019
 * Address: 0x002f665d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71019
 * Status: analysis listing
 */

002f665c <_ZN13ScriptCommandIN4Data11ActorReloadEED0Ev>:
  2f665c:	b510      	push	{r4, lr}
  2f665e:	4b0a      	ldr	r3, [pc, #40]	(2f6688 <_ZN13ScriptCommandIN4Data11ActorReloadEED0Ev+0x2c>)
  2f6660:	4a0a      	ldr	r2, [pc, #40]	(2f668c <_ZN13ScriptCommandIN4Data11ActorReloadEED0Ev+0x30>)
  2f6662:	1c04      	adds	r4, r0, #0
  2f6664:	447b      	add	r3, pc
  2f6666:	589a      	ldr	r2, [r3, r2]
  2f6668:	3208      	adds	r2, #8
  2f666a:	6002      	str	r2, [r0, #0]
  2f666c:	4a08      	ldr	r2, [pc, #32]	(2f6690 <_ZN13ScriptCommandIN4Data11ActorReloadEED0Ev+0x34>)
  2f666e:	589a      	ldr	r2, [r3, r2]
  2f6670:	3208      	adds	r2, #8
  2f6672:	6082      	str	r2, [r0, #8]
  2f6674:	6940      	ldr	r0, [r0, #20]
  2f6676:	2800      	cmp	r0, #0
  2f6678:	d001      	beq.n	2f667e <_ZN13ScriptCommandIN4Data11ActorReloadEED0Ev+0x22>
  2f667a:	f78a fecd 	bl	281418 <_ZdaPv>
  2f667e:	1c20      	adds	r0, r4, #0
  2f6680:	f78a fed0 	bl	281424 <_ZdlPv>
  2f6684:	1c20      	adds	r0, r4, #0
  2f6686:	bd10      	pop	{r4, pc}
  2f6688:	0037d520 	.word	0x0037d520
  2f668c:	00001af0 	.word	0x00001af0
  2f6690:	00002780 	.word	0x00002780
