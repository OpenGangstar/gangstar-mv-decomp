/* _ZN11MenuManager11freeTextureEPKc
 * MenuManager::freeTexture(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56298
 * Address: 0x00356449  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56298
 * Status: analysis listing
 */

00356448 <_ZN11MenuManager11freeTextureEPKc>:
  356448:	b5f0      	push	{r4, r5, r6, r7, lr}
  35644a:	4647      	mov	r7, r8
  35644c:	b480      	push	{r7}
  35644e:	4b1d      	ldr	r3, [pc, #116]	(3564c4 <_ZN11MenuManager11freeTextureEPKc+0x7c>)
  356450:	4e1d      	ldr	r6, [pc, #116]	(3564c8 <_ZN11MenuManager11freeTextureEPKc+0x80>)
  356452:	4680      	mov	r8, r0
  356454:	447b      	add	r3, pc
  356456:	199e      	adds	r6, r3, r6
  356458:	6db2      	ldr	r2, [r6, #88]
  35645a:	6df7      	ldr	r7, [r6, #92]
  35645c:	1abf      	subs	r7, r7, r2
  35645e:	10bf      	asrs	r7, r7, #2
  356460:	2f00      	cmp	r7, #0
  356462:	dd2b      	ble.n	3564bc <_ZN11MenuManager11freeTextureEPKc+0x74>
  356464:	2400      	movs	r4, #0
  356466:	00a5      	lsls	r5, r4, #2
  356468:	5953      	ldr	r3, [r2, r5]
  35646a:	6a19      	ldr	r1, [r3, #32]
  35646c:	1c1a      	adds	r2, r3, #0
  35646e:	1c18      	adds	r0, r3, #0
  356470:	321c      	adds	r2, #28
  356472:	300c      	adds	r0, #12
  356474:	4291      	cmp	r1, r2
  356476:	d000      	beq.n	35647a <_ZN11MenuManager11freeTextureEPKc+0x32>
  356478:	68d8      	ldr	r0, [r3, #12]
  35647a:	4641      	mov	r1, r8
  35647c:	f728 edc6 	blx	27f00c <_stack+0x1ff00c>
  356480:	2800      	cmp	r0, #0
  356482:	d016      	beq.n	3564b2 <_ZN11MenuManager11freeTextureEPKc+0x6a>
  356484:	f72b ffd4 	bl	282430 <_Z17GetTextureManagerv>
  356488:	6db1      	ldr	r1, [r6, #88]
  35648a:	3f01      	subs	r7, #1
  35648c:	1949      	adds	r1, r1, r5
  35648e:	f764 fc2d 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  356492:	6db3      	ldr	r3, [r6, #88]
  356494:	00ba      	lsls	r2, r7, #2
  356496:	195d      	adds	r5, r3, r5
  356498:	58d3      	ldr	r3, [r2, r3]
  35649a:	2b00      	cmp	r3, #0
  35649c:	d002      	beq.n	3564a4 <_ZN11MenuManager11freeTextureEPKc+0x5c>
  35649e:	685a      	ldr	r2, [r3, #4]
  3564a0:	3201      	adds	r2, #1
  3564a2:	605a      	str	r2, [r3, #4]
  3564a4:	6828      	ldr	r0, [r5, #0]
  3564a6:	602b      	str	r3, [r5, #0]
  3564a8:	2800      	cmp	r0, #0
  3564aa:	d001      	beq.n	3564b0 <_ZN11MenuManager11freeTextureEPKc+0x68>
  3564ac:	f72b fe1e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3564b0:	3c01      	subs	r4, #1
  3564b2:	3401      	adds	r4, #1
  3564b4:	42a7      	cmp	r7, r4
  3564b6:	dd01      	ble.n	3564bc <_ZN11MenuManager11freeTextureEPKc+0x74>
  3564b8:	6db2      	ldr	r2, [r6, #88]
  3564ba:	e7d4      	b.n	356466 <_ZN11MenuManager11freeTextureEPKc+0x1e>
  3564bc:	bc04      	pop	{r2}
  3564be:	4690      	mov	r8, r2
  3564c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3564c2:	46c0      	nop			(mov r8, r8)
  3564c4:	0031d730 	.word	0x0031d730
  3564c8:	00434db4 	.word	0x00434db4
