/* _ZNK12SoundManager26getPlaylistIndexFromStringEPKc
 * SoundManager::getPlaylistIndexFromString(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47576
 * Address: 0x0036f9b1  Size: 0x15c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47576
 * Status: analysis listing
 */

0036f9b0 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc>:
  36f9b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  36f9b2:	465f      	mov	r7, fp
  36f9b4:	4656      	mov	r6, sl
  36f9b6:	464d      	mov	r5, r9
  36f9b8:	4644      	mov	r4, r8
  36f9ba:	b4f0      	push	{r4, r5, r6, r7}
  36f9bc:	4c4e      	ldr	r4, [pc, #312]	(36faf8 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x148>)
  36f9be:	4e4f      	ldr	r6, [pc, #316]	(36fafc <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x14c>)
  36f9c0:	1c0d      	adds	r5, r1, #0
  36f9c2:	447c      	add	r4, pc
  36f9c4:	59a3      	ldr	r3, [r4, r6]
  36f9c6:	494e      	ldr	r1, [pc, #312]	(36fb00 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x150>)
  36f9c8:	b099      	sub	sp, #100
  36f9ca:	681b      	ldr	r3, [r3, #0]
  36f9cc:	1861      	adds	r1, r4, r1
  36f9ce:	1c28      	adds	r0, r5, #0
  36f9d0:	9317      	str	r3, [sp, #92]
  36f9d2:	f70e ef44 	blx	27e85c <_stack+0x1fe85c>
  36f9d6:	2800      	cmp	r0, #0
  36f9d8:	d10f      	bne.n	36f9fa <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x4a>
  36f9da:	2502      	movs	r5, #2
  36f9dc:	426d      	negs	r5, r5
  36f9de:	59a3      	ldr	r3, [r4, r6]
  36f9e0:	9a17      	ldr	r2, [sp, #92]
  36f9e2:	1c28      	adds	r0, r5, #0
  36f9e4:	681b      	ldr	r3, [r3, #0]
  36f9e6:	429a      	cmp	r2, r3
  36f9e8:	d000      	beq.n	36f9ec <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x3c>
  36f9ea:	e082      	b.n	36faf2 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x142>
  36f9ec:	b019      	add	sp, #100
  36f9ee:	bc3c      	pop	{r2, r3, r4, r5}
  36f9f0:	4690      	mov	r8, r2
  36f9f2:	4699      	mov	r9, r3
  36f9f4:	46a2      	mov	sl, r4
  36f9f6:	46ab      	mov	fp, r5
  36f9f8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36f9fa:	4942      	ldr	r1, [pc, #264]	(36fb04 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x154>)
  36f9fc:	1c28      	adds	r0, r5, #0
  36f9fe:	1861      	adds	r1, r4, r1
  36fa00:	f70e ef2c 	blx	27e85c <_stack+0x1fe85c>
  36fa04:	2800      	cmp	r0, #0
  36fa06:	d102      	bne.n	36fa0e <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x5e>
  36fa08:	2501      	movs	r5, #1
  36fa0a:	426d      	negs	r5, r5
  36fa0c:	e7e7      	b.n	36f9de <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x2e>
  36fa0e:	af11      	add	r7, sp, #68
  36fa10:	1c29      	adds	r1, r5, #0
  36fa12:	aa0a      	add	r2, sp, #40
  36fa14:	1c38      	adds	r0, r7, #0
  36fa16:	f71a fb53 	bl	28a0c0 <_ZNSsC1EPKcRKSaIcE>
  36fa1a:	4b3b      	ldr	r3, [pc, #236]	(36fb08 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x158>)
  36fa1c:	4669      	mov	r1, sp
  36fa1e:	466a      	mov	r2, sp
  36fa20:	58e3      	ldr	r3, [r4, r3]
  36fa22:	2000      	movs	r0, #0
  36fa24:	3124      	adds	r1, #36
  36fa26:	4698      	mov	r8, r3
  36fa28:	466b      	mov	r3, sp
  36fa2a:	3254      	adds	r2, #84
  36fa2c:	333c      	adds	r3, #60
  36fa2e:	46a3      	mov	fp, r4
  36fa30:	46b1      	mov	r9, r6
  36fa32:	ad0b      	add	r5, sp, #44
  36fa34:	9107      	str	r1, [sp, #28]
  36fa36:	9205      	str	r2, [sp, #20]
  36fa38:	9306      	str	r3, [sp, #24]
  36fa3a:	4644      	mov	r4, r8
  36fa3c:	1c06      	adds	r6, r0, #0
  36fa3e:	6821      	ldr	r1, [r4, #0]
  36fa40:	9a07      	ldr	r2, [sp, #28]
  36fa42:	1c28      	adds	r0, r5, #0
  36fa44:	f71a fb3c 	bl	28a0c0 <_ZNSsC1EPKcRKSaIcE>
  36fa48:	696a      	ldr	r2, [r5, #20]
  36fa4a:	6938      	ldr	r0, [r7, #16]
  36fa4c:	6929      	ldr	r1, [r5, #16]
  36fa4e:	4690      	mov	r8, r2
  36fa50:	9b05      	ldr	r3, [sp, #20]
  36fa52:	697a      	ldr	r2, [r7, #20]
  36fa54:	4682      	mov	sl, r0
  36fa56:	9101      	str	r1, [sp, #4]
  36fa58:	429a      	cmp	r2, r3
  36fa5a:	d03a      	beq.n	36fad2 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x122>
  36fa5c:	683a      	ldr	r2, [r7, #0]
  36fa5e:	9202      	str	r2, [sp, #8]
  36fa60:	4694      	mov	ip, r2
  36fa62:	4650      	mov	r0, sl
  36fa64:	4661      	mov	r1, ip
  36fa66:	1a40      	subs	r0, r0, r1
  36fa68:	4682      	mov	sl, r0
  36fa6a:	287e      	cmp	r0, #126
  36fa6c:	d901      	bls.n	36fa72 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xc2>
  36fa6e:	237f      	movs	r3, #127
  36fa70:	469a      	mov	sl, r3
  36fa72:	9806      	ldr	r0, [sp, #24]
  36fa74:	4492      	add	sl, r2
  36fa76:	4580      	cmp	r8, r0
  36fa78:	d027      	beq.n	36faca <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x11a>
  36fa7a:	6829      	ldr	r1, [r5, #0]
  36fa7c:	4688      	mov	r8, r1
  36fa7e:	9103      	str	r1, [sp, #12]
  36fa80:	9a01      	ldr	r2, [sp, #4]
  36fa82:	9803      	ldr	r0, [sp, #12]
  36fa84:	1a13      	subs	r3, r2, r0
  36fa86:	2b7e      	cmp	r3, #126
  36fa88:	d900      	bls.n	36fa8c <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xdc>
  36fa8a:	237f      	movs	r3, #127
  36fa8c:	4652      	mov	r2, sl
  36fa8e:	4660      	mov	r0, ip
  36fa90:	1a12      	subs	r2, r2, r0
  36fa92:	4692      	mov	sl, r2
  36fa94:	9a03      	ldr	r2, [sp, #12]
  36fa96:	4443      	add	r3, r8
  36fa98:	1a9a      	subs	r2, r3, r2
  36fa9a:	4690      	mov	r8, r2
  36fa9c:	45d0      	cmp	r8, sl
  36fa9e:	dd00      	ble.n	36faa2 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xf2>
  36faa0:	4652      	mov	r2, sl
  36faa2:	9802      	ldr	r0, [sp, #8]
  36faa4:	f70f e818 	blx	27ead8 <_stack+0x1fead8>
  36faa8:	2800      	cmp	r0, #0
  36faaa:	d016      	beq.n	36fada <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x12a>
  36faac:	1c28      	adds	r0, r5, #0
  36faae:	3601      	adds	r6, #1
  36fab0:	f714 f89a 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  36fab4:	3404      	adds	r4, #4
  36fab6:	2e04      	cmp	r6, #4
  36fab8:	d1c1      	bne.n	36fa3e <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x8e>
  36faba:	2502      	movs	r5, #2
  36fabc:	465c      	mov	r4, fp
  36fabe:	464e      	mov	r6, r9
  36fac0:	426d      	negs	r5, r5
  36fac2:	1c38      	adds	r0, r7, #0
  36fac4:	f714 f890 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  36fac8:	e789      	b.n	36f9de <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x2e>
  36faca:	46a8      	mov	r8, r5
  36facc:	1c29      	adds	r1, r5, #0
  36face:	9503      	str	r5, [sp, #12]
  36fad0:	e7d6      	b.n	36fa80 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xd0>
  36fad2:	1c3a      	adds	r2, r7, #0
  36fad4:	9702      	str	r7, [sp, #8]
  36fad6:	46bc      	mov	ip, r7
  36fad8:	e7c3      	b.n	36fa62 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xb2>
  36fada:	45c2      	cmp	sl, r8
  36fadc:	dbe6      	blt.n	36faac <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xfc>
  36fade:	45c2      	cmp	sl, r8
  36fae0:	dce4      	bgt.n	36faac <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xfc>
  36fae2:	46b2      	mov	sl, r6
  36fae4:	1c28      	adds	r0, r5, #0
  36fae6:	465c      	mov	r4, fp
  36fae8:	464e      	mov	r6, r9
  36faea:	f714 f87d 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  36faee:	4655      	mov	r5, sl
  36faf0:	e7e7      	b.n	36fac2 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x112>
  36faf2:	f70e eeae 	blx	27e850 <_stack+0x1fe850>
  36faf6:	46c0      	nop			(mov r8, r8)
  36faf8:	003041c2 	.word	0x003041c2
  36fafc:	00002ec8 	.word	0x00002ec8
  36fb00:	fff51884 	.word	0xfff51884
  36fb04:	fff51894 	.word	0xfff51894
  36fb08:	00002064 	.word	0x00002064
