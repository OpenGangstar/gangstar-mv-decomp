/* _ZN18AchievementManager12recordDamageEi
 * AchievementManager::recordDamage(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58013
 * Address: 0x002cd255  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58013
 * Status: analysis listing
 */

002cd254 <_ZN18AchievementManager12recordDamageEi>:
  2cd254:	b570      	push	{r4, r5, r6, lr}
  2cd256:	4b0b      	ldr	r3, [pc, #44]	(2cd284 <_ZN18AchievementManager12recordDamageEi+0x30>)
  2cd258:	4a0b      	ldr	r2, [pc, #44]	(2cd288 <_ZN18AchievementManager12recordDamageEi+0x34>)
  2cd25a:	1c06      	adds	r6, r0, #0
  2cd25c:	447b      	add	r3, pc
  2cd25e:	589c      	ldr	r4, [r3, r2]
  2cd260:	1c0d      	adds	r5, r1, #0
  2cd262:	6820      	ldr	r0, [r4, #0]
  2cd264:	30dd      	adds	r0, #221
  2cd266:	30ff      	adds	r0, #255
  2cd268:	f7ff fcc6 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cd26c:	1c30      	adds	r0, r6, #0
  2cd26e:	1c2a      	adds	r2, r5, #0
  2cd270:	2111      	movs	r1, #17
  2cd272:	f7ff ffc1 	bl	2cd1f8 <_ZN18AchievementManager10setMaxStatEii>
  2cd276:	6820      	ldr	r0, [r4, #0]
  2cd278:	30dd      	adds	r0, #221
  2cd27a:	30ff      	adds	r0, #255
  2cd27c:	f7ff fcbc 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cd280:	bd70      	pop	{r4, r5, r6, pc}
  2cd282:	46c0      	nop			(mov r8, r8)
  2cd284:	003a6928 	.word	0x003a6928
  2cd288:	00001b1c 	.word	0x00001b1c
