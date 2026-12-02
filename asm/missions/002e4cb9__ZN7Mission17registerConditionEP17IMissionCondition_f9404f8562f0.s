/* _ZN7Mission17registerConditionEP17IMissionCondition
 * Mission::registerCondition(IMissionCondition*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55026
 * Address: 0x002e4cb9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55026
 * Status: analysis listing
 */

002e4cb8 <_ZN7Mission17registerConditionEP17IMissionCondition>:
  2e4cb8:	6f83      	ldr	r3, [r0, #120]
  2e4cba:	2b07      	cmp	r3, #7
  2e4cbc:	dc05      	bgt.n	2e4cca <_ZN7Mission17registerConditionEP17IMissionCondition+0x12>
  2e4cbe:	1c1a      	adds	r2, r3, #0
  2e4cc0:	3216      	adds	r2, #22
  2e4cc2:	0092      	lsls	r2, r2, #2
  2e4cc4:	3301      	adds	r3, #1
  2e4cc6:	5011      	str	r1, [r2, r0]
  2e4cc8:	6783      	str	r3, [r0, #120]
  2e4cca:	4770      	bx	lr
