/* _ZN13ScriptCommandIN4Data14ActorSpyTargetEED0Ev
 * ScriptCommand<Data::ActorSpyTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56052
 * Address: 0x002f7619  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56052
 * Status: analysis listing
 */

002f7618 <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED0Ev>:
  2f7618:	b510      	push	{r4, lr}
  2f761a:	4b0a      	ldr	r3, [pc, #40]	(2f7644 <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED0Ev+0x2c>)
  2f761c:	4a0a      	ldr	r2, [pc, #40]	(2f7648 <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED0Ev+0x30>)
  2f761e:	1c04      	adds	r4, r0, #0
  2f7620:	447b      	add	r3, pc
  2f7622:	589a      	ldr	r2, [r3, r2]
  2f7624:	3208      	adds	r2, #8
  2f7626:	6002      	str	r2, [r0, #0]
  2f7628:	4a08      	ldr	r2, [pc, #32]	(2f764c <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED0Ev+0x34>)
  2f762a:	589a      	ldr	r2, [r3, r2]
  2f762c:	3208      	adds	r2, #8
  2f762e:	6082      	str	r2, [r0, #8]
  2f7630:	69c0      	ldr	r0, [r0, #28]
  2f7632:	2800      	cmp	r0, #0
  2f7634:	d001      	beq.n	2f763a <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED0Ev+0x22>
  2f7636:	f789 feef 	bl	281418 <_ZdaPv>
  2f763a:	1c20      	adds	r0, r4, #0
  2f763c:	f789 fef2 	bl	281424 <_ZdlPv>
  2f7640:	1c20      	adds	r0, r4, #0
  2f7642:	bd10      	pop	{r4, pc}
  2f7644:	0037c564 	.word	0x0037c564
  2f7648:	00002f2c 	.word	0x00002f2c
  2f764c:	00001f00 	.word	0x00001f00
