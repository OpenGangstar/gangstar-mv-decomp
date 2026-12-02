/* _ZN8TrailMgrD1Ev
 * TrailMgr::~TrailMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52725
 * Address: 0x002e2a55  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52725
 * Status: analysis listing
 */

002e2a54 <_ZN8TrailMgrD1Ev>:
  2e2a54:	b570      	push	{r4, r5, r6, lr}
  2e2a56:	4b0b      	ldr	r3, [pc, #44]	(2e2a84 <_ZN8TrailMgrD1Ev+0x30>)
  2e2a58:	4a0b      	ldr	r2, [pc, #44]	(2e2a88 <_ZN8TrailMgrD1Ev+0x34>)
  2e2a5a:	1c06      	adds	r6, r0, #0
  2e2a5c:	447b      	add	r3, pc
  2e2a5e:	589a      	ldr	r2, [r3, r2]
  2e2a60:	1c35      	adds	r5, r6, #0
  2e2a62:	3d54      	subs	r5, #84
  2e2a64:	3208      	adds	r2, #8
  2e2a66:	6002      	str	r2, [r0, #0]
  2e2a68:	f7ff fff2 	bl	2e2a50 <_ZN8TrailMgr7CleanUpEv>
  2e2a6c:	2386      	movs	r3, #134
  2e2a6e:	005b      	lsls	r3, r3, #1
  2e2a70:	18f4      	adds	r4, r6, r3
  2e2a72:	6823      	ldr	r3, [r4, #0]
  2e2a74:	1c20      	adds	r0, r4, #0
  2e2a76:	3c58      	subs	r4, #88
  2e2a78:	681b      	ldr	r3, [r3, #0]
  2e2a7a:	4798      	blx	r3
  2e2a7c:	42ac      	cmp	r4, r5
  2e2a7e:	d1f8      	bne.n	2e2a72 <_ZN8TrailMgrD1Ev+0x1e>
  2e2a80:	1c30      	adds	r0, r6, #0
  2e2a82:	bd70      	pop	{r4, r5, r6, pc}
  2e2a84:	00391128 	.word	0x00391128
  2e2a88:	00001ef0 	.word	0x00001ef0
