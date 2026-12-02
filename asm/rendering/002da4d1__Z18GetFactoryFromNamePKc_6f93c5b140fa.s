/* _Z18GetFactoryFromNamePKc
 * GetFactoryFromName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63148
 * Address: 0x002da4d1  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetFactoryFromName
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63148
 * Status: analysis listing
 */

002da4d0 <_Z18GetFactoryFromNamePKc>:
  2da4d0:	b570      	push	{r4, r5, r6, lr}
  2da4d2:	4b12      	ldr	r3, [pc, #72]	(2da51c <_Z18GetFactoryFromNamePKc+0x4c>)
  2da4d4:	4a12      	ldr	r2, [pc, #72]	(2da520 <_Z18GetFactoryFromNamePKc+0x50>)
  2da4d6:	b088      	sub	sp, #32
  2da4d8:	447b      	add	r3, pc
  2da4da:	ac01      	add	r4, sp, #4
  2da4dc:	189b      	adds	r3, r3, r2
  2da4de:	1c22      	adds	r2, r4, #0
  2da4e0:	1c05      	adds	r5, r0, #0
  2da4e2:	cb43      	ldmia	r3!, {r0, r1, r6}
  2da4e4:	c243      	stmia	r2!, {r0, r1, r6}
  2da4e6:	cb43      	ldmia	r3!, {r0, r1, r6}
  2da4e8:	c243      	stmia	r2!, {r0, r1, r6}
  2da4ea:	681b      	ldr	r3, [r3, #0]
  2da4ec:	ae08      	add	r6, sp, #32
  2da4ee:	6013      	str	r3, [r2, #0]
  2da4f0:	6821      	ldr	r1, [r4, #0]
  2da4f2:	1c28      	adds	r0, r5, #0
  2da4f4:	f7a4 ed8a 	blx	27f00c <_stack+0x1ff00c>
  2da4f8:	2800      	cmp	r0, #0
  2da4fa:	d006      	beq.n	2da50a <_Z18GetFactoryFromNamePKc+0x3a>
  2da4fc:	42a8      	cmp	r0, r5
  2da4fe:	d00a      	beq.n	2da516 <_Z18GetFactoryFromNamePKc+0x46>
  2da500:	3801      	subs	r0, #1
  2da502:	2300      	movs	r3, #0
  2da504:	56c3      	ldrsb	r3, [r0, r3]
  2da506:	2b2f      	cmp	r3, #47
  2da508:	d005      	beq.n	2da516 <_Z18GetFactoryFromNamePKc+0x46>
  2da50a:	3404      	adds	r4, #4
  2da50c:	42b4      	cmp	r4, r6
  2da50e:	d1ef      	bne.n	2da4f0 <_Z18GetFactoryFromNamePKc+0x20>
  2da510:	2000      	movs	r0, #0
  2da512:	b008      	add	sp, #32
  2da514:	bd70      	pop	{r4, r5, r6, pc}
  2da516:	f7ab f983 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  2da51a:	e7fa      	b.n	2da512 <_Z18GetFactoryFromNamePKc+0x42>
  2da51c:	003996ac 	.word	0x003996ac
  2da520:	fffc9774 	.word	0xfffc9774
