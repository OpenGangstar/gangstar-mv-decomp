/* nativeGetDeviceSoundType
 * nativeGetDeviceSoundType
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64811
 * Address: 0x00374349  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64811
 * Status: analysis listing
 */

00374348 <nativeGetDeviceSoundType>:
  374348:	b570      	push	{r4, r5, r6, lr}
  37434a:	4b07      	ldr	r3, [pc, #28]	(374368 <nativeGetDeviceSoundType+0x20>)
  37434c:	4a07      	ldr	r2, [pc, #28]	(37436c <nativeGetDeviceSoundType+0x24>)
  37434e:	2481      	movs	r4, #129
  374350:	447b      	add	r3, pc
  374352:	589a      	ldr	r2, [r3, r2]
  374354:	00a4      	lsls	r4, r4, #2
  374356:	6810      	ldr	r0, [r2, #0]
  374358:	4a05      	ldr	r2, [pc, #20]	(374370 <nativeGetDeviceSoundType+0x28>)
  37435a:	6805      	ldr	r5, [r0, #0]
  37435c:	189b      	adds	r3, r3, r2
  37435e:	6819      	ldr	r1, [r3, #0]
  374360:	6f5a      	ldr	r2, [r3, #116]
  374362:	592b      	ldr	r3, [r5, r4]
  374364:	4798      	blx	r3
  374366:	bd70      	pop	{r4, r5, r6, pc}
  374368:	002ff834 	.word	0x002ff834
  37436c:	0000357c 	.word	0x0000357c
  374370:	00437ebc 	.word	0x00437ebc
