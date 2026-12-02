/* _ZNK7Vehicle13isDoorOpeningEb
 * Vehicle::isDoorOpening(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68420
 * Address: 0x00346375  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68420
 * Status: analysis listing
 */

00346374 <_ZNK7Vehicle13isDoorOpeningEb>:
  346374:	2900      	cmp	r1, #0
  346376:	d102      	bne.n	34637e <_ZNK7Vehicle13isDoorOpeningEb+0xa>
  346378:	4b03      	ldr	r3, [pc, #12]	(346388 <_ZNK7Vehicle13isDoorOpeningEb+0x14>)
  34637a:	5cc0      	ldrb	r0, [r0, r3]
  34637c:	4770      	bx	lr
  34637e:	23fe      	movs	r3, #254
  346380:	009b      	lsls	r3, r3, #2
  346382:	5cc0      	ldrb	r0, [r0, r3]
  346384:	e7fa      	b.n	34637c <_ZNK7Vehicle13isDoorOpeningEb+0x8>
  346386:	46c0      	nop			(mov r8, r8)
  346388:	000003f9 	.word	0x000003f9
