/* _ZN4Item7addAmmoEii
 * Item::addAmmo(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56092
 * Address: 0x0032217d  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56092
 * Status: analysis listing
 */

0032217c <_ZN4Item7addAmmoEii>:
  32217c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32217e:	4657      	mov	r7, sl
  322180:	4646      	mov	r6, r8
  322182:	b4c0      	push	{r6, r7}
  322184:	4b11      	ldr	r3, [pc, #68]	(3221cc <_ZN4Item7addAmmoEii+0x50>)
  322186:	4692      	mov	sl, r2
  322188:	4a11      	ldr	r2, [pc, #68]	(3221d0 <_ZN4Item7addAmmoEii+0x54>)
  32218a:	447b      	add	r3, pc
  32218c:	2590      	movs	r5, #144
  32218e:	589a      	ldr	r2, [r3, r2]
  322190:	1c0f      	adds	r7, r1, #0
  322192:	6814      	ldr	r4, [r2, #0]
  322194:	4a0f      	ldr	r2, [pc, #60]	(3221d4 <_ZN4Item7addAmmoEii+0x58>)
  322196:	589e      	ldr	r6, [r3, r2]
  322198:	6830      	ldr	r0, [r6, #0]
  32219a:	6803      	ldr	r3, [r0, #0]
  32219c:	595b      	ldr	r3, [r3, r5]
  32219e:	4798      	blx	r3
  3221a0:	1c39      	adds	r1, r7, #0
  3221a2:	1c02      	adds	r2, r0, #0
  3221a4:	1c20      	adds	r0, r4, #0
  3221a6:	f7a5 fbb5 	bl	2c7914 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  3221aa:	4680      	mov	r8, r0
  3221ac:	6830      	ldr	r0, [r6, #0]
  3221ae:	6803      	ldr	r3, [r0, #0]
  3221b0:	595b      	ldr	r3, [r3, r5]
  3221b2:	4798      	blx	r3
  3221b4:	4642      	mov	r2, r8
  3221b6:	1c03      	adds	r3, r0, #0
  3221b8:	4452      	add	r2, sl
  3221ba:	1c39      	adds	r1, r7, #0
  3221bc:	1c20      	adds	r0, r4, #0
  3221be:	f7a5 fbb5 	bl	2c792c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  3221c2:	bc0c      	pop	{r2, r3}
  3221c4:	4690      	mov	r8, r2
  3221c6:	469a      	mov	sl, r3
  3221c8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3221ca:	46c0      	nop			(mov r8, r8)
  3221cc:	003519fa 	.word	0x003519fa
  3221d0:	00001224 	.word	0x00001224
  3221d4:	00002844 	.word	0x00002844
