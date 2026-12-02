/* _ZN6Player9setWeaponEi
 * Player::setWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49206
 * Address: 0x0032851d  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49206
 * Status: analysis listing
 */

0032851c <_ZN6Player9setWeaponEi>:
  32851c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32851e:	4c15      	ldr	r4, [pc, #84]	(328574 <_ZN6Player9setWeaponEi+0x58>)
  328520:	4b15      	ldr	r3, [pc, #84]	(328578 <_ZN6Player9setWeaponEi+0x5c>)
  328522:	b083      	sub	sp, #12
  328524:	447c      	add	r4, pc
  328526:	58e3      	ldr	r3, [r4, r3]
  328528:	1c0f      	adds	r7, r1, #0
  32852a:	1d06      	adds	r6, r0, #4
  32852c:	681b      	ldr	r3, [r3, #0]
  32852e:	1c05      	adds	r5, r0, #0
  328530:	9301      	str	r3, [sp, #4]
  328532:	6802      	ldr	r2, [r0, #0]
  328534:	2390      	movs	r3, #144
  328536:	58d3      	ldr	r3, [r2, r3]
  328538:	4798      	blx	r3
  32853a:	1c31      	adds	r1, r6, #0
  32853c:	1c03      	adds	r3, r0, #0
  32853e:	1c3a      	adds	r2, r7, #0
  328540:	9801      	ldr	r0, [sp, #4]
  328542:	f79f fc83 	bl	2c7e4c <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos>
  328546:	1c30      	adds	r0, r6, #0
  328548:	f7e3 ff92 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32854c:	2800      	cmp	r0, #0
  32854e:	d00a      	beq.n	328566 <_ZN6Player9setWeaponEi+0x4a>
  328550:	4b0a      	ldr	r3, [pc, #40]	(32857c <_ZN6Player9setWeaponEi+0x60>)
  328552:	1c28      	adds	r0, r5, #0
  328554:	58e3      	ldr	r3, [r4, r3]
  328556:	681c      	ldr	r4, [r3, #0]
  328558:	682b      	ldr	r3, [r5, #0]
  32855a:	6c9b      	ldr	r3, [r3, #72]
  32855c:	4798      	blx	r3
  32855e:	1c01      	adds	r1, r0, #0
  328560:	1c20      	adds	r0, r4, #0
  328562:	f78d feab 	bl	2b62bc <_ZN11CHudManager12setHUDWeaponEP6Weapon>
  328566:	1c30      	adds	r0, r6, #0
  328568:	1c39      	adds	r1, r7, #0
  32856a:	f7ee ffb7 	bl	3174dc <_ZN9Character12changeWeaponEi>
  32856e:	b003      	add	sp, #12
  328570:	bdf0      	pop	{r4, r5, r6, r7, pc}
  328572:	46c0      	nop			(mov r8, r8)
  328574:	0034b660 	.word	0x0034b660
  328578:	00001224 	.word	0x00001224
  32857c:	000034a4 	.word	0x000034a4
