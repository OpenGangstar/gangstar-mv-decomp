/* _ZN13ScriptCommandIN4Data9ActorSailEED0Ev
 * ScriptCommand<Data::ActorSail>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64899
 * Address: 0x002f76fd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64899
 * Status: analysis listing
 */

002f76fc <_ZN13ScriptCommandIN4Data9ActorSailEED0Ev>:
  2f76fc:	b510      	push	{r4, lr}
  2f76fe:	4b0a      	ldr	r3, [pc, #40]	(2f7728 <_ZN13ScriptCommandIN4Data9ActorSailEED0Ev+0x2c>)
  2f7700:	4a0a      	ldr	r2, [pc, #40]	(2f772c <_ZN13ScriptCommandIN4Data9ActorSailEED0Ev+0x30>)
  2f7702:	1c04      	adds	r4, r0, #0
  2f7704:	447b      	add	r3, pc
  2f7706:	589a      	ldr	r2, [r3, r2]
  2f7708:	3208      	adds	r2, #8
  2f770a:	6002      	str	r2, [r0, #0]
  2f770c:	4a08      	ldr	r2, [pc, #32]	(2f7730 <_ZN13ScriptCommandIN4Data9ActorSailEED0Ev+0x34>)
  2f770e:	589a      	ldr	r2, [r3, r2]
  2f7710:	3208      	adds	r2, #8
  2f7712:	6082      	str	r2, [r0, #8]
  2f7714:	6940      	ldr	r0, [r0, #20]
  2f7716:	2800      	cmp	r0, #0
  2f7718:	d001      	beq.n	2f771e <_ZN13ScriptCommandIN4Data9ActorSailEED0Ev+0x22>
  2f771a:	f789 fe7d 	bl	281418 <_ZdaPv>
  2f771e:	1c20      	adds	r0, r4, #0
  2f7720:	f789 fe80 	bl	281424 <_ZdlPv>
  2f7724:	1c20      	adds	r0, r4, #0
  2f7726:	bd10      	pop	{r4, pc}
  2f7728:	0037c480 	.word	0x0037c480
  2f772c:	000019f0 	.word	0x000019f0
  2f7730:	00001fdc 	.word	0x00001fdc
