/* _ZN6WeaponD2Ev
 * Weapon::~Weapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57050
 * Address: 0x002c7791  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57050
 * Status: analysis listing
 */

002c7790 <_ZN6WeaponD2Ev>:
  2c7790:	b570      	push	{r4, r5, r6, lr}
  2c7792:	4b20      	ldr	r3, [pc, #128]	(2c7814 <_ZN6WeaponD2Ev+0x84>)
  2c7794:	4a20      	ldr	r2, [pc, #128]	(2c7818 <_ZN6WeaponD2Ev+0x88>)
  2c7796:	1c04      	adds	r4, r0, #0
  2c7798:	447b      	add	r3, pc
  2c779a:	589a      	ldr	r2, [r3, r2]
  2c779c:	238c      	movs	r3, #140
  2c779e:	3208      	adds	r2, #8
  2c77a0:	6002      	str	r2, [r0, #0]
  2c77a2:	58c0      	ldr	r0, [r0, r3]
  2c77a4:	2800      	cmp	r0, #0
  2c77a6:	d002      	beq.n	2c77ae <_ZN6WeaponD2Ev+0x1e>
  2c77a8:	6803      	ldr	r3, [r0, #0]
  2c77aa:	6e9b      	ldr	r3, [r3, #104]
  2c77ac:	4798      	blx	r3
  2c77ae:	2398      	movs	r3, #152
  2c77b0:	58e0      	ldr	r0, [r4, r3]
  2c77b2:	2800      	cmp	r0, #0
  2c77b4:	d002      	beq.n	2c77bc <_ZN6WeaponD2Ev+0x2c>
  2c77b6:	6803      	ldr	r3, [r0, #0]
  2c77b8:	6e9b      	ldr	r3, [r3, #104]
  2c77ba:	4798      	blx	r3
  2c77bc:	2594      	movs	r5, #148
  2c77be:	5960      	ldr	r0, [r4, r5]
  2c77c0:	2800      	cmp	r0, #0
  2c77c2:	d005      	beq.n	2c77d0 <_ZN6WeaponD2Ev+0x40>
  2c77c4:	6803      	ldr	r3, [r0, #0]
  2c77c6:	6e9b      	ldr	r3, [r3, #104]
  2c77c8:	4798      	blx	r3
  2c77ca:	5960      	ldr	r0, [r4, r5]
  2c77cc:	f044 fc62 	bl	30c094 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE>
  2c77d0:	6fe0      	ldr	r0, [r4, #124]
  2c77d2:	2800      	cmp	r0, #0
  2c77d4:	d002      	beq.n	2c77dc <_ZN6WeaponD2Ev+0x4c>
  2c77d6:	6803      	ldr	r3, [r0, #0]
  2c77d8:	691b      	ldr	r3, [r3, #16]
  2c77da:	4798      	blx	r3
  2c77dc:	2300      	movs	r3, #0
  2c77de:	67e3      	str	r3, [r4, #124]
  2c77e0:	2384      	movs	r3, #132
  2c77e2:	58e0      	ldr	r0, [r4, r3]
  2c77e4:	2800      	cmp	r0, #0
  2c77e6:	d002      	beq.n	2c77ee <_ZN6WeaponD2Ev+0x5e>
  2c77e8:	6803      	ldr	r3, [r0, #0]
  2c77ea:	691b      	ldr	r3, [r3, #16]
  2c77ec:	4798      	blx	r3
  2c77ee:	2384      	movs	r3, #132
  2c77f0:	2200      	movs	r2, #0
  2c77f2:	50e2      	str	r2, [r4, r3]
  2c77f4:	2380      	movs	r3, #128
  2c77f6:	58e0      	ldr	r0, [r4, r3]
  2c77f8:	2800      	cmp	r0, #0
  2c77fa:	d002      	beq.n	2c7802 <_ZN6WeaponD2Ev+0x72>
  2c77fc:	6803      	ldr	r3, [r0, #0]
  2c77fe:	691b      	ldr	r3, [r3, #16]
  2c7800:	4798      	blx	r3
  2c7802:	2200      	movs	r2, #0
  2c7804:	2380      	movs	r3, #128
  2c7806:	50e2      	str	r2, [r4, r3]
  2c7808:	1c20      	adds	r0, r4, #0
  2c780a:	f7da fd8b 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  2c780e:	1c20      	adds	r0, r4, #0
  2c7810:	bd70      	pop	{r4, r5, r6, pc}
  2c7812:	46c0      	nop			(mov r8, r8)
  2c7814:	003ac3ec 	.word	0x003ac3ec
  2c7818:	00003218 	.word	0x00003218
