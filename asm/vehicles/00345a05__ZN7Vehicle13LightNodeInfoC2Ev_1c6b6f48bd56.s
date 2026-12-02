/* _ZN7Vehicle13LightNodeInfoC2Ev
 * Vehicle::LightNodeInfo::LightNodeInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69613
 * Address: 0x00345a05  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69613
 * Status: analysis listing
 */

00345a04 <_ZN7Vehicle13LightNodeInfoC2Ev>:
  345a04:	2201      	movs	r2, #1
  345a06:	2300      	movs	r3, #0
  345a08:	7542      	strb	r2, [r0, #21]
  345a0a:	2104      	movs	r1, #4
  345a0c:	4252      	negs	r2, r2
  345a0e:	7503      	strb	r3, [r0, #20]
  345a10:	6183      	str	r3, [r0, #24]
  345a12:	61c2      	str	r2, [r0, #28]
  345a14:	6201      	str	r1, [r0, #32]
  345a16:	6083      	str	r3, [r0, #8]
  345a18:	6043      	str	r3, [r0, #4]
  345a1a:	6103      	str	r3, [r0, #16]
  345a1c:	60c3      	str	r3, [r0, #12]
  345a1e:	6002      	str	r2, [r0, #0]
  345a20:	4770      	bx	lr
