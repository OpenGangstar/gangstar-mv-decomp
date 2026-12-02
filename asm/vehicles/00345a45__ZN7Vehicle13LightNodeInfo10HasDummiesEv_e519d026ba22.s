/* _ZN7Vehicle13LightNodeInfo10HasDummiesEv
 * Vehicle::LightNodeInfo::HasDummies()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47447
 * Address: 0x00345a45  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47447
 * Status: analysis listing
 */

00345a44 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv>:
  345a44:	68c2      	ldr	r2, [r0, #12]
  345a46:	1c03      	adds	r3, r0, #0
  345a48:	2001      	movs	r0, #1
  345a4a:	2a00      	cmp	r2, #0
  345a4c:	d000      	beq.n	345a50 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv+0xc>
  345a4e:	4770      	bx	lr
  345a50:	6918      	ldr	r0, [r3, #16]
  345a52:	1e43      	subs	r3, r0, #1
  345a54:	4198      	sbcs	r0, r3
  345a56:	e7fa      	b.n	345a4e <_ZN7Vehicle13LightNodeInfo10HasDummiesEv+0xa>
