/* _ZNK11LevelObject11getPropertyEi
 * LevelObject::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65604
 * Address: 0x0029f4f5  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65604
 * Status: analysis listing
 */

0029f4f4 <_ZNK11LevelObject11getPropertyEi>:
  29f4f4:	b510      	push	{r4, lr}
  29f4f6:	2965      	cmp	r1, #101
  29f4f8:	d015      	beq.n	29f526 <_ZNK11LevelObject11getPropertyEi+0x32>
  29f4fa:	2965      	cmp	r1, #101
  29f4fc:	dd05      	ble.n	29f50a <_ZNK11LevelObject11getPropertyEi+0x16>
  29f4fe:	2967      	cmp	r1, #103
  29f500:	d017      	beq.n	29f532 <_ZNK11LevelObject11getPropertyEi+0x3e>
  29f502:	2979      	cmp	r1, #121
  29f504:	d009      	beq.n	29f51a <_ZNK11LevelObject11getPropertyEi+0x26>
  29f506:	2000      	movs	r0, #0
  29f508:	bd10      	pop	{r4, pc}
  29f50a:	2950      	cmp	r1, #80
  29f50c:	d1fb      	bne.n	29f506 <_ZNK11LevelObject11getPropertyEi+0x12>
  29f50e:	6803      	ldr	r3, [r0, #0]
  29f510:	6a1b      	ldr	r3, [r3, #32]
  29f512:	4798      	blx	r3
  29f514:	1e43      	subs	r3, r0, #1
  29f516:	4198      	sbcs	r0, r3
  29f518:	e7f6      	b.n	29f508 <_ZNK11LevelObject11getPropertyEi+0x14>
  29f51a:	6803      	ldr	r3, [r0, #0]
  29f51c:	6b1b      	ldr	r3, [r3, #48]
  29f51e:	4798      	blx	r3
  29f520:	1e43      	subs	r3, r0, #1
  29f522:	4198      	sbcs	r0, r3
  29f524:	e7f0      	b.n	29f508 <_ZNK11LevelObject11getPropertyEi+0x14>
  29f526:	6803      	ldr	r3, [r0, #0]
  29f528:	699b      	ldr	r3, [r3, #24]
  29f52a:	4798      	blx	r3
  29f52c:	1e43      	subs	r3, r0, #1
  29f52e:	4198      	sbcs	r0, r3
  29f530:	e7ea      	b.n	29f508 <_ZNK11LevelObject11getPropertyEi+0x14>
  29f532:	6803      	ldr	r3, [r0, #0]
  29f534:	6a9b      	ldr	r3, [r3, #40]
  29f536:	4798      	blx	r3
  29f538:	1e43      	subs	r3, r0, #1
  29f53a:	4198      	sbcs	r0, r3
  29f53c:	e7e4      	b.n	29f508 <_ZNK11LevelObject11getPropertyEi+0x14>
