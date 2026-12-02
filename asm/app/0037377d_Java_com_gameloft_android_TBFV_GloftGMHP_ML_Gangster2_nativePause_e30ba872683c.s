/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativePause
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativePause
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61503
 * Address: 0x0037377d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61503
 * Status: analysis listing
 */

0037377c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativePause>:
  37377c:	b510      	push	{r4, lr}
  37377e:	1c10      	adds	r0, r2, #0
  373780:	1c19      	adds	r1, r3, #0
  373782:	f7ff fafb 	bl	372d7c <appPause>
  373786:	bd10      	pop	{r4, pc}
