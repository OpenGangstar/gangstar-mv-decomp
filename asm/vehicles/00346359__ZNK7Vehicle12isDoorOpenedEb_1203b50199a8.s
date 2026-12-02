/* _ZNK7Vehicle12isDoorOpenedEb
 * Vehicle::isDoorOpened(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62227
 * Address: 0x00346359  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62227
 * Status: analysis listing
 */

00346358 <_ZNK7Vehicle12isDoorOpenedEb>:
  346358:	2900      	cmp	r1, #0
  34635a:	d106      	bne.n	34636a <_ZNK7Vehicle12isDoorOpenedEb+0x12>
  34635c:	4b04      	ldr	r3, [pc, #16]	(346370 <_ZNK7Vehicle12isDoorOpenedEb+0x18>)
  34635e:	5cc0      	ldrb	r0, [r0, r3]
  346360:	2301      	movs	r3, #1
  346362:	4058      	eors	r0, r3
  346364:	0600      	lsls	r0, r0, #24
  346366:	0e00      	lsrs	r0, r0, #24
  346368:	4770      	bx	lr
  34636a:	23fd      	movs	r3, #253
  34636c:	009b      	lsls	r3, r3, #2
  34636e:	e7f6      	b.n	34635e <_ZNK7Vehicle12isDoorOpenedEb+0x6>
  346370:	000003f5 	.word	0x000003f5
