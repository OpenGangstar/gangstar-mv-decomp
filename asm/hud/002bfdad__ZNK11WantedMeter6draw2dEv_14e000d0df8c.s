/* _ZNK11WantedMeter6draw2dEv
 * WantedMeter::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58146
 * Address: 0x002bfdad  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: WantedMeter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58146
 * Status: analysis listing
 */

002bfdac <_ZNK11WantedMeter6draw2dEv>:
  2bfdac:	b570      	push	{r4, r5, r6, lr}
  2bfdae:	68c3      	ldr	r3, [r0, #12]
  2bfdb0:	1c05      	adds	r5, r0, #0
  2bfdb2:	07da      	lsls	r2, r3, #31
  2bfdb4:	d400      	bmi.n	2bfdb8 <_ZNK11WantedMeter6draw2dEv+0xc>
  2bfdb6:	bd70      	pop	{r4, r5, r6, pc}
  2bfdb8:	f7c8 fc30 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2bfdbc:	6846      	ldr	r6, [r0, #4]
  2bfdbe:	2e00      	cmp	r6, #0
  2bfdc0:	ddf9      	ble.n	2bfdb6 <_ZNK11WantedMeter6draw2dEv+0xa>
  2bfdc2:	3558      	adds	r5, #88
  2bfdc4:	2400      	movs	r4, #0
  2bfdc6:	cd01      	ldmia	r5!, {r0}
  2bfdc8:	3401      	adds	r4, #1
  2bfdca:	f0a3 fa19 	bl	363200 <_ZN10AnimObject4DrawEv>
  2bfdce:	42b4      	cmp	r4, r6
  2bfdd0:	dbf9      	blt.n	2bfdc6 <_ZNK11WantedMeter6draw2dEv+0x1a>
  2bfdd2:	e7f0      	b.n	2bfdb6 <_ZNK11WantedMeter6draw2dEv+0xa>
