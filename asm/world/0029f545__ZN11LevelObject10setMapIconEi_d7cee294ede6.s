/* _ZN11LevelObject10setMapIconEi
 * LevelObject::setMapIcon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64468
 * Address: 0x0029f545  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64468
 * Status: analysis listing
 */

0029f544 <_ZN11LevelObject10setMapIconEi>:
  29f544:	8d02      	ldrh	r2, [r0, #40]
  29f546:	4b09      	ldr	r3, [pc, #36]	(29f56c <_ZN11LevelObject10setMapIconEi+0x28>)
  29f548:	4013      	ands	r3, r2
  29f54a:	8503      	strh	r3, [r0, #40]
  29f54c:	293c      	cmp	r1, #60
  29f54e:	d008      	beq.n	29f562 <_ZN11LevelObject10setMapIconEi+0x1e>
  29f550:	2900      	cmp	r1, #0
  29f552:	db06      	blt.n	29f562 <_ZN11LevelObject10setMapIconEi+0x1e>
  29f554:	392c      	subs	r1, #44
  29f556:	0089      	lsls	r1, r1, #2
  29f558:	223c      	movs	r2, #60
  29f55a:	4011      	ands	r1, r2
  29f55c:	430b      	orrs	r3, r1
  29f55e:	8503      	strh	r3, [r0, #40]
  29f560:	4770      	bx	lr
  29f562:	223c      	movs	r2, #60
  29f564:	4313      	orrs	r3, r2
  29f566:	8503      	strh	r3, [r0, #40]
  29f568:	e7fa      	b.n	29f560 <_ZN11LevelObject10setMapIconEi+0x1c>
  29f56a:	46c0      	nop			(mov r8, r8)
  29f56c:	0000ffc3 	.word	0x0000ffc3
