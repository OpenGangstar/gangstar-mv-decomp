/* _ZN5Gauge13setPercentageEf
 * Gauge::setPercentage(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58967
 * Address: 0x002b9ed5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58967
 * Status: analysis listing
 */

002b9ed4 <_ZN5Gauge13setPercentageEf>:
  2b9ed4:	b570      	push	{r4, r5, r6, lr}
  2b9ed6:	1c04      	adds	r4, r0, #0
  2b9ed8:	6d80      	ldr	r0, [r0, #88]
  2b9eda:	1c0e      	adds	r6, r1, #0
  2b9edc:	f7c4 ef58 	blx	27ed90 <_stack+0x1fed90>
  2b9ee0:	1c31      	adds	r1, r6, #0
  2b9ee2:	1c05      	adds	r5, r0, #0
  2b9ee4:	f7c5 e952 	blx	27f18c <_stack+0x1ff18c>
  2b9ee8:	1c01      	adds	r1, r0, #0
  2b9eea:	1c28      	adds	r0, r5, #0
  2b9eec:	f7c4 ecda 	blx	27e8a4 <_stack+0x1fe8a4>
  2b9ef0:	f7c4 ed50 	blx	27e994 <_stack+0x1fe994>
  2b9ef4:	66a0      	str	r0, [r4, #104]
  2b9ef6:	bd70      	pop	{r4, r5, r6, pc}
