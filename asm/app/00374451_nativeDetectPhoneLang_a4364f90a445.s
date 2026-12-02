/* nativeDetectPhoneLang
 * nativeDetectPhoneLang
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65215
 * Address: 0x00374451  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65215
 * Status: analysis listing
 */

00374450 <nativeDetectPhoneLang>:
  374450:	b570      	push	{r4, r5, r6, lr}
  374452:	4b08      	ldr	r3, [pc, #32]	(374474 <nativeDetectPhoneLang+0x24>)
  374454:	4a08      	ldr	r2, [pc, #32]	(374478 <nativeDetectPhoneLang+0x28>)
  374456:	2481      	movs	r4, #129
  374458:	447b      	add	r3, pc
  37445a:	589a      	ldr	r2, [r3, r2]
  37445c:	00a4      	lsls	r4, r4, #2
  37445e:	6810      	ldr	r0, [r2, #0]
  374460:	4a06      	ldr	r2, [pc, #24]	(37447c <nativeDetectPhoneLang+0x2c>)
  374462:	6805      	ldr	r5, [r0, #0]
  374464:	5899      	ldr	r1, [r3, r2]
  374466:	4a06      	ldr	r2, [pc, #24]	(374480 <nativeDetectPhoneLang+0x30>)
  374468:	189b      	adds	r3, r3, r2
  37446a:	685a      	ldr	r2, [r3, #4]
  37446c:	592b      	ldr	r3, [r5, r4]
  37446e:	4798      	blx	r3
  374470:	bd70      	pop	{r4, r5, r6, pc}
  374472:	46c0      	nop			(mov r8, r8)
  374474:	002ff72c 	.word	0x002ff72c
  374478:	0000357c 	.word	0x0000357c
  37447c:	00437ebc 	.word	0x00437ebc
  374480:	00437f3c 	.word	0x00437f3c
