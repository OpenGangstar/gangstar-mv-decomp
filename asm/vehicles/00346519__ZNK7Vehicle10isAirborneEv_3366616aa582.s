/* _ZNK7Vehicle10isAirborneEv
 * Vehicle::isAirborne() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56736
 * Address: 0x00346519  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56736
 * Status: analysis listing
 */

00346518 <_ZNK7Vehicle10isAirborneEv>:
  346518:	b510      	push	{r4, lr}
  34651a:	2384      	movs	r3, #132
  34651c:	58c4      	ldr	r4, [r0, r3]
  34651e:	2c00      	cmp	r4, #0
  346520:	dd0e      	ble.n	346540 <_ZNK7Vehicle10isAirborneEv+0x28>
  346522:	2388      	movs	r3, #136
  346524:	58c2      	ldr	r2, [r0, r3]
  346526:	2334      	movs	r3, #52
  346528:	5cd3      	ldrb	r3, [r2, r3]
  34652a:	327c      	adds	r2, #124
  34652c:	2b00      	cmp	r3, #0
  34652e:	d004      	beq.n	34653a <_ZNK7Vehicle10isAirborneEv+0x22>
  346530:	e008      	b.n	346544 <_ZNK7Vehicle10isAirborneEv+0x2c>
  346532:	7811      	ldrb	r1, [r2, #0]
  346534:	3248      	adds	r2, #72
  346536:	2900      	cmp	r1, #0
  346538:	d104      	bne.n	346544 <_ZNK7Vehicle10isAirborneEv+0x2c>
  34653a:	3301      	adds	r3, #1
  34653c:	42a3      	cmp	r3, r4
  34653e:	dbf8      	blt.n	346532 <_ZNK7Vehicle10isAirborneEv+0x1a>
  346540:	2001      	movs	r0, #1
  346542:	bd10      	pop	{r4, pc}
  346544:	2000      	movs	r0, #0
  346546:	e7fc      	b.n	346542 <_ZNK7Vehicle10isAirborneEv+0x2a>
