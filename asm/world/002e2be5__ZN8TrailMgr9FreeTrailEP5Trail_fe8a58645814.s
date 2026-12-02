/* _ZN8TrailMgr9FreeTrailEP5Trail
 * TrailMgr::FreeTrail(Trail*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72392
 * Address: 0x002e2be5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72392
 * Status: analysis listing
 */

002e2be4 <_ZN8TrailMgr9FreeTrailEP5Trail>:
  2e2be4:	b530      	push	{r4, r5, lr}
  2e2be6:	23b4      	movs	r3, #180
  2e2be8:	005b      	lsls	r3, r3, #1
  2e2bea:	58c4      	ldr	r4, [r0, r3]
  2e2bec:	2c00      	cmp	r4, #0
  2e2bee:	dd0e      	ble.n	2e2c0e <_ZN8TrailMgr9FreeTrailEP5Trail+0x2a>
  2e2bf0:	1d02      	adds	r2, r0, #4
  2e2bf2:	2300      	movs	r3, #0
  2e2bf4:	2558      	movs	r5, #88
  2e2bf6:	4291      	cmp	r1, r2
  2e2bf8:	d106      	bne.n	2e2c08 <_ZN8TrailMgr9FreeTrailEP5Trail+0x24>
  2e2bfa:	e009      	b.n	2e2c10 <_ZN8TrailMgr9FreeTrailEP5Trail+0x2c>
  2e2bfc:	1c2a      	adds	r2, r5, #0
  2e2bfe:	435a      	muls	r2, r3
  2e2c00:	1882      	adds	r2, r0, r2
  2e2c02:	3204      	adds	r2, #4
  2e2c04:	4291      	cmp	r1, r2
  2e2c06:	d003      	beq.n	2e2c10 <_ZN8TrailMgr9FreeTrailEP5Trail+0x2c>
  2e2c08:	3301      	adds	r3, #1
  2e2c0a:	42a3      	cmp	r3, r4
  2e2c0c:	dbf6      	blt.n	2e2bfc <_ZN8TrailMgr9FreeTrailEP5Trail+0x18>
  2e2c0e:	bd30      	pop	{r4, r5, pc}
  2e2c10:	18c3      	adds	r3, r0, r3
  2e2c12:	3361      	adds	r3, #97
  2e2c14:	33ff      	adds	r3, #255
  2e2c16:	2200      	movs	r2, #0
  2e2c18:	711a      	strb	r2, [r3, #4]
  2e2c1a:	e7f8      	b.n	2e2c0e <_ZN8TrailMgr9FreeTrailEP5Trail+0x2a>
