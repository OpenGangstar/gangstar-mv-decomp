/* _ZN8TrailMgr6RenderEv
 * TrailMgr::Render()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58413
 * Address: 0x002e2c39  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58413
 * Status: analysis listing
 */

002e2c38 <_ZN8TrailMgr6RenderEv>:
  2e2c38:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e2c3a:	4647      	mov	r7, r8
  2e2c3c:	b480      	push	{r7}
  2e2c3e:	27b4      	movs	r7, #180
  2e2c40:	007f      	lsls	r7, r7, #1
  2e2c42:	59c3      	ldr	r3, [r0, r7]
  2e2c44:	1c06      	adds	r6, r0, #0
  2e2c46:	2b00      	cmp	r3, #0
  2e2c48:	dd12      	ble.n	2e2c70 <_ZN8TrailMgr6RenderEv+0x38>
  2e2c4a:	2358      	movs	r3, #88
  2e2c4c:	1c05      	adds	r5, r0, #0
  2e2c4e:	2400      	movs	r4, #0
  2e2c50:	4698      	mov	r8, r3
  2e2c52:	6aab      	ldr	r3, [r5, #40]
  2e2c54:	699b      	ldr	r3, [r3, #24]
  2e2c56:	2b00      	cmp	r3, #0
  2e2c58:	dd05      	ble.n	2e2c66 <_ZN8TrailMgr6RenderEv+0x2e>
  2e2c5a:	4640      	mov	r0, r8
  2e2c5c:	4360      	muls	r0, r4
  2e2c5e:	1830      	adds	r0, r6, r0
  2e2c60:	3004      	adds	r0, #4
  2e2c62:	f7ff f82d 	bl	2e1cc0 <_ZN5Trail6RenderEv>
  2e2c66:	59f3      	ldr	r3, [r6, r7]
  2e2c68:	3401      	adds	r4, #1
  2e2c6a:	3558      	adds	r5, #88
  2e2c6c:	42a3      	cmp	r3, r4
  2e2c6e:	dcf0      	bgt.n	2e2c52 <_ZN8TrailMgr6RenderEv+0x1a>
  2e2c70:	bc04      	pop	{r2}
  2e2c72:	4690      	mov	r8, r2
  2e2c74:	bdf0      	pop	{r4, r5, r6, r7, pc}
