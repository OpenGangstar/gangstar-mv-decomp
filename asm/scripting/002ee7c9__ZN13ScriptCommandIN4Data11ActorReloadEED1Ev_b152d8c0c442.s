/* _ZN13ScriptCommandIN4Data11ActorReloadEED1Ev
 * ScriptCommand<Data::ActorReload>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70099
 * Address: 0x002ee7c9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70099
 * Status: analysis listing
 */

002ee7c8 <_ZN13ScriptCommandIN4Data11ActorReloadEED1Ev>:
  2ee7c8:	b510      	push	{r4, lr}
  2ee7ca:	4b09      	ldr	r3, [pc, #36]	(2ee7f0 <_ZN13ScriptCommandIN4Data11ActorReloadEED1Ev+0x28>)
  2ee7cc:	4a09      	ldr	r2, [pc, #36]	(2ee7f4 <_ZN13ScriptCommandIN4Data11ActorReloadEED1Ev+0x2c>)
  2ee7ce:	1c04      	adds	r4, r0, #0
  2ee7d0:	447b      	add	r3, pc
  2ee7d2:	589a      	ldr	r2, [r3, r2]
  2ee7d4:	3208      	adds	r2, #8
  2ee7d6:	6002      	str	r2, [r0, #0]
  2ee7d8:	4a07      	ldr	r2, [pc, #28]	(2ee7f8 <_ZN13ScriptCommandIN4Data11ActorReloadEED1Ev+0x30>)
  2ee7da:	589a      	ldr	r2, [r3, r2]
  2ee7dc:	3208      	adds	r2, #8
  2ee7de:	6082      	str	r2, [r0, #8]
  2ee7e0:	6940      	ldr	r0, [r0, #20]
  2ee7e2:	2800      	cmp	r0, #0
  2ee7e4:	d001      	beq.n	2ee7ea <_ZN13ScriptCommandIN4Data11ActorReloadEED1Ev+0x22>
  2ee7e6:	f792 fe17 	bl	281418 <_ZdaPv>
  2ee7ea:	1c20      	adds	r0, r4, #0
  2ee7ec:	bd10      	pop	{r4, pc}
  2ee7ee:	46c0      	nop			(mov r8, r8)
  2ee7f0:	003853b4 	.word	0x003853b4
  2ee7f4:	00001af0 	.word	0x00001af0
  2ee7f8:	00002780 	.word	0x00002780
