/* _ZNK8ThrowBar6draw2dEv
 * ThrowBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48343
 * Address: 0x002bf595  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: ThrowBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48343
 * Status: analysis listing
 */

002bf594 <_ZNK8ThrowBar6draw2dEv>:
  2bf594:	b510      	push	{r4, lr}
  2bf596:	68c3      	ldr	r3, [r0, #12]
  2bf598:	07da      	lsls	r2, r3, #31
  2bf59a:	d501      	bpl.n	2bf5a0 <_ZNK8ThrowBar6draw2dEv+0xc>
  2bf59c:	f7fa fd3e 	bl	2ba01c <_ZNK5Gauge6draw2dEv>
  2bf5a0:	bd10      	pop	{r4, pc}
