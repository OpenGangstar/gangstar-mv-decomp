/* _ZN8TrailMgr6UpdateEv
 * TrailMgr::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52801
 * Address: 0x002e2c79  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52801
 * Status: analysis listing
 */

002e2c78 <_ZN8TrailMgr6UpdateEv>:
  2e2c78:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e2c7a:	26b4      	movs	r6, #180
  2e2c7c:	0076      	lsls	r6, r6, #1
  2e2c7e:	5983      	ldr	r3, [r0, r6]
  2e2c80:	1c05      	adds	r5, r0, #0
  2e2c82:	2b00      	cmp	r3, #0
  2e2c84:	dd0b      	ble.n	2e2c9e <_ZN8TrailMgr6UpdateEv+0x26>
  2e2c86:	2400      	movs	r4, #0
  2e2c88:	2758      	movs	r7, #88
  2e2c8a:	1c38      	adds	r0, r7, #0
  2e2c8c:	4360      	muls	r0, r4
  2e2c8e:	3401      	adds	r4, #1
  2e2c90:	1828      	adds	r0, r5, r0
  2e2c92:	3004      	adds	r0, #4
  2e2c94:	f7ff fbcc 	bl	2e2430 <_ZN5Trail6UpdateEv>
  2e2c98:	59ab      	ldr	r3, [r5, r6]
  2e2c9a:	42a3      	cmp	r3, r4
  2e2c9c:	dcf5      	bgt.n	2e2c8a <_ZN8TrailMgr6UpdateEv+0x12>
  2e2c9e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
