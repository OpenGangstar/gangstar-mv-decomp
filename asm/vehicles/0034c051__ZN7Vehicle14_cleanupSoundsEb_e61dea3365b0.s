/* _ZN7Vehicle14_cleanupSoundsEb
 * Vehicle::_cleanupSounds(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51827
 * Address: 0x0034c051  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51827
 * Status: analysis listing
 */

0034c050 <_ZN7Vehicle14_cleanupSoundsEb>:
  34c050:	b570      	push	{r4, r5, r6, lr}
  34c052:	22a0      	movs	r2, #160
  34c054:	0092      	lsls	r2, r2, #2
  34c056:	4b38      	ldr	r3, [pc, #224]	(34c138 <_ZN7Vehicle14_cleanupSoundsEb+0xe8>)
  34c058:	1c0e      	adds	r6, r1, #0
  34c05a:	5881      	ldr	r1, [r0, r2]
  34c05c:	4a37      	ldr	r2, [pc, #220]	(34c13c <_ZN7Vehicle14_cleanupSoundsEb+0xec>)
  34c05e:	447b      	add	r3, pc
  34c060:	1c04      	adds	r4, r0, #0
  34c062:	589b      	ldr	r3, [r3, r2]
  34c064:	681a      	ldr	r2, [r3, #0]
  34c066:	1d13      	adds	r3, r2, #4
  34c068:	1e50      	subs	r0, r2, #1
  34c06a:	4182      	sbcs	r2, r0
  34c06c:	4252      	negs	r2, r2
  34c06e:	4013      	ands	r3, r2
  34c070:	428b      	cmp	r3, r1
  34c072:	d03e      	beq.n	34c0f2 <_ZN7Vehicle14_cleanupSoundsEb+0xa2>
  34c074:	25d4      	movs	r5, #212
  34c076:	5963      	ldr	r3, [r4, r5]
  34c078:	3301      	adds	r3, #1
  34c07a:	d00a      	beq.n	34c092 <_ZN7Vehicle14_cleanupSoundsEb+0x42>
  34c07c:	f738 ff8e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c080:	23cc      	movs	r3, #204
  34c082:	58e1      	ldr	r1, [r4, r3]
  34c084:	5962      	ldr	r2, [r4, r5]
  34c086:	4b2e      	ldr	r3, [pc, #184]	(34c140 <_ZN7Vehicle14_cleanupSoundsEb+0xf0>)
  34c088:	f023 fae2 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c08c:	2301      	movs	r3, #1
  34c08e:	425b      	negs	r3, r3
  34c090:	5163      	str	r3, [r4, r5]
  34c092:	25d8      	movs	r5, #216
  34c094:	5963      	ldr	r3, [r4, r5]
  34c096:	3301      	adds	r3, #1
  34c098:	d00a      	beq.n	34c0b0 <_ZN7Vehicle14_cleanupSoundsEb+0x60>
  34c09a:	f738 ff7f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c09e:	23d0      	movs	r3, #208
  34c0a0:	58e1      	ldr	r1, [r4, r3]
  34c0a2:	5962      	ldr	r2, [r4, r5]
  34c0a4:	4b26      	ldr	r3, [pc, #152]	(34c140 <_ZN7Vehicle14_cleanupSoundsEb+0xf0>)
  34c0a6:	f023 fad3 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c0aa:	2301      	movs	r3, #1
  34c0ac:	425b      	negs	r3, r3
  34c0ae:	5163      	str	r3, [r4, r5]
  34c0b0:	23f2      	movs	r3, #242
  34c0b2:	005b      	lsls	r3, r3, #1
  34c0b4:	2202      	movs	r2, #2
  34c0b6:	50e2      	str	r2, [r4, r3]
  34c0b8:	6822      	ldr	r2, [r4, #0]
  34c0ba:	23d0      	movs	r3, #208
  34c0bc:	1c20      	adds	r0, r4, #0
  34c0be:	58d3      	ldr	r3, [r2, r3]
  34c0c0:	4798      	blx	r3
  34c0c2:	2e00      	cmp	r6, #0
  34c0c4:	d004      	beq.n	34c0d0 <_ZN7Vehicle14_cleanupSoundsEb+0x80>
  34c0c6:	25ad      	movs	r5, #173
  34c0c8:	00ad      	lsls	r5, r5, #2
  34c0ca:	5d63      	ldrb	r3, [r4, r5]
  34c0cc:	2b00      	cmp	r3, #0
  34c0ce:	d100      	bne.n	34c0d2 <_ZN7Vehicle14_cleanupSoundsEb+0x82>
  34c0d0:	bd70      	pop	{r4, r5, r6, pc}
  34c0d2:	26ac      	movs	r6, #172
  34c0d4:	f738 ff62 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c0d8:	00b6      	lsls	r6, r6, #2
  34c0da:	2190      	movs	r1, #144
  34c0dc:	2300      	movs	r3, #0
  34c0de:	59a2      	ldr	r2, [r4, r6]
  34c0e0:	0049      	lsls	r1, r1, #1
  34c0e2:	f023 fab5 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c0e6:	2301      	movs	r3, #1
  34c0e8:	425b      	negs	r3, r3
  34c0ea:	51a3      	str	r3, [r4, r6]
  34c0ec:	2300      	movs	r3, #0
  34c0ee:	5563      	strb	r3, [r4, r5]
  34c0f0:	e7ee      	b.n	34c0d0 <_ZN7Vehicle14_cleanupSoundsEb+0x80>
  34c0f2:	f738 ff53 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c0f6:	238b      	movs	r3, #139
  34c0f8:	009b      	lsls	r3, r3, #2
  34c0fa:	58c2      	ldr	r2, [r0, r3]
  34c0fc:	23c8      	movs	r3, #200
  34c0fe:	50e2      	str	r2, [r4, r3]
  34c100:	f738 ff4c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c104:	f022 fc6e 	bl	36e9e4 <_ZN12SoundManager9stopRadioEv>
  34c108:	f738 ff48 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c10c:	2201      	movs	r2, #1
  34c10e:	490d      	ldr	r1, [pc, #52]	(34c144 <_ZN7Vehicle14_cleanupSoundsEb+0xf4>)
  34c110:	4252      	negs	r2, r2
  34c112:	2300      	movs	r3, #0
  34c114:	f023 fa9c 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c118:	f738 ff40 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c11c:	218d      	movs	r1, #141
  34c11e:	2201      	movs	r2, #1
  34c120:	4252      	negs	r2, r2
  34c122:	2300      	movs	r3, #0
  34c124:	0049      	lsls	r1, r1, #1
  34c126:	f023 fa93 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c12a:	23e4      	movs	r3, #228
  34c12c:	009b      	lsls	r3, r3, #2
  34c12e:	2200      	movs	r2, #0
  34c130:	54e2      	strb	r2, [r4, r3]
  34c132:	4b05      	ldr	r3, [pc, #20]	(34c148 <_ZN7Vehicle14_cleanupSoundsEb+0xf8>)
  34c134:	54e2      	strb	r2, [r4, r3]
  34c136:	e7bb      	b.n	34c0b0 <_ZN7Vehicle14_cleanupSoundsEb+0x60>
  34c138:	00327b26 	.word	0x00327b26
  34c13c:	00002844 	.word	0x00002844
  34c140:	447a0000 	.word	0x447a0000
  34c144:	0000012b 	.word	0x0000012b
  34c148:	00000391 	.word	0x00000391
