/* _ZN18AchievementManager10updateRuleEi
 * AchievementManager::updateRule(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55179
 * Address: 0x002cd139  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55179
 * Status: analysis listing
 */

002cd138 <_ZN18AchievementManager10updateRuleEi>:
  2cd138:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2cd13a:	4657      	mov	r7, sl
  2cd13c:	4646      	mov	r6, r8
  2cd13e:	b4c0      	push	{r6, r7}
  2cd140:	4d15      	ldr	r5, [pc, #84]	(2cd198 <_ZN18AchievementManager10updateRuleEi+0x60>)
  2cd142:	4a16      	ldr	r2, [pc, #88]	(2cd19c <_ZN18AchievementManager10updateRuleEi+0x64>)
  2cd144:	00ce      	lsls	r6, r1, #3
  2cd146:	447d      	add	r5, pc
  2cd148:	58ac      	ldr	r4, [r5, r2]
  2cd14a:	1a76      	subs	r6, r6, r1
  2cd14c:	00b6      	lsls	r6, r6, #2
  2cd14e:	6821      	ldr	r1, [r4, #0]
  2cd150:	1c07      	adds	r7, r0, #0
  2cd152:	4690      	mov	r8, r2
  2cd154:	1989      	adds	r1, r1, r6
  2cd156:	f7ff fd7b 	bl	2ccc50 <_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE>
  2cd15a:	2800      	cmp	r0, #0
  2cd15c:	d017      	beq.n	2cd18e <_ZN18AchievementManager10updateRuleEi+0x56>
  2cd15e:	6822      	ldr	r2, [r4, #0]
  2cd160:	1992      	adds	r2, r2, r6
  2cd162:	6913      	ldr	r3, [r2, #16]
  2cd164:	6952      	ldr	r2, [r2, #20]
  2cd166:	1ad2      	subs	r2, r2, r3
  2cd168:	1092      	asrs	r2, r2, #2
  2cd16a:	4692      	mov	sl, r2
  2cd16c:	2a00      	cmp	r2, #0
  2cd16e:	dd0e      	ble.n	2cd18e <_ZN18AchievementManager10updateRuleEi+0x56>
  2cd170:	2400      	movs	r4, #0
  2cd172:	e004      	b.n	2cd17e <_ZN18AchievementManager10updateRuleEi+0x46>
  2cd174:	4642      	mov	r2, r8
  2cd176:	58ab      	ldr	r3, [r5, r2]
  2cd178:	681b      	ldr	r3, [r3, #0]
  2cd17a:	199b      	adds	r3, r3, r6
  2cd17c:	691b      	ldr	r3, [r3, #16]
  2cd17e:	00a2      	lsls	r2, r4, #2
  2cd180:	58d1      	ldr	r1, [r2, r3]
  2cd182:	1c38      	adds	r0, r7, #0
  2cd184:	3401      	adds	r4, #1
  2cd186:	f7ff ffb5 	bl	2cd0f4 <_ZN18AchievementManager16checkAchievementEi>
  2cd18a:	4554      	cmp	r4, sl
  2cd18c:	dbf2      	blt.n	2cd174 <_ZN18AchievementManager10updateRuleEi+0x3c>
  2cd18e:	bc0c      	pop	{r2, r3}
  2cd190:	4690      	mov	r8, r2
  2cd192:	469a      	mov	sl, r3
  2cd194:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2cd196:	46c0      	nop			(mov r8, r8)
  2cd198:	003a6a3e 	.word	0x003a6a3e
  2cd19c:	00001bd8 	.word	0x00001bd8
