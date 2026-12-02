/* _ZN11LevelObject17isVisibleOnScreenEv
 * LevelObject::isVisibleOnScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69856
 * Address: 0x0029fb21  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69856
 * Status: analysis listing
 */

0029fb20 <_ZN11LevelObject17isVisibleOnScreenEv>:
  29fb20:	b570      	push	{r4, r5, r6, lr}
  29fb22:	6802      	ldr	r2, [r0, #0]
  29fb24:	2398      	movs	r3, #152
  29fb26:	58d3      	ldr	r3, [r2, r3]
  29fb28:	4798      	blx	r3
  29fb2a:	1c04      	adds	r4, r0, #0
  29fb2c:	2000      	movs	r0, #0
  29fb2e:	2c00      	cmp	r4, #0
  29fb30:	d010      	beq.n	29fb54 <_ZN11LevelObject17isVisibleOnScreenEv+0x34>
  29fb32:	f0b1 f99b 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  29fb36:	6800      	ldr	r0, [r0, #0]
  29fb38:	23a2      	movs	r3, #162
  29fb3a:	005b      	lsls	r3, r3, #1
  29fb3c:	6802      	ldr	r2, [r0, #0]
  29fb3e:	58d3      	ldr	r3, [r2, r3]
  29fb40:	4798      	blx	r3
  29fb42:	6823      	ldr	r3, [r4, #0]
  29fb44:	1c05      	adds	r5, r0, #0
  29fb46:	1c20      	adds	r0, r4, #0
  29fb48:	6b5b      	ldr	r3, [r3, #52]
  29fb4a:	4798      	blx	r3
  29fb4c:	1c01      	adds	r1, r0, #0
  29fb4e:	1c28      	adds	r0, r5, #0
  29fb50:	f7ff fbf6 	bl	29f340 <_ZNK6glitch5scene12SViewFrustum10intersectsERKNS_4core8aabbox3dIfEE>
  29fb54:	bd70      	pop	{r4, r5, r6, pc}
