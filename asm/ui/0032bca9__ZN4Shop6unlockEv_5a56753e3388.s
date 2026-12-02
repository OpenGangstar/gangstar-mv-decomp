/* _ZN4Shop6unlockEv
 * Shop::unlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67877
 * Address: 0x0032bca9  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67877
 * Status: analysis listing
 */

0032bca8 <_ZN4Shop6unlockEv>:
  32bca8:	b5f0      	push	{r4, r5, r6, r7, lr}
  32bcaa:	4657      	mov	r7, sl
  32bcac:	4646      	mov	r6, r8
  32bcae:	b4c0      	push	{r6, r7}
  32bcb0:	6803      	ldr	r3, [r0, #0]
  32bcb2:	b085      	sub	sp, #20
  32bcb4:	ae01      	add	r6, sp, #4
  32bcb6:	1c04      	adds	r4, r0, #0
  32bcb8:	1c21      	adds	r1, r4, #0
  32bcba:	6ddb      	ldr	r3, [r3, #92]
  32bcbc:	1c30      	adds	r0, r6, #0
  32bcbe:	4798      	blx	r3
  32bcc0:	f025 f8d4 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32bcc4:	6800      	ldr	r0, [r0, #0]
  32bcc6:	23a0      	movs	r3, #160
  32bcc8:	4d2a      	ldr	r5, [pc, #168]	(32bd74 <_ZN4Shop6unlockEv+0xcc>)
  32bcca:	6802      	ldr	r2, [r0, #0]
  32bccc:	447d      	add	r5, pc
  32bcce:	58d3      	ldr	r3, [r2, r3]
  32bcd0:	4798      	blx	r3
  32bcd2:	1c07      	adds	r7, r0, #0
  32bcd4:	6839      	ldr	r1, [r7, #0]
  32bcd6:	9801      	ldr	r0, [sp, #4]
  32bcd8:	f752 ede4 	blx	27e8a4 <_stack+0x1fe8a4>
  32bcdc:	6879      	ldr	r1, [r7, #4]
  32bcde:	4680      	mov	r8, r0
  32bce0:	6870      	ldr	r0, [r6, #4]
  32bce2:	f752 ede0 	blx	27e8a4 <_stack+0x1fe8a4>
  32bce6:	68b9      	ldr	r1, [r7, #8]
  32bce8:	4682      	mov	sl, r0
  32bcea:	68b0      	ldr	r0, [r6, #8]
  32bcec:	f752 edda 	blx	27e8a4 <_stack+0x1fe8a4>
  32bcf0:	4641      	mov	r1, r8
  32bcf2:	1c06      	adds	r6, r0, #0
  32bcf4:	4640      	mov	r0, r8
  32bcf6:	f753 ea4a 	blx	27f18c <_stack+0x1ff18c>
  32bcfa:	4651      	mov	r1, sl
  32bcfc:	1c07      	adds	r7, r0, #0
  32bcfe:	4650      	mov	r0, sl
  32bd00:	f753 ea44 	blx	27f18c <_stack+0x1ff18c>
  32bd04:	1c01      	adds	r1, r0, #0
  32bd06:	1c38      	adds	r0, r7, #0
  32bd08:	f753 e968 	blx	27efdc <_stack+0x1fefdc>
  32bd0c:	1c31      	adds	r1, r6, #0
  32bd0e:	1c07      	adds	r7, r0, #0
  32bd10:	1c30      	adds	r0, r6, #0
  32bd12:	f753 ea3c 	blx	27f18c <_stack+0x1ff18c>
  32bd16:	1c01      	adds	r1, r0, #0
  32bd18:	1c38      	adds	r0, r7, #0
  32bd1a:	f753 e960 	blx	27efdc <_stack+0x1fefdc>
  32bd1e:	4916      	ldr	r1, [pc, #88]	(32bd78 <_ZN4Shop6unlockEv+0xd0>)
  32bd20:	f752 ed8a 	blx	27e838 <_stack+0x1fe838>
  32bd24:	2800      	cmp	r0, #0
  32bd26:	d01f      	beq.n	32bd68 <_ZN4Shop6unlockEv+0xc0>
  32bd28:	88a2      	ldrh	r2, [r4, #4]
  32bd2a:	2301      	movs	r3, #1
  32bd2c:	1c21      	adds	r1, r4, #0
  32bd2e:	4313      	orrs	r3, r2
  32bd30:	80a3      	strh	r3, [r4, #4]
  32bd32:	4b12      	ldr	r3, [pc, #72]	(32bd7c <_ZN4Shop6unlockEv+0xd4>)
  32bd34:	58ee      	ldr	r6, [r5, r3]
  32bd36:	6830      	ldr	r0, [r6, #0]
  32bd38:	6803      	ldr	r3, [r0, #0]
  32bd3a:	689b      	ldr	r3, [r3, #8]
  32bd3c:	4798      	blx	r3
  32bd3e:	6830      	ldr	r0, [r6, #0]
  32bd40:	1c21      	adds	r1, r4, #0
  32bd42:	2201      	movs	r2, #1
  32bd44:	f771 fea4 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  32bd48:	4b0d      	ldr	r3, [pc, #52]	(32bd80 <_ZN4Shop6unlockEv+0xd8>)
  32bd4a:	58eb      	ldr	r3, [r5, r3]
  32bd4c:	681a      	ldr	r2, [r3, #0]
  32bd4e:	239c      	movs	r3, #156
  32bd50:	58d0      	ldr	r0, [r2, r3]
  32bd52:	2800      	cmp	r0, #0
  32bd54:	d003      	beq.n	32bd5e <_ZN4Shop6unlockEv+0xb6>
  32bd56:	1c21      	adds	r1, r4, #0
  32bd58:	2200      	movs	r2, #0
  32bd5a:	f78f ffb3 	bl	2bbcc4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  32bd5e:	b005      	add	sp, #20
  32bd60:	bc0c      	pop	{r2, r3}
  32bd62:	4690      	mov	r8, r2
  32bd64:	469a      	mov	sl, r3
  32bd66:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32bd68:	6822      	ldr	r2, [r4, #0]
  32bd6a:	23a8      	movs	r3, #168
  32bd6c:	1c20      	adds	r0, r4, #0
  32bd6e:	58d3      	ldr	r3, [r2, r3]
  32bd70:	4798      	blx	r3
  32bd72:	e7e9      	b.n	32bd48 <_ZN4Shop6unlockEv+0xa0>
  32bd74:	00347eb8 	.word	0x00347eb8
  32bd78:	4cbebc20 	.word	0x4cbebc20
  32bd7c:	000021ac 	.word	0x000021ac
  32bd80:	000034a4 	.word	0x000034a4
