/* _ZNK18AchievementManager4Stat12formatStringEPc
 * AchievementManager::Stat::formatString(char*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63818
 * Address: 0x002cd9ad  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63818
 * Status: analysis listing
 */

002cd9ac <_ZNK18AchievementManager4Stat12formatStringEPc>:
  2cd9ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cd9ae:	4657      	mov	r7, sl
  2cd9b0:	4646      	mov	r6, r8
  2cd9b2:	b4c0      	push	{r6, r7}
  2cd9b4:	4c28      	ldr	r4, [pc, #160]	(2cda58 <_ZNK18AchievementManager4Stat12formatStringEPc+0xac>)
  2cd9b6:	6843      	ldr	r3, [r0, #4]
  2cd9b8:	b083      	sub	sp, #12
  2cd9ba:	447c      	add	r4, pc
  2cd9bc:	1c06      	adds	r6, r0, #0
  2cd9be:	1c0d      	adds	r5, r1, #0
  2cd9c0:	2b02      	cmp	r3, #2
  2cd9c2:	d03e      	beq.n	2cda42 <_ZNK18AchievementManager4Stat12formatStringEPc+0x96>
  2cd9c4:	2b02      	cmp	r3, #2
  2cd9c6:	dc1b      	bgt.n	2cda00 <_ZNK18AchievementManager4Stat12formatStringEPc+0x54>
  2cd9c8:	2b00      	cmp	r3, #0
  2cd9ca:	db13      	blt.n	2cd9f4 <_ZNK18AchievementManager4Stat12formatStringEPc+0x48>
  2cd9cc:	f7b4 fd1c 	bl	282408 <_ZN11Application11GetInstanceEv>
  2cd9d0:	4b22      	ldr	r3, [pc, #136]	(2cda5c <_ZNK18AchievementManager4Stat12formatStringEPc+0xb0>)
  2cd9d2:	58c4      	ldr	r4, [r0, r3]
  2cd9d4:	1c30      	adds	r0, r6, #0
  2cd9d6:	f7ff f90f 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cd9da:	6873      	ldr	r3, [r6, #4]
  2cd9dc:	1c01      	adds	r1, r0, #0
  2cd9de:	1c20      	adds	r0, r4, #0
  2cd9e0:	3b01      	subs	r3, #1
  2cd9e2:	425a      	negs	r2, r3
  2cd9e4:	4153      	adcs	r3, r2
  2cd9e6:	2201      	movs	r2, #1
  2cd9e8:	f098 fac6 	bl	365f78 <_ZNK13StringManager12formatAmountEibb>
  2cd9ec:	1c01      	adds	r1, r0, #0
  2cd9ee:	1c28      	adds	r0, r5, #0
  2cd9f0:	f7b1 e806 	blx	27ea00 <_stack+0x1fea00>
  2cd9f4:	b003      	add	sp, #12
  2cd9f6:	1c28      	adds	r0, r5, #0
  2cd9f8:	bc0c      	pop	{r2, r3}
  2cd9fa:	4690      	mov	r8, r2
  2cd9fc:	469a      	mov	sl, r3
  2cd9fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cda00:	2b03      	cmp	r3, #3
  2cda02:	d1f7      	bne.n	2cd9f4 <_ZNK18AchievementManager4Stat12formatStringEPc+0x48>
  2cda04:	f7ff f8f8 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cda08:	213c      	movs	r1, #60
  2cda0a:	1c07      	adds	r7, r0, #0
  2cda0c:	f7b0 eef6 	blx	27e7fc <_stack+0x1fe7fc>
  2cda10:	4b13      	ldr	r3, [pc, #76]	(2cda60 <_ZNK18AchievementManager4Stat12formatStringEPc+0xb4>)
  2cda12:	213c      	movs	r1, #60
  2cda14:	1c06      	adds	r6, r0, #0
  2cda16:	18e4      	adds	r4, r4, r3
  2cda18:	f7b0 eef0 	blx	27e7fc <_stack+0x1fe7fc>
  2cda1c:	213c      	movs	r1, #60
  2cda1e:	4682      	mov	sl, r0
  2cda20:	1c30      	adds	r0, r6, #0
  2cda22:	f7b1 e986 	blx	27ed30 <_stack+0x1fed30>
  2cda26:	46a0      	mov	r8, r4
  2cda28:	1c38      	adds	r0, r7, #0
  2cda2a:	1c0c      	adds	r4, r1, #0
  2cda2c:	213c      	movs	r1, #60
  2cda2e:	f7b1 e980 	blx	27ed30 <_stack+0x1fed30>
  2cda32:	1c28      	adds	r0, r5, #0
  2cda34:	9100      	str	r1, [sp, #0]
  2cda36:	4652      	mov	r2, sl
  2cda38:	4641      	mov	r1, r8
  2cda3a:	1c23      	adds	r3, r4, #0
  2cda3c:	f7b1 ea50 	blx	27eee0 <_stack+0x1feee0>
  2cda40:	e7d8      	b.n	2cd9f4 <_ZNK18AchievementManager4Stat12formatStringEPc+0x48>
  2cda42:	f7ff f8d9 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cda46:	4907      	ldr	r1, [pc, #28]	(2cda64 <_ZNK18AchievementManager4Stat12formatStringEPc+0xb8>)
  2cda48:	1e42      	subs	r2, r0, #1
  2cda4a:	4310      	orrs	r0, r2
  2cda4c:	0fc2      	lsrs	r2, r0, #31
  2cda4e:	1861      	adds	r1, r4, r1
  2cda50:	1c28      	adds	r0, r5, #0
  2cda52:	f7b1 ea46 	blx	27eee0 <_stack+0x1feee0>
  2cda56:	e7cd      	b.n	2cd9f4 <_ZNK18AchievementManager4Stat12formatStringEPc+0x48>
  2cda58:	003a61ca 	.word	0x003a61ca
  2cda5c:	000179e0 	.word	0x000179e0
  2cda60:	fff47288 	.word	0xfff47288
  2cda64:	fff47284 	.word	0xfff47284
