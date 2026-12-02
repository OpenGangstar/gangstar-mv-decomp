/* _ZN18SideMissionManager5startEv
 * SideMissionManager::start()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67648
 * Address: 0x002e466d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67648
 * Status: analysis listing
 */

002e466c <_ZN18SideMissionManager5startEv>:
  2e466c:	b510      	push	{r4, lr}
  2e466e:	4c11      	ldr	r4, [pc, #68]	(2e46b4 <_ZN18SideMissionManager5startEv+0x48>)
  2e4670:	447c      	add	r4, pc
  2e4672:	f7ff fecf 	bl	2e4414 <_ZN18SideMissionManager18isMissionAvailableEv>
  2e4676:	2800      	cmp	r0, #0
  2e4678:	d004      	beq.n	2e4684 <_ZN18SideMissionManager5startEv+0x18>
  2e467a:	4b0f      	ldr	r3, [pc, #60]	(2e46b8 <_ZN18SideMissionManager5startEv+0x4c>)
  2e467c:	58e3      	ldr	r3, [r4, r3]
  2e467e:	681b      	ldr	r3, [r3, #0]
  2e4680:	2b02      	cmp	r3, #2
  2e4682:	d000      	beq.n	2e4686 <_ZN18SideMissionManager5startEv+0x1a>
  2e4684:	bd10      	pop	{r4, pc}
  2e4686:	4b0d      	ldr	r3, [pc, #52]	(2e46bc <_ZN18SideMissionManager5startEv+0x50>)
  2e4688:	2100      	movs	r1, #0
  2e468a:	58e3      	ldr	r3, [r4, r3]
  2e468c:	6818      	ldr	r0, [r3, #0]
  2e468e:	f7d1 fb1f 	bl	2b5cd0 <_ZN11CHudManager13toggleRadioCBEb>
  2e4692:	4b0b      	ldr	r3, [pc, #44]	(2e46c0 <_ZN18SideMissionManager5startEv+0x54>)
  2e4694:	58e3      	ldr	r3, [r4, r3]
  2e4696:	6818      	ldr	r0, [r3, #0]
  2e4698:	6803      	ldr	r3, [r0, #0]
  2e469a:	6c5b      	ldr	r3, [r3, #68]
  2e469c:	4798      	blx	r3
  2e469e:	2800      	cmp	r0, #0
  2e46a0:	d003      	beq.n	2e46aa <_ZN18SideMissionManager5startEv+0x3e>
  2e46a2:	6802      	ldr	r2, [r0, #0]
  2e46a4:	23e0      	movs	r3, #224
  2e46a6:	58d3      	ldr	r3, [r2, r3]
  2e46a8:	4798      	blx	r3
  2e46aa:	f7a0 fc95 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2e46ae:	f7ff ffc5 	bl	2e463c <_ZN12StateMachine9pushStateI17GSSideMissionMenuEEPT_v>
  2e46b2:	e7e7      	b.n	2e4684 <_ZN18SideMissionManager5startEv+0x18>
  2e46b4:	0038f514 	.word	0x0038f514
  2e46b8:	00002410 	.word	0x00002410
  2e46bc:	000034a4 	.word	0x000034a4
  2e46c0:	00002844 	.word	0x00002844
