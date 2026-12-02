/* _ZN15FactionsManager11getInstanceEv
 * FactionsManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67743
 * Address: 0x002c36fd  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager; source-marker subsystem differs:combat
 * Source file candidate: Explosion.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67743
 * Status: analysis listing
 */

002c36fc <_ZN15FactionsManager11getInstanceEv>:
  2c36fc:	b570      	push	{r4, r5, r6, lr}
  2c36fe:	4b0c      	ldr	r3, [pc, #48]	(2c3730 <_ZN15FactionsManager11getInstanceEv+0x34>)
  2c3700:	4a0c      	ldr	r2, [pc, #48]	(2c3734 <_ZN15FactionsManager11getInstanceEv+0x38>)
  2c3702:	447b      	add	r3, pc
  2c3704:	589c      	ldr	r4, [r3, r2]
  2c3706:	6820      	ldr	r0, [r4, #0]
  2c3708:	2800      	cmp	r0, #0
  2c370a:	d000      	beq.n	2c370e <_ZN15FactionsManager11getInstanceEv+0x12>
  2c370c:	bd70      	pop	{r4, r5, r6, pc}
  2c370e:	490a      	ldr	r1, [pc, #40]	(2c3738 <_ZN15FactionsManager11getInstanceEv+0x3c>)
  2c3710:	2231      	movs	r2, #49
  2c3712:	2001      	movs	r0, #1
  2c3714:	1859      	adds	r1, r3, r1
  2c3716:	2301      	movs	r3, #1
  2c3718:	f7bd ff02 	bl	281520 <_Z11CustomAllocjPKcii>
  2c371c:	1c05      	adds	r5, r0, #0
  2c371e:	f05e fae7 	bl	321cf0 <_ZN15FactionsManagerC1Ev>
  2c3722:	1c28      	adds	r0, r5, #0
  2c3724:	6025      	str	r5, [r4, #0]
  2c3726:	f05e fb9f 	bl	321e68 <_ZN15FactionsManager4initEv>
  2c372a:	6820      	ldr	r0, [r4, #0]
  2c372c:	e7ee      	b.n	2c370c <_ZN15FactionsManager11getInstanceEv+0x10>
  2c372e:	46c0      	nop			(mov r8, r8)
  2c3730:	003b0482 	.word	0x003b0482
  2c3734:	00002214 	.word	0x00002214
  2c3738:	fff467a8 	.word	0xfff467a8
