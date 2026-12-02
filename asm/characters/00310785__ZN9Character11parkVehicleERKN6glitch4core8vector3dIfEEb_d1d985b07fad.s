/* _ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb
 * Character::parkVehicle(glitch::core::vector3d<float> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58128
 * Address: 0x00310785  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58128
 * Status: analysis listing
 */

00310784 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb>:
  310784:	b5f0      	push	{r4, r5, r6, r7, lr}
  310786:	4647      	mov	r7, r8
  310788:	b480      	push	{r7}
  31078a:	4b2e      	ldr	r3, [pc, #184]	(310844 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0xc0>)
  31078c:	1c17      	adds	r7, r2, #0
  31078e:	4a2e      	ldr	r2, [pc, #184]	(310848 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0xc4>)
  310790:	447b      	add	r3, pc
  310792:	b086      	sub	sp, #24
  310794:	589b      	ldr	r3, [r3, r2]
  310796:	1c05      	adds	r5, r0, #0
  310798:	1c0e      	adds	r6, r1, #0
  31079a:	681a      	ldr	r2, [r3, #0]
  31079c:	23e1      	movs	r3, #225
  31079e:	00db      	lsls	r3, r3, #3
  3107a0:	58d4      	ldr	r4, [r2, r3]
  3107a2:	23c0      	movs	r3, #192
  3107a4:	005b      	lsls	r3, r3, #1
  3107a6:	58e3      	ldr	r3, [r4, r3]
  3107a8:	03da      	lsls	r2, r3, #15
  3107aa:	d53b      	bpl.n	310824 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0xa0>
  3107ac:	1c20      	adds	r0, r4, #0
  3107ae:	f78d feb5 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  3107b2:	4680      	mov	r8, r0
  3107b4:	1c20      	adds	r0, r4, #0
  3107b6:	f78d fe99 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  3107ba:	4643      	mov	r3, r8
  3107bc:	9300      	str	r3, [sp, #0]
  3107be:	9001      	str	r0, [sp, #4]
  3107c0:	2111      	movs	r1, #17
  3107c2:	1c30      	adds	r0, r6, #0
  3107c4:	1c22      	adds	r2, r4, #0
  3107c6:	1c3b      	adds	r3, r7, #0
  3107c8:	f01e f920 	bl	32ea0c <_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb>
  3107cc:	1e06      	subs	r6, r0, #0
  3107ce:	d025      	beq.n	31081c <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x98>
  3107d0:	6873      	ldr	r3, [r6, #4]
  3107d2:	af03      	add	r7, sp, #12
  3107d4:	1c28      	adds	r0, r5, #0
  3107d6:	9303      	str	r3, [sp, #12]
  3107d8:	68b3      	ldr	r3, [r6, #8]
  3107da:	607b      	str	r3, [r7, #4]
  3107dc:	68f3      	ldr	r3, [r6, #12]
  3107de:	60bb      	str	r3, [r7, #8]
  3107e0:	69a2      	ldr	r2, [r4, #24]
  3107e2:	239c      	movs	r3, #156
  3107e4:	4690      	mov	r8, r2
  3107e6:	682a      	ldr	r2, [r5, #0]
  3107e8:	58d3      	ldr	r3, [r2, r3]
  3107ea:	4798      	blx	r3
  3107ec:	1c03      	adds	r3, r0, #0
  3107ee:	6899      	ldr	r1, [r3, #8]
  3107f0:	6940      	ldr	r0, [r0, #20]
  3107f2:	f76e e858 	blx	27e8a4 <_stack+0x1fe8a4>
  3107f6:	2300      	movs	r3, #0
  3107f8:	1c02      	adds	r2, r0, #0
  3107fa:	1c39      	adds	r1, r7, #0
  3107fc:	4640      	mov	r0, r8
  3107fe:	9300      	str	r3, [sp, #0]
  310800:	f79e f918 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  310804:	60b8      	str	r0, [r7, #8]
  310806:	6823      	ldr	r3, [r4, #0]
  310808:	1c31      	adds	r1, r6, #0
  31080a:	3110      	adds	r1, #16
  31080c:	6f5b      	ldr	r3, [r3, #116]
  31080e:	1c20      	adds	r0, r4, #0
  310810:	4798      	blx	r3
  310812:	6823      	ldr	r3, [r4, #0]
  310814:	1c20      	adds	r0, r4, #0
  310816:	1c39      	adds	r1, r7, #0
  310818:	6edb      	ldr	r3, [r3, #108]
  31081a:	4798      	blx	r3
  31081c:	b006      	add	sp, #24
  31081e:	bc04      	pop	{r2}
  310820:	4690      	mov	r8, r2
  310822:	bdf0      	pop	{r4, r5, r6, r7, pc}
  310824:	6922      	ldr	r2, [r4, #16]
  310826:	2a00      	cmp	r2, #0
  310828:	d0f8      	beq.n	31081c <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x98>
  31082a:	238e      	movs	r3, #142
  31082c:	005b      	lsls	r3, r3, #1
  31082e:	58d3      	ldr	r3, [r2, r3]
  310830:	07da      	lsls	r2, r3, #31
  310832:	d5f3      	bpl.n	31081c <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x98>
  310834:	69e3      	ldr	r3, [r4, #28]
  310836:	2b00      	cmp	r3, #0
  310838:	d0b8      	beq.n	3107ac <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x28>
  31083a:	88a3      	ldrh	r3, [r4, #4]
  31083c:	051a      	lsls	r2, r3, #20
  31083e:	d5ed      	bpl.n	31081c <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x98>
  310840:	e7b4      	b.n	3107ac <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x28>
  310842:	46c0      	nop			(mov r8, r8)
  310844:	003633f4 	.word	0x003633f4
  310848:	00002844 	.word	0x00002844
