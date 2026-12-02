/* _ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED1Ev
 * ScriptCommand<Data::ActorMeleeFlinch>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71092
 * Address: 0x002ee431  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71092
 * Status: analysis listing
 */

002ee430 <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED1Ev>:
  2ee430:	b510      	push	{r4, lr}
  2ee432:	4b09      	ldr	r3, [pc, #36]	(2ee458 <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED1Ev+0x28>)
  2ee434:	4a09      	ldr	r2, [pc, #36]	(2ee45c <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED1Ev+0x2c>)
  2ee436:	1c04      	adds	r4, r0, #0
  2ee438:	447b      	add	r3, pc
  2ee43a:	589a      	ldr	r2, [r3, r2]
  2ee43c:	3208      	adds	r2, #8
  2ee43e:	6002      	str	r2, [r0, #0]
  2ee440:	4a07      	ldr	r2, [pc, #28]	(2ee460 <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED1Ev+0x30>)
  2ee442:	589a      	ldr	r2, [r3, r2]
  2ee444:	3208      	adds	r2, #8
  2ee446:	6082      	str	r2, [r0, #8]
  2ee448:	6940      	ldr	r0, [r0, #20]
  2ee44a:	2800      	cmp	r0, #0
  2ee44c:	d001      	beq.n	2ee452 <_ZN13ScriptCommandIN4Data16ActorMeleeFlinchEED1Ev+0x22>
  2ee44e:	f792 ffe3 	bl	281418 <_ZdaPv>
  2ee452:	1c20      	adds	r0, r4, #0
  2ee454:	bd10      	pop	{r4, pc}
  2ee456:	46c0      	nop			(mov r8, r8)
  2ee458:	0038574c 	.word	0x0038574c
  2ee45c:	00002be8 	.word	0x00002be8
  2ee460:	00000884 	.word	0x00000884
