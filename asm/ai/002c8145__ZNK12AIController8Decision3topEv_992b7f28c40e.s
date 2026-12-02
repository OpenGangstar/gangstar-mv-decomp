/* _ZNK12AIController8Decision3topEv
 * AIController::Decision::top() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50795
 * Address: 0x002c8145  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50795
 * Status: analysis listing
 */

002c8144 <_ZNK12AIController8Decision3topEv>:
  2c8144:	6d82      	ldr	r2, [r0, #88]
  2c8146:	1c03      	adds	r3, r0, #0
  2c8148:	2000      	movs	r0, #0
  2c814a:	2a00      	cmp	r2, #0
  2c814c:	dd02      	ble.n	2c8154 <_ZNK12AIController8Decision3topEv+0x10>
  2c814e:	1e50      	subs	r0, r2, #1
  2c8150:	00c0      	lsls	r0, r0, #3
  2c8152:	1818      	adds	r0, r3, r0
  2c8154:	4770      	bx	lr
