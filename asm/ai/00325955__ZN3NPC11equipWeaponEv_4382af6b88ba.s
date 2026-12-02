/* _ZN3NPC11equipWeaponEv
 * NPC::equipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53090
 * Address: 0x00325955  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53090
 * Status: analysis listing
 */

00325954 <_ZN3NPC11equipWeaponEv>:
  325954:	b570      	push	{r4, r5, r6, lr}
  325956:	4b1b      	ldr	r3, [pc, #108]	(3259c4 <_ZN3NPC11equipWeaponEv+0x70>)
  325958:	4a1b      	ldr	r2, [pc, #108]	(3259c8 <_ZN3NPC11equipWeaponEv+0x74>)
  32595a:	1c04      	adds	r4, r0, #0
  32595c:	447b      	add	r3, pc
  32595e:	589b      	ldr	r3, [r3, r2]
  325960:	25d6      	movs	r5, #214
  325962:	00ed      	lsls	r5, r5, #3
  325964:	6818      	ldr	r0, [r3, #0]
  325966:	5961      	ldr	r1, [r4, r5]
  325968:	6803      	ldr	r3, [r0, #0]
  32596a:	68db      	ldr	r3, [r3, #12]
  32596c:	4798      	blx	r3
  32596e:	4b17      	ldr	r3, [pc, #92]	(3259cc <_ZN3NPC11equipWeaponEv+0x78>)
  325970:	58e0      	ldr	r0, [r4, r3]
  325972:	f7a2 f97b 	bl	2c7c6c <_ZN13WeaponManager12createWeaponEi>
  325976:	5160      	str	r0, [r4, r5]
  325978:	f79f fdd4 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  32597c:	2801      	cmp	r0, #1
  32597e:	d01e      	beq.n	3259be <_ZN3NPC11equipWeaponEv+0x6a>
  325980:	5960      	ldr	r0, [r4, r5]
  325982:	6906      	ldr	r6, [r0, #16]
  325984:	f79f fdfc 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  325988:	2200      	movs	r2, #0
  32598a:	2800      	cmp	r0, #0
  32598c:	d002      	beq.n	325994 <_ZN3NPC11equipWeaponEv+0x40>
  32598e:	5962      	ldr	r2, [r4, r5]
  325990:	2394      	movs	r3, #148
  325992:	58d2      	ldr	r2, [r2, r3]
  325994:	4b0e      	ldr	r3, [pc, #56]	(3259d0 <_ZN3NPC11equipWeaponEv+0x7c>)
  325996:	1c20      	adds	r0, r4, #0
  325998:	58e1      	ldr	r1, [r4, r3]
  32599a:	f7ff fec3 	bl	325724 <_ZN3NPC18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_>
  32599e:	23df      	movs	r3, #223
  3259a0:	00db      	lsls	r3, r3, #3
  3259a2:	58e1      	ldr	r1, [r4, r3]
  3259a4:	1c32      	adds	r2, r6, #0
  3259a6:	1c20      	adds	r0, r4, #0
  3259a8:	f7ff febc 	bl	325724 <_ZN3NPC18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_>
  3259ac:	f779 fc4e 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3259b0:	23d6      	movs	r3, #214
  3259b2:	00db      	lsls	r3, r3, #3
  3259b4:	58e2      	ldr	r2, [r4, r3]
  3259b6:	1c21      	adds	r1, r4, #0
  3259b8:	f00a fa90 	bl	32fedc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  3259bc:	bd70      	pop	{r4, r5, r6, pc}
  3259be:	2600      	movs	r6, #0
  3259c0:	2200      	movs	r2, #0
  3259c2:	e7e7      	b.n	325994 <_ZN3NPC11equipWeaponEv+0x40>
  3259c4:	0034e228 	.word	0x0034e228
  3259c8:	000021ac 	.word	0x000021ac
  3259cc:	000006b4 	.word	0x000006b4
  3259d0:	000006f4 	.word	0x000006f4
