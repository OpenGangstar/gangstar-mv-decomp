/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeOpenIGM
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeOpenIGM
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68210
 * Address: 0x003733f5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68210
 * Status: analysis listing
 */

003733f4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeOpenIGM>:
  3733f4:	4b03      	ldr	r3, [pc, #12]	(373404 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeOpenIGM+0x10>)
  3733f6:	4a04      	ldr	r2, [pc, #16]	(373408 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeOpenIGM+0x14>)
  3733f8:	447b      	add	r3, pc
  3733fa:	589b      	ldr	r3, [r3, r2]
  3733fc:	2201      	movs	r2, #1
  3733fe:	601a      	str	r2, [r3, #0]
  373400:	4770      	bx	lr
  373402:	46c0      	nop			(mov r8, r8)
  373404:	0030078c 	.word	0x0030078c
  373408:	00001d9c 	.word	0x00001d9c
