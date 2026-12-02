/* _ZNK9Character17getLinearVelocityEv
 * Character::getLinearVelocity() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65628
 * Address: 0x00316401  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65628
 * Status: analysis listing
 */

00316400 <_ZNK9Character17getLinearVelocityEv>:
  316400:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  316402:	1c05      	adds	r5, r0, #0
  316404:	1c08      	adds	r0, r1, #0
  316406:	1c0c      	adds	r4, r1, #0
  316408:	f778 f9a2 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31640c:	2800      	cmp	r0, #0
  31640e:	d10f      	bne.n	316430 <_ZNK9Character17getLinearVelocityEv+0x30>
  316410:	6823      	ldr	r3, [r4, #0]
  316412:	1c20      	adds	r0, r4, #0
  316414:	6fdb      	ldr	r3, [r3, #124]
  316416:	4798      	blx	r3
  316418:	6823      	ldr	r3, [r4, #0]
  31641a:	6c06      	ldr	r6, [r0, #64]
  31641c:	1c20      	adds	r0, r4, #0
  31641e:	6fdb      	ldr	r3, [r3, #124]
  316420:	4798      	blx	r3
  316422:	6c43      	ldr	r3, [r0, #68]
  316424:	602e      	str	r6, [r5, #0]
  316426:	606b      	str	r3, [r5, #4]
  316428:	2300      	movs	r3, #0
  31642a:	60ab      	str	r3, [r5, #8]
  31642c:	1c28      	adds	r0, r5, #0
  31642e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  316430:	6823      	ldr	r3, [r4, #0]
  316432:	2686      	movs	r6, #134
  316434:	0076      	lsls	r6, r6, #1
  316436:	599b      	ldr	r3, [r3, r6]
  316438:	1c20      	adds	r0, r4, #0
  31643a:	4798      	blx	r3
  31643c:	6803      	ldr	r3, [r0, #0]
  31643e:	6fdb      	ldr	r3, [r3, #124]
  316440:	4798      	blx	r3
  316442:	6823      	ldr	r3, [r4, #0]
  316444:	6c07      	ldr	r7, [r0, #64]
  316446:	1c20      	adds	r0, r4, #0
  316448:	599b      	ldr	r3, [r3, r6]
  31644a:	4798      	blx	r3
  31644c:	6803      	ldr	r3, [r0, #0]
  31644e:	6fdb      	ldr	r3, [r3, #124]
  316450:	4798      	blx	r3
  316452:	6c43      	ldr	r3, [r0, #68]
  316454:	602f      	str	r7, [r5, #0]
  316456:	606b      	str	r3, [r5, #4]
  316458:	2300      	movs	r3, #0
  31645a:	60ab      	str	r3, [r5, #8]
  31645c:	e7e6      	b.n	31642c <_ZNK9Character17getLinearVelocityEv+0x2c>
