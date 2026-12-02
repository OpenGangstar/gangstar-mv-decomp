/* JniGetSoundFielName
 * JniGetSoundFielName
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67777
 * Address: 0x00372c2d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67777
 * Status: analysis listing
 */

00372c2c <JniGetSoundFielName>:
  372c2c:	b510      	push	{r4, lr}
  372c2e:	f710 ffed 	bl	283c0c <_Z23AndroidGetSoundFielNamei>
  372c32:	bd10      	pop	{r4, pc}
