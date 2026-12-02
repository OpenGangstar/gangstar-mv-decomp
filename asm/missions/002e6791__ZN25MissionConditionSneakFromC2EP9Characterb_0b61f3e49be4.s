/* _ZN25MissionConditionSneakFromC2EP9Characterb
 * MissionConditionSneakFrom::MissionConditionSneakFrom(Character*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55646
 * Address: 0x002e6791  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: MissionConditionSneakFrom.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55646
 * Status: analysis listing
 */

002e6790 <_ZN25MissionConditionSneakFromC2EP9Characterb>:
  2e6790:	b570      	push	{r4, r5, r6, lr}
  2e6792:	4b0f      	ldr	r3, [pc, #60]	(2e67d0 <_ZN25MissionConditionSneakFromC2EP9Characterb+0x40>)
  2e6794:	1c15      	adds	r5, r2, #0
  2e6796:	4a0f      	ldr	r2, [pc, #60]	(2e67d4 <_ZN25MissionConditionSneakFromC2EP9Characterb+0x44>)
  2e6798:	447b      	add	r3, pc
  2e679a:	6041      	str	r1, [r0, #4]
  2e679c:	589a      	ldr	r2, [r3, r2]
  2e679e:	2300      	movs	r3, #0
  2e67a0:	1c04      	adds	r4, r0, #0
  2e67a2:	3208      	adds	r2, #8
  2e67a4:	6002      	str	r2, [r0, #0]
  2e67a6:	6083      	str	r3, [r0, #8]
  2e67a8:	7303      	strb	r3, [r0, #12]
  2e67aa:	1c08      	adds	r0, r1, #0
  2e67ac:	2102      	movs	r1, #2
  2e67ae:	f7bb fa8f 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e67b2:	6860      	ldr	r0, [r4, #4]
  2e67b4:	2101      	movs	r1, #1
  2e67b6:	2201      	movs	r2, #1
  2e67b8:	f7d0 f8c0 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e67bc:	2d00      	cmp	r5, #0
  2e67be:	d104      	bne.n	2e67ca <_ZN25MissionConditionSneakFromC2EP9Characterb+0x3a>
  2e67c0:	2101      	movs	r1, #1
  2e67c2:	6860      	ldr	r0, [r4, #4]
  2e67c4:	4249      	negs	r1, r1
  2e67c6:	f7bb fa83 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e67ca:	1c20      	adds	r0, r4, #0
  2e67cc:	bd70      	pop	{r4, r5, r6, pc}
  2e67ce:	46c0      	nop			(mov r8, r8)
  2e67d0:	0038d3ec 	.word	0x0038d3ec
  2e67d4:	00003210 	.word	0x00003210
