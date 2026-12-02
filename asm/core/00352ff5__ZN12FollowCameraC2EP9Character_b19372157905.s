/* _ZN12FollowCameraC2EP9Character
 * FollowCamera::FollowCamera(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55596
 * Address: 0x00352ff5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55596
 * Status: analysis listing
 */

00352ff4 <_ZN12FollowCameraC2EP9Character>:
  352ff4:	b570      	push	{r4, r5, r6, lr}
  352ff6:	4d0a      	ldr	r5, [pc, #40]	(353020 <_ZN12FollowCameraC2EP9Character+0x2c>)
  352ff8:	1c04      	adds	r4, r0, #0
  352ffa:	1c0e      	adds	r6, r1, #0
  352ffc:	f7fd f8dc 	bl	3501b8 <_ZN6CameraC2Ev>
  353000:	4b08      	ldr	r3, [pc, #32]	(353024 <_ZN12FollowCameraC2EP9Character+0x30>)
  353002:	447d      	add	r5, pc
  353004:	1c20      	adds	r0, r4, #0
  353006:	58eb      	ldr	r3, [r5, r3]
  353008:	1c31      	adds	r1, r6, #0
  35300a:	2200      	movs	r2, #0
  35300c:	3308      	adds	r3, #8
  35300e:	6023      	str	r3, [r4, #0]
  353010:	2300      	movs	r3, #0
  353012:	6363      	str	r3, [r4, #52]
  353014:	63a3      	str	r3, [r4, #56]
  353016:	f7ff ffa9 	bl	352f6c <_ZN12FollowCamera4initEP11LevelObjecti>
  35301a:	1c20      	adds	r0, r4, #0
  35301c:	bd70      	pop	{r4, r5, r6, pc}
  35301e:	46c0      	nop			(mov r8, r8)
  353020:	00320b82 	.word	0x00320b82
  353024:	00000eb8 	.word	0x00000eb8
