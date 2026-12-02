/* _ZNK7Vehicle13hasAWheelDownEv
 * Vehicle::hasAWheelDown() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51100
 * Address: 0x0034657d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51100
 * Status: analysis listing
 */

0034657c <_ZNK7Vehicle13hasAWheelDownEv>:
  34657c:	b510      	push	{r4, lr}
  34657e:	2384      	movs	r3, #132
  346580:	58c4      	ldr	r4, [r0, r3]
  346582:	2c00      	cmp	r4, #0
  346584:	dd0e      	ble.n	3465a4 <_ZNK7Vehicle13hasAWheelDownEv+0x28>
  346586:	2388      	movs	r3, #136
  346588:	58c2      	ldr	r2, [r0, r3]
  34658a:	2334      	movs	r3, #52
  34658c:	5cd3      	ldrb	r3, [r2, r3]
  34658e:	327c      	adds	r2, #124
  346590:	2b00      	cmp	r3, #0
  346592:	d004      	beq.n	34659e <_ZNK7Vehicle13hasAWheelDownEv+0x22>
  346594:	e008      	b.n	3465a8 <_ZNK7Vehicle13hasAWheelDownEv+0x2c>
  346596:	7811      	ldrb	r1, [r2, #0]
  346598:	3248      	adds	r2, #72
  34659a:	2900      	cmp	r1, #0
  34659c:	d104      	bne.n	3465a8 <_ZNK7Vehicle13hasAWheelDownEv+0x2c>
  34659e:	3301      	adds	r3, #1
  3465a0:	42a3      	cmp	r3, r4
  3465a2:	dbf8      	blt.n	346596 <_ZNK7Vehicle13hasAWheelDownEv+0x1a>
  3465a4:	2000      	movs	r0, #0
  3465a6:	bd10      	pop	{r4, pc}
  3465a8:	2001      	movs	r0, #1
  3465aa:	e7fc      	b.n	3465a6 <_ZNK7Vehicle13hasAWheelDownEv+0x2a>
