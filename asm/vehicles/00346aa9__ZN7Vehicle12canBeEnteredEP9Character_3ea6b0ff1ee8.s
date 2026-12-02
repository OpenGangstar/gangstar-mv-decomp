/* _ZN7Vehicle12canBeEnteredEP9Character
 * Vehicle::canBeEntered(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46080
 * Address: 0x00346aa9  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46080
 * Status: analysis listing
 */

00346aa8 <_ZN7Vehicle12canBeEnteredEP9Character>:
  346aa8:	b570      	push	{r4, r5, r6, lr}
  346aaa:	6802      	ldr	r2, [r0, #0]
  346aac:	2388      	movs	r3, #136
  346aae:	1c04      	adds	r4, r0, #0
  346ab0:	58d3      	ldr	r3, [r2, r3]
  346ab2:	1c0d      	adds	r5, r1, #0
  346ab4:	4798      	blx	r3
  346ab6:	2800      	cmp	r0, #0
  346ab8:	d001      	beq.n	346abe <_ZN7Vehicle12canBeEnteredEP9Character+0x16>
  346aba:	2000      	movs	r0, #0
  346abc:	bd70      	pop	{r4, r5, r6, pc}
  346abe:	1c20      	adds	r0, r4, #0
  346ac0:	f757 fd2c 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  346ac4:	2800      	cmp	r0, #0
  346ac6:	d00f      	beq.n	346ae8 <_ZN7Vehicle12canBeEnteredEP9Character+0x40>
  346ac8:	26a0      	movs	r6, #160
  346aca:	00b6      	lsls	r6, r6, #2
  346acc:	59a3      	ldr	r3, [r4, r6]
  346ace:	2b00      	cmp	r3, #0
  346ad0:	d00a      	beq.n	346ae8 <_ZN7Vehicle12canBeEnteredEP9Character+0x40>
  346ad2:	f77c fe13 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  346ad6:	59a2      	ldr	r2, [r4, r6]
  346ad8:	23b3      	movs	r3, #179
  346ada:	00db      	lsls	r3, r3, #3
  346adc:	58e9      	ldr	r1, [r5, r3]
  346ade:	58d2      	ldr	r2, [r2, r3]
  346ae0:	f7db f952 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  346ae4:	2800      	cmp	r0, #0
  346ae6:	d0e8      	beq.n	346aba <_ZN7Vehicle12canBeEnteredEP9Character+0x12>
  346ae8:	2392      	movs	r3, #146
  346aea:	005b      	lsls	r3, r3, #1
  346aec:	5ce3      	ldrb	r3, [r4, r3]
  346aee:	2b00      	cmp	r3, #0
  346af0:	d108      	bne.n	346b04 <_ZN7Vehicle12canBeEnteredEP9Character+0x5c>
  346af2:	23a0      	movs	r3, #160
  346af4:	009b      	lsls	r3, r3, #2
  346af6:	58e3      	ldr	r3, [r4, r3]
  346af8:	2001      	movs	r0, #1
  346afa:	2b00      	cmp	r3, #0
  346afc:	d0de      	beq.n	346abc <_ZN7Vehicle12canBeEnteredEP9Character+0x14>
  346afe:	4a04      	ldr	r2, [pc, #16]	(346b10 <_ZN7Vehicle12canBeEnteredEP9Character+0x68>)
  346b00:	5c98      	ldrb	r0, [r3, r2]
  346b02:	e7db      	b.n	346abc <_ZN7Vehicle12canBeEnteredEP9Character+0x14>
  346b04:	1c20      	adds	r0, r4, #0
  346b06:	f757 fd09 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  346b0a:	2800      	cmp	r0, #0
  346b0c:	d0d5      	beq.n	346aba <_ZN7Vehicle12canBeEnteredEP9Character+0x12>
  346b0e:	e7f0      	b.n	346af2 <_ZN7Vehicle12canBeEnteredEP9Character+0x4a>
  346b10:	00000454 	.word	0x00000454
