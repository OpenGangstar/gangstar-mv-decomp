/* _ZN14ScriptCommands17ObjectSetBehaviorD0Ev
 * ScriptCommands::ObjectSetBehavior::~ObjectSetBehavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70130
 * Address: 0x002f840d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70130
 * Status: analysis listing
 */

002f840c <_ZN14ScriptCommands17ObjectSetBehaviorD0Ev>:
  2f840c:	b510      	push	{r4, lr}
  2f840e:	4b0a      	ldr	r3, [pc, #40]	(2f8438 <_ZN14ScriptCommands17ObjectSetBehaviorD0Ev+0x2c>)
  2f8410:	4a0a      	ldr	r2, [pc, #40]	(2f843c <_ZN14ScriptCommands17ObjectSetBehaviorD0Ev+0x30>)
  2f8412:	1c04      	adds	r4, r0, #0
  2f8414:	447b      	add	r3, pc
  2f8416:	589a      	ldr	r2, [r3, r2]
  2f8418:	3208      	adds	r2, #8
  2f841a:	6002      	str	r2, [r0, #0]
  2f841c:	4a08      	ldr	r2, [pc, #32]	(2f8440 <_ZN14ScriptCommands17ObjectSetBehaviorD0Ev+0x34>)
  2f841e:	589a      	ldr	r2, [r3, r2]
  2f8420:	3208      	adds	r2, #8
  2f8422:	6082      	str	r2, [r0, #8]
  2f8424:	6980      	ldr	r0, [r0, #24]
  2f8426:	2800      	cmp	r0, #0
  2f8428:	d001      	beq.n	2f842e <_ZN14ScriptCommands17ObjectSetBehaviorD0Ev+0x22>
  2f842a:	f788 fff5 	bl	281418 <_ZdaPv>
  2f842e:	1c20      	adds	r0, r4, #0
  2f8430:	f788 fff8 	bl	281424 <_ZdlPv>
  2f8434:	1c20      	adds	r0, r4, #0
  2f8436:	bd10      	pop	{r4, pc}
  2f8438:	0037b770 	.word	0x0037b770
  2f843c:	00001764 	.word	0x00001764
  2f8440:	00001a2c 	.word	0x00001a2c
