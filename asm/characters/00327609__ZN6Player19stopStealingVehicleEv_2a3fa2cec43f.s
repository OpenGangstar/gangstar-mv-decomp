/* _ZN6Player19stopStealingVehicleEv
 * Player::stopStealingVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66647
 * Address: 0x00327609  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66647
 * Status: analysis listing
 */

00327608 <_ZN6Player19stopStealingVehicleEv>:
  327608:	b570      	push	{r4, r5, r6, lr}
  32760a:	4b16      	ldr	r3, [pc, #88]	(327664 <_ZN6Player19stopStealingVehicleEv+0x5c>)
  32760c:	1c04      	adds	r4, r0, #0
  32760e:	58c2      	ldr	r2, [r0, r3]
  327610:	2a00      	cmp	r2, #0
  327612:	d00a      	beq.n	32762a <_ZN6Player19stopStealingVehicleEv+0x22>
  327614:	23a0      	movs	r3, #160
  327616:	009b      	lsls	r3, r3, #2
  327618:	58d3      	ldr	r3, [r2, r3]
  32761a:	2b00      	cmp	r3, #0
  32761c:	d005      	beq.n	32762a <_ZN6Player19stopStealingVehicleEv+0x22>
  32761e:	4912      	ldr	r1, [pc, #72]	(327668 <_ZN6Player19stopStealingVehicleEv+0x60>)
  327620:	2280      	movs	r2, #128
  327622:	0412      	lsls	r2, r2, #16
  327624:	5858      	ldr	r0, [r3, r1]
  327626:	4302      	orrs	r2, r0
  327628:	505a      	str	r2, [r3, r1]
  32762a:	23e2      	movs	r3, #226
  32762c:	2200      	movs	r2, #0
  32762e:	00db      	lsls	r3, r3, #3
  327630:	50e2      	str	r2, [r4, r3]
  327632:	4b0c      	ldr	r3, [pc, #48]	(327664 <_ZN6Player19stopStealingVehicleEv+0x5c>)
  327634:	1d25      	adds	r5, r4, #4
  327636:	1c28      	adds	r0, r5, #0
  327638:	50e2      	str	r2, [r4, r3]
  32763a:	6863      	ldr	r3, [r4, #4]
  32763c:	2100      	movs	r1, #0
  32763e:	6adb      	ldr	r3, [r3, #44]
  327640:	4798      	blx	r3
  327642:	6823      	ldr	r3, [r4, #0]
  327644:	1c20      	adds	r0, r4, #0
  327646:	2100      	movs	r1, #0
  327648:	6a5b      	ldr	r3, [r3, #36]
  32764a:	4798      	blx	r3
  32764c:	4b07      	ldr	r3, [pc, #28]	(32766c <_ZN6Player19stopStealingVehicleEv+0x64>)
  32764e:	2102      	movs	r1, #2
  327650:	1c28      	adds	r0, r5, #0
  327652:	58e2      	ldr	r2, [r4, r3]
  327654:	438a      	bics	r2, r1
  327656:	50e2      	str	r2, [r4, r3]
  327658:	6863      	ldr	r3, [r4, #4]
  32765a:	2100      	movs	r1, #0
  32765c:	69db      	ldr	r3, [r3, #28]
  32765e:	4798      	blx	r3
  327660:	bd70      	pop	{r4, r5, r6, pc}
  327662:	46c0      	nop			(mov r8, r8)
  327664:	00000704 	.word	0x00000704
  327668:	00000584 	.word	0x00000584
  32766c:	00000464 	.word	0x00000464
