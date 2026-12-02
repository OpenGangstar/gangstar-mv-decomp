/* _ZN7Vehicle11setDoorAnimEPKcb
 * Vehicle::setDoorAnim(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57931
 * Address: 0x003463a5  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57931
 * Status: analysis listing
 */

003463a4 <_ZN7Vehicle11setDoorAnimEPKcb>:
  3463a4:	b570      	push	{r4, r5, r6, lr}
  3463a6:	4d16      	ldr	r5, [pc, #88]	(346400 <_ZN7Vehicle11setDoorAnimEPKcb+0x5c>)
  3463a8:	1c06      	adds	r6, r0, #0
  3463aa:	447d      	add	r5, pc
  3463ac:	2a00      	cmp	r2, #0
  3463ae:	d022      	beq.n	3463f6 <_ZN7Vehicle11setDoorAnimEPKcb+0x52>
  3463b0:	23a3      	movs	r3, #163
  3463b2:	009b      	lsls	r3, r3, #2
  3463b4:	58c4      	ldr	r4, [r0, r3]
  3463b6:	2c00      	cmp	r4, #0
  3463b8:	d01c      	beq.n	3463f4 <_ZN7Vehicle11setDoorAnimEPKcb+0x50>
  3463ba:	6823      	ldr	r3, [r4, #0]
  3463bc:	1c20      	adds	r0, r4, #0
  3463be:	6b9b      	ldr	r3, [r3, #56]
  3463c0:	4798      	blx	r3
  3463c2:	23f4      	movs	r3, #244
  3463c4:	009b      	lsls	r3, r3, #2
  3463c6:	50f0      	str	r0, [r6, r3]
  3463c8:	6823      	ldr	r3, [r4, #0]
  3463ca:	1c01      	adds	r1, r0, #0
  3463cc:	1c20      	adds	r0, r4, #0
  3463ce:	6b1b      	ldr	r3, [r3, #48]
  3463d0:	4798      	blx	r3
  3463d2:	6823      	ldr	r3, [r4, #0]
  3463d4:	1c20      	adds	r0, r4, #0
  3463d6:	6c5b      	ldr	r3, [r3, #68]
  3463d8:	4798      	blx	r3
  3463da:	1e04      	subs	r4, r0, #0
  3463dc:	d00a      	beq.n	3463f4 <_ZN7Vehicle11setDoorAnimEPKcb+0x50>
  3463de:	6822      	ldr	r2, [r4, #0]
  3463e0:	23a6      	movs	r3, #166
  3463e2:	005b      	lsls	r3, r3, #1
  3463e4:	58f1      	ldr	r1, [r6, r3]
  3463e6:	1c20      	adds	r0, r4, #0
  3463e8:	6c93      	ldr	r3, [r2, #72]
  3463ea:	4798      	blx	r3
  3463ec:	4b05      	ldr	r3, [pc, #20]	(346404 <_ZN7Vehicle11setDoorAnimEPKcb+0x60>)
  3463ee:	60e6      	str	r6, [r4, #12]
  3463f0:	58eb      	ldr	r3, [r5, r3]
  3463f2:	60a3      	str	r3, [r4, #8]
  3463f4:	bd70      	pop	{r4, r5, r6, pc}
  3463f6:	23a4      	movs	r3, #164
  3463f8:	009b      	lsls	r3, r3, #2
  3463fa:	58c4      	ldr	r4, [r0, r3]
  3463fc:	e7db      	b.n	3463b6 <_ZN7Vehicle11setDoorAnimEPKcb+0x12>
  3463fe:	46c0      	nop			(mov r8, r8)
  346400:	0032d7da 	.word	0x0032d7da
  346404:	00002e44 	.word	0x00002e44
