/* _ZNK9Character8getSpeedEv
 * Character::getSpeed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69447
 * Address: 0x003163d5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69447
 * Status: analysis listing
 */

003163d4 <_ZNK9Character8getSpeedEv>:
  3163d4:	b510      	push	{r4, lr}
  3163d6:	1c04      	adds	r4, r0, #0
  3163d8:	f778 f9ba 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3163dc:	2800      	cmp	r0, #0
  3163de:	d102      	bne.n	3163e6 <_ZNK9Character8getSpeedEv+0x12>
  3163e0:	4b06      	ldr	r3, [pc, #24]	(3163fc <_ZNK9Character8getSpeedEv+0x28>)
  3163e2:	58e0      	ldr	r0, [r4, r3]
  3163e4:	bd10      	pop	{r4, pc}
  3163e6:	6822      	ldr	r2, [r4, #0]
  3163e8:	2386      	movs	r3, #134
  3163ea:	005b      	lsls	r3, r3, #1
  3163ec:	58d3      	ldr	r3, [r2, r3]
  3163ee:	1c20      	adds	r0, r4, #0
  3163f0:	4798      	blx	r3
  3163f2:	6802      	ldr	r2, [r0, #0]
  3163f4:	238c      	movs	r3, #140
  3163f6:	58d3      	ldr	r3, [r2, r3]
  3163f8:	4798      	blx	r3
  3163fa:	e7f3      	b.n	3163e4 <_ZNK9Character8getSpeedEv+0x10>
  3163fc:	0000044c 	.word	0x0000044c
