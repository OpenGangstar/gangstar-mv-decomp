/* _ZNK7Vehicle12getDoorFrontEi
 * Vehicle::getDoorFront(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50757
 * Address: 0x00349485  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50757
 * Status: analysis listing
 */

00349484 <_ZNK7Vehicle12getDoorFrontEi>:
  349484:	b530      	push	{r4, r5, lr}
  349486:	1c05      	adds	r5, r0, #0
  349488:	b093      	sub	sp, #76
  34948a:	1c08      	adds	r0, r1, #0
  34948c:	1c11      	adds	r1, r2, #0
  34948e:	f7fd faf7 	bl	346a80 <_ZNK7Vehicle12getDoorDummyEi>
  349492:	6803      	ldr	r3, [r0, #0]
  349494:	ac01      	add	r4, sp, #4
  349496:	6b9b      	ldr	r3, [r3, #56]
  349498:	4798      	blx	r3
  34949a:	2340      	movs	r3, #64
  34949c:	2200      	movs	r2, #0
  34949e:	54e2      	strb	r2, [r4, r3]
  3494a0:	1c01      	adds	r1, r0, #0
  3494a2:	2241      	movs	r2, #65
  3494a4:	1c20      	adds	r0, r4, #0
  3494a6:	f735 ec02 	blx	27ecac <_stack+0x1fecac>
  3494aa:	6921      	ldr	r1, [r4, #16]
  3494ac:	6962      	ldr	r2, [r4, #20]
  3494ae:	69a3      	ldr	r3, [r4, #24]
  3494b0:	2080      	movs	r0, #128
  3494b2:	0600      	lsls	r0, r0, #24
  3494b4:	1809      	adds	r1, r1, r0
  3494b6:	1812      	adds	r2, r2, r0
  3494b8:	181b      	adds	r3, r3, r0
  3494ba:	b013      	add	sp, #76
  3494bc:	1c28      	adds	r0, r5, #0
  3494be:	6029      	str	r1, [r5, #0]
  3494c0:	606a      	str	r2, [r5, #4]
  3494c2:	60ab      	str	r3, [r5, #8]
  3494c4:	bd30      	pop	{r4, r5, pc}
