/* _ZN4Item20removeAllPlacedItemsEv
 * Item::removeAllPlacedItems()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70066
 * Address: 0x00322829  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70066
 * Status: analysis listing
 */

00322828 <_ZN4Item20removeAllPlacedItemsEv>:
  322828:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32282a:	4657      	mov	r7, sl
  32282c:	4646      	mov	r6, r8
  32282e:	b4c0      	push	{r6, r7}
  322830:	4f17      	ldr	r7, [pc, #92]	(322890 <_ZN4Item20removeAllPlacedItemsEv+0x68>)
  322832:	4918      	ldr	r1, [pc, #96]	(322894 <_ZN4Item20removeAllPlacedItemsEv+0x6c>)
  322834:	447f      	add	r7, pc
  322836:	587b      	ldr	r3, [r7, r1]
  322838:	4688      	mov	r8, r1
  32283a:	685a      	ldr	r2, [r3, #4]
  32283c:	681b      	ldr	r3, [r3, #0]
  32283e:	1ad1      	subs	r1, r2, r3
  322840:	1089      	asrs	r1, r1, #2
  322842:	2900      	cmp	r1, #0
  322844:	d01a      	beq.n	32287c <_ZN4Item20removeAllPlacedItemsEv+0x54>
  322846:	4a14      	ldr	r2, [pc, #80]	(322898 <_ZN4Item20removeAllPlacedItemsEv+0x70>)
  322848:	2600      	movs	r6, #0
  32284a:	2400      	movs	r4, #0
  32284c:	4692      	mov	sl, r2
  32284e:	00b6      	lsls	r6, r6, #2
  322850:	5998      	ldr	r0, [r3, r6]
  322852:	3401      	adds	r4, #1
  322854:	6803      	ldr	r3, [r0, #0]
  322856:	685b      	ldr	r3, [r3, #4]
  322858:	4798      	blx	r3
  32285a:	4651      	mov	r1, sl
  32285c:	587b      	ldr	r3, [r7, r1]
  32285e:	4642      	mov	r2, r8
  322860:	58bd      	ldr	r5, [r7, r2]
  322862:	6818      	ldr	r0, [r3, #0]
  322864:	682a      	ldr	r2, [r5, #0]
  322866:	6803      	ldr	r3, [r0, #0]
  322868:	5991      	ldr	r1, [r2, r6]
  32286a:	68db      	ldr	r3, [r3, #12]
  32286c:	4798      	blx	r3
  32286e:	686a      	ldr	r2, [r5, #4]
  322870:	682b      	ldr	r3, [r5, #0]
  322872:	1c26      	adds	r6, r4, #0
  322874:	1ad1      	subs	r1, r2, r3
  322876:	1089      	asrs	r1, r1, #2
  322878:	42a1      	cmp	r1, r4
  32287a:	d8e8      	bhi.n	32284e <_ZN4Item20removeAllPlacedItemsEv+0x26>
  32287c:	429a      	cmp	r2, r3
  32287e:	d002      	beq.n	322886 <_ZN4Item20removeAllPlacedItemsEv+0x5e>
  322880:	4641      	mov	r1, r8
  322882:	587a      	ldr	r2, [r7, r1]
  322884:	6053      	str	r3, [r2, #4]
  322886:	bc0c      	pop	{r2, r3}
  322888:	4690      	mov	r8, r2
  32288a:	469a      	mov	sl, r3
  32288c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32288e:	46c0      	nop			(mov r8, r8)
  322890:	00351350 	.word	0x00351350
  322894:	00003554 	.word	0x00003554
  322898:	000021ac 	.word	0x000021ac
