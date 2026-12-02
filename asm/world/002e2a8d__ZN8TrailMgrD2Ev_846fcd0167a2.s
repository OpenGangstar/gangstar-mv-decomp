/* _ZN8TrailMgrD2Ev
 * TrailMgr::~TrailMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71220
 * Address: 0x002e2a8d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71220
 * Status: analysis listing
 */

002e2a8c <_ZN8TrailMgrD2Ev>:
  2e2a8c:	b570      	push	{r4, r5, r6, lr}
  2e2a8e:	4b0b      	ldr	r3, [pc, #44]	(2e2abc <_ZN8TrailMgrD2Ev+0x30>)
  2e2a90:	4a0b      	ldr	r2, [pc, #44]	(2e2ac0 <_ZN8TrailMgrD2Ev+0x34>)
  2e2a92:	1c06      	adds	r6, r0, #0
  2e2a94:	447b      	add	r3, pc
  2e2a96:	589a      	ldr	r2, [r3, r2]
  2e2a98:	1c35      	adds	r5, r6, #0
  2e2a9a:	3d54      	subs	r5, #84
  2e2a9c:	3208      	adds	r2, #8
  2e2a9e:	6002      	str	r2, [r0, #0]
  2e2aa0:	f7ff ffd6 	bl	2e2a50 <_ZN8TrailMgr7CleanUpEv>
  2e2aa4:	2386      	movs	r3, #134
  2e2aa6:	005b      	lsls	r3, r3, #1
  2e2aa8:	18f4      	adds	r4, r6, r3
  2e2aaa:	6823      	ldr	r3, [r4, #0]
  2e2aac:	1c20      	adds	r0, r4, #0
  2e2aae:	3c58      	subs	r4, #88
  2e2ab0:	681b      	ldr	r3, [r3, #0]
  2e2ab2:	4798      	blx	r3
  2e2ab4:	42ac      	cmp	r4, r5
  2e2ab6:	d1f8      	bne.n	2e2aaa <_ZN8TrailMgrD2Ev+0x1e>
  2e2ab8:	1c30      	adds	r0, r6, #0
  2e2aba:	bd70      	pop	{r4, r5, r6, pc}
  2e2abc:	003910f0 	.word	0x003910f0
  2e2ac0:	00001ef0 	.word	0x00001ef0
