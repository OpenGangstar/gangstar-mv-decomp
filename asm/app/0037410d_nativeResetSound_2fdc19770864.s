/* nativeResetSound
 * nativeResetSound
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72519
 * Address: 0x0037410d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72519
 * Status: analysis listing
 */

0037410c <nativeResetSound>:
  37410c:	b570      	push	{r4, r5, r6, lr}
  37410e:	4a08      	ldr	r2, [pc, #32]	(374130 <nativeResetSound+0x24>)
  374110:	4908      	ldr	r1, [pc, #32]	(374134 <nativeResetSound+0x28>)
  374112:	1c03      	adds	r3, r0, #0
  374114:	447a      	add	r2, pc
  374116:	5851      	ldr	r1, [r2, r1]
  374118:	248d      	movs	r4, #141
  37411a:	00a4      	lsls	r4, r4, #2
  37411c:	6808      	ldr	r0, [r1, #0]
  37411e:	4906      	ldr	r1, [pc, #24]	(374138 <nativeResetSound+0x2c>)
  374120:	6805      	ldr	r5, [r0, #0]
  374122:	1852      	adds	r2, r2, r1
  374124:	6811      	ldr	r1, [r2, #0]
  374126:	592c      	ldr	r4, [r5, r4]
  374128:	6c92      	ldr	r2, [r2, #72]
  37412a:	47a0      	blx	r4
  37412c:	bd70      	pop	{r4, r5, r6, pc}
  37412e:	46c0      	nop			(mov r8, r8)
  374130:	002ffa70 	.word	0x002ffa70
  374134:	0000357c 	.word	0x0000357c
  374138:	00437ebc 	.word	0x00437ebc
