/* nativeIsMediaPlaying
 * nativeIsMediaPlaying
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46906
 * Address: 0x00374319  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46906
 * Status: analysis listing
 */

00374318 <nativeIsMediaPlaying>:
  374318:	b570      	push	{r4, r5, r6, lr}
  37431a:	4a08      	ldr	r2, [pc, #32]	(37433c <nativeIsMediaPlaying+0x24>)
  37431c:	4908      	ldr	r1, [pc, #32]	(374340 <nativeIsMediaPlaying+0x28>)
  37431e:	1c03      	adds	r3, r0, #0
  374320:	447a      	add	r2, pc
  374322:	5851      	ldr	r1, [r2, r1]
  374324:	2481      	movs	r4, #129
  374326:	00a4      	lsls	r4, r4, #2
  374328:	6808      	ldr	r0, [r1, #0]
  37432a:	4906      	ldr	r1, [pc, #24]	(374344 <nativeIsMediaPlaying+0x2c>)
  37432c:	6805      	ldr	r5, [r0, #0]
  37432e:	1852      	adds	r2, r2, r1
  374330:	6811      	ldr	r1, [r2, #0]
  374332:	592c      	ldr	r4, [r5, r4]
  374334:	6f12      	ldr	r2, [r2, #112]
  374336:	47a0      	blx	r4
  374338:	bd70      	pop	{r4, r5, r6, pc}
  37433a:	46c0      	nop			(mov r8, r8)
  37433c:	002ff864 	.word	0x002ff864
  374340:	0000357c 	.word	0x0000357c
  374344:	00437ebc 	.word	0x00437ebc
