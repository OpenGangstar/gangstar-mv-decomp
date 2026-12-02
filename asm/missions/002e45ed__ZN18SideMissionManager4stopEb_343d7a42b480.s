/* _ZN18SideMissionManager4stopEb
 * SideMissionManager::stop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55328
 * Address: 0x002e45ed  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55328
 * Status: analysis listing
 */

002e45ec <_ZN18SideMissionManager4stopEb>:
  2e45ec:	b570      	push	{r4, r5, r6, lr}
  2e45ee:	4c0f      	ldr	r4, [pc, #60]	(2e462c <_ZN18SideMissionManager4stopEb+0x40>)
  2e45f0:	4b0f      	ldr	r3, [pc, #60]	(2e4630 <_ZN18SideMissionManager4stopEb+0x44>)
  2e45f2:	1c01      	adds	r1, r0, #0
  2e45f4:	447c      	add	r4, pc
  2e45f6:	58e5      	ldr	r5, [r4, r3]
  2e45f8:	6828      	ldr	r0, [r5, #0]
  2e45fa:	2800      	cmp	r0, #0
  2e45fc:	d003      	beq.n	2e4606 <_ZN18SideMissionManager4stopEb+0x1a>
  2e45fe:	f7ff f8dd 	bl	2e37bc <_ZN11SideMission4stopEb>
  2e4602:	2300      	movs	r3, #0
  2e4604:	602b      	str	r3, [r5, #0]
  2e4606:	f071 fc69 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e460a:	2200      	movs	r2, #0
  2e460c:	2110      	movs	r1, #16
  2e460e:	2300      	movs	r3, #0
  2e4610:	f070 fbfa 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e4614:	4b07      	ldr	r3, [pc, #28]	(2e4634 <_ZN18SideMissionManager4stopEb+0x48>)
  2e4616:	2100      	movs	r1, #0
  2e4618:	58e3      	ldr	r3, [r4, r3]
  2e461a:	6818      	ldr	r0, [r3, #0]
  2e461c:	f7d1 fb58 	bl	2b5cd0 <_ZN11CHudManager13toggleRadioCBEb>
  2e4620:	4b05      	ldr	r3, [pc, #20]	(2e4638 <_ZN18SideMissionManager4stopEb+0x4c>)
  2e4622:	2200      	movs	r2, #0
  2e4624:	58e3      	ldr	r3, [r4, r3]
  2e4626:	601a      	str	r2, [r3, #0]
  2e4628:	bd70      	pop	{r4, r5, r6, pc}
  2e462a:	46c0      	nop			(mov r8, r8)
  2e462c:	0038f590 	.word	0x0038f590
  2e4630:	00001bf4 	.word	0x00001bf4
  2e4634:	000034a4 	.word	0x000034a4
  2e4638:	00002410 	.word	0x00002410
