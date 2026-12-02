/* _ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE
 * AchievementManager::evaluateRule(AchievementManager::AchievementRule&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49097
 * Address: 0x002ccc51  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49097
 * Status: analysis listing
 */

002ccc50 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE>:
  2ccc50:	b570      	push	{r4, r5, r6, lr}
  2ccc52:	4c28      	ldr	r4, [pc, #160]	(2cccf4 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0xa4>)
  2ccc54:	68ca      	ldr	r2, [r1, #12]
  2ccc56:	1c0d      	adds	r5, r1, #0
  2ccc58:	447c      	add	r4, pc
  2ccc5a:	2301      	movs	r3, #1
  2ccc5c:	0791      	lsls	r1, r2, #30
  2ccc5e:	d501      	bpl.n	2ccc64 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x14>
  2ccc60:	1c18      	adds	r0, r3, #0
  2ccc62:	bd70      	pop	{r4, r5, r6, pc}
  2ccc64:	6869      	ldr	r1, [r5, #4]
  2ccc66:	f7ff ffe5 	bl	2ccc34 <_ZNK18AchievementManager13getStatFromIDEi>
  2ccc6a:	682b      	ldr	r3, [r5, #0]
  2ccc6c:	2b08      	cmp	r3, #8
  2ccc6e:	d901      	bls.n	2ccc74 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x24>
  2ccc70:	2300      	movs	r3, #0
  2ccc72:	e7f5      	b.n	2ccc60 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x10>
  2ccc74:	4a20      	ldr	r2, [pc, #128]	(2cccf8 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0xa8>)
  2ccc76:	009b      	lsls	r3, r3, #2
  2ccc78:	18a4      	adds	r4, r4, r2
  2ccc7a:	58e3      	ldr	r3, [r4, r3]
  2ccc7c:	191c      	adds	r4, r3, r4
  2ccc7e:	46a7      	mov	pc, r4
  2ccc80:	f7ff ffba 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2ccc84:	68ab      	ldr	r3, [r5, #8]
  2ccc86:	4383      	bics	r3, r0
  2ccc88:	425a      	negs	r2, r3
  2ccc8a:	4153      	adcs	r3, r2
  2ccc8c:	2b00      	cmp	r3, #0
  2ccc8e:	d0e7      	beq.n	2ccc60 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x10>
  2ccc90:	68e9      	ldr	r1, [r5, #12]
  2ccc92:	2202      	movs	r2, #2
  2ccc94:	430a      	orrs	r2, r1
  2ccc96:	60ea      	str	r2, [r5, #12]
  2ccc98:	e7e2      	b.n	2ccc60 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x10>
  2ccc9a:	f7ff ffad 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2ccc9e:	68aa      	ldr	r2, [r5, #8]
  2ccca0:	0fc1      	lsrs	r1, r0, #31
  2ccca2:	17d3      	asrs	r3, r2, #31
  2ccca4:	4282      	cmp	r2, r0
  2ccca6:	414b      	adcs	r3, r1
  2ccca8:	061b      	lsls	r3, r3, #24
  2cccaa:	0e1b      	lsrs	r3, r3, #24
  2cccac:	e7ee      	b.n	2ccc8c <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x3c>
  2cccae:	f7ff ffa3 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cccb2:	68aa      	ldr	r2, [r5, #8]
  2cccb4:	2301      	movs	r3, #1
  2cccb6:	4290      	cmp	r0, r2
  2cccb8:	da08      	bge.n	2ccccc <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x7c>
  2cccba:	061b      	lsls	r3, r3, #24
  2cccbc:	0e1b      	lsrs	r3, r3, #24
  2cccbe:	e7e5      	b.n	2ccc8c <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x3c>
  2cccc0:	f7ff ff9a 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cccc4:	68aa      	ldr	r2, [r5, #8]
  2cccc6:	2301      	movs	r3, #1
  2cccc8:	4290      	cmp	r0, r2
  2cccca:	dcf6      	bgt.n	2cccba <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x6a>
  2ccccc:	2300      	movs	r3, #0
  2cccce:	e7f4      	b.n	2cccba <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x6a>
  2cccd0:	f7ff ff92 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cccd4:	68aa      	ldr	r2, [r5, #8]
  2cccd6:	17c1      	asrs	r1, r0, #31
  2cccd8:	0fd3      	lsrs	r3, r2, #31
  2cccda:	4290      	cmp	r0, r2
  2cccdc:	414b      	adcs	r3, r1
  2cccde:	061b      	lsls	r3, r3, #24
  2ccce0:	0e1b      	lsrs	r3, r3, #24
  2ccce2:	e7d3      	b.n	2ccc8c <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x3c>
  2ccce4:	f7ff ff88 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2ccce8:	68ab      	ldr	r3, [r5, #8]
  2cccea:	1ac3      	subs	r3, r0, r3
  2cccec:	425a      	negs	r2, r3
  2cccee:	4153      	adcs	r3, r2
  2cccf0:	e7cc      	b.n	2ccc8c <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x3c>
  2cccf2:	46c0      	nop			(mov r8, r8)
  2cccf4:	003a6f2c 	.word	0x003a6f2c
  2cccf8:	fff470e0 	.word	0xfff470e0
