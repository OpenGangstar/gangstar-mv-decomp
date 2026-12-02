/* _ZN7Vehicle11getUniqueIdEv
 * Vehicle::getUniqueId()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46545
 * Address: 0x00346989  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46545
 * Status: analysis listing
 */

00346988 <_ZN7Vehicle11getUniqueIdEv>:
  346988:	23e6      	movs	r3, #230
  34698a:	005b      	lsls	r3, r3, #1
  34698c:	58c0      	ldr	r0, [r0, r3]
  34698e:	4b01      	ldr	r3, [pc, #4]	(346994 <_ZN7Vehicle11getUniqueIdEv+0xc>)
  346990:	18c0      	adds	r0, r0, r3
  346992:	4770      	bx	lr
  346994:	ffffcfd9 	.word	0xffffcfd9
