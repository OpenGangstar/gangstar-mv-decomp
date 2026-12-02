/* _ZNK7Vehicle14getOpenedDoorsEv
 * Vehicle::getOpenedDoors() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65772
 * Address: 0x00346a5d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65772
 * Status: analysis listing
 */

00346a5c <_ZNK7Vehicle14getOpenedDoorsEv>:
  346a5c:	4907      	ldr	r1, [pc, #28]	(346a7c <_ZNK7Vehicle14getOpenedDoorsEv+0x20>)
  346a5e:	23fd      	movs	r3, #253
  346a60:	009b      	lsls	r3, r3, #2
  346a62:	5cc3      	ldrb	r3, [r0, r3]
  346a64:	5c40      	ldrb	r0, [r0, r1]
  346a66:	2201      	movs	r2, #1
  346a68:	4053      	eors	r3, r2
  346a6a:	4042      	eors	r2, r0
  346a6c:	0610      	lsls	r0, r2, #24
  346a6e:	1e42      	subs	r2, r0, #1
  346a70:	4190      	sbcs	r0, r2
  346a72:	061b      	lsls	r3, r3, #24
  346a74:	0e1b      	lsrs	r3, r3, #24
  346a76:	0040      	lsls	r0, r0, #1
  346a78:	4318      	orrs	r0, r3
  346a7a:	4770      	bx	lr
  346a7c:	000003f5 	.word	0x000003f5
