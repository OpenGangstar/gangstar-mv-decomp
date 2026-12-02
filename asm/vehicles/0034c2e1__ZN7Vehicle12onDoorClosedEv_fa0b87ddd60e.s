/* _ZN7Vehicle12onDoorClosedEv
 * Vehicle::onDoorClosed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69871
 * Address: 0x0034c2e1  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69871
 * Status: analysis listing
 */

0034c2e0 <_ZN7Vehicle12onDoorClosedEv>:
  34c2e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  34c2e2:	b087      	sub	sp, #28
  34c2e4:	2100      	movs	r1, #0
  34c2e6:	1c04      	adds	r4, r0, #0
  34c2e8:	f7fa f850 	bl	34638c <_ZNK7Vehicle12isDoorClosedEb>
  34c2ec:	2800      	cmp	r0, #0
  34c2ee:	d10e      	bne.n	34c30e <_ZN7Vehicle12onDoorClosedEv+0x2e>
  34c2f0:	23e2      	movs	r3, #226
  34c2f2:	009b      	lsls	r3, r3, #2
  34c2f4:	58e5      	ldr	r5, [r4, r3]
  34c2f6:	2d00      	cmp	r5, #0
  34c2f8:	d103      	bne.n	34c302 <_ZN7Vehicle12onDoorClosedEv+0x22>
  34c2fa:	236c      	movs	r3, #108
  34c2fc:	5ce3      	ldrb	r3, [r4, r3]
  34c2fe:	2b00      	cmp	r3, #0
  34c300:	d114      	bne.n	34c32c <_ZN7Vehicle12onDoorClosedEv+0x4c>
  34c302:	23e2      	movs	r3, #226
  34c304:	009b      	lsls	r3, r3, #2
  34c306:	3d01      	subs	r5, #1
  34c308:	50e5      	str	r5, [r4, r3]
  34c30a:	b007      	add	sp, #28
  34c30c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34c30e:	1c20      	adds	r0, r4, #0
  34c310:	2101      	movs	r1, #1
  34c312:	f7fa f83b 	bl	34638c <_ZNK7Vehicle12isDoorClosedEb>
  34c316:	2800      	cmp	r0, #0
  34c318:	d0ea      	beq.n	34c2f0 <_ZN7Vehicle12onDoorClosedEv+0x10>
  34c31a:	1c20      	adds	r0, r4, #0
  34c31c:	2100      	movs	r1, #0
  34c31e:	f7f9 ff51 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  34c322:	1c20      	adds	r0, r4, #0
  34c324:	2100      	movs	r1, #0
  34c326:	f7fc f833 	bl	348390 <_ZN7Vehicle14enableSkinningEb>
  34c32a:	e7e1      	b.n	34c2f0 <_ZN7Vehicle12onDoorClosedEv+0x10>
  34c32c:	f738 fe36 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c330:	6823      	ldr	r3, [r4, #0]
  34c332:	ae03      	add	r6, sp, #12
  34c334:	1c07      	adds	r7, r0, #0
  34c336:	1c21      	adds	r1, r4, #0
  34c338:	1c30      	adds	r0, r6, #0
  34c33a:	6ddb      	ldr	r3, [r3, #92]
  34c33c:	4798      	blx	r3
  34c33e:	218e      	movs	r1, #142
  34c340:	1c38      	adds	r0, r7, #0
  34c342:	0049      	lsls	r1, r1, #1
  34c344:	1c32      	adds	r2, r6, #0
  34c346:	2300      	movs	r3, #0
  34c348:	9500      	str	r5, [sp, #0]
  34c34a:	f022 faef 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  34c34e:	e7dc      	b.n	34c30a <_ZN7Vehicle12onDoorClosedEv+0x2a>
