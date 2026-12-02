/* _ZNK7Vehicle20isCompletelyGroundedEv
 * Vehicle::isCompletelyGrounded() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68903
 * Address: 0x00346549  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68903
 * Status: analysis listing
 */

00346548 <_ZNK7Vehicle20isCompletelyGroundedEv>:
  346548:	b510      	push	{r4, lr}
  34654a:	2384      	movs	r3, #132
  34654c:	58c4      	ldr	r4, [r0, r3]
  34654e:	2c00      	cmp	r4, #0
  346550:	dd0f      	ble.n	346572 <_ZNK7Vehicle20isCompletelyGroundedEv+0x2a>
  346552:	2388      	movs	r3, #136
  346554:	58c2      	ldr	r2, [r0, r3]
  346556:	2334      	movs	r3, #52
  346558:	5cd3      	ldrb	r3, [r2, r3]
  34655a:	2b00      	cmp	r3, #0
  34655c:	d00b      	beq.n	346576 <_ZNK7Vehicle20isCompletelyGroundedEv+0x2e>
  34655e:	327c      	adds	r2, #124
  346560:	2300      	movs	r3, #0
  346562:	e003      	b.n	34656c <_ZNK7Vehicle20isCompletelyGroundedEv+0x24>
  346564:	7811      	ldrb	r1, [r2, #0]
  346566:	3248      	adds	r2, #72
  346568:	2900      	cmp	r1, #0
  34656a:	d004      	beq.n	346576 <_ZNK7Vehicle20isCompletelyGroundedEv+0x2e>
  34656c:	3301      	adds	r3, #1
  34656e:	42a3      	cmp	r3, r4
  346570:	dbf8      	blt.n	346564 <_ZNK7Vehicle20isCompletelyGroundedEv+0x1c>
  346572:	2001      	movs	r0, #1
  346574:	bd10      	pop	{r4, pc}
  346576:	2000      	movs	r0, #0
  346578:	e7fc      	b.n	346574 <_ZNK7Vehicle20isCompletelyGroundedEv+0x2c>
