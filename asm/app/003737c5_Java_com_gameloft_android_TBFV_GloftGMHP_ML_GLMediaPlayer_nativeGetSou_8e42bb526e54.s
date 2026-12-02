/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetSoundFileName
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetSoundFileName
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55786
 * Address: 0x003737c5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55786
 * Status: analysis listing
 */

003737c4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetSoundFileName>:
  3737c4:	b570      	push	{r4, r5, r6, lr}
  3737c6:	4b08      	ldr	r3, [pc, #32]	(3737e8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetSoundFileName+0x24>)
  3737c8:	4908      	ldr	r1, [pc, #32]	(3737ec <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetSoundFileName+0x28>)
  3737ca:	1c10      	adds	r0, r2, #0
  3737cc:	447b      	add	r3, pc
  3737ce:	585b      	ldr	r3, [r3, r1]
  3737d0:	681c      	ldr	r4, [r3, #0]
  3737d2:	23a7      	movs	r3, #167
  3737d4:	009b      	lsls	r3, r3, #2
  3737d6:	6821      	ldr	r1, [r4, #0]
  3737d8:	58cd      	ldr	r5, [r1, r3]
  3737da:	f7ff fa27 	bl	372c2c <JniGetSoundFielName>
  3737de:	1c01      	adds	r1, r0, #0
  3737e0:	1c20      	adds	r0, r4, #0
  3737e2:	47a8      	blx	r5
  3737e4:	bd70      	pop	{r4, r5, r6, pc}
  3737e6:	46c0      	nop			(mov r8, r8)
  3737e8:	003003b8 	.word	0x003003b8
  3737ec:	0000357c 	.word	0x0000357c
