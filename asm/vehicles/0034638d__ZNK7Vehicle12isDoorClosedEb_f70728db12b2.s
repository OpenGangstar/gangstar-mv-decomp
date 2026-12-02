/* _ZNK7Vehicle12isDoorClosedEb
 * Vehicle::isDoorClosed(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47791
 * Address: 0x0034638d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47791
 * Status: analysis listing
 */

0034638c <_ZNK7Vehicle12isDoorClosedEb>:
  34638c:	2900      	cmp	r1, #0
  34638e:	d102      	bne.n	346396 <_ZNK7Vehicle12isDoorClosedEb+0xa>
  346390:	4b03      	ldr	r3, [pc, #12]	(3463a0 <_ZNK7Vehicle12isDoorClosedEb+0x14>)
  346392:	5cc0      	ldrb	r0, [r0, r3]
  346394:	4770      	bx	lr
  346396:	23fd      	movs	r3, #253
  346398:	009b      	lsls	r3, r3, #2
  34639a:	5cc0      	ldrb	r0, [r0, r3]
  34639c:	e7fa      	b.n	346394 <_ZNK7Vehicle12isDoorClosedEb+0x8>
  34639e:	46c0      	nop			(mov r8, r8)
  3463a0:	000003f5 	.word	0x000003f5
