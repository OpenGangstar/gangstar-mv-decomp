/* _ZN12StateMachine10isDrawableEv
 * StateMachine::isDrawable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65627
 * Address: 0x0028e0e1  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65627
 * Status: analysis listing
 */

0028e0e0 <_ZN12StateMachine10isDrawableEv>:
  28e0e0:	b510      	push	{r4, lr}
  28e0e2:	6903      	ldr	r3, [r0, #16]
  28e0e4:	68c2      	ldr	r2, [r0, #12]
  28e0e6:	2000      	movs	r0, #0
  28e0e8:	1a9a      	subs	r2, r3, r2
  28e0ea:	1092      	asrs	r2, r2, #2
  28e0ec:	2a00      	cmp	r2, #0
  28e0ee:	d100      	bne.n	28e0f2 <_ZN12StateMachine10isDrawableEv+0x12>
  28e0f0:	bd10      	pop	{r4, pc}
  28e0f2:	3b04      	subs	r3, #4
  28e0f4:	6818      	ldr	r0, [r3, #0]
  28e0f6:	6803      	ldr	r3, [r0, #0]
  28e0f8:	6b1b      	ldr	r3, [r3, #48]
  28e0fa:	4798      	blx	r3
  28e0fc:	e7f8      	b.n	28e0f0 <_ZN12StateMachine10isDrawableEv+0x10>
