/* _ZN8TrailMgr15SetSegmentWidthEf
 * TrailMgr::SetSegmentWidth(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70377
 * Address: 0x002e2ca1  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70377
 * Status: analysis listing
 */

002e2ca0 <_ZN8TrailMgr15SetSegmentWidthEf>:
  2e2ca0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e2ca2:	4647      	mov	r7, r8
  2e2ca4:	b480      	push	{r7}
  2e2ca6:	26b4      	movs	r6, #180
  2e2ca8:	0076      	lsls	r6, r6, #1
  2e2caa:	5983      	ldr	r3, [r0, r6]
  2e2cac:	1c05      	adds	r5, r0, #0
  2e2cae:	1c0f      	adds	r7, r1, #0
  2e2cb0:	2b00      	cmp	r3, #0
  2e2cb2:	dd0d      	ble.n	2e2cd0 <_ZN8TrailMgr15SetSegmentWidthEf+0x30>
  2e2cb4:	2358      	movs	r3, #88
  2e2cb6:	2400      	movs	r4, #0
  2e2cb8:	4698      	mov	r8, r3
  2e2cba:	4640      	mov	r0, r8
  2e2cbc:	4360      	muls	r0, r4
  2e2cbe:	1c39      	adds	r1, r7, #0
  2e2cc0:	1828      	adds	r0, r5, r0
  2e2cc2:	3004      	adds	r0, #4
  2e2cc4:	f7fe ff8e 	bl	2e1be4 <_ZN5Trail15SetSegmentWidthEf>
  2e2cc8:	59ab      	ldr	r3, [r5, r6]
  2e2cca:	3401      	adds	r4, #1
  2e2ccc:	42a3      	cmp	r3, r4
  2e2cce:	dcf4      	bgt.n	2e2cba <_ZN8TrailMgr15SetSegmentWidthEf+0x1a>
  2e2cd0:	bc04      	pop	{r2}
  2e2cd2:	4690      	mov	r8, r2
  2e2cd4:	bdf0      	pop	{r4, r5, r6, r7, pc}
