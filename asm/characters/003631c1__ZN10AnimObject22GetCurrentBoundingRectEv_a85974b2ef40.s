/* _ZN10AnimObject22GetCurrentBoundingRectEv
 * AnimObject::GetCurrentBoundingRect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69809
 * Address: 0x003631c1  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69809
 * Status: analysis listing
 */

003631c0 <_ZN10AnimObject22GetCurrentBoundingRectEv>:
  3631c0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3631c2:	6a8e      	ldr	r6, [r1, #40]
  3631c4:	1c05      	adds	r5, r0, #0
  3631c6:	1c0c      	adds	r4, r1, #0
  3631c8:	2e00      	cmp	r6, #0
  3631ca:	d014      	beq.n	3631f6 <_ZN10AnimObject22GetCurrentBoundingRectEv+0x36>
  3631cc:	6948      	ldr	r0, [r1, #20]
  3631ce:	690f      	ldr	r7, [r1, #16]
  3631d0:	f71b ebe0 	blx	27e994 <_stack+0x1fe994>
  3631d4:	1c39      	adds	r1, r7, #0
  3631d6:	1c02      	adds	r2, r0, #0
  3631d8:	1c30      	adds	r0, r6, #0
  3631da:	f000 fba7 	bl	36392c <_ZN7ASprite9GetAFrameEii>
  3631de:	6921      	ldr	r1, [r4, #16]
  3631e0:	1c02      	adds	r2, r0, #0
  3631e2:	6aa0      	ldr	r0, [r4, #40]
  3631e4:	f000 fa44 	bl	363670 <_ZNK7ASprite24GetAnimFrameBoundingRectEii>
  3631e8:	2210      	movs	r2, #16
  3631ea:	1c01      	adds	r1, r0, #0
  3631ec:	1c28      	adds	r0, r5, #0
  3631ee:	f71b e9a4 	blx	27e538 <_stack+0x1fe538>
  3631f2:	1c28      	adds	r0, r5, #0
  3631f4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3631f6:	6006      	str	r6, [r0, #0]
  3631f8:	6046      	str	r6, [r0, #4]
  3631fa:	6086      	str	r6, [r0, #8]
  3631fc:	60c6      	str	r6, [r0, #12]
  3631fe:	e7f8      	b.n	3631f2 <_ZN10AnimObject22GetCurrentBoundingRectEv+0x32>
