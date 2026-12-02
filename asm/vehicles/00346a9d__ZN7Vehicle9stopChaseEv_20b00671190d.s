/* _ZN7Vehicle9stopChaseEv
 * Vehicle::stopChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69714
 * Address: 0x00346a9d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69714
 * Status: analysis listing
 */

00346a9c <_ZN7Vehicle9stopChaseEv>:
  346a9c:	b510      	push	{r4, lr}
  346a9e:	6802      	ldr	r2, [r0, #0]
  346aa0:	23a4      	movs	r3, #164
  346aa2:	58d3      	ldr	r3, [r2, r3]
  346aa4:	4798      	blx	r3
  346aa6:	bd10      	pop	{r4, pc}
