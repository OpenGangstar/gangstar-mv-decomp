/* _ZNK15CControlManager9getTargetEv
 * CControlManager::getTarget() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64924
 * Address: 0x002c1159  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64924
 * Status: analysis listing
 */

002c1158 <_ZNK15CControlManager9getTargetEv>:
  2c1158:	6803      	ldr	r3, [r0, #0]
  2c115a:	2b00      	cmp	r3, #0
  2c115c:	d00d      	beq.n	2c117a <_ZNK15CControlManager9getTargetEv+0x22>
  2c115e:	6842      	ldr	r2, [r0, #4]
  2c1160:	4293      	cmp	r3, r2
  2c1162:	d005      	beq.n	2c1170 <_ZNK15CControlManager9getTargetEv+0x18>
  2c1164:	6882      	ldr	r2, [r0, #8]
  2c1166:	4293      	cmp	r3, r2
  2c1168:	d002      	beq.n	2c1170 <_ZNK15CControlManager9getTargetEv+0x18>
  2c116a:	68c2      	ldr	r2, [r0, #12]
  2c116c:	4293      	cmp	r3, r2
  2c116e:	d101      	bne.n	2c1174 <_ZNK15CControlManager9getTargetEv+0x1c>
  2c1170:	6858      	ldr	r0, [r3, #4]
  2c1172:	4770      	bx	lr
  2c1174:	6902      	ldr	r2, [r0, #16]
  2c1176:	4293      	cmp	r3, r2
  2c1178:	d0fa      	beq.n	2c1170 <_ZNK15CControlManager9getTargetEv+0x18>
  2c117a:	2000      	movs	r0, #0
  2c117c:	e7f9      	b.n	2c1172 <_ZNK15CControlManager9getTargetEv+0x1a>
