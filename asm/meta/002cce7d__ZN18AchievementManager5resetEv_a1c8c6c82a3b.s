/* _ZN18AchievementManager5resetEv
 * AchievementManager::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52274
 * Address: 0x002cce7d  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52274
 * Status: analysis listing
 */

002cce7c <_ZN18AchievementManager5resetEv>:
  2cce7c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2cce7e:	4d27      	ldr	r5, [pc, #156]	(2ccf1c <_ZN18AchievementManager5resetEv+0xa0>)
  2cce80:	4b27      	ldr	r3, [pc, #156]	(2ccf20 <_ZN18AchievementManager5resetEv+0xa4>)
  2cce82:	447d      	add	r5, pc
  2cce84:	58e8      	ldr	r0, [r5, r3]
  2cce86:	6803      	ldr	r3, [r0, #0]
  2cce88:	2b00      	cmp	r3, #0
  2cce8a:	dd0c      	ble.n	2ccea6 <_ZN18AchievementManager5resetEv+0x2a>
  2cce8c:	4925      	ldr	r1, [pc, #148]	(2ccf24 <_ZN18AchievementManager5resetEv+0xa8>)
  2cce8e:	2200      	movs	r2, #0
  2cce90:	2300      	movs	r3, #0
  2cce92:	586e      	ldr	r6, [r5, r1]
  2cce94:	2400      	movs	r4, #0
  2cce96:	6831      	ldr	r1, [r6, #0]
  2cce98:	3301      	adds	r3, #1
  2cce9a:	1889      	adds	r1, r1, r2
  2cce9c:	60cc      	str	r4, [r1, #12]
  2cce9e:	6801      	ldr	r1, [r0, #0]
  2ccea0:	321c      	adds	r2, #28
  2ccea2:	4299      	cmp	r1, r3
  2ccea4:	dcf7      	bgt.n	2cce96 <_ZN18AchievementManager5resetEv+0x1a>
  2ccea6:	4b20      	ldr	r3, [pc, #128]	(2ccf28 <_ZN18AchievementManager5resetEv+0xac>)
  2ccea8:	58ec      	ldr	r4, [r5, r3]
  2cceaa:	6823      	ldr	r3, [r4, #0]
  2cceac:	2b00      	cmp	r3, #0
  2cceae:	dd0e      	ble.n	2ccece <_ZN18AchievementManager5resetEv+0x52>
  2cceb0:	491e      	ldr	r1, [pc, #120]	(2ccf2c <_ZN18AchievementManager5resetEv+0xb0>)
  2cceb2:	2200      	movs	r2, #0
  2cceb4:	2300      	movs	r3, #0
  2cceb6:	586f      	ldr	r7, [r5, r1]
  2cceb8:	2602      	movs	r6, #2
  2cceba:	6839      	ldr	r1, [r7, #0]
  2ccebc:	3301      	adds	r3, #1
  2ccebe:	1889      	adds	r1, r1, r2
  2ccec0:	68c8      	ldr	r0, [r1, #12]
  2ccec2:	321c      	adds	r2, #28
  2ccec4:	43b0      	bics	r0, r6
  2ccec6:	60c8      	str	r0, [r1, #12]
  2ccec8:	6821      	ldr	r1, [r4, #0]
  2cceca:	4299      	cmp	r1, r3
  2ccecc:	dcf5      	bgt.n	2cceba <_ZN18AchievementManager5resetEv+0x3e>
  2ccece:	4b18      	ldr	r3, [pc, #96]	(2ccf30 <_ZN18AchievementManager5resetEv+0xb4>)
  2cced0:	58ec      	ldr	r4, [r5, r3]
  2cced2:	6823      	ldr	r3, [r4, #0]
  2cced4:	2b00      	cmp	r3, #0
  2cced6:	dd0e      	ble.n	2ccef6 <_ZN18AchievementManager5resetEv+0x7a>
  2cced8:	4916      	ldr	r1, [pc, #88]	(2ccf34 <_ZN18AchievementManager5resetEv+0xb8>)
  2cceda:	2200      	movs	r2, #0
  2ccedc:	2300      	movs	r3, #0
  2ccede:	586f      	ldr	r7, [r5, r1]
  2ccee0:	2602      	movs	r6, #2
  2ccee2:	6839      	ldr	r1, [r7, #0]
  2ccee4:	3301      	adds	r3, #1
  2ccee6:	1889      	adds	r1, r1, r2
  2ccee8:	6948      	ldr	r0, [r1, #20]
  2cceea:	321c      	adds	r2, #28
  2cceec:	43b0      	bics	r0, r6
  2cceee:	6148      	str	r0, [r1, #20]
  2ccef0:	6821      	ldr	r1, [r4, #0]
  2ccef2:	4299      	cmp	r1, r3
  2ccef4:	dcf5      	bgt.n	2ccee2 <_ZN18AchievementManager5resetEv+0x66>
  2ccef6:	4e10      	ldr	r6, [pc, #64]	(2ccf38 <_ZN18AchievementManager5resetEv+0xbc>)
  2ccef8:	59ab      	ldr	r3, [r5, r6]
  2ccefa:	6818      	ldr	r0, [r3, #0]
  2ccefc:	4298      	cmp	r0, r3
  2ccefe:	d101      	bne.n	2ccf04 <_ZN18AchievementManager5resetEv+0x88>
  2ccf00:	e007      	b.n	2ccf12 <_ZN18AchievementManager5resetEv+0x96>
  2ccf02:	1c20      	adds	r0, r4, #0
  2ccf04:	2100      	movs	r1, #0
  2ccf06:	6804      	ldr	r4, [r0, #0]
  2ccf08:	f7b4 fa56 	bl	2813b8 <_Z10CustomFreePvi>
  2ccf0c:	59ab      	ldr	r3, [r5, r6]
  2ccf0e:	429c      	cmp	r4, r3
  2ccf10:	d1f7      	bne.n	2ccf02 <_ZN18AchievementManager5resetEv+0x86>
  2ccf12:	59ab      	ldr	r3, [r5, r6]
  2ccf14:	601b      	str	r3, [r3, #0]
  2ccf16:	605b      	str	r3, [r3, #4]
  2ccf18:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2ccf1a:	46c0      	nop			(mov r8, r8)
  2ccf1c:	003a6d02 	.word	0x003a6d02
  2ccf20:	00003500 	.word	0x00003500
  2ccf24:	00001b1c 	.word	0x00001b1c
  2ccf28:	000013a4 	.word	0x000013a4
  2ccf2c:	00001bd8 	.word	0x00001bd8
  2ccf30:	00001ae4 	.word	0x00001ae4
  2ccf34:	00002bc8 	.word	0x00002bc8
  2ccf38:	00002b84 	.word	0x00002b84
