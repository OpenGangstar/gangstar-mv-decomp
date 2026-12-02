/* _ZN11LevelObject5setupEv
 * LevelObject::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50435
 * Address: 0x0029f681  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50435
 * Status: analysis listing
 */

0029f680 <_ZN11LevelObject5setupEv>:
  29f680:	b5f0      	push	{r4, r5, r6, r7, lr}
  29f682:	490b      	ldr	r1, [pc, #44]	(29f6b0 <_ZN11LevelObject5setupEv+0x30>)
  29f684:	480b      	ldr	r0, [pc, #44]	(29f6b4 <_ZN11LevelObject5setupEv+0x34>)
  29f686:	4a0c      	ldr	r2, [pc, #48]	(29f6b8 <_ZN11LevelObject5setupEv+0x38>)
  29f688:	4479      	add	r1, pc
  29f68a:	580e      	ldr	r6, [r1, r0]
  29f68c:	480b      	ldr	r0, [pc, #44]	(29f6bc <_ZN11LevelObject5setupEv+0x3c>)
  29f68e:	588f      	ldr	r7, [r1, r2]
  29f690:	2201      	movs	r2, #1
  29f692:	580d      	ldr	r5, [r1, r0]
  29f694:	2080      	movs	r0, #128
  29f696:	2300      	movs	r3, #0
  29f698:	4252      	negs	r2, r2
  29f69a:	2400      	movs	r4, #0
  29f69c:	0040      	lsls	r0, r0, #1
  29f69e:	18e9      	adds	r1, r5, r3
  29f6a0:	54fa      	strb	r2, [r7, r3]
  29f6a2:	54f2      	strb	r2, [r6, r3]
  29f6a4:	3301      	adds	r3, #1
  29f6a6:	700c      	strb	r4, [r1, #0]
  29f6a8:	4283      	cmp	r3, r0
  29f6aa:	d1f8      	bne.n	29f69e <_ZN11LevelObject5setupEv+0x1e>
  29f6ac:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29f6ae:	46c0      	nop			(mov r8, r8)
  29f6b0:	003d44fc 	.word	0x003d44fc
  29f6b4:	00001e74 	.word	0x00001e74
  29f6b8:	000005a4 	.word	0x000005a4
  29f6bc:	00002c78 	.word	0x00002c78
