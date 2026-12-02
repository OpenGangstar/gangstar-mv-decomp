/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46677
 * Address: 0x003737f1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46677
 * Status: analysis listing
 */

003737f0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit>:
  3737f0:	b510      	push	{r4, lr}
  3737f2:	4b08      	ldr	r3, [pc, #32]	(373814 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit+0x24>)
  3737f4:	4908      	ldr	r1, [pc, #32]	(373818 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit+0x28>)
  3737f6:	447b      	add	r3, pc
  3737f8:	585c      	ldr	r4, [r3, r1]
  3737fa:	6821      	ldr	r1, [r4, #0]
  3737fc:	2900      	cmp	r1, #0
  3737fe:	d003      	beq.n	373808 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit+0x18>
  373800:	4906      	ldr	r1, [pc, #24]	(37381c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit+0x2c>)
  373802:	585b      	ldr	r3, [r3, r1]
  373804:	601a      	str	r2, [r3, #0]
  373806:	bd10      	pop	{r4, pc}
  373808:	f7ff fbe0 	bl	372fcc <appInit>
  37380c:	2301      	movs	r3, #1
  37380e:	6023      	str	r3, [r4, #0]
  373810:	e7f9      	b.n	373806 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeInit+0x16>
  373812:	46c0      	nop			(mov r8, r8)
  373814:	0030038e 	.word	0x0030038e
  373818:	00000c1c 	.word	0x00000c1c
  37381c:	00000948 	.word	0x00000948
