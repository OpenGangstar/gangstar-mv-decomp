/* _ZN11LevelObject12getSpawnTypeEv
 * LevelObject::getSpawnType()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52802
 * Address: 0x0029f481  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52802
 * Status: analysis listing
 */

0029f480 <_ZN11LevelObject12getSpawnTypeEv>:
  29f480:	4b03      	ldr	r3, [pc, #12]	(29f490 <_ZN11LevelObject12getSpawnTypeEv+0x10>)
  29f482:	4a04      	ldr	r2, [pc, #16]	(29f494 <_ZN11LevelObject12getSpawnTypeEv+0x14>)
  29f484:	447b      	add	r3, pc
  29f486:	589a      	ldr	r2, [r3, r2]
  29f488:	2324      	movs	r3, #36
  29f48a:	5cc3      	ldrb	r3, [r0, r3]
  29f48c:	56d0      	ldrsb	r0, [r2, r3]
  29f48e:	4770      	bx	lr
  29f490:	003d4700 	.word	0x003d4700
  29f494:	000005a4 	.word	0x000005a4
