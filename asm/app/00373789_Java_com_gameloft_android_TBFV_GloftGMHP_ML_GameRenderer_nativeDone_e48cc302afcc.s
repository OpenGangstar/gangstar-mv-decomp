/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeDone
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeDone
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48775
 * Address: 0x00373789  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48775
 * Status: analysis listing
 */

00373788 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameRenderer_nativeDone>:
  373788:	b510      	push	{r4, lr}
  37378a:	f7ff fa25 	bl	372bd8 <appDestroy>
  37378e:	bd10      	pop	{r4, pc}
