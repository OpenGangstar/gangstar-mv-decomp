/* _ZN7Vehicle8getWheelEi
 * Vehicle::getWheel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62578
 * Address: 0x003465ad  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62578
 * Status: analysis listing
 */

003465ac <_ZN7Vehicle8getWheelEi>:
  3465ac:	2284      	movs	r2, #132
  3465ae:	5882      	ldr	r2, [r0, r2]
  3465b0:	1c03      	adds	r3, r0, #0
  3465b2:	2000      	movs	r0, #0
  3465b4:	428a      	cmp	r2, r1
  3465b6:	dd05      	ble.n	3465c4 <_ZN7Vehicle8getWheelEi+0x18>
  3465b8:	00c8      	lsls	r0, r1, #3
  3465ba:	2288      	movs	r2, #136
  3465bc:	1841      	adds	r1, r0, r1
  3465be:	5898      	ldr	r0, [r3, r2]
  3465c0:	00c9      	lsls	r1, r1, #3
  3465c2:	1840      	adds	r0, r0, r1
  3465c4:	4770      	bx	lr
