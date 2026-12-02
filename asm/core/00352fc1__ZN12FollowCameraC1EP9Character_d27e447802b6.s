/* _ZN12FollowCameraC1EP9Character
 * FollowCamera::FollowCamera(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48124
 * Address: 0x00352fc1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48124
 * Status: analysis listing
 */

00352fc0 <_ZN12FollowCameraC1EP9Character>:
  352fc0:	b570      	push	{r4, r5, r6, lr}
  352fc2:	4d0a      	ldr	r5, [pc, #40]	(352fec <_ZN12FollowCameraC1EP9Character+0x2c>)
  352fc4:	1c04      	adds	r4, r0, #0
  352fc6:	1c0e      	adds	r6, r1, #0
  352fc8:	f7fd f8f6 	bl	3501b8 <_ZN6CameraC2Ev>
  352fcc:	4b08      	ldr	r3, [pc, #32]	(352ff0 <_ZN12FollowCameraC1EP9Character+0x30>)
  352fce:	447d      	add	r5, pc
  352fd0:	1c20      	adds	r0, r4, #0
  352fd2:	58eb      	ldr	r3, [r5, r3]
  352fd4:	1c31      	adds	r1, r6, #0
  352fd6:	2200      	movs	r2, #0
  352fd8:	3308      	adds	r3, #8
  352fda:	6023      	str	r3, [r4, #0]
  352fdc:	2300      	movs	r3, #0
  352fde:	6363      	str	r3, [r4, #52]
  352fe0:	63a3      	str	r3, [r4, #56]
  352fe2:	f7ff ffc3 	bl	352f6c <_ZN12FollowCamera4initEP11LevelObjecti>
  352fe6:	1c20      	adds	r0, r4, #0
  352fe8:	bd70      	pop	{r4, r5, r6, pc}
  352fea:	46c0      	nop			(mov r8, r8)
  352fec:	00320bb6 	.word	0x00320bb6
  352ff0:	00000eb8 	.word	0x00000eb8
