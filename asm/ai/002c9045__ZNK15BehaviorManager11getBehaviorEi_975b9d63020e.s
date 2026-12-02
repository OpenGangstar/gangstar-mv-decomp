/* _ZNK15BehaviorManager11getBehaviorEi
 * BehaviorManager::getBehavior(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56208
 * Address: 0x002c9045  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56208
 * Status: analysis listing
 */

002c9044 <_ZNK15BehaviorManager11getBehaviorEi>:
  2c9044:	6843      	ldr	r3, [r0, #4]
  2c9046:	2900      	cmp	r1, #0
  2c9048:	db07      	blt.n	2c905a <_ZNK15BehaviorManager11getBehaviorEi+0x16>
  2c904a:	2b00      	cmp	r3, #0
  2c904c:	d005      	beq.n	2c905a <_ZNK15BehaviorManager11getBehaviorEi+0x16>
  2c904e:	6802      	ldr	r2, [r0, #0]
  2c9050:	4291      	cmp	r1, r2
  2c9052:	da02      	bge.n	2c905a <_ZNK15BehaviorManager11getBehaviorEi+0x16>
  2c9054:	0089      	lsls	r1, r1, #2
  2c9056:	58c8      	ldr	r0, [r1, r3]
  2c9058:	e000      	b.n	2c905c <_ZNK15BehaviorManager11getBehaviorEi+0x18>
  2c905a:	2000      	movs	r0, #0
  2c905c:	4770      	bx	lr
