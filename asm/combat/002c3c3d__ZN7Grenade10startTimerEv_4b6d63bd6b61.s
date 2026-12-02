/* _ZN7Grenade10startTimerEv
 * Grenade::startTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64218
 * Address: 0x002c3c3d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64218
 * Status: analysis listing
 */

002c3c3c <_ZN7Grenade10startTimerEv>:
  2c3c3c:	b510      	push	{r4, lr}
  2c3c3e:	1c04      	adds	r4, r0, #0
  2c3c40:	f7be fbe2 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c3c44:	4b03      	ldr	r3, [pc, #12]	(2c3c54 <_ZN7Grenade10startTimerEv+0x18>)
  2c3c46:	58c3      	ldr	r3, [r0, r3]
  2c3c48:	6a18      	ldr	r0, [r3, #32]
  2c3c4a:	6803      	ldr	r3, [r0, #0]
  2c3c4c:	691b      	ldr	r3, [r3, #16]
  2c3c4e:	4798      	blx	r3
  2c3c50:	65e0      	str	r0, [r4, #92]
  2c3c52:	bd10      	pop	{r4, pc}
  2c3c54:	000179bc 	.word	0x000179bc
