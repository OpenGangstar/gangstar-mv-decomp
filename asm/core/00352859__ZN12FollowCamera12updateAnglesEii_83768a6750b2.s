/* _ZN12FollowCamera12updateAnglesEii
 * FollowCamera::updateAngles(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51199
 * Address: 0x00352859  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51199
 * Status: analysis listing
 */

00352858 <_ZN12FollowCamera12updateAnglesEii>:
  352858:	b5f0      	push	{r4, r5, r6, r7, lr}
  35285a:	4647      	mov	r7, r8
  35285c:	b480      	push	{r7}
  35285e:	4688      	mov	r8, r1
  352860:	1c04      	adds	r4, r0, #0
  352862:	1c16      	adds	r6, r2, #0
  352864:	f72f fdd0 	bl	282408 <_ZN11Application11GetInstanceEv>
  352868:	4b1a      	ldr	r3, [pc, #104]	(3528d4 <_ZN12FollowCamera12updateAnglesEii+0x7c>)
  35286a:	58c3      	ldr	r3, [r0, r3]
  35286c:	1c30      	adds	r0, r6, #0
  35286e:	691a      	ldr	r2, [r3, #16]
  352870:	23cc      	movs	r3, #204
  352872:	58d3      	ldr	r3, [r2, r3]
  352874:	3b04      	subs	r3, #4
  352876:	681d      	ldr	r5, [r3, #0]
  352878:	f72c ea8a 	blx	27ed90 <_stack+0x1fed90>
  35287c:	1c06      	adds	r6, r0, #0
  35287e:	68e8      	ldr	r0, [r5, #12]
  352880:	f72c ea86 	blx	27ed90 <_stack+0x1fed90>
  352884:	1c01      	adds	r1, r0, #0
  352886:	1c30      	adds	r0, r6, #0
  352888:	f72c ec14 	blx	27f0b4 <_stack+0x1ff0b4>
  35288c:	4912      	ldr	r1, [pc, #72]	(3528d8 <_ZN12FollowCamera12updateAnglesEii+0x80>)
  35288e:	f72c ec7e 	blx	27f18c <_stack+0x1ff18c>
  352892:	1c07      	adds	r7, r0, #0
  352894:	4640      	mov	r0, r8
  352896:	f72c ea7c 	blx	27ed90 <_stack+0x1fed90>
  35289a:	1c06      	adds	r6, r0, #0
  35289c:	6928      	ldr	r0, [r5, #16]
  35289e:	f72c ea78 	blx	27ed90 <_stack+0x1fed90>
  3528a2:	1c01      	adds	r1, r0, #0
  3528a4:	1c30      	adds	r0, r6, #0
  3528a6:	f72c ec06 	blx	27f0b4 <_stack+0x1ff0b4>
  3528aa:	490b      	ldr	r1, [pc, #44]	(3528d8 <_ZN12FollowCamera12updateAnglesEii+0x80>)
  3528ac:	f72c ec6e 	blx	27f18c <_stack+0x1ff18c>
  3528b0:	490a      	ldr	r1, [pc, #40]	(3528dc <_ZN12FollowCamera12updateAnglesEii+0x84>)
  3528b2:	f72c ec6c 	blx	27f18c <_stack+0x1ff18c>
  3528b6:	4909      	ldr	r1, [pc, #36]	(3528dc <_ZN12FollowCamera12updateAnglesEii+0x84>)
  3528b8:	f72c ebfc 	blx	27f0b4 <_stack+0x1ff0b4>
  3528bc:	4908      	ldr	r1, [pc, #32]	(3528e0 <_ZN12FollowCamera12updateAnglesEii+0x88>)
  3528be:	6360      	str	r0, [r4, #52]
  3528c0:	1c38      	adds	r0, r7, #0
  3528c2:	f72c ec64 	blx	27f18c <_stack+0x1ff18c>
  3528c6:	4905      	ldr	r1, [pc, #20]	(3528dc <_ZN12FollowCamera12updateAnglesEii+0x84>)
  3528c8:	f72c ebf4 	blx	27f0b4 <_stack+0x1ff0b4>
  3528cc:	63a0      	str	r0, [r4, #56]
  3528ce:	bc04      	pop	{r2}
  3528d0:	4690      	mov	r8, r2
  3528d2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3528d4:	000179bc 	.word	0x000179bc
  3528d8:	42c80000 	.word	0x42c80000
  3528dc:	447a0000 	.word	0x447a0000
  3528e0:	c4160000 	.word	0xc4160000
