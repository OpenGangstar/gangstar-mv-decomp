/* _ZN12FollowCamera4initEP11LevelObjecti
 * FollowCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51491
 * Address: 0x00352f6d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51491
 * Status: analysis listing
 */

00352f6c <_ZN12FollowCamera4initEP11LevelObjecti>:
  352f6c:	b510      	push	{r4, lr}
  352f6e:	1c04      	adds	r4, r0, #0
  352f70:	f7ff fd2e 	bl	3529d0 <_ZN12FollowCamera5_initEP11LevelObjecti>
  352f74:	2300      	movs	r3, #0
  352f76:	222c      	movs	r2, #44
  352f78:	54a3      	strb	r3, [r4, r2]
  352f7a:	2220      	movs	r2, #32
  352f7c:	54a3      	strb	r3, [r4, r2]
  352f7e:	bd10      	pop	{r4, pc}
