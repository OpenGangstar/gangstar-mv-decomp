/* _ZN18AchievementManager18updateProgressStatEv
 * AchievementManager::updateProgressStat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61401
 * Address: 0x002ccda1  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61401
 * Status: analysis listing
 */

002ccda0 <_ZN18AchievementManager18updateProgressStatEv>:
  2ccda0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ccda2:	4647      	mov	r7, r8
  2ccda4:	b480      	push	{r7}
  2ccda6:	4c1e      	ldr	r4, [pc, #120]	(2cce20 <_ZN18AchievementManager18updateProgressStatEv+0x80>)
  2ccda8:	4b1e      	ldr	r3, [pc, #120]	(2cce24 <_ZN18AchievementManager18updateProgressStatEv+0x84>)
  2ccdaa:	4a1f      	ldr	r2, [pc, #124]	(2cce28 <_ZN18AchievementManager18updateProgressStatEv+0x88>)
  2ccdac:	447c      	add	r4, pc
  2ccdae:	58e5      	ldr	r5, [r4, r3]
  2ccdb0:	682b      	ldr	r3, [r5, #0]
  2ccdb2:	189b      	adds	r3, r3, r2
  2ccdb4:	68df      	ldr	r7, [r3, #12]
  2ccdb6:	f7ff ffb3 	bl	2ccd20 <_ZN18AchievementManager26GetNumAchievementCompletedEv>
  2ccdba:	682d      	ldr	r5, [r5, #0]
  2ccdbc:	1c06      	adds	r6, r0, #0
  2ccdbe:	2f3f      	cmp	r7, #63
  2ccdc0:	dd00      	ble.n	2ccdc4 <_ZN18AchievementManager18updateProgressStatEv+0x24>
  2ccdc2:	273f      	movs	r7, #63
  2ccdc4:	205a      	movs	r0, #90
  2ccdc6:	4378      	muls	r0, r7
  2ccdc8:	f7b2 e9c2 	blx	27f150 <_stack+0x1ff150>
  2ccdcc:	4b13      	ldr	r3, [pc, #76]	(2cce1c <_ZN18AchievementManager18updateProgressStatEv+0x7c>)
  2ccdce:	4a12      	ldr	r2, [pc, #72]	(2cce18 <_ZN18AchievementManager18updateProgressStatEv+0x78>)
  2ccdd0:	f7b1 ed4a 	blx	27e868 <_stack+0x1fe868>
  2ccdd4:	f7b1 eee6 	blx	27eba4 <_stack+0x1feba4>
  2ccdd8:	4680      	mov	r8, r0
  2ccdda:	00b0      	lsls	r0, r6, #2
  2ccddc:	1986      	adds	r6, r0, r6
  2ccdde:	0070      	lsls	r0, r6, #1
  2ccde0:	f7b2 e9b6 	blx	27f150 <_stack+0x1ff150>
  2ccde4:	4b11      	ldr	r3, [pc, #68]	(2cce2c <_ZN18AchievementManager18updateProgressStatEv+0x8c>)
  2ccde6:	1c06      	adds	r6, r0, #0
  2ccde8:	1c0f      	adds	r7, r1, #0
  2ccdea:	58e3      	ldr	r3, [r4, r3]
  2ccdec:	6818      	ldr	r0, [r3, #0]
  2ccdee:	f7b2 e9b0 	blx	27f150 <_stack+0x1ff150>
  2ccdf2:	1c02      	adds	r2, r0, #0
  2ccdf4:	1c0b      	adds	r3, r1, #0
  2ccdf6:	1c30      	adds	r0, r6, #0
  2ccdf8:	1c39      	adds	r1, r7, #0
  2ccdfa:	f7b1 ed36 	blx	27e868 <_stack+0x1fe868>
  2ccdfe:	f7b1 eed2 	blx	27eba4 <_stack+0x1feba4>
  2cce02:	1c01      	adds	r1, r0, #0
  2cce04:	4640      	mov	r0, r8
  2cce06:	f7b2 e8ea 	blx	27efdc <_stack+0x1fefdc>
  2cce0a:	f7b1 edc4 	blx	27e994 <_stack+0x1fe994>
  2cce0e:	60e8      	str	r0, [r5, #12]
  2cce10:	bc04      	pop	{r2}
  2cce12:	4690      	mov	r8, r2
  2cce14:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cce16:	46c0      	nop			(mov r8, r8)
  2cce18:	00000000 	.word	0x00000000
  2cce1c:	404f8000 	.word	0x404f8000
  2cce20:	003a6dd8 	.word	0x003a6dd8
  2cce24:	00001b1c 	.word	0x00001b1c
  2cce28:	000004ec 	.word	0x000004ec
  2cce2c:	00001ae4 	.word	0x00001ae4
