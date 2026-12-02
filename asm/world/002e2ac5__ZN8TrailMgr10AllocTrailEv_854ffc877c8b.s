/* _ZN8TrailMgr10AllocTrailEv
 * TrailMgr::AllocTrail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49065
 * Address: 0x002e2ac5  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49065
 * Status: analysis listing
 */

002e2ac4 <_ZN8TrailMgr10AllocTrailEv>:
  2e2ac4:	b570      	push	{r4, r5, r6, lr}
  2e2ac6:	23b4      	movs	r3, #180
  2e2ac8:	005b      	lsls	r3, r3, #1
  2e2aca:	58c5      	ldr	r5, [r0, r3]
  2e2acc:	2d00      	cmp	r5, #0
  2e2ace:	dd1a      	ble.n	2e2b06 <_ZN8TrailMgr10AllocTrailEv+0x42>
  2e2ad0:	1c02      	adds	r2, r0, #0
  2e2ad2:	2300      	movs	r3, #0
  2e2ad4:	e003      	b.n	2e2ade <_ZN8TrailMgr10AllocTrailEv+0x1a>
  2e2ad6:	3301      	adds	r3, #1
  2e2ad8:	3258      	adds	r2, #88
  2e2ada:	429d      	cmp	r5, r3
  2e2adc:	dd13      	ble.n	2e2b06 <_ZN8TrailMgr10AllocTrailEv+0x42>
  2e2ade:	26b2      	movs	r6, #178
  2e2ae0:	18c1      	adds	r1, r0, r3
  2e2ae2:	0076      	lsls	r6, r6, #1
  2e2ae4:	198c      	adds	r4, r1, r6
  2e2ae6:	7824      	ldrb	r4, [r4, #0]
  2e2ae8:	2c00      	cmp	r4, #0
  2e2aea:	d1f4      	bne.n	2e2ad6 <_ZN8TrailMgr10AllocTrailEv+0x12>
  2e2aec:	6a94      	ldr	r4, [r2, #40]
  2e2aee:	69a4      	ldr	r4, [r4, #24]
  2e2af0:	2c00      	cmp	r4, #0
  2e2af2:	dcf0      	bgt.n	2e2ad6 <_ZN8TrailMgr10AllocTrailEv+0x12>
  2e2af4:	3161      	adds	r1, #97
  2e2af6:	2201      	movs	r2, #1
  2e2af8:	31ff      	adds	r1, #255
  2e2afa:	710a      	strb	r2, [r1, #4]
  2e2afc:	2258      	movs	r2, #88
  2e2afe:	4353      	muls	r3, r2
  2e2b00:	18c0      	adds	r0, r0, r3
  2e2b02:	3004      	adds	r0, #4
  2e2b04:	e000      	b.n	2e2b08 <_ZN8TrailMgr10AllocTrailEv+0x44>
  2e2b06:	2000      	movs	r0, #0
  2e2b08:	bd70      	pop	{r4, r5, r6, pc}
