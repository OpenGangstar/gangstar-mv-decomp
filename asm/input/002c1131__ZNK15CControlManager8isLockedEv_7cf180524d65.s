/* _ZNK15CControlManager8isLockedEv
 * CControlManager::isLocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57280
 * Address: 0x002c1131  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57280
 * Status: analysis listing
 */

002c1130 <_ZNK15CControlManager8isLockedEv>:
  2c1130:	7e02      	ldrb	r2, [r0, #24]
  2c1132:	1c03      	adds	r3, r0, #0
  2c1134:	2000      	movs	r0, #0
  2c1136:	2a00      	cmp	r2, #0
  2c1138:	d004      	beq.n	2c1144 <_ZNK15CControlManager8isLockedEv+0x14>
  2c113a:	7e58      	ldrb	r0, [r3, #25]
  2c113c:	2301      	movs	r3, #1
  2c113e:	4058      	eors	r0, r3
  2c1140:	0600      	lsls	r0, r0, #24
  2c1142:	0e00      	lsrs	r0, r0, #24
  2c1144:	4770      	bx	lr
