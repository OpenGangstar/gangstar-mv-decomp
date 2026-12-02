/* _ZN14ScriptCommands12SystemRandom5setupEv
 * ScriptCommands::SystemRandom::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68768
 * Address: 0x002f21b1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68768
 * Status: analysis listing
 */

002f21b0 <_ZN14ScriptCommands12SystemRandom5setupEv>:
  2f21b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f21b2:	4647      	mov	r7, r8
  2f21b4:	b480      	push	{r7}
  2f21b6:	1c04      	adds	r4, r0, #0
  2f21b8:	f78d e806 	blx	27f1c8 <_stack+0x1ff1c8>
  2f21bc:	6863      	ldr	r3, [r4, #4]
  2f21be:	6966      	ldr	r6, [r4, #20]
  2f21c0:	6921      	ldr	r1, [r4, #16]
  2f21c2:	695d      	ldr	r5, [r3, #20]
  2f21c4:	69a3      	ldr	r3, [r4, #24]
  2f21c6:	1b89      	subs	r1, r1, r6
  2f21c8:	682f      	ldr	r7, [r5, #0]
  2f21ca:	4698      	mov	r8, r3
  2f21cc:	f78c edb0 	blx	27ed30 <_stack+0x1fed30>
  2f21d0:	6bbb      	ldr	r3, [r7, #56]
  2f21d2:	198a      	adds	r2, r1, r6
  2f21d4:	1c28      	adds	r0, r5, #0
  2f21d6:	4641      	mov	r1, r8
  2f21d8:	4798      	blx	r3
  2f21da:	bc04      	pop	{r2}
  2f21dc:	4690      	mov	r8, r2
  2f21de:	bdf0      	pop	{r4, r5, r6, r7, pc}
