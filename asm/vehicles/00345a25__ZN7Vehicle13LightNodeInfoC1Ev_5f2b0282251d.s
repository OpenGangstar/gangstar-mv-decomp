/* _ZN7Vehicle13LightNodeInfoC1Ev
 * Vehicle::LightNodeInfo::LightNodeInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51542
 * Address: 0x00345a25  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51542
 * Status: analysis listing
 */

00345a24 <_ZN7Vehicle13LightNodeInfoC1Ev>:
  345a24:	2201      	movs	r2, #1
  345a26:	2300      	movs	r3, #0
  345a28:	7542      	strb	r2, [r0, #21]
  345a2a:	2104      	movs	r1, #4
  345a2c:	4252      	negs	r2, r2
  345a2e:	7503      	strb	r3, [r0, #20]
  345a30:	6183      	str	r3, [r0, #24]
  345a32:	61c2      	str	r2, [r0, #28]
  345a34:	6201      	str	r1, [r0, #32]
  345a36:	6083      	str	r3, [r0, #8]
  345a38:	6043      	str	r3, [r0, #4]
  345a3a:	6103      	str	r3, [r0, #16]
  345a3c:	60c3      	str	r3, [r0, #12]
  345a3e:	6002      	str	r2, [r0, #0]
  345a40:	4770      	bx	lr
