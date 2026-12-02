/* _ZN11SideMission8getRangeERfS0_iiiii
 * SideMission::getRange(float&, float&, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70612
 * Address: 0x002e368d  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70612
 * Status: analysis listing
 */

002e368c <_ZN11SideMission8getRangeERfS0_iiiii>:
  2e368c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e368e:	4647      	mov	r7, r8
  2e3690:	b480      	push	{r7}
  2e3692:	1c06      	adds	r6, r0, #0
  2e3694:	9807      	ldr	r0, [sp, #28]
  2e3696:	4688      	mov	r8, r1
  2e3698:	210a      	movs	r1, #10
  2e369a:	1ac0      	subs	r0, r0, r3
  2e369c:	1c15      	adds	r5, r2, #0
  2e369e:	1c1c      	adds	r4, r3, #0
  2e36a0:	f79b e8ac 	blx	27e7fc <_stack+0x1fe7fc>
  2e36a4:	4368      	muls	r0, r5
  2e36a6:	9f06      	ldr	r7, [sp, #24]
  2e36a8:	1900      	adds	r0, r0, r4
  2e36aa:	2464      	movs	r4, #100
  2e36ac:	4360      	muls	r0, r4
  2e36ae:	f79b eb70 	blx	27ed90 <_stack+0x1fed90>
  2e36b2:	6030      	str	r0, [r6, #0]
  2e36b4:	9808      	ldr	r0, [sp, #32]
  2e36b6:	210a      	movs	r1, #10
  2e36b8:	1bc0      	subs	r0, r0, r7
  2e36ba:	f79b e8a0 	blx	27e7fc <_stack+0x1fe7fc>
  2e36be:	4368      	muls	r0, r5
  2e36c0:	19c0      	adds	r0, r0, r7
  2e36c2:	4360      	muls	r0, r4
  2e36c4:	f79b eb64 	blx	27ed90 <_stack+0x1fed90>
  2e36c8:	4643      	mov	r3, r8
  2e36ca:	6018      	str	r0, [r3, #0]
  2e36cc:	bc04      	pop	{r2}
  2e36ce:	4690      	mov	r8, r2
  2e36d0:	bdf0      	pop	{r4, r5, r6, r7, pc}
