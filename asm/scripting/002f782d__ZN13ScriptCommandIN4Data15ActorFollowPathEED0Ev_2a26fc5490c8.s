/* _ZN13ScriptCommandIN4Data15ActorFollowPathEED0Ev
 * ScriptCommand<Data::ActorFollowPath>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66084
 * Address: 0x002f782d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66084
 * Status: analysis listing
 */

002f782c <_ZN13ScriptCommandIN4Data15ActorFollowPathEED0Ev>:
  2f782c:	b510      	push	{r4, lr}
  2f782e:	4b0a      	ldr	r3, [pc, #40]	(2f7858 <_ZN13ScriptCommandIN4Data15ActorFollowPathEED0Ev+0x2c>)
  2f7830:	4a0a      	ldr	r2, [pc, #40]	(2f785c <_ZN13ScriptCommandIN4Data15ActorFollowPathEED0Ev+0x30>)
  2f7832:	1c04      	adds	r4, r0, #0
  2f7834:	447b      	add	r3, pc
  2f7836:	589a      	ldr	r2, [r3, r2]
  2f7838:	3208      	adds	r2, #8
  2f783a:	6002      	str	r2, [r0, #0]
  2f783c:	4a08      	ldr	r2, [pc, #32]	(2f7860 <_ZN13ScriptCommandIN4Data15ActorFollowPathEED0Ev+0x34>)
  2f783e:	589a      	ldr	r2, [r3, r2]
  2f7840:	3208      	adds	r2, #8
  2f7842:	6082      	str	r2, [r0, #8]
  2f7844:	6940      	ldr	r0, [r0, #20]
  2f7846:	2800      	cmp	r0, #0
  2f7848:	d001      	beq.n	2f784e <_ZN13ScriptCommandIN4Data15ActorFollowPathEED0Ev+0x22>
  2f784a:	f789 fde5 	bl	281418 <_ZdaPv>
  2f784e:	1c20      	adds	r0, r4, #0
  2f7850:	f789 fde8 	bl	281424 <_ZdlPv>
  2f7854:	1c20      	adds	r0, r4, #0
  2f7856:	bd10      	pop	{r4, pc}
  2f7858:	0037c350 	.word	0x0037c350
  2f785c:	00002734 	.word	0x00002734
  2f7860:	000024d0 	.word	0x000024d0
