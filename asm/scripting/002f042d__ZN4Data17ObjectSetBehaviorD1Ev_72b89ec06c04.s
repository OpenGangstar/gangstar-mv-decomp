/* _ZN4Data17ObjectSetBehaviorD1Ev
 * Data::ObjectSetBehavior::~ObjectSetBehavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68257
 * Address: 0x002f042d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetBehavior
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68257
 * Status: analysis listing
 */

002f042c <_ZN4Data17ObjectSetBehaviorD1Ev>:
  2f042c:	b510      	push	{r4, lr}
  2f042e:	4b07      	ldr	r3, [pc, #28]	(2f044c <_ZN4Data17ObjectSetBehaviorD1Ev+0x20>)
  2f0430:	4a07      	ldr	r2, [pc, #28]	(2f0450 <_ZN4Data17ObjectSetBehaviorD1Ev+0x24>)
  2f0432:	1c04      	adds	r4, r0, #0
  2f0434:	447b      	add	r3, pc
  2f0436:	589a      	ldr	r2, [r3, r2]
  2f0438:	3208      	adds	r2, #8
  2f043a:	6002      	str	r2, [r0, #0]
  2f043c:	6900      	ldr	r0, [r0, #16]
  2f043e:	2800      	cmp	r0, #0
  2f0440:	d001      	beq.n	2f0446 <_ZN4Data17ObjectSetBehaviorD1Ev+0x1a>
  2f0442:	f790 ffe9 	bl	281418 <_ZdaPv>
  2f0446:	1c20      	adds	r0, r4, #0
  2f0448:	bd10      	pop	{r4, pc}
  2f044a:	46c0      	nop			(mov r8, r8)
  2f044c:	00383750 	.word	0x00383750
  2f0450:	00001a2c 	.word	0x00001a2c
