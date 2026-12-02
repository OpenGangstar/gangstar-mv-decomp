/* nativeGetDeviceType
 * nativeGetDeviceType
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66458
 * Address: 0x00374485  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66458
 * Status: analysis listing
 */

00374484 <nativeGetDeviceType>:
  374484:	b570      	push	{r4, r5, r6, lr}
  374486:	4b08      	ldr	r3, [pc, #32]	(3744a8 <nativeGetDeviceType+0x24>)
  374488:	4a08      	ldr	r2, [pc, #32]	(3744ac <nativeGetDeviceType+0x28>)
  37448a:	2481      	movs	r4, #129
  37448c:	447b      	add	r3, pc
  37448e:	589a      	ldr	r2, [r3, r2]
  374490:	00a4      	lsls	r4, r4, #2
  374492:	6810      	ldr	r0, [r2, #0]
  374494:	4a06      	ldr	r2, [pc, #24]	(3744b0 <nativeGetDeviceType+0x2c>)
  374496:	6805      	ldr	r5, [r0, #0]
  374498:	5899      	ldr	r1, [r3, r2]
  37449a:	4a06      	ldr	r2, [pc, #24]	(3744b4 <nativeGetDeviceType+0x30>)
  37449c:	189b      	adds	r3, r3, r2
  37449e:	689a      	ldr	r2, [r3, #8]
  3744a0:	592b      	ldr	r3, [r5, r4]
  3744a2:	4798      	blx	r3
  3744a4:	bd70      	pop	{r4, r5, r6, pc}
  3744a6:	46c0      	nop			(mov r8, r8)
  3744a8:	002ff6f8 	.word	0x002ff6f8
  3744ac:	0000357c 	.word	0x0000357c
  3744b0:	00437ebc 	.word	0x00437ebc
  3744b4:	00437f3c 	.word	0x00437f3c
