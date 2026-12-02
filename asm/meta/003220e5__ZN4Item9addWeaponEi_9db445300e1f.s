/* _ZN4Item9addWeaponEi
 * Item::addWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52300
 * Address: 0x003220e5  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52300
 * Status: analysis listing
 */

003220e4 <_ZN4Item9addWeaponEi>:
  3220e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3220e6:	4647      	mov	r7, r8
  3220e8:	b480      	push	{r7}
  3220ea:	4d20      	ldr	r5, [pc, #128]	(32216c <_ZN4Item9addWeaponEi+0x88>)
  3220ec:	4b20      	ldr	r3, [pc, #128]	(322170 <_ZN4Item9addWeaponEi+0x8c>)
  3220ee:	2790      	movs	r7, #144
  3220f0:	447d      	add	r5, pc
  3220f2:	58eb      	ldr	r3, [r5, r3]
  3220f4:	4688      	mov	r8, r1
  3220f6:	681e      	ldr	r6, [r3, #0]
  3220f8:	4b1e      	ldr	r3, [pc, #120]	(322174 <_ZN4Item9addWeaponEi+0x90>)
  3220fa:	58eb      	ldr	r3, [r5, r3]
  3220fc:	681c      	ldr	r4, [r3, #0]
  3220fe:	6823      	ldr	r3, [r4, #0]
  322100:	1c20      	adds	r0, r4, #0
  322102:	59db      	ldr	r3, [r3, r7]
  322104:	4798      	blx	r3
  322106:	4641      	mov	r1, r8
  322108:	1c02      	adds	r2, r0, #0
  32210a:	2301      	movs	r3, #1
  32210c:	1c30      	adds	r0, r6, #0
  32210e:	f7a5 ff1b 	bl	2c7f48 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb>
  322112:	6823      	ldr	r3, [r4, #0]
  322114:	4680      	mov	r8, r0
  322116:	1c20      	adds	r0, r4, #0
  322118:	59db      	ldr	r3, [r3, r7]
  32211a:	4798      	blx	r3
  32211c:	4641      	mov	r1, r8
  32211e:	1c02      	adds	r2, r0, #0
  322120:	1c30      	adds	r0, r6, #0
  322122:	f7a5 fc1d 	bl	2c7960 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  322126:	1d21      	adds	r1, r4, #4
  322128:	1c02      	adds	r2, r0, #0
  32212a:	1c30      	adds	r0, r6, #0
  32212c:	f7a5 fd5c 	bl	2c7be8 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  322130:	2800      	cmp	r0, #0
  322132:	d102      	bne.n	32213a <_ZN4Item9addWeaponEi+0x56>
  322134:	bc04      	pop	{r2}
  322136:	4690      	mov	r8, r2
  322138:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32213a:	6823      	ldr	r3, [r4, #0]
  32213c:	1c20      	adds	r0, r4, #0
  32213e:	6c9b      	ldr	r3, [r3, #72]
  322140:	4798      	blx	r3
  322142:	f7a3 f9ef 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  322146:	4641      	mov	r1, r8
  322148:	1c02      	adds	r2, r0, #0
  32214a:	1c30      	adds	r0, r6, #0
  32214c:	f7a5 fc14 	bl	2c7978 <_ZN13WeaponManager12isBetterThanEii>
  322150:	2800      	cmp	r0, #0
  322152:	d0ef      	beq.n	322134 <_ZN4Item9addWeaponEi+0x50>
  322154:	4b08      	ldr	r3, [pc, #32]	(322178 <_ZN4Item9addWeaponEi+0x94>)
  322156:	58eb      	ldr	r3, [r5, r3]
  322158:	6818      	ldr	r0, [r3, #0]
  32215a:	f793 fb77 	bl	2b584c <_ZN11CHudManager18pokeWeaponSelectorEv>
  32215e:	6823      	ldr	r3, [r4, #0]
  322160:	1c20      	adds	r0, r4, #0
  322162:	4641      	mov	r1, r8
  322164:	6f5b      	ldr	r3, [r3, #116]
  322166:	4798      	blx	r3
  322168:	e7e4      	b.n	322134 <_ZN4Item9addWeaponEi+0x50>
  32216a:	46c0      	nop			(mov r8, r8)
  32216c:	00351a94 	.word	0x00351a94
  322170:	00001224 	.word	0x00001224
  322174:	00002844 	.word	0x00002844
  322178:	000034a4 	.word	0x000034a4
