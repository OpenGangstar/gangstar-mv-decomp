/* _ZN18AchievementManager12recordWeaponEib
 * AchievementManager::recordWeapon(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47381
 * Address: 0x002cd329  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47381
 * Status: analysis listing
 */

002cd328 <_ZN18AchievementManager12recordWeaponEib>:
  2cd328:	b510      	push	{r4, lr}
  2cd32a:	4b10      	ldr	r3, [pc, #64]	(2cd36c <_ZN18AchievementManager12recordWeaponEib+0x44>)
  2cd32c:	447b      	add	r3, pc
  2cd32e:	2a00      	cmp	r2, #0
  2cd330:	d00e      	beq.n	2cd350 <_ZN18AchievementManager12recordWeaponEib+0x28>
  2cd332:	4a0f      	ldr	r2, [pc, #60]	(2cd370 <_ZN18AchievementManager12recordWeaponEib+0x48>)
  2cd334:	589b      	ldr	r3, [r3, r2]
  2cd336:	22f5      	movs	r2, #245
  2cd338:	0092      	lsls	r2, r2, #2
  2cd33a:	681b      	ldr	r3, [r3, #0]
  2cd33c:	189b      	adds	r3, r3, r2
  2cd33e:	2201      	movs	r2, #1
  2cd340:	408a      	lsls	r2, r1
  2cd342:	68d9      	ldr	r1, [r3, #12]
  2cd344:	4391      	bics	r1, r2
  2cd346:	60d9      	str	r1, [r3, #12]
  2cd348:	2123      	movs	r1, #35
  2cd34a:	f7ff ff29 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2cd34e:	bd10      	pop	{r4, pc}
  2cd350:	4a07      	ldr	r2, [pc, #28]	(2cd370 <_ZN18AchievementManager12recordWeaponEib+0x48>)
  2cd352:	589b      	ldr	r3, [r3, r2]
  2cd354:	22f5      	movs	r2, #245
  2cd356:	0092      	lsls	r2, r2, #2
  2cd358:	681b      	ldr	r3, [r3, #0]
  2cd35a:	189b      	adds	r3, r3, r2
  2cd35c:	2201      	movs	r2, #1
  2cd35e:	408a      	lsls	r2, r1
  2cd360:	1c11      	adds	r1, r2, #0
  2cd362:	68da      	ldr	r2, [r3, #12]
  2cd364:	4311      	orrs	r1, r2
  2cd366:	60d9      	str	r1, [r3, #12]
  2cd368:	e7ee      	b.n	2cd348 <_ZN18AchievementManager12recordWeaponEib+0x20>
  2cd36a:	46c0      	nop			(mov r8, r8)
  2cd36c:	003a6858 	.word	0x003a6858
  2cd370:	00001b1c 	.word	0x00001b1c
