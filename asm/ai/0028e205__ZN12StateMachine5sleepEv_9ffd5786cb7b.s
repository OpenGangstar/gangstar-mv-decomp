/* _ZN12StateMachine5sleepEv
 * StateMachine::sleep()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56732
 * Address: 0x0028e205  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56732
 * Status: analysis listing
 */

0028e204 <_ZN12StateMachine5sleepEv>:
  28e204:	b570      	push	{r4, r5, r6, lr}
  28e206:	1c05      	adds	r5, r0, #0
  28e208:	6904      	ldr	r4, [r0, #16]
  28e20a:	e004      	b.n	28e216 <_ZN12StateMachine5sleepEv+0x12>
  28e20c:	6820      	ldr	r0, [r4, #0]
  28e20e:	1c29      	adds	r1, r5, #0
  28e210:	6803      	ldr	r3, [r0, #0]
  28e212:	6a5b      	ldr	r3, [r3, #36]
  28e214:	4798      	blx	r3
  28e216:	68ea      	ldr	r2, [r5, #12]
  28e218:	1c23      	adds	r3, r4, #0
  28e21a:	3c04      	subs	r4, #4
  28e21c:	429a      	cmp	r2, r3
  28e21e:	d1f5      	bne.n	28e20c <_ZN12StateMachine5sleepEv+0x8>
  28e220:	bd70      	pop	{r4, r5, r6, pc}
