/* _ZNK11LevelObject10getMapIconEv
 * LevelObject::getMapIcon() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67830
 * Address: 0x0029f571  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67830
 * Status: analysis listing
 */

0029f570 <_ZNK11LevelObject10getMapIconEv>:
  29f570:	8d00      	ldrh	r0, [r0, #40]
  29f572:	233c      	movs	r3, #60
  29f574:	4018      	ands	r0, r3
  29f576:	283c      	cmp	r0, #60
  29f578:	d002      	beq.n	29f580 <_ZNK11LevelObject10getMapIconEv+0x10>
  29f57a:	1080      	asrs	r0, r0, #2
  29f57c:	302c      	adds	r0, #44
  29f57e:	4770      	bx	lr
  29f580:	2001      	movs	r0, #1
  29f582:	4240      	negs	r0, r0
  29f584:	e7fb      	b.n	29f57e <_ZNK11LevelObject10getMapIconEv+0xe>
