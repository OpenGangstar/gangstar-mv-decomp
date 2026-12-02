/* _ZNK12SoundManager15getPlaylistNameEiPc
 * SoundManager::getPlaylistName(int, char*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62515
 * Address: 0x0036f5c5  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62515
 * Status: analysis listing
 */

0036f5c4 <_ZNK12SoundManager15getPlaylistNameEiPc>:
  36f5c4:	b570      	push	{r4, r5, r6, lr}
  36f5c6:	4b16      	ldr	r3, [pc, #88]	(36f620 <_ZNK12SoundManager15getPlaylistNameEiPc+0x5c>)
  36f5c8:	1c15      	adds	r5, r2, #0
  36f5ca:	447b      	add	r3, pc
  36f5cc:	1c4a      	adds	r2, r1, #1
  36f5ce:	db18      	blt.n	36f602 <_ZNK12SoundManager15getPlaylistNameEiPc+0x3e>
  36f5d0:	1c4a      	adds	r2, r1, #1
  36f5d2:	d01d      	beq.n	36f610 <_ZNK12SoundManager15getPlaylistNameEiPc+0x4c>
  36f5d4:	4a13      	ldr	r2, [pc, #76]	(36f624 <_ZNK12SoundManager15getPlaylistNameEiPc+0x60>)
  36f5d6:	0089      	lsls	r1, r1, #2
  36f5d8:	589b      	ldr	r3, [r3, r2]
  36f5da:	58cc      	ldr	r4, [r1, r3]
  36f5dc:	1c20      	adds	r0, r4, #0
  36f5de:	f70e ef58 	blx	27e490 <_stack+0x1fe490>
  36f5e2:	287f      	cmp	r0, #127
  36f5e4:	d804      	bhi.n	36f5f0 <_ZNK12SoundManager15getPlaylistNameEiPc+0x2c>
  36f5e6:	1c28      	adds	r0, r5, #0
  36f5e8:	1c21      	adds	r1, r4, #0
  36f5ea:	f70f ea0a 	blx	27ea00 <_stack+0x1fea00>
  36f5ee:	bd70      	pop	{r4, r5, r6, pc}
  36f5f0:	227f      	movs	r2, #127
  36f5f2:	1c28      	adds	r0, r5, #0
  36f5f4:	1c21      	adds	r1, r4, #0
  36f5f6:	f70f eb5a 	blx	27ecac <_stack+0x1fecac>
  36f5fa:	2200      	movs	r2, #0
  36f5fc:	237f      	movs	r3, #127
  36f5fe:	54ea      	strb	r2, [r5, r3]
  36f600:	e7f5      	b.n	36f5ee <_ZNK12SoundManager15getPlaylistNameEiPc+0x2a>
  36f602:	4909      	ldr	r1, [pc, #36]	(36f628 <_ZNK12SoundManager15getPlaylistNameEiPc+0x64>)
  36f604:	1c28      	adds	r0, r5, #0
  36f606:	220e      	movs	r2, #14
  36f608:	1859      	adds	r1, r3, r1
  36f60a:	f70f eb50 	blx	27ecac <_stack+0x1fecac>
  36f60e:	e7ee      	b.n	36f5ee <_ZNK12SoundManager15getPlaylistNameEiPc+0x2a>
  36f610:	4906      	ldr	r1, [pc, #24]	(36f62c <_ZNK12SoundManager15getPlaylistNameEiPc+0x68>)
  36f612:	1c28      	adds	r0, r5, #0
  36f614:	2213      	movs	r2, #19
  36f616:	1859      	adds	r1, r3, r1
  36f618:	f70f eb48 	blx	27ecac <_stack+0x1fecac>
  36f61c:	e7e7      	b.n	36f5ee <_ZNK12SoundManager15getPlaylistNameEiPc+0x2a>
  36f61e:	46c0      	nop			(mov r8, r8)
  36f620:	003045ba 	.word	0x003045ba
  36f624:	00002064 	.word	0x00002064
  36f628:	fff51884 	.word	0xfff51884
  36f62c:	fff51894 	.word	0xfff51894
