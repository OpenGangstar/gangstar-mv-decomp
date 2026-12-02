/* _ZN9Character9OnDespawnEv
 * Character::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49932
 * Address: 0x003105e1  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49932
 * Status: analysis listing
 */

003105e0 <_ZN9Character9OnDespawnEv>:
  3105e0:	b570      	push	{r4, r5, r6, lr}
  3105e2:	1c04      	adds	r4, r0, #0
  3105e4:	f78f f846 	bl	29f674 <_ZN11LevelObject9OnDespawnEv>
  3105e8:	69a0      	ldr	r0, [r4, #24]
  3105ea:	f794 fe1b 	bl	2a5224 <_ZN16PhysicAttributes15ResetPhysicInfoEv>
  3105ee:	6823      	ldr	r3, [r4, #0]
  3105f0:	4d20      	ldr	r5, [pc, #128]	(310674 <_ZN9Character9OnDespawnEv+0x94>)
  3105f2:	2686      	movs	r6, #134
  3105f4:	0076      	lsls	r6, r6, #1
  3105f6:	599b      	ldr	r3, [r3, r6]
  3105f8:	1c20      	adds	r0, r4, #0
  3105fa:	447d      	add	r5, pc
  3105fc:	4798      	blx	r3
  3105fe:	2800      	cmp	r0, #0
  310600:	d008      	beq.n	310614 <_ZN9Character9OnDespawnEv+0x34>
  310602:	6823      	ldr	r3, [r4, #0]
  310604:	1c20      	adds	r0, r4, #0
  310606:	599b      	ldr	r3, [r3, r6]
  310608:	4798      	blx	r3
  31060a:	23a0      	movs	r3, #160
  31060c:	009b      	lsls	r3, r3, #2
  31060e:	58c3      	ldr	r3, [r0, r3]
  310610:	429c      	cmp	r4, r3
  310612:	d027      	beq.n	310664 <_ZN9Character9OnDespawnEv+0x84>
  310614:	6822      	ldr	r2, [r4, #0]
  310616:	2384      	movs	r3, #132
  310618:	005b      	lsls	r3, r3, #1
  31061a:	58d3      	ldr	r3, [r2, r3]
  31061c:	1c20      	adds	r0, r4, #0
  31061e:	2100      	movs	r1, #0
  310620:	4798      	blx	r3
  310622:	88a3      	ldrh	r3, [r4, #4]
  310624:	2202      	movs	r2, #2
  310626:	6920      	ldr	r0, [r4, #16]
  310628:	4393      	bics	r3, r2
  31062a:	80a3      	strh	r3, [r4, #4]
  31062c:	6803      	ldr	r3, [r0, #0]
  31062e:	2100      	movs	r1, #0
  310630:	6c9b      	ldr	r3, [r3, #72]
  310632:	4798      	blx	r3
  310634:	23bc      	movs	r3, #188
  310636:	009b      	lsls	r3, r3, #2
  310638:	58e0      	ldr	r0, [r4, r3]
  31063a:	2100      	movs	r1, #0
  31063c:	6803      	ldr	r3, [r0, #0]
  31063e:	6c9b      	ldr	r3, [r3, #72]
  310640:	4798      	blx	r3
  310642:	6822      	ldr	r2, [r4, #0]
  310644:	23b4      	movs	r3, #180
  310646:	1c20      	adds	r0, r4, #0
  310648:	58d3      	ldr	r3, [r2, r3]
  31064a:	4798      	blx	r3
  31064c:	4b0a      	ldr	r3, [pc, #40]	(310678 <_ZN9Character9OnDespawnEv+0x98>)
  31064e:	58ea      	ldr	r2, [r5, r3]
  310650:	2324      	movs	r3, #36
  310652:	5ce3      	ldrb	r3, [r4, r3]
  310654:	5cd3      	ldrb	r3, [r2, r3]
  310656:	2bff      	cmp	r3, #255
  310658:	d003      	beq.n	310662 <_ZN9Character9OnDespawnEv+0x82>
  31065a:	6823      	ldr	r3, [r4, #0]
  31065c:	1c20      	adds	r0, r4, #0
  31065e:	685b      	ldr	r3, [r3, #4]
  310660:	4798      	blx	r3
  310662:	bd70      	pop	{r4, r5, r6, pc}
  310664:	6823      	ldr	r3, [r4, #0]
  310666:	1c20      	adds	r0, r4, #0
  310668:	599b      	ldr	r3, [r3, r6]
  31066a:	4798      	blx	r3
  31066c:	2100      	movs	r1, #0
  31066e:	f036 f813 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  310672:	e7cf      	b.n	310614 <_ZN9Character9OnDespawnEv+0x34>
  310674:	0036358a 	.word	0x0036358a
  310678:	00001e74 	.word	0x00001e74
