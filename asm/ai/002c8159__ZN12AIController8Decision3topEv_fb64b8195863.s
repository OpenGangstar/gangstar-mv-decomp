/* _ZN12AIController8Decision3topEv
 * AIController::Decision::top()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64877
 * Address: 0x002c8159  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64877
 * Status: analysis listing
 */

002c8158 <_ZN12AIController8Decision3topEv>:
  2c8158:	6d82      	ldr	r2, [r0, #88]
  2c815a:	1c03      	adds	r3, r0, #0
  2c815c:	2000      	movs	r0, #0
  2c815e:	2a00      	cmp	r2, #0
  2c8160:	dd02      	ble.n	2c8168 <_ZN12AIController8Decision3topEv+0x10>
  2c8162:	1e50      	subs	r0, r2, #1
  2c8164:	00c0      	lsls	r0, r0, #3
  2c8166:	1818      	adds	r0, r3, r0
  2c8168:	4770      	bx	lr
