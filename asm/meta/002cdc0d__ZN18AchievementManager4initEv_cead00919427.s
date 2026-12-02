/* _ZN18AchievementManager4initEv
 * AchievementManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50842
 * Address: 0x002cdc0d  Size: 0x14c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50842
 * Status: analysis listing
 */

002cdc0c <_ZN18AchievementManager4initEv>:
  2cdc0c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cdc0e:	465f      	mov	r7, fp
  2cdc10:	4656      	mov	r6, sl
  2cdc12:	464d      	mov	r5, r9
  2cdc14:	4644      	mov	r4, r8
  2cdc16:	b4f0      	push	{r4, r5, r6, r7}
  2cdc18:	4948      	ldr	r1, [pc, #288]	(2cdd3c <_ZN18AchievementManager4initEv+0x130>)
  2cdc1a:	4a49      	ldr	r2, [pc, #292]	(2cdd40 <_ZN18AchievementManager4initEv+0x134>)
  2cdc1c:	b089      	sub	sp, #36
  2cdc1e:	468b      	mov	fp, r1
  2cdc20:	44fb      	add	fp, pc
  2cdc22:	4690      	mov	r8, r2
  2cdc24:	4659      	mov	r1, fp
  2cdc26:	4441      	add	r1, r8
  2cdc28:	680b      	ldr	r3, [r1, #0]
  2cdc2a:	9005      	str	r0, [sp, #20]
  2cdc2c:	681b      	ldr	r3, [r3, #0]
  2cdc2e:	2b00      	cmp	r3, #0
  2cdc30:	dc00      	bgt.n	2cdc34 <_ZN18AchievementManager4initEv+0x28>
  2cdc32:	e07f      	b.n	2cdd34 <_ZN18AchievementManager4initEv+0x128>
  2cdc34:	4b43      	ldr	r3, [pc, #268]	(2cdd44 <_ZN18AchievementManager4initEv+0x138>)
  2cdc36:	4659      	mov	r1, fp
  2cdc38:	aa07      	add	r2, sp, #28
  2cdc3a:	9304      	str	r3, [sp, #16]
  2cdc3c:	58ce      	ldr	r6, [r1, r3]
  2cdc3e:	4b42      	ldr	r3, [pc, #264]	(2cdd48 <_ZN18AchievementManager4initEv+0x13c>)
  2cdc40:	2700      	movs	r7, #0
  2cdc42:	2400      	movs	r4, #0
  2cdc44:	58cd      	ldr	r5, [r1, r3]
  2cdc46:	4692      	mov	sl, r2
  2cdc48:	682b      	ldr	r3, [r5, #0]
  2cdc4a:	19db      	adds	r3, r3, r7
  2cdc4c:	685b      	ldr	r3, [r3, #4]
  2cdc4e:	9407      	str	r4, [sp, #28]
  2cdc50:	00d8      	lsls	r0, r3, #3
  2cdc52:	1ac3      	subs	r3, r0, r3
  2cdc54:	6830      	ldr	r0, [r6, #0]
  2cdc56:	009b      	lsls	r3, r3, #2
  2cdc58:	18c0      	adds	r0, r0, r3
  2cdc5a:	6941      	ldr	r1, [r0, #20]
  2cdc5c:	6983      	ldr	r3, [r0, #24]
  2cdc5e:	4299      	cmp	r1, r3
  2cdc60:	d063      	beq.n	2cdd2a <_ZN18AchievementManager4initEv+0x11e>
  2cdc62:	600c      	str	r4, [r1, #0]
  2cdc64:	6943      	ldr	r3, [r0, #20]
  2cdc66:	3304      	adds	r3, #4
  2cdc68:	6143      	str	r3, [r0, #20]
  2cdc6a:	4659      	mov	r1, fp
  2cdc6c:	4441      	add	r1, r8
  2cdc6e:	680b      	ldr	r3, [r1, #0]
  2cdc70:	3401      	adds	r4, #1
  2cdc72:	371c      	adds	r7, #28
  2cdc74:	681b      	ldr	r3, [r3, #0]
  2cdc76:	42a3      	cmp	r3, r4
  2cdc78:	dce6      	bgt.n	2cdc48 <_ZN18AchievementManager4initEv+0x3c>
  2cdc7a:	4b34      	ldr	r3, [pc, #208]	(2cdd4c <_ZN18AchievementManager4initEv+0x140>)
  2cdc7c:	4659      	mov	r1, fp
  2cdc7e:	2200      	movs	r2, #0
  2cdc80:	58cb      	ldr	r3, [r1, r3]
  2cdc82:	4669      	mov	r1, sp
  2cdc84:	311c      	adds	r1, #28
  2cdc86:	4698      	mov	r8, r3
  2cdc88:	4b2f      	ldr	r3, [pc, #188]	(2cdd48 <_ZN18AchievementManager4initEv+0x13c>)
  2cdc8a:	9103      	str	r1, [sp, #12]
  2cdc8c:	4641      	mov	r1, r8
  2cdc8e:	4692      	mov	sl, r2
  2cdc90:	9302      	str	r3, [sp, #8]
  2cdc92:	4a2f      	ldr	r2, [pc, #188]	(2cdd50 <_ZN18AchievementManager4initEv+0x144>)
  2cdc94:	680b      	ldr	r3, [r1, #0]
  2cdc96:	2700      	movs	r7, #0
  2cdc98:	9201      	str	r2, [sp, #4]
  2cdc9a:	429f      	cmp	r7, r3
  2cdc9c:	da2a      	bge.n	2cdcf4 <_ZN18AchievementManager4initEv+0xe8>
  2cdc9e:	9901      	ldr	r1, [sp, #4]
  2cdca0:	465a      	mov	r2, fp
  2cdca2:	5853      	ldr	r3, [r2, r1]
  2cdca4:	1c7a      	adds	r2, r7, #1
  2cdca6:	4691      	mov	r9, r2
  2cdca8:	681d      	ldr	r5, [r3, #0]
  2cdcaa:	4455      	add	r5, sl
  2cdcac:	686b      	ldr	r3, [r5, #4]
  2cdcae:	61aa      	str	r2, [r5, #24]
  2cdcb0:	2b00      	cmp	r3, #0
  2cdcb2:	dd18      	ble.n	2cdce6 <_ZN18AchievementManager4initEv+0xda>
  2cdcb4:	9902      	ldr	r1, [sp, #8]
  2cdcb6:	465b      	mov	r3, fp
  2cdcb8:	2400      	movs	r4, #0
  2cdcba:	585e      	ldr	r6, [r3, r1]
  2cdcbc:	68ab      	ldr	r3, [r5, #8]
  2cdcbe:	00a2      	lsls	r2, r4, #2
  2cdcc0:	58d3      	ldr	r3, [r2, r3]
  2cdcc2:	9707      	str	r7, [sp, #28]
  2cdcc4:	00d8      	lsls	r0, r3, #3
  2cdcc6:	1ac3      	subs	r3, r0, r3
  2cdcc8:	6830      	ldr	r0, [r6, #0]
  2cdcca:	009b      	lsls	r3, r3, #2
  2cdccc:	18c0      	adds	r0, r0, r3
  2cdcce:	6941      	ldr	r1, [r0, #20]
  2cdcd0:	6983      	ldr	r3, [r0, #24]
  2cdcd2:	4299      	cmp	r1, r3
  2cdcd4:	d024      	beq.n	2cdd20 <_ZN18AchievementManager4initEv+0x114>
  2cdcd6:	600f      	str	r7, [r1, #0]
  2cdcd8:	6943      	ldr	r3, [r0, #20]
  2cdcda:	3304      	adds	r3, #4
  2cdcdc:	6143      	str	r3, [r0, #20]
  2cdcde:	686b      	ldr	r3, [r5, #4]
  2cdce0:	3401      	adds	r4, #1
  2cdce2:	42a3      	cmp	r3, r4
  2cdce4:	dcea      	bgt.n	2cdcbc <_ZN18AchievementManager4initEv+0xb0>
  2cdce6:	4641      	mov	r1, r8
  2cdce8:	680b      	ldr	r3, [r1, #0]
  2cdcea:	221c      	movs	r2, #28
  2cdcec:	464f      	mov	r7, r9
  2cdcee:	4492      	add	sl, r2
  2cdcf0:	429f      	cmp	r7, r3
  2cdcf2:	dbd4      	blt.n	2cdc9e <_ZN18AchievementManager4initEv+0x92>
  2cdcf4:	9904      	ldr	r1, [sp, #16]
  2cdcf6:	465a      	mov	r2, fp
  2cdcf8:	5853      	ldr	r3, [r2, r1]
  2cdcfa:	22fc      	movs	r2, #252
  2cdcfc:	0092      	lsls	r2, r2, #2
  2cdcfe:	681b      	ldr	r3, [r3, #0]
  2cdd00:	189b      	adds	r3, r3, r2
  2cdd02:	68d9      	ldr	r1, [r3, #12]
  2cdd04:	4a13      	ldr	r2, [pc, #76]	(2cdd54 <_ZN18AchievementManager4initEv+0x148>)
  2cdd06:	430a      	orrs	r2, r1
  2cdd08:	60da      	str	r2, [r3, #12]
  2cdd0a:	9805      	ldr	r0, [sp, #20]
  2cdd0c:	2124      	movs	r1, #36
  2cdd0e:	f7ff fa47 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2cdd12:	b009      	add	sp, #36
  2cdd14:	bc3c      	pop	{r2, r3, r4, r5}
  2cdd16:	4690      	mov	r8, r2
  2cdd18:	4699      	mov	r9, r3
  2cdd1a:	46a2      	mov	sl, r4
  2cdd1c:	46ab      	mov	fp, r5
  2cdd1e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cdd20:	3010      	adds	r0, #16
  2cdd22:	9a03      	ldr	r2, [sp, #12]
  2cdd24:	f7ff ff46 	bl	2cdbb4 <_ZNSt6vectorIi13GameAllocatorIiEE18_M_insert_overflowEPiRKiRKSt11__true_typejb.clone.4>
  2cdd28:	e7d9      	b.n	2cdcde <_ZN18AchievementManager4initEv+0xd2>
  2cdd2a:	3010      	adds	r0, #16
  2cdd2c:	4652      	mov	r2, sl
  2cdd2e:	f7ff ff41 	bl	2cdbb4 <_ZNSt6vectorIi13GameAllocatorIiEE18_M_insert_overflowEPiRKiRKSt11__true_typejb.clone.4>
  2cdd32:	e79a      	b.n	2cdc6a <_ZN18AchievementManager4initEv+0x5e>
  2cdd34:	4a03      	ldr	r2, [pc, #12]	(2cdd44 <_ZN18AchievementManager4initEv+0x138>)
  2cdd36:	9204      	str	r2, [sp, #16]
  2cdd38:	e79f      	b.n	2cdc7a <_ZN18AchievementManager4initEv+0x6e>
  2cdd3a:	46c0      	nop			(mov r8, r8)
  2cdd3c:	003a5f64 	.word	0x003a5f64
  2cdd40:	000013a4 	.word	0x000013a4
  2cdd44:	00001b1c 	.word	0x00001b1c
  2cdd48:	00001bd8 	.word	0x00001bd8
  2cdd4c:	00001ae4 	.word	0x00001ae4
  2cdd50:	00002bc8 	.word	0x00002bc8
  2cdd54:	00005aa3 	.word	0x00005aa3
