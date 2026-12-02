/* _ZN17CCustomFileSystem17createAndOpenFileEPKc
 * CCustomFileSystem::createAndOpenFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52221
 * Address: 0x002d66b9  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52221
 * Status: analysis listing
 */

002d66b8 <_ZN17CCustomFileSystem17createAndOpenFileEPKc>:
  2d66b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d66ba:	465f      	mov	r7, fp
  2d66bc:	4656      	mov	r6, sl
  2d66be:	464d      	mov	r5, r9
  2d66c0:	4644      	mov	r4, r8
  2d66c2:	b4f0      	push	{r4, r5, r6, r7}
  2d66c4:	4c2e      	ldr	r4, [pc, #184]	(2d6780 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xc8>)
  2d66c6:	4a2f      	ldr	r2, [pc, #188]	(2d6784 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xcc>)
  2d66c8:	b0c3      	sub	sp, #268
  2d66ca:	447c      	add	r4, pc
  2d66cc:	58a3      	ldr	r3, [r4, r2]
  2d66ce:	4692      	mov	sl, r2
  2d66d0:	4683      	mov	fp, r0
  2d66d2:	681b      	ldr	r3, [r3, #0]
  2d66d4:	1c0e      	adds	r6, r1, #0
  2d66d6:	9341      	str	r3, [sp, #260]
  2d66d8:	4b2b      	ldr	r3, [pc, #172]	(2d6788 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xd0>)
  2d66da:	58e2      	ldr	r2, [r4, r3]
  2d66dc:	2329      	movs	r3, #41
  2d66de:	5cd3      	ldrb	r3, [r2, r3]
  2d66e0:	2b00      	cmp	r3, #0
  2d66e2:	d142      	bne.n	2d676a <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xb2>
  2d66e4:	4b29      	ldr	r3, [pc, #164]	(2d678c <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xd4>)
  2d66e6:	191b      	adds	r3, r3, r4
  2d66e8:	4699      	mov	r9, r3
  2d66ea:	212e      	movs	r1, #46
  2d66ec:	1c30      	adds	r0, r6, #0
  2d66ee:	f7a8 e90a 	blx	27e904 <_stack+0x1fe904>
  2d66f2:	ad01      	add	r5, sp, #4
  2d66f4:	1b87      	subs	r7, r0, r6
  2d66f6:	1c3a      	adds	r2, r7, #0
  2d66f8:	4680      	mov	r8, r0
  2d66fa:	1c31      	adds	r1, r6, #0
  2d66fc:	1c28      	adds	r0, r5, #0
  2d66fe:	f7a7 eeb6 	blx	27e46c <_stack+0x1fe46c>
  2d6702:	2300      	movs	r3, #0
  2d6704:	4649      	mov	r1, r9
  2d6706:	1c28      	adds	r0, r5, #0
  2d6708:	55eb      	strb	r3, [r5, r7]
  2d670a:	f7a8 ed46 	blx	27f198 <_stack+0x1ff198>
  2d670e:	1c28      	adds	r0, r5, #0
  2d6710:	4641      	mov	r1, r8
  2d6712:	f7a8 ed42 	blx	27f198 <_stack+0x1ff198>
  2d6716:	1c28      	adds	r0, r5, #0
  2d6718:	f23e f804 	bl	514724 <_ZN3glf2fs13DoesFileExistEPKc>
  2d671c:	2800      	cmp	r0, #0
  2d671e:	d01f      	beq.n	2d6760 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xa8>
  2d6720:	491b      	ldr	r1, [pc, #108]	(2d6790 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xd8>)
  2d6722:	2265      	movs	r2, #101
  2d6724:	2301      	movs	r3, #1
  2d6726:	1861      	adds	r1, r4, r1
  2d6728:	202c      	movs	r0, #44
  2d672a:	f7aa fef9 	bl	281520 <_Z11CustomAllocjPKcii>
  2d672e:	1c29      	adds	r1, r5, #0
  2d6730:	1c06      	adds	r6, r0, #0
  2d6732:	f12a faed 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  2d6736:	6833      	ldr	r3, [r6, #0]
  2d6738:	1c30      	adds	r0, r6, #0
  2d673a:	6bdb      	ldr	r3, [r3, #60]
  2d673c:	4798      	blx	r3
  2d673e:	1c03      	adds	r3, r0, #0
  2d6740:	1c30      	adds	r0, r6, #0
  2d6742:	2b00      	cmp	r3, #0
  2d6744:	d015      	beq.n	2d6772 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xba>
  2d6746:	4652      	mov	r2, sl
  2d6748:	58a3      	ldr	r3, [r4, r2]
  2d674a:	9a41      	ldr	r2, [sp, #260]
  2d674c:	681b      	ldr	r3, [r3, #0]
  2d674e:	429a      	cmp	r2, r3
  2d6750:	d113      	bne.n	2d677a <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xc2>
  2d6752:	b043      	add	sp, #268
  2d6754:	bc3c      	pop	{r2, r3, r4, r5}
  2d6756:	4690      	mov	r8, r2
  2d6758:	4699      	mov	r9, r3
  2d675a:	46a2      	mov	sl, r4
  2d675c:	46ab      	mov	fp, r5
  2d675e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d6760:	4658      	mov	r0, fp
  2d6762:	1c31      	adds	r1, r6, #0
  2d6764:	f129 fb48 	bl	3ffdf8 <_ZN6glitch2io14CGlfFileSystem17createAndOpenFileEPKc>
  2d6768:	e7ed      	b.n	2d6746 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x8e>
  2d676a:	4b0a      	ldr	r3, [pc, #40]	(2d6794 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xdc>)
  2d676c:	191b      	adds	r3, r3, r4
  2d676e:	4699      	mov	r9, r3
  2d6770:	e7bb      	b.n	2d66ea <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x32>
  2d6772:	f7ab fcbb 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d6776:	2000      	movs	r0, #0
  2d6778:	e7e5      	b.n	2d6746 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x8e>
  2d677a:	f7a8 e86a 	blx	27e850 <_stack+0x1fe850>
  2d677e:	46c0      	nop			(mov r8, r8)
  2d6780:	0039d4ba 	.word	0x0039d4ba
  2d6784:	00002ec8 	.word	0x00002ec8
  2d6788:	00001354 	.word	0x00001354
  2d678c:	fff474cc 	.word	0xfff474cc
  2d6790:	fff474d4 	.word	0xfff474d4
  2d6794:	fff474d0 	.word	0xfff474d0
