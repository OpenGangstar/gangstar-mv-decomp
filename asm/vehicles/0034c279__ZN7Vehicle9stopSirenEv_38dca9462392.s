/* _ZN7Vehicle9stopSirenEv
 * Vehicle::stopSiren()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66606
 * Address: 0x0034c279  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66606
 * Status: analysis listing
 */

0034c278 <_ZN7Vehicle9stopSirenEv>:
  34c278:	b570      	push	{r4, r5, r6, lr}
  34c27a:	25eb      	movs	r5, #235
  34c27c:	1c04      	adds	r4, r0, #0
  34c27e:	00ad      	lsls	r5, r5, #2
  34c280:	f738 fe8c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c284:	5962      	ldr	r2, [r4, r5]
  34c286:	2173      	movs	r1, #115
  34c288:	f022 fdfa 	bl	36ee80 <_ZN12SoundManager14isSoundPlayingEii>
  34c28c:	2800      	cmp	r0, #0
  34c28e:	d006      	beq.n	34c29e <_ZN7Vehicle9stopSirenEv+0x26>
  34c290:	f738 fe84 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c294:	5962      	ldr	r2, [r4, r5]
  34c296:	2173      	movs	r1, #115
  34c298:	4b07      	ldr	r3, [pc, #28]	(34c2b8 <_ZN7Vehicle9stopSirenEv+0x40>)
  34c29a:	f023 f9d9 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c29e:	23eb      	movs	r3, #235
  34c2a0:	2201      	movs	r2, #1
  34c2a2:	009b      	lsls	r3, r3, #2
  34c2a4:	4252      	negs	r2, r2
  34c2a6:	50e2      	str	r2, [r4, r3]
  34c2a8:	23c0      	movs	r3, #192
  34c2aa:	005b      	lsls	r3, r3, #1
  34c2ac:	58e1      	ldr	r1, [r4, r3]
  34c2ae:	4a03      	ldr	r2, [pc, #12]	(34c2bc <_ZN7Vehicle9stopSirenEv+0x44>)
  34c2b0:	400a      	ands	r2, r1
  34c2b2:	50e2      	str	r2, [r4, r3]
  34c2b4:	bd70      	pop	{r4, r5, r6, pc}
  34c2b6:	46c0      	nop			(mov r8, r8)
  34c2b8:	44fa0000 	.word	0x44fa0000
  34c2bc:	f7ffffff 	.word	0xf7ffffff
