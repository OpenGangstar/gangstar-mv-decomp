/* _ZN8TrailMgrC1Ev
 * TrailMgr::TrailMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47893
 * Address: 0x002e2d69  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47893
 * Status: analysis listing
 */

002e2d68 <_ZN8TrailMgrC1Ev>:
  2e2d68:	b510      	push	{r4, lr}
  2e2d6a:	4b0c      	ldr	r3, [pc, #48]	(2e2d9c <_ZN8TrailMgrC1Ev+0x34>)
  2e2d6c:	4a0c      	ldr	r2, [pc, #48]	(2e2da0 <_ZN8TrailMgrC1Ev+0x38>)
  2e2d6e:	1c04      	adds	r4, r0, #0
  2e2d70:	447b      	add	r3, pc
  2e2d72:	589a      	ldr	r2, [r3, r2]
  2e2d74:	3208      	adds	r2, #8
  2e2d76:	c004      	stmia	r0!, {r2}
  2e2d78:	f7fe ff36 	bl	2e1be8 <_ZN5TrailC1Ev>
  2e2d7c:	1c20      	adds	r0, r4, #0
  2e2d7e:	305c      	adds	r0, #92
  2e2d80:	f7fe ff32 	bl	2e1be8 <_ZN5TrailC1Ev>
  2e2d84:	1c20      	adds	r0, r4, #0
  2e2d86:	30b4      	adds	r0, #180
  2e2d88:	f7fe ff2e 	bl	2e1be8 <_ZN5TrailC1Ev>
  2e2d8c:	2386      	movs	r3, #134
  2e2d8e:	005b      	lsls	r3, r3, #1
  2e2d90:	18e0      	adds	r0, r4, r3
  2e2d92:	f7fe ff29 	bl	2e1be8 <_ZN5TrailC1Ev>
  2e2d96:	1c20      	adds	r0, r4, #0
  2e2d98:	bd10      	pop	{r4, pc}
  2e2d9a:	46c0      	nop			(mov r8, r8)
  2e2d9c:	00390e14 	.word	0x00390e14
  2e2da0:	00001ef0 	.word	0x00001ef0
