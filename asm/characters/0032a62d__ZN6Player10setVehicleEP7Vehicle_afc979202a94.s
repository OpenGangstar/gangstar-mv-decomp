/* _ZN6Player10setVehicleEP7Vehicle
 * Player::setVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68349
 * Address: 0x0032a62d  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68349
 * Status: analysis listing
 */

0032a62c <_ZN6Player10setVehicleEP7Vehicle>:
  32a62c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32a62e:	4647      	mov	r7, r8
  32a630:	b480      	push	{r7}
  32a632:	4e15      	ldr	r6, [pc, #84]	(32a688 <_ZN6Player10setVehicleEP7Vehicle+0x5c>)
  32a634:	1c04      	adds	r4, r0, #0
  32a636:	1c0d      	adds	r5, r1, #0
  32a638:	3004      	adds	r0, #4
  32a63a:	447e      	add	r6, pc
  32a63c:	f7e1 ff4e 	bl	30c4dc <_ZN9Character10setVehicleEP7Vehicle>
  32a640:	2d00      	cmp	r5, #0
  32a642:	d01e      	beq.n	32a682 <_ZN6Player10setVehicleEP7Vehicle+0x56>
  32a644:	23e1      	movs	r3, #225
  32a646:	00db      	lsls	r3, r3, #3
  32a648:	58e3      	ldr	r3, [r4, r3]
  32a64a:	42ab      	cmp	r3, r5
  32a64c:	d015      	beq.n	32a67a <_ZN6Player10setVehicleEP7Vehicle+0x4e>
  32a64e:	4b0f      	ldr	r3, [pc, #60]	(32a68c <_ZN6Player10setVehicleEP7Vehicle+0x60>)
  32a650:	4f0f      	ldr	r7, [pc, #60]	(32a690 <_ZN6Player10setVehicleEP7Vehicle+0x64>)
  32a652:	58f6      	ldr	r6, [r6, r3]
  32a654:	59e0      	ldr	r0, [r4, r7]
  32a656:	6833      	ldr	r3, [r6, #0]
  32a658:	4698      	mov	r8, r3
  32a65a:	6803      	ldr	r3, [r0, #0]
  32a65c:	6d1b      	ldr	r3, [r3, #80]
  32a65e:	4798      	blx	r3
  32a660:	1c01      	adds	r1, r0, #0
  32a662:	4640      	mov	r0, r8
  32a664:	f773 f92a 	bl	29d8bc <_ZN17GameObjectManager22RemoveGameObjectOfTypeEi>
  32a668:	6830      	ldr	r0, [r6, #0]
  32a66a:	2111      	movs	r1, #17
  32a66c:	f773 f91c 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  32a670:	59e0      	ldr	r0, [r4, r7]
  32a672:	2111      	movs	r1, #17
  32a674:	6803      	ldr	r3, [r0, #0]
  32a676:	6cdb      	ldr	r3, [r3, #76]
  32a678:	4798      	blx	r3
  32a67a:	1c20      	adds	r0, r4, #0
  32a67c:	1c29      	adds	r1, r5, #0
  32a67e:	f7ff ffb7 	bl	32a5f0 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  32a682:	bc04      	pop	{r2}
  32a684:	4690      	mov	r8, r2
  32a686:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32a688:	0034954a 	.word	0x0034954a
  32a68c:	000021ac 	.word	0x000021ac
  32a690:	0000055c 	.word	0x0000055c
