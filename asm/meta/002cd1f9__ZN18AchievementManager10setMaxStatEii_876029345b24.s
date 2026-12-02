/* _ZN18AchievementManager10setMaxStatEii
 * AchievementManager::setMaxStat(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65247
 * Address: 0x002cd1f9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65247
 * Status: analysis listing
 */

002cd1f8 <_ZN18AchievementManager10setMaxStatEii>:
  2cd1f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cd1fa:	4647      	mov	r7, r8
  2cd1fc:	b480      	push	{r7}
  2cd1fe:	4b0d      	ldr	r3, [pc, #52]	(2cd234 <_ZN18AchievementManager10setMaxStatEii+0x3c>)
  2cd200:	1c17      	adds	r7, r2, #0
  2cd202:	4a0d      	ldr	r2, [pc, #52]	(2cd238 <_ZN18AchievementManager10setMaxStatEii+0x40>)
  2cd204:	447b      	add	r3, pc
  2cd206:	4680      	mov	r8, r0
  2cd208:	589e      	ldr	r6, [r3, r2]
  2cd20a:	00cd      	lsls	r5, r1, #3
  2cd20c:	1a6d      	subs	r5, r5, r1
  2cd20e:	6830      	ldr	r0, [r6, #0]
  2cd210:	00ad      	lsls	r5, r5, #2
  2cd212:	1c0c      	adds	r4, r1, #0
  2cd214:	1940      	adds	r0, r0, r5
  2cd216:	f7ff fcef 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cd21a:	42b8      	cmp	r0, r7
  2cd21c:	da06      	bge.n	2cd22c <_ZN18AchievementManager10setMaxStatEii+0x34>
  2cd21e:	6833      	ldr	r3, [r6, #0]
  2cd220:	4640      	mov	r0, r8
  2cd222:	1c21      	adds	r1, r4, #0
  2cd224:	195d      	adds	r5, r3, r5
  2cd226:	60ef      	str	r7, [r5, #12]
  2cd228:	f7ff ffba 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2cd22c:	bc04      	pop	{r2}
  2cd22e:	4690      	mov	r8, r2
  2cd230:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cd232:	46c0      	nop			(mov r8, r8)
  2cd234:	003a6980 	.word	0x003a6980
  2cd238:	00001b1c 	.word	0x00001b1c
