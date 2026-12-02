/* _ZN4Shop6UpdateEi
 * Shop::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56817
 * Address: 0x0032bb11  Size: 0x198
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56817
 * Status: analysis listing
 */

0032bb10 <_ZN4Shop6UpdateEi>:
  32bb10:	b5f0      	push	{r4, r5, r6, r7, lr}
  32bb12:	4657      	mov	r7, sl
  32bb14:	464e      	mov	r6, r9
  32bb16:	4645      	mov	r5, r8
  32bb18:	b4e0      	push	{r5, r6, r7}
  32bb1a:	1c04      	adds	r4, r0, #0
  32bb1c:	b08c      	sub	sp, #48
  32bb1e:	4d5f      	ldr	r5, [pc, #380]	(32bc9c <_ZN4Shop6UpdateEi+0x18c>)
  32bb20:	f7f2 f8c4 	bl	31dcac <_ZN10Checkpoint6UpdateEi>
  32bb24:	88a3      	ldrh	r3, [r4, #4]
  32bb26:	447d      	add	r5, pc
  32bb28:	0799      	lsls	r1, r3, #30
  32bb2a:	d405      	bmi.n	32bb38 <_ZN4Shop6UpdateEi+0x28>
  32bb2c:	b00c      	add	sp, #48
  32bb2e:	bc1c      	pop	{r2, r3, r4}
  32bb30:	4690      	mov	r8, r2
  32bb32:	4699      	mov	r9, r3
  32bb34:	46a2      	mov	sl, r4
  32bb36:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32bb38:	1c20      	adds	r0, r4, #0
  32bb3a:	f776 f8b1 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32bb3e:	2835      	cmp	r0, #53
  32bb40:	d048      	beq.n	32bbd4 <_ZN4Shop6UpdateEi+0xc4>
  32bb42:	4b57      	ldr	r3, [pc, #348]	(32bca0 <_ZN4Shop6UpdateEi+0x190>)
  32bb44:	58eb      	ldr	r3, [r5, r3]
  32bb46:	681d      	ldr	r5, [r3, #0]
  32bb48:	4b56      	ldr	r3, [pc, #344]	(32bca4 <_ZN4Shop6UpdateEi+0x194>)
  32bb4a:	58eb      	ldr	r3, [r5, r3]
  32bb4c:	429c      	cmp	r4, r3
  32bb4e:	d0ed      	beq.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bb50:	6ce0      	ldr	r0, [r4, #76]
  32bb52:	ae03      	add	r6, sp, #12
  32bb54:	466f      	mov	r7, sp
  32bb56:	1c02      	adds	r2, r0, #0
  32bb58:	4350      	muls	r0, r2
  32bb5a:	f753 e91a 	blx	27ed90 <_stack+0x1fed90>
  32bb5e:	686b      	ldr	r3, [r5, #4]
  32bb60:	4681      	mov	r9, r0
  32bb62:	1d29      	adds	r1, r5, #4
  32bb64:	1c30      	adds	r0, r6, #0
  32bb66:	6ddb      	ldr	r3, [r3, #92]
  32bb68:	4798      	blx	r3
  32bb6a:	6823      	ldr	r3, [r4, #0]
  32bb6c:	4668      	mov	r0, sp
  32bb6e:	1c21      	adds	r1, r4, #0
  32bb70:	6ddb      	ldr	r3, [r3, #92]
  32bb72:	4798      	blx	r3
  32bb74:	9900      	ldr	r1, [sp, #0]
  32bb76:	9803      	ldr	r0, [sp, #12]
  32bb78:	f752 ee94 	blx	27e8a4 <_stack+0x1fe8a4>
  32bb7c:	6879      	ldr	r1, [r7, #4]
  32bb7e:	4680      	mov	r8, r0
  32bb80:	6870      	ldr	r0, [r6, #4]
  32bb82:	f752 ee90 	blx	27e8a4 <_stack+0x1fe8a4>
  32bb86:	68b9      	ldr	r1, [r7, #8]
  32bb88:	4682      	mov	sl, r0
  32bb8a:	68b0      	ldr	r0, [r6, #8]
  32bb8c:	f752 ee8a 	blx	27e8a4 <_stack+0x1fe8a4>
  32bb90:	4641      	mov	r1, r8
  32bb92:	1c06      	adds	r6, r0, #0
  32bb94:	4640      	mov	r0, r8
  32bb96:	f753 eafa 	blx	27f18c <_stack+0x1ff18c>
  32bb9a:	4651      	mov	r1, sl
  32bb9c:	1c07      	adds	r7, r0, #0
  32bb9e:	4650      	mov	r0, sl
  32bba0:	f753 eaf4 	blx	27f18c <_stack+0x1ff18c>
  32bba4:	1c01      	adds	r1, r0, #0
  32bba6:	1c38      	adds	r0, r7, #0
  32bba8:	f753 ea18 	blx	27efdc <_stack+0x1fefdc>
  32bbac:	1c31      	adds	r1, r6, #0
  32bbae:	1c07      	adds	r7, r0, #0
  32bbb0:	1c30      	adds	r0, r6, #0
  32bbb2:	f753 eaec 	blx	27f18c <_stack+0x1ff18c>
  32bbb6:	1c01      	adds	r1, r0, #0
  32bbb8:	1c38      	adds	r0, r7, #0
  32bbba:	f753 ea10 	blx	27efdc <_stack+0x1fefdc>
  32bbbe:	1c01      	adds	r1, r0, #0
  32bbc0:	4648      	mov	r0, r9
  32bbc2:	f752 ee3a 	blx	27e838 <_stack+0x1fe838>
  32bbc6:	2800      	cmp	r0, #0
  32bbc8:	d0b0      	beq.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bbca:	1c28      	adds	r0, r5, #0
  32bbcc:	1c21      	adds	r1, r4, #0
  32bbce:	f7fc fbf5 	bl	3283bc <_ZN6Player14setClosestShopEP4Shop>
  32bbd2:	e7ab      	b.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bbd4:	4b32      	ldr	r3, [pc, #200]	(32bca0 <_ZN4Shop6UpdateEi+0x190>)
  32bbd6:	58ed      	ldr	r5, [r5, r3]
  32bbd8:	23b1      	movs	r3, #177
  32bbda:	00db      	lsls	r3, r3, #3
  32bbdc:	682a      	ldr	r2, [r5, #0]
  32bbde:	58d3      	ldr	r3, [r2, r3]
  32bbe0:	0559      	lsls	r1, r3, #21
  32bbe2:	d5a3      	bpl.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bbe4:	1d10      	adds	r0, r2, #4
  32bbe6:	6852      	ldr	r2, [r2, #4]
  32bbe8:	2386      	movs	r3, #134
  32bbea:	005b      	lsls	r3, r3, #1
  32bbec:	58d3      	ldr	r3, [r2, r3]
  32bbee:	4798      	blx	r3
  32bbf0:	2800      	cmp	r0, #0
  32bbf2:	d09b      	beq.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bbf4:	6828      	ldr	r0, [r5, #0]
  32bbf6:	6803      	ldr	r3, [r0, #0]
  32bbf8:	6c5b      	ldr	r3, [r3, #68]
  32bbfa:	4798      	blx	r3
  32bbfc:	1e01      	subs	r1, r0, #0
  32bbfe:	d095      	beq.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bc00:	680b      	ldr	r3, [r1, #0]
  32bc02:	ae09      	add	r6, sp, #36
  32bc04:	1c30      	adds	r0, r6, #0
  32bc06:	6ddb      	ldr	r3, [r3, #92]
  32bc08:	4798      	blx	r3
  32bc0a:	6823      	ldr	r3, [r4, #0]
  32bc0c:	ad06      	add	r5, sp, #24
  32bc0e:	1c28      	adds	r0, r5, #0
  32bc10:	6ddb      	ldr	r3, [r3, #92]
  32bc12:	1c21      	adds	r1, r4, #0
  32bc14:	4798      	blx	r3
  32bc16:	9906      	ldr	r1, [sp, #24]
  32bc18:	9809      	ldr	r0, [sp, #36]
  32bc1a:	f752 ee44 	blx	27e8a4 <_stack+0x1fe8a4>
  32bc1e:	6869      	ldr	r1, [r5, #4]
  32bc20:	1c07      	adds	r7, r0, #0
  32bc22:	6870      	ldr	r0, [r6, #4]
  32bc24:	f752 ee3e 	blx	27e8a4 <_stack+0x1fe8a4>
  32bc28:	68a9      	ldr	r1, [r5, #8]
  32bc2a:	4680      	mov	r8, r0
  32bc2c:	68b0      	ldr	r0, [r6, #8]
  32bc2e:	f752 ee3a 	blx	27e8a4 <_stack+0x1fe8a4>
  32bc32:	6ce2      	ldr	r2, [r4, #76]
  32bc34:	1c05      	adds	r5, r0, #0
  32bc36:	1c39      	adds	r1, r7, #0
  32bc38:	1c38      	adds	r0, r7, #0
  32bc3a:	4692      	mov	sl, r2
  32bc3c:	f753 eaa6 	blx	27f18c <_stack+0x1ff18c>
  32bc40:	4641      	mov	r1, r8
  32bc42:	1c06      	adds	r6, r0, #0
  32bc44:	4640      	mov	r0, r8
  32bc46:	f753 eaa2 	blx	27f18c <_stack+0x1ff18c>
  32bc4a:	1c01      	adds	r1, r0, #0
  32bc4c:	1c30      	adds	r0, r6, #0
  32bc4e:	f753 e9c6 	blx	27efdc <_stack+0x1fefdc>
  32bc52:	1c29      	adds	r1, r5, #0
  32bc54:	1c06      	adds	r6, r0, #0
  32bc56:	1c28      	adds	r0, r5, #0
  32bc58:	f753 ea98 	blx	27f18c <_stack+0x1ff18c>
  32bc5c:	1c01      	adds	r1, r0, #0
  32bc5e:	1c30      	adds	r0, r6, #0
  32bc60:	f753 e9bc 	blx	27efdc <_stack+0x1fefdc>
  32bc64:	f752 ee96 	blx	27e994 <_stack+0x1fe994>
  32bc68:	4651      	mov	r1, sl
  32bc6a:	4653      	mov	r3, sl
  32bc6c:	434b      	muls	r3, r1
  32bc6e:	4298      	cmp	r0, r3
  32bc70:	da09      	bge.n	32bc86 <_ZN4Shop6UpdateEi+0x176>
  32bc72:	2360      	movs	r3, #96
  32bc74:	5ce3      	ldrb	r3, [r4, r3]
  32bc76:	2b00      	cmp	r3, #0
  32bc78:	d000      	beq.n	32bc7c <_ZN4Shop6UpdateEi+0x16c>
  32bc7a:	e757      	b.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bc7c:	1c20      	adds	r0, r4, #0
  32bc7e:	2101      	movs	r1, #1
  32bc80:	f7ff feb0 	bl	32b9e4 <_ZN4Shop7triggerEb>
  32bc84:	e752      	b.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bc86:	2360      	movs	r3, #96
  32bc88:	5ce3      	ldrb	r3, [r4, r3]
  32bc8a:	2b00      	cmp	r3, #0
  32bc8c:	d100      	bne.n	32bc90 <_ZN4Shop6UpdateEi+0x180>
  32bc8e:	e74d      	b.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bc90:	1c20      	adds	r0, r4, #0
  32bc92:	2100      	movs	r1, #0
  32bc94:	f7ff fea6 	bl	32b9e4 <_ZN4Shop7triggerEb>
  32bc98:	e748      	b.n	32bb2c <_ZN4Shop6UpdateEi+0x1c>
  32bc9a:	46c0      	nop			(mov r8, r8)
  32bc9c:	0034805e 	.word	0x0034805e
  32bca0:	00002844 	.word	0x00002844
  32bca4:	0000070c 	.word	0x0000070c
