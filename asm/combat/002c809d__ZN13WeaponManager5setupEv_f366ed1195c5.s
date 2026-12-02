/* _ZN13WeaponManager5setupEv
 * WeaponManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70087
 * Address: 0x002c809d  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70087
 * Status: analysis listing
 */

002c809c <_ZN13WeaponManager5setupEv>:
  2c809c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c809e:	4c0f      	ldr	r4, [pc, #60]	(2c80dc <_ZN13WeaponManager5setupEv+0x40>)
  2c80a0:	4d0f      	ldr	r5, [pc, #60]	(2c80e0 <_ZN13WeaponManager5setupEv+0x44>)
  2c80a2:	447c      	add	r4, pc
  2c80a4:	1966      	adds	r6, r4, r5
  2c80a6:	6833      	ldr	r3, [r6, #0]
  2c80a8:	07da      	lsls	r2, r3, #31
  2c80aa:	d502      	bpl.n	2c80b2 <_ZN13WeaponManager5setupEv+0x16>
  2c80ac:	1964      	adds	r4, r4, r5
  2c80ae:	1d20      	adds	r0, r4, #4
  2c80b0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c80b2:	1c30      	adds	r0, r6, #0
  2c80b4:	f7b6 edac 	blx	27ec10 <_stack+0x1fec10>
  2c80b8:	2800      	cmp	r0, #0
  2c80ba:	d0f7      	beq.n	2c80ac <_ZN13WeaponManager5setupEv+0x10>
  2c80bc:	1d37      	adds	r7, r6, #4
  2c80be:	1c38      	adds	r0, r7, #0
  2c80c0:	f7ff fc16 	bl	2c78f0 <_ZN13WeaponManagerC1Ev>
  2c80c4:	1c30      	adds	r0, r6, #0
  2c80c6:	f7b6 eec4 	blx	27ee50 <_stack+0x1fee50>
  2c80ca:	4b06      	ldr	r3, [pc, #24]	(2c80e4 <_ZN13WeaponManager5setupEv+0x48>)
  2c80cc:	1c38      	adds	r0, r7, #0
  2c80ce:	58e1      	ldr	r1, [r4, r3]
  2c80d0:	4b05      	ldr	r3, [pc, #20]	(2c80e8 <_ZN13WeaponManager5setupEv+0x4c>)
  2c80d2:	58e2      	ldr	r2, [r4, r3]
  2c80d4:	f7b6 ebb6 	blx	27e844 <_stack+0x1fe844>
  2c80d8:	e7e8      	b.n	2c80ac <_ZN13WeaponManager5setupEv+0x10>
  2c80da:	46c0      	nop			(mov r8, r8)
  2c80dc:	003abae2 	.word	0x003abae2
  2c80e0:	00431730 	.word	0x00431730
  2c80e4:	000015e4 	.word	0x000015e4
  2c80e8:	00001220 	.word	0x00001220
