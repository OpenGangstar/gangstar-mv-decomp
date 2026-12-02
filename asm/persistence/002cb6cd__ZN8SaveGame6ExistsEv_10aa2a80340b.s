/* _ZN8SaveGame6ExistsEv
 * SaveGame::Exists()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63772
 * Address: 0x002cb6cd  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63772
 * Status: analysis listing
 */

002cb6cc <_ZN8SaveGame6ExistsEv>:
  2cb6cc:	b570      	push	{r4, r5, r6, lr}
  2cb6ce:	4b11      	ldr	r3, [pc, #68]	(2cb714 <_ZN8SaveGame6ExistsEv+0x48>)
  2cb6d0:	4a11      	ldr	r2, [pc, #68]	(2cb718 <_ZN8SaveGame6ExistsEv+0x4c>)
  2cb6d2:	4c12      	ldr	r4, [pc, #72]	(2cb71c <_ZN8SaveGame6ExistsEv+0x50>)
  2cb6d4:	447b      	add	r3, pc
  2cb6d6:	589d      	ldr	r5, [r3, r2]
  2cb6d8:	4a11      	ldr	r2, [pc, #68]	(2cb720 <_ZN8SaveGame6ExistsEv+0x54>)
  2cb6da:	44a5      	add	sp, r4
  2cb6dc:	682b      	ldr	r3, [r5, #0]
  2cb6de:	446a      	add	r2, sp
  2cb6e0:	466c      	mov	r4, sp
  2cb6e2:	6013      	str	r3, [r2, #0]
  2cb6e4:	f7ff fd8a 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  2cb6e8:	2281      	movs	r2, #129
  2cb6ea:	1c01      	adds	r1, r0, #0
  2cb6ec:	4668      	mov	r0, sp
  2cb6ee:	f09e fad3 	bl	369c98 <_ZN10FileStreamC1EPKci>
  2cb6f2:	4668      	mov	r0, sp
  2cb6f4:	7926      	ldrb	r6, [r4, #4]
  2cb6f6:	f09e fa91 	bl	369c1c <_ZN10FileStreamD1Ev>
  2cb6fa:	4b09      	ldr	r3, [pc, #36]	(2cb720 <_ZN8SaveGame6ExistsEv+0x54>)
  2cb6fc:	1c30      	adds	r0, r6, #0
  2cb6fe:	446b      	add	r3, sp
  2cb700:	681a      	ldr	r2, [r3, #0]
  2cb702:	682b      	ldr	r3, [r5, #0]
  2cb704:	429a      	cmp	r2, r3
  2cb706:	d103      	bne.n	2cb710 <_ZN8SaveGame6ExistsEv+0x44>
  2cb708:	23af      	movs	r3, #175
  2cb70a:	00db      	lsls	r3, r3, #3
  2cb70c:	449d      	add	sp, r3
  2cb70e:	bd70      	pop	{r4, r5, r6, pc}
  2cb710:	f7b3 e89e 	blx	27e850 <_stack+0x1fe850>
  2cb714:	003a84b0 	.word	0x003a84b0
  2cb718:	00002ec8 	.word	0x00002ec8
  2cb71c:	fffffa88 	.word	0xfffffa88
  2cb720:	00000574 	.word	0x00000574
