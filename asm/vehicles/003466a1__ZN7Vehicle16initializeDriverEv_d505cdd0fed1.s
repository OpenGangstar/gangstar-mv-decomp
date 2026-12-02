/* _ZN7Vehicle16initializeDriverEv
 * Vehicle::initializeDriver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56709
 * Address: 0x003466a1  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56709
 * Status: analysis listing
 */

003466a0 <_ZN7Vehicle16initializeDriverEv>:
  3466a0:	b510      	push	{r4, lr}
  3466a2:	23a0      	movs	r3, #160
  3466a4:	009b      	lsls	r3, r3, #2
  3466a6:	58c0      	ldr	r0, [r0, r3]
  3466a8:	2800      	cmp	r0, #0
  3466aa:	d005      	beq.n	3466b8 <_ZN7Vehicle16initializeDriverEv+0x18>
  3466ac:	6802      	ldr	r2, [r0, #0]
  3466ae:	23ae      	movs	r3, #174
  3466b0:	005b      	lsls	r3, r3, #1
  3466b2:	58d3      	ldr	r3, [r2, r3]
  3466b4:	2100      	movs	r1, #0
  3466b6:	4798      	blx	r3
  3466b8:	bd10      	pop	{r4, pc}
