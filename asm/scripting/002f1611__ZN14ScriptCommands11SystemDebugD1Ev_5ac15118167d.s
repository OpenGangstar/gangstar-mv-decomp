/* _ZN14ScriptCommands11SystemDebugD1Ev
 * ScriptCommands::SystemDebug::~SystemDebug()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68510
 * Address: 0x002f1611  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68510
 * Status: analysis listing
 */

002f1610 <_ZN14ScriptCommands11SystemDebugD1Ev>:
  2f1610:	b510      	push	{r4, lr}
  2f1612:	4b09      	ldr	r3, [pc, #36]	(2f1638 <_ZN14ScriptCommands11SystemDebugD1Ev+0x28>)
  2f1614:	4a09      	ldr	r2, [pc, #36]	(2f163c <_ZN14ScriptCommands11SystemDebugD1Ev+0x2c>)
  2f1616:	1c04      	adds	r4, r0, #0
  2f1618:	447b      	add	r3, pc
  2f161a:	589a      	ldr	r2, [r3, r2]
  2f161c:	3208      	adds	r2, #8
  2f161e:	6002      	str	r2, [r0, #0]
  2f1620:	4a07      	ldr	r2, [pc, #28]	(2f1640 <_ZN14ScriptCommands11SystemDebugD1Ev+0x30>)
  2f1622:	589a      	ldr	r2, [r3, r2]
  2f1624:	3208      	adds	r2, #8
  2f1626:	6082      	str	r2, [r0, #8]
  2f1628:	6940      	ldr	r0, [r0, #20]
  2f162a:	2800      	cmp	r0, #0
  2f162c:	d001      	beq.n	2f1632 <_ZN14ScriptCommands11SystemDebugD1Ev+0x22>
  2f162e:	f78f fef3 	bl	281418 <_ZdaPv>
  2f1632:	1c20      	adds	r0, r4, #0
  2f1634:	bd10      	pop	{r4, pc}
  2f1636:	46c0      	nop			(mov r8, r8)
  2f1638:	0038256c 	.word	0x0038256c
  2f163c:	00000860 	.word	0x00000860
  2f1640:	000022ec 	.word	0x000022ec
