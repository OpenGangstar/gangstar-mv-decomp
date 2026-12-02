/* _ZNK9Character8isLockedEv
 * Character::isLocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71699
 * Address: 0x0030d7a5  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71699
 * Status: analysis listing
 */

0030d7a4 <_ZNK9Character8isLockedEv>:
  30d7a4:	b510      	push	{r4, lr}
  30d7a6:	4b0f      	ldr	r3, [pc, #60]	(30d7e4 <_ZNK9Character8isLockedEv+0x40>)
  30d7a8:	1c04      	adds	r4, r0, #0
  30d7aa:	5cc3      	ldrb	r3, [r0, r3]
  30d7ac:	2b00      	cmp	r3, #0
  30d7ae:	d105      	bne.n	30d7bc <_ZNK9Character8isLockedEv+0x18>
  30d7b0:	4b0d      	ldr	r3, [pc, #52]	(30d7e8 <_ZNK9Character8isLockedEv+0x44>)
  30d7b2:	2000      	movs	r0, #0
  30d7b4:	5ce3      	ldrb	r3, [r4, r3]
  30d7b6:	2b00      	cmp	r3, #0
  30d7b8:	d109      	bne.n	30d7ce <_ZNK9Character8isLockedEv+0x2a>
  30d7ba:	bd10      	pop	{r4, pc}
  30d7bc:	6802      	ldr	r2, [r0, #0]
  30d7be:	239e      	movs	r3, #158
  30d7c0:	005b      	lsls	r3, r3, #1
  30d7c2:	58d3      	ldr	r3, [r2, r3]
  30d7c4:	4798      	blx	r3
  30d7c6:	f7b7 fead 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  30d7ca:	2801      	cmp	r0, #1
  30d7cc:	d0f0      	beq.n	30d7b0 <_ZNK9Character8isLockedEv+0xc>
  30d7ce:	6822      	ldr	r2, [r4, #0]
  30d7d0:	2388      	movs	r3, #136
  30d7d2:	005b      	lsls	r3, r3, #1
  30d7d4:	58d3      	ldr	r3, [r2, r3]
  30d7d6:	1c20      	adds	r0, r4, #0
  30d7d8:	4798      	blx	r3
  30d7da:	2301      	movs	r3, #1
  30d7dc:	4058      	eors	r0, r3
  30d7de:	0600      	lsls	r0, r0, #24
  30d7e0:	0e00      	lsrs	r0, r0, #24
  30d7e2:	e7ea      	b.n	30d7ba <_ZNK9Character8isLockedEv+0x16>
  30d7e4:	00000675 	.word	0x00000675
  30d7e8:	00000676 	.word	0x00000676
