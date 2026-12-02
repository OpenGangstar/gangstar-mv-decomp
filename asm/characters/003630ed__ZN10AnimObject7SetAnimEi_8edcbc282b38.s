/* _ZN10AnimObject7SetAnimEi
 * AnimObject::SetAnim(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67172
 * Address: 0x003630ed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67172
 * Status: analysis listing
 */

003630ec <_ZN10AnimObject7SetAnimEi>:
  3630ec:	b510      	push	{r4, lr}
  3630ee:	6903      	ldr	r3, [r0, #16]
  3630f0:	1c04      	adds	r4, r0, #0
  3630f2:	428b      	cmp	r3, r1
  3630f4:	d008      	beq.n	363108 <_ZN10AnimObject7SetAnimEi+0x1c>
  3630f6:	1c20      	adds	r0, r4, #0
  3630f8:	f7ff fff2 	bl	3630e0 <_ZN10AnimObject10ChangeAnimEi>
  3630fc:	1c20      	adds	r0, r4, #0
  3630fe:	f7ff fff1 	bl	3630e4 <_ZN10AnimObject7RestartEv>
  363102:	4b03      	ldr	r3, [pc, #12]	(363110 <_ZN10AnimObject7SetAnimEi+0x24>)
  363104:	61a3      	str	r3, [r4, #24]
  363106:	bd10      	pop	{r4, pc}
  363108:	2900      	cmp	r1, #0
  36310a:	dafc      	bge.n	363106 <_ZN10AnimObject7SetAnimEi+0x1a>
  36310c:	e7f3      	b.n	3630f6 <_ZN10AnimObject7SetAnimEi+0xa>
  36310e:	46c0      	nop			(mov r8, r8)
  363110:	00ffffff 	.word	0x00ffffff
