/* _ZN7Vehicle16setHasBeenStolenEv
 * Vehicle::setHasBeenStolen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62410
 * Address: 0x00346955  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62410
 * Status: analysis listing
 */

00346954 <_ZN7Vehicle16setHasBeenStolenEv>:
  346954:	2387      	movs	r3, #135
  346956:	009b      	lsls	r3, r3, #2
  346958:	2201      	movs	r2, #1
  34695a:	54c2      	strb	r2, [r0, r3]
  34695c:	4770      	bx	lr
