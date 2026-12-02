/* _ZNK9HealthBar6draw2dEv
 * HealthBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64238
 * Address: 0x002ba2e1  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: HealthBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64238
 * Status: analysis listing
 */

002ba2e0 <_ZNK9HealthBar6draw2dEv>:
  2ba2e0:	b510      	push	{r4, lr}
  2ba2e2:	68c3      	ldr	r3, [r0, #12]
  2ba2e4:	07da      	lsls	r2, r3, #31
  2ba2e6:	d501      	bpl.n	2ba2ec <_ZNK9HealthBar6draw2dEv+0xc>
  2ba2e8:	f7ff fe98 	bl	2ba01c <_ZNK5Gauge6draw2dEv>
  2ba2ec:	bd10      	pop	{r4, pc}
