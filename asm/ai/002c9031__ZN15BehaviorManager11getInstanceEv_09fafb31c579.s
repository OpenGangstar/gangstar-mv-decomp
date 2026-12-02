/* _ZN15BehaviorManager11getInstanceEv
 * BehaviorManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50634
 * Address: 0x002c9031  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50634
 * Status: analysis listing
 */

002c9030 <_ZN15BehaviorManager11getInstanceEv>:
  2c9030:	4b02      	ldr	r3, [pc, #8]	(2c903c <_ZN15BehaviorManager11getInstanceEv+0xc>)
  2c9032:	4a03      	ldr	r2, [pc, #12]	(2c9040 <_ZN15BehaviorManager11getInstanceEv+0x10>)
  2c9034:	447b      	add	r3, pc
  2c9036:	589b      	ldr	r3, [r3, r2]
  2c9038:	6818      	ldr	r0, [r3, #0]
  2c903a:	4770      	bx	lr
  2c903c:	003aab50 	.word	0x003aab50
  2c9040:	000029c4 	.word	0x000029c4
