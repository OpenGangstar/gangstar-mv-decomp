/* _ZN14ScriptCommands6Dialog15computeTextTimeEi
 * ScriptCommands::Dialog::computeTextTime(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56212
 * Address: 0x002f3705  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56212
 * Status: analysis listing
 */

002f3704 <_ZN14ScriptCommands6Dialog15computeTextTimeEi>:
  2f3704:	b570      	push	{r4, r5, r6, lr}
  2f3706:	1c0d      	adds	r5, r1, #0
  2f3708:	1c04      	adds	r4, r0, #0
  2f370a:	f78e fe7d 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f370e:	4b05      	ldr	r3, [pc, #20]	(2f3724 <_ZN14ScriptCommands6Dialog15computeTextTimeEi+0x20>)
  2f3710:	1c29      	adds	r1, r5, #0
  2f3712:	58c0      	ldr	r0, [r0, r3]
  2f3714:	f073 f92c 	bl	366970 <_ZNK13StringManager9getStringEi>
  2f3718:	f78a eeba 	blx	27e490 <_stack+0x1fe490>
  2f371c:	2332      	movs	r3, #50
  2f371e:	4358      	muls	r0, r3
  2f3720:	63a0      	str	r0, [r4, #56]
  2f3722:	bd70      	pop	{r4, r5, r6, pc}
  2f3724:	000179e0 	.word	0x000179e0
