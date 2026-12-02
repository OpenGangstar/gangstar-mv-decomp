/* _ZN9Character7OnSpawnEv
 * Character::OnSpawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60959
 * Address: 0x0031067d  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60959
 * Status: analysis listing
 */

0031067c <_ZN9Character7OnSpawnEv>:
  31067c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31067e:	4b23      	ldr	r3, [pc, #140]	(31070c <_ZN9Character7OnSpawnEv+0x90>)
  310680:	4a23      	ldr	r2, [pc, #140]	(310710 <_ZN9Character7OnSpawnEv+0x94>)
  310682:	b085      	sub	sp, #20
  310684:	447b      	add	r3, pc
  310686:	589a      	ldr	r2, [r3, r2]
  310688:	2324      	movs	r3, #36
  31068a:	5cc3      	ldrb	r3, [r0, r3]
  31068c:	1c04      	adds	r4, r0, #0
  31068e:	5cd3      	ldrb	r3, [r2, r3]
  310690:	2bff      	cmp	r3, #255
  310692:	d002      	beq.n	31069a <_ZN9Character7OnSpawnEv+0x1e>
  310694:	6903      	ldr	r3, [r0, #16]
  310696:	2b00      	cmp	r3, #0
  310698:	d032      	beq.n	310700 <_ZN9Character7OnSpawnEv+0x84>
  31069a:	88a2      	ldrh	r2, [r4, #4]
  31069c:	2302      	movs	r3, #2
  31069e:	1c20      	adds	r0, r4, #0
  3106a0:	4313      	orrs	r3, r2
  3106a2:	80a3      	strh	r3, [r4, #4]
  3106a4:	f78e ffe0 	bl	29f668 <_ZN11LevelObject7OnSpawnEv>
  3106a8:	6920      	ldr	r0, [r4, #16]
  3106aa:	2101      	movs	r1, #1
  3106ac:	2500      	movs	r5, #0
  3106ae:	6803      	ldr	r3, [r0, #0]
  3106b0:	26c4      	movs	r6, #196
  3106b2:	0076      	lsls	r6, r6, #1
  3106b4:	6c9b      	ldr	r3, [r3, #72]
  3106b6:	4798      	blx	r3
  3106b8:	23bc      	movs	r3, #188
  3106ba:	009b      	lsls	r3, r3, #2
  3106bc:	58e0      	ldr	r0, [r4, r3]
  3106be:	2101      	movs	r1, #1
  3106c0:	6803      	ldr	r3, [r0, #0]
  3106c2:	6c9b      	ldr	r3, [r3, #72]
  3106c4:	4798      	blx	r3
  3106c6:	6822      	ldr	r2, [r4, #0]
  3106c8:	23b0      	movs	r3, #176
  3106ca:	1c20      	adds	r0, r4, #0
  3106cc:	58d3      	ldr	r3, [r2, r3]
  3106ce:	4798      	blx	r3
  3106d0:	6823      	ldr	r3, [r4, #0]
  3106d2:	9500      	str	r5, [sp, #0]
  3106d4:	9501      	str	r5, [sp, #4]
  3106d6:	9502      	str	r5, [sp, #8]
  3106d8:	22fe      	movs	r2, #254
  3106da:	599f      	ldr	r7, [r3, r6]
  3106dc:	1c20      	adds	r0, r4, #0
  3106de:	2153      	movs	r1, #83
  3106e0:	0592      	lsls	r2, r2, #22
  3106e2:	2300      	movs	r3, #0
  3106e4:	47b8      	blx	r7
  3106e6:	6823      	ldr	r3, [r4, #0]
  3106e8:	9500      	str	r5, [sp, #0]
  3106ea:	9501      	str	r5, [sp, #4]
  3106ec:	9502      	str	r5, [sp, #8]
  3106ee:	22fe      	movs	r2, #254
  3106f0:	599d      	ldr	r5, [r3, r6]
  3106f2:	1c20      	adds	r0, r4, #0
  3106f4:	215b      	movs	r1, #91
  3106f6:	0592      	lsls	r2, r2, #22
  3106f8:	2300      	movs	r3, #0
  3106fa:	47a8      	blx	r5
  3106fc:	b005      	add	sp, #20
  3106fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  310700:	6803      	ldr	r3, [r0, #0]
  310702:	2100      	movs	r1, #0
  310704:	2200      	movs	r2, #0
  310706:	681b      	ldr	r3, [r3, #0]
  310708:	4798      	blx	r3
  31070a:	e7c6      	b.n	31069a <_ZN9Character7OnSpawnEv+0x1e>
  31070c:	00363500 	.word	0x00363500
  310710:	00001e74 	.word	0x00001e74
