/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeResize
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeResize
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56398
 * Address: 0x00373799  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56398
 * Status: analysis listing
 */

00373798 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeResize>:
  373798:	b510      	push	{r4, lr}
  37379a:	4908      	ldr	r1, [pc, #32]	(3737bc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeResize+0x24>)
  37379c:	4808      	ldr	r0, [pc, #32]	(3737c0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeResize+0x28>)
  37379e:	4479      	add	r1, pc
  3737a0:	1809      	adds	r1, r1, r0
  3737a2:	600a      	str	r2, [r1, #0]
  3737a4:	604b      	str	r3, [r1, #4]
  3737a6:	f000 fb43 	bl	373e30 <nativegetDeviceWidth>
  3737aa:	23f0      	movs	r3, #240
  3737ac:	1c02      	adds	r2, r0, #0
  3737ae:	005b      	lsls	r3, r3, #1
  3737b0:	2000      	movs	r0, #0
  3737b2:	2100      	movs	r1, #0
  3737b4:	f70a eed8 	blx	27e568 <_stack+0x1fe568>
  3737b8:	bd10      	pop	{r4, pc}
  3737ba:	46c0      	nop			(mov r8, r8)
  3737bc:	003003e6 	.word	0x003003e6
  3737c0:	00008bd0 	.word	0x00008bd0
