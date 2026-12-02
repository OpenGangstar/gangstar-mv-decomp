/* _ZN15FactionsManager9isNeutralEii
 * FactionsManager::isNeutral(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60047
 * Address: 0x00321db1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: FactionsManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60047
 * Status: analysis listing
 */

00321db0 <_ZN15FactionsManager9isNeutralEii>:
  321db0:	4b06      	ldr	r3, [pc, #24]	(321dcc <_ZN15FactionsManager9isNeutralEii+0x1c>)
  321db2:	4807      	ldr	r0, [pc, #28]	(321dd0 <_ZN15FactionsManager9isNeutralEii+0x20>)
  321db4:	447b      	add	r3, pc
  321db6:	581b      	ldr	r3, [r3, r0]
  321db8:	0088      	lsls	r0, r1, #2
  321dba:	1840      	adds	r0, r0, r1
  321dbc:	0040      	lsls	r0, r0, #1
  321dbe:	1841      	adds	r1, r0, r1
  321dc0:	1889      	adds	r1, r1, r2
  321dc2:	0089      	lsls	r1, r1, #2
  321dc4:	58c8      	ldr	r0, [r1, r3]
  321dc6:	4243      	negs	r3, r0
  321dc8:	4158      	adcs	r0, r3
  321dca:	4770      	bx	lr
  321dcc:	00351dd0 	.word	0x00351dd0
  321dd0:	00000f38 	.word	0x00000f38
