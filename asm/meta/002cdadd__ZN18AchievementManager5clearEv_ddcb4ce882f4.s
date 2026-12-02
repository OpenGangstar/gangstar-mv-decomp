/* _ZN18AchievementManager5clearEv
 * AchievementManager::clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58743
 * Address: 0x002cdadd  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58743
 * Status: analysis listing
 */

002cdadc <_ZN18AchievementManager5clearEv>:
  2cdadc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cdade:	4647      	mov	r7, r8
  2cdae0:	b480      	push	{r7}
  2cdae2:	4c30      	ldr	r4, [pc, #192]	(2cdba4 <_ZN18AchievementManager5clearEv+0xc8>)
  2cdae4:	4f30      	ldr	r7, [pc, #192]	(2cdba8 <_ZN18AchievementManager5clearEv+0xcc>)
  2cdae6:	447c      	add	r4, pc
  2cdae8:	59e3      	ldr	r3, [r4, r7]
  2cdaea:	6818      	ldr	r0, [r3, #0]
  2cdaec:	2800      	cmp	r0, #0
  2cdaee:	d014      	beq.n	2cdb1a <_ZN18AchievementManager5clearEv+0x3e>
  2cdaf0:	1f03      	subs	r3, r0, #4
  2cdaf2:	681b      	ldr	r3, [r3, #0]
  2cdaf4:	00dd      	lsls	r5, r3, #3
  2cdaf6:	1aed      	subs	r5, r5, r3
  2cdaf8:	00ad      	lsls	r5, r5, #2
  2cdafa:	1945      	adds	r5, r0, r5
  2cdafc:	42a8      	cmp	r0, r5
  2cdafe:	d009      	beq.n	2cdb14 <_ZN18AchievementManager5clearEv+0x38>
  2cdb00:	3d1c      	subs	r5, #28
  2cdb02:	1c28      	adds	r0, r5, #0
  2cdb04:	f7ff fdd6 	bl	2cd6b4 <_ZN18AchievementManager4StatD1Ev>
  2cdb08:	59e3      	ldr	r3, [r4, r7]
  2cdb0a:	1c2e      	adds	r6, r5, #0
  2cdb0c:	3d1c      	subs	r5, #28
  2cdb0e:	6818      	ldr	r0, [r3, #0]
  2cdb10:	42b0      	cmp	r0, r6
  2cdb12:	d1f6      	bne.n	2cdb02 <_ZN18AchievementManager5clearEv+0x26>
  2cdb14:	3808      	subs	r0, #8
  2cdb16:	f7b3 fc7f 	bl	281418 <_ZdaPv>
  2cdb1a:	59e3      	ldr	r3, [r4, r7]
  2cdb1c:	4f23      	ldr	r7, [pc, #140]	(2cdbac <_ZN18AchievementManager5clearEv+0xd0>)
  2cdb1e:	2200      	movs	r2, #0
  2cdb20:	601a      	str	r2, [r3, #0]
  2cdb22:	59e3      	ldr	r3, [r4, r7]
  2cdb24:	6818      	ldr	r0, [r3, #0]
  2cdb26:	2800      	cmp	r0, #0
  2cdb28:	d014      	beq.n	2cdb54 <_ZN18AchievementManager5clearEv+0x78>
  2cdb2a:	1f03      	subs	r3, r0, #4
  2cdb2c:	681b      	ldr	r3, [r3, #0]
  2cdb2e:	00dd      	lsls	r5, r3, #3
  2cdb30:	1aed      	subs	r5, r5, r3
  2cdb32:	00ad      	lsls	r5, r5, #2
  2cdb34:	1945      	adds	r5, r0, r5
  2cdb36:	42a8      	cmp	r0, r5
  2cdb38:	d009      	beq.n	2cdb4e <_ZN18AchievementManager5clearEv+0x72>
  2cdb3a:	3d1c      	subs	r5, #28
  2cdb3c:	1c28      	adds	r0, r5, #0
  2cdb3e:	f7ff fdc9 	bl	2cd6d4 <_ZN18AchievementManager15AchievementRuleD1Ev>
  2cdb42:	59e3      	ldr	r3, [r4, r7]
  2cdb44:	1c2e      	adds	r6, r5, #0
  2cdb46:	3d1c      	subs	r5, #28
  2cdb48:	6818      	ldr	r0, [r3, #0]
  2cdb4a:	42b0      	cmp	r0, r6
  2cdb4c:	d1f6      	bne.n	2cdb3c <_ZN18AchievementManager5clearEv+0x60>
  2cdb4e:	3808      	subs	r0, #8
  2cdb50:	f7b3 fc62 	bl	281418 <_ZdaPv>
  2cdb54:	59e3      	ldr	r3, [r4, r7]
  2cdb56:	4f16      	ldr	r7, [pc, #88]	(2cdbb0 <_ZN18AchievementManager5clearEv+0xd4>)
  2cdb58:	2200      	movs	r2, #0
  2cdb5a:	601a      	str	r2, [r3, #0]
  2cdb5c:	59e3      	ldr	r3, [r4, r7]
  2cdb5e:	6818      	ldr	r0, [r3, #0]
  2cdb60:	2800      	cmp	r0, #0
  2cdb62:	d019      	beq.n	2cdb98 <_ZN18AchievementManager5clearEv+0xbc>
  2cdb64:	1f03      	subs	r3, r0, #4
  2cdb66:	681b      	ldr	r3, [r3, #0]
  2cdb68:	00dd      	lsls	r5, r3, #3
  2cdb6a:	1aed      	subs	r5, r5, r3
  2cdb6c:	00ad      	lsls	r5, r5, #2
  2cdb6e:	1945      	adds	r5, r0, r5
  2cdb70:	42a8      	cmp	r0, r5
  2cdb72:	d00e      	beq.n	2cdb92 <_ZN18AchievementManager5clearEv+0xb6>
  2cdb74:	3d1c      	subs	r5, #28
  2cdb76:	4690      	mov	r8, r2
  2cdb78:	68a8      	ldr	r0, [r5, #8]
  2cdb7a:	1c2e      	adds	r6, r5, #0
  2cdb7c:	2800      	cmp	r0, #0
  2cdb7e:	d001      	beq.n	2cdb84 <_ZN18AchievementManager5clearEv+0xa8>
  2cdb80:	f7b3 fc4a 	bl	281418 <_ZdaPv>
  2cdb84:	4643      	mov	r3, r8
  2cdb86:	60ab      	str	r3, [r5, #8]
  2cdb88:	59e3      	ldr	r3, [r4, r7]
  2cdb8a:	3d1c      	subs	r5, #28
  2cdb8c:	6818      	ldr	r0, [r3, #0]
  2cdb8e:	42b0      	cmp	r0, r6
  2cdb90:	d1f2      	bne.n	2cdb78 <_ZN18AchievementManager5clearEv+0x9c>
  2cdb92:	3808      	subs	r0, #8
  2cdb94:	f7b3 fc40 	bl	281418 <_ZdaPv>
  2cdb98:	59e3      	ldr	r3, [r4, r7]
  2cdb9a:	2200      	movs	r2, #0
  2cdb9c:	601a      	str	r2, [r3, #0]
  2cdb9e:	bc04      	pop	{r2}
  2cdba0:	4690      	mov	r8, r2
  2cdba2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cdba4:	003a609e 	.word	0x003a609e
  2cdba8:	00001b1c 	.word	0x00001b1c
  2cdbac:	00001bd8 	.word	0x00001bd8
  2cdbb0:	00002bc8 	.word	0x00002bc8
