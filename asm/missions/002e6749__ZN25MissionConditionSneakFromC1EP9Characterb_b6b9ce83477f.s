/* _ZN25MissionConditionSneakFromC1EP9Characterb
 * MissionConditionSneakFrom::MissionConditionSneakFrom(Character*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47015
 * Address: 0x002e6749  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: MissionConditionSneakFrom.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47015
 * Status: analysis listing
 */

002e6748 <_ZN25MissionConditionSneakFromC1EP9Characterb>:
  2e6748:	b570      	push	{r4, r5, r6, lr}
  2e674a:	4b0f      	ldr	r3, [pc, #60]	(2e6788 <_ZN25MissionConditionSneakFromC1EP9Characterb+0x40>)
  2e674c:	1c15      	adds	r5, r2, #0
  2e674e:	4a0f      	ldr	r2, [pc, #60]	(2e678c <_ZN25MissionConditionSneakFromC1EP9Characterb+0x44>)
  2e6750:	447b      	add	r3, pc
  2e6752:	6041      	str	r1, [r0, #4]
  2e6754:	589a      	ldr	r2, [r3, r2]
  2e6756:	2300      	movs	r3, #0
  2e6758:	1c04      	adds	r4, r0, #0
  2e675a:	3208      	adds	r2, #8
  2e675c:	6002      	str	r2, [r0, #0]
  2e675e:	6083      	str	r3, [r0, #8]
  2e6760:	7303      	strb	r3, [r0, #12]
  2e6762:	1c08      	adds	r0, r1, #0
  2e6764:	2102      	movs	r1, #2
  2e6766:	f7bb fab3 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e676a:	6860      	ldr	r0, [r4, #4]
  2e676c:	2101      	movs	r1, #1
  2e676e:	2201      	movs	r2, #1
  2e6770:	f7d0 f8e4 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e6774:	2d00      	cmp	r5, #0
  2e6776:	d104      	bne.n	2e6782 <_ZN25MissionConditionSneakFromC1EP9Characterb+0x3a>
  2e6778:	2101      	movs	r1, #1
  2e677a:	6860      	ldr	r0, [r4, #4]
  2e677c:	4249      	negs	r1, r1
  2e677e:	f7bb faa7 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6782:	1c20      	adds	r0, r4, #0
  2e6784:	bd70      	pop	{r4, r5, r6, pc}
  2e6786:	46c0      	nop			(mov r8, r8)
  2e6788:	0038d434 	.word	0x0038d434
  2e678c:	00003210 	.word	0x00003210
