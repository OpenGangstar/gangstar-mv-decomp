/* _ZN8TrailMgrC2Ev
 * TrailMgr::TrailMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66070
 * Address: 0x002e2da5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66070
 * Status: analysis listing
 */

002e2da4 <_ZN8TrailMgrC2Ev>:
  2e2da4:	b510      	push	{r4, lr}
  2e2da6:	4b0c      	ldr	r3, [pc, #48]	(2e2dd8 <_ZN8TrailMgrC2Ev+0x34>)
  2e2da8:	4a0c      	ldr	r2, [pc, #48]	(2e2ddc <_ZN8TrailMgrC2Ev+0x38>)
  2e2daa:	1c04      	adds	r4, r0, #0
  2e2dac:	447b      	add	r3, pc
  2e2dae:	589a      	ldr	r2, [r3, r2]
  2e2db0:	3208      	adds	r2, #8
  2e2db2:	c004      	stmia	r0!, {r2}
  2e2db4:	f7fe ff18 	bl	2e1be8 <_ZN5TrailC1Ev>
  2e2db8:	1c20      	adds	r0, r4, #0
  2e2dba:	305c      	adds	r0, #92
  2e2dbc:	f7fe ff14 	bl	2e1be8 <_ZN5TrailC1Ev>
  2e2dc0:	1c20      	adds	r0, r4, #0
  2e2dc2:	30b4      	adds	r0, #180
  2e2dc4:	f7fe ff10 	bl	2e1be8 <_ZN5TrailC1Ev>
  2e2dc8:	2386      	movs	r3, #134
  2e2dca:	005b      	lsls	r3, r3, #1
  2e2dcc:	18e0      	adds	r0, r4, r3
  2e2dce:	f7fe ff0b 	bl	2e1be8 <_ZN5TrailC1Ev>
  2e2dd2:	1c20      	adds	r0, r4, #0
  2e2dd4:	bd10      	pop	{r4, pc}
  2e2dd6:	46c0      	nop			(mov r8, r8)
  2e2dd8:	00390dd8 	.word	0x00390dd8
  2e2ddc:	00001ef0 	.word	0x00001ef0
