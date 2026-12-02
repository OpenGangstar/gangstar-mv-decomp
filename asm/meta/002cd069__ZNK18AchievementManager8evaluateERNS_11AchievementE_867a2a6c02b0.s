/* _ZNK18AchievementManager8evaluateERNS_11AchievementE
 * AchievementManager::evaluate(AchievementManager::Achievement&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46550
 * Address: 0x002cd069  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46550
 * Status: analysis listing
 */

002cd068 <_ZNK18AchievementManager8evaluateERNS_11AchievementE>:
  2cd068:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2cd06a:	4b20      	ldr	r3, [pc, #128]	(2cd0ec <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x84>)
  2cd06c:	684a      	ldr	r2, [r1, #4]
  2cd06e:	1c07      	adds	r7, r0, #0
  2cd070:	447b      	add	r3, pc
  2cd072:	1c0d      	adds	r5, r1, #0
  2cd074:	2a00      	cmp	r2, #0
  2cd076:	dd15      	ble.n	2cd0a4 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x3c>
  2cd078:	4a1d      	ldr	r2, [pc, #116]	(2cd0f0 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x88>)
  2cd07a:	2400      	movs	r4, #0
  2cd07c:	589e      	ldr	r6, [r3, r2]
  2cd07e:	e003      	b.n	2cd088 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x20>
  2cd080:	686b      	ldr	r3, [r5, #4]
  2cd082:	3401      	adds	r4, #1
  2cd084:	42a3      	cmp	r3, r4
  2cd086:	dd0d      	ble.n	2cd0a4 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x3c>
  2cd088:	68ab      	ldr	r3, [r5, #8]
  2cd08a:	00a2      	lsls	r2, r4, #2
  2cd08c:	1c38      	adds	r0, r7, #0
  2cd08e:	58d3      	ldr	r3, [r2, r3]
  2cd090:	00d9      	lsls	r1, r3, #3
  2cd092:	1acb      	subs	r3, r1, r3
  2cd094:	6831      	ldr	r1, [r6, #0]
  2cd096:	009b      	lsls	r3, r3, #2
  2cd098:	18c9      	adds	r1, r1, r3
  2cd09a:	f7ff fdd9 	bl	2ccc50 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE>
  2cd09e:	2800      	cmp	r0, #0
  2cd0a0:	d1ee      	bne.n	2cd080 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x18>
  2cd0a2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2cd0a4:	68ab      	ldr	r3, [r5, #8]
  2cd0a6:	681b      	ldr	r3, [r3, #0]
  2cd0a8:	2b24      	cmp	r3, #36
  2cd0aa:	d012      	beq.n	2cd0d2 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x6a>
  2cd0ac:	2b25      	cmp	r3, #37
  2cd0ae:	d005      	beq.n	2cd0bc <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x54>
  2cd0b0:	696a      	ldr	r2, [r5, #20]
  2cd0b2:	2302      	movs	r3, #2
  2cd0b4:	2001      	movs	r0, #1
  2cd0b6:	4313      	orrs	r3, r2
  2cd0b8:	616b      	str	r3, [r5, #20]
  2cd0ba:	e7f2      	b.n	2cd0a2 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x3a>
  2cd0bc:	f03b fe64 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cd0c0:	2103      	movs	r1, #3
  2cd0c2:	2200      	movs	r2, #0
  2cd0c4:	f039 fe2e 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2cd0c8:	2800      	cmp	r0, #0
  2cd0ca:	d0f1      	beq.n	2cd0b0 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x48>
  2cd0cc:	f01a fd88 	bl	2e7be0 <_ZN6Script3runEv>
  2cd0d0:	e7ee      	b.n	2cd0b0 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x48>
  2cd0d2:	f03b fe59 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cd0d6:	214d      	movs	r1, #77
  2cd0d8:	2200      	movs	r2, #0
  2cd0da:	f039 fe23 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2cd0de:	2800      	cmp	r0, #0
  2cd0e0:	d001      	beq.n	2cd0e6 <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x7e>
  2cd0e2:	f01a fd7d 	bl	2e7be0 <_ZN6Script3runEv>
  2cd0e6:	68ab      	ldr	r3, [r5, #8]
  2cd0e8:	681b      	ldr	r3, [r3, #0]
  2cd0ea:	e7df      	b.n	2cd0ac <_ZNK18AchievementManager8evaluateERNS_11AchievementE+0x44>
  2cd0ec:	003a6b14 	.word	0x003a6b14
  2cd0f0:	00001bd8 	.word	0x00001bd8
