/* _ZN18BulletTraceManager19onRegisterSceneNodeEv
 * BulletTraceManager::onRegisterSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48044
 * Address: 0x0030ac0d  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48044
 * Status: analysis listing
 */

0030ac0c <_ZN18BulletTraceManager19onRegisterSceneNodeEv>:
  30ac0c:	b570      	push	{r4, r5, r6, lr}
  30ac0e:	23bb      	movs	r3, #187
  30ac10:	009b      	lsls	r3, r3, #2
  30ac12:	58c3      	ldr	r3, [r0, r3]
  30ac14:	b084      	sub	sp, #16
  30ac16:	1c04      	adds	r4, r0, #0
  30ac18:	2b00      	cmp	r3, #0
  30ac1a:	dd1a      	ble.n	30ac52 <_ZN18BulletTraceManager19onRegisterSceneNodeEv+0x46>
  30ac1c:	238c      	movs	r3, #140
  30ac1e:	005b      	lsls	r3, r3, #1
  30ac20:	2100      	movs	r1, #0
  30ac22:	58c5      	ldr	r5, [r0, r3]
  30ac24:	f0de fcc4 	bl	3e95b0 <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  30ac28:	2388      	movs	r3, #136
  30ac2a:	005b      	lsls	r3, r3, #1
  30ac2c:	58e0      	ldr	r0, [r4, r3]
  30ac2e:	21bc      	movs	r1, #188
  30ac30:	0089      	lsls	r1, r1, #2
  30ac32:	1862      	adds	r2, r4, r1
  30ac34:	2108      	movs	r1, #8
  30ac36:	6803      	ldr	r3, [r0, #0]
  30ac38:	9100      	str	r1, [sp, #0]
  30ac3a:	2100      	movs	r1, #0
  30ac3c:	9101      	str	r1, [sp, #4]
  30ac3e:	4906      	ldr	r1, [pc, #24]	(30ac58 <_ZN18BulletTraceManager19onRegisterSceneNodeEv+0x4c>)
  30ac40:	9102      	str	r1, [sp, #8]
  30ac42:	6a5e      	ldr	r6, [r3, #36]
  30ac44:	1c21      	adds	r1, r4, #0
  30ac46:	2300      	movs	r3, #0
  30ac48:	47b0      	blx	r6
  30ac4a:	1c20      	adds	r0, r4, #0
  30ac4c:	1c29      	adds	r1, r5, #0
  30ac4e:	f0de fcaf 	bl	3e95b0 <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  30ac52:	b004      	add	sp, #16
  30ac54:	2001      	movs	r0, #1
  30ac56:	bd70      	pop	{r4, r5, r6, pc}
  30ac58:	7fffffff 	.word	0x7fffffff
