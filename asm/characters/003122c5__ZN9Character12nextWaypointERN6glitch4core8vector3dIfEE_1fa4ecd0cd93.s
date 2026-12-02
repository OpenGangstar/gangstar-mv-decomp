/* _ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE
 * Character::nextWaypoint(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46153
 * Address: 0x003122c5  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46153
 * Status: analysis listing
 */

003122c4 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>:
  3122c4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3122c6:	25bc      	movs	r5, #188
  3122c8:	00ed      	lsls	r5, r5, #3
  3122ca:	5943      	ldr	r3, [r0, r5]
  3122cc:	1c04      	adds	r4, r0, #0
  3122ce:	1c0f      	adds	r7, r1, #0
  3122d0:	2000      	movs	r0, #0
  3122d2:	2b00      	cmp	r3, #0
  3122d4:	d016      	beq.n	312304 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x40>
  3122d6:	4e14      	ldr	r6, [pc, #80]	(312328 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x64>)
  3122d8:	4a14      	ldr	r2, [pc, #80]	(31232c <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x68>)
  3122da:	59a1      	ldr	r1, [r4, r6]
  3122dc:	3101      	adds	r1, #1
  3122de:	51a1      	str	r1, [r4, r6]
  3122e0:	5ca2      	ldrb	r2, [r4, r2]
  3122e2:	2a00      	cmp	r2, #0
  3122e4:	d00f      	beq.n	312306 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x42>
  3122e6:	6eda      	ldr	r2, [r3, #108]
  3122e8:	1c18      	adds	r0, r3, #0
  3122ea:	6e9b      	ldr	r3, [r3, #104]
  3122ec:	1ad3      	subs	r3, r2, r3
  3122ee:	4a10      	ldr	r2, [pc, #64]	(312330 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x6c>)
  3122f0:	109b      	asrs	r3, r3, #2
  3122f2:	4353      	muls	r3, r2
  3122f4:	4299      	cmp	r1, r3
  3122f6:	db02      	blt.n	3122fe <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x3a>
  3122f8:	2300      	movs	r3, #0
  3122fa:	51a3      	str	r3, [r4, r6]
  3122fc:	2100      	movs	r1, #0
  3122fe:	1c3a      	adds	r2, r7, #0
  312300:	f014 fd4a 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  312304:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  312306:	6eda      	ldr	r2, [r3, #108]
  312308:	1c18      	adds	r0, r3, #0
  31230a:	6e9b      	ldr	r3, [r3, #104]
  31230c:	1ad3      	subs	r3, r2, r3
  31230e:	4a08      	ldr	r2, [pc, #32]	(312330 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x6c>)
  312310:	109b      	asrs	r3, r3, #2
  312312:	4353      	muls	r3, r2
  312314:	4299      	cmp	r1, r3
  312316:	dbf2      	blt.n	3122fe <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x3a>
  312318:	6822      	ldr	r2, [r4, #0]
  31231a:	23a4      	movs	r3, #164
  31231c:	1c20      	adds	r0, r4, #0
  31231e:	58d3      	ldr	r3, [r2, r3]
  312320:	4798      	blx	r3
  312322:	5960      	ldr	r0, [r4, r5]
  312324:	59a1      	ldr	r1, [r4, r6]
  312326:	e7ea      	b.n	3122fe <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x3a>
  312328:	000005ec 	.word	0x000005ec
  31232c:	000005e4 	.word	0x000005e4
  312330:	aaaaaaab 	.word	0xaaaaaaab
