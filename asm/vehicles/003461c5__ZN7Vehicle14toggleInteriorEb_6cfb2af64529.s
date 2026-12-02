/* _ZN7Vehicle14toggleInteriorEb
 * Vehicle::toggleInterior(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63480
 * Address: 0x003461c5  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63480
 * Status: analysis listing
 */

003461c4 <_ZN7Vehicle14toggleInteriorEb>:
  3461c4:	b510      	push	{r4, lr}
  3461c6:	23b2      	movs	r3, #178
  3461c8:	005b      	lsls	r3, r3, #1
  3461ca:	58c0      	ldr	r0, [r0, r3]
  3461cc:	2800      	cmp	r0, #0
  3461ce:	d002      	beq.n	3461d6 <_ZN7Vehicle14toggleInteriorEb+0x12>
  3461d0:	6803      	ldr	r3, [r0, #0]
  3461d2:	6c9b      	ldr	r3, [r3, #72]
  3461d4:	4798      	blx	r3
  3461d6:	bd10      	pop	{r4, pc}
