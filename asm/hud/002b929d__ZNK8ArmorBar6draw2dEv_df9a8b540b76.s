/* _ZNK8ArmorBar6draw2dEv
 * ArmorBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61626
 * Address: 0x002b929d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61626
 * Status: analysis listing
 */

002b929c <_ZNK8ArmorBar6draw2dEv>:
  2b929c:	b510      	push	{r4, lr}
  2b929e:	68c3      	ldr	r3, [r0, #12]
  2b92a0:	07da      	lsls	r2, r3, #31
  2b92a2:	d501      	bpl.n	2b92a8 <_ZNK8ArmorBar6draw2dEv+0xc>
  2b92a4:	f000 feba 	bl	2ba01c <_ZNK5Gauge6draw2dEv>
  2b92a8:	bd10      	pop	{r4, pc}
