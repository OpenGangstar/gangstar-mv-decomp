/* nativeStopAllSounds
 * nativeStopAllSounds
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57744
 * Address: 0x00374191  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57744
 * Status: analysis listing
 */

00374190 <nativeStopAllSounds>:
  374190:	b570      	push	{r4, r5, r6, lr}
  374192:	4b07      	ldr	r3, [pc, #28]	(3741b0 <nativeStopAllSounds+0x20>)
  374194:	4a07      	ldr	r2, [pc, #28]	(3741b4 <nativeStopAllSounds+0x24>)
  374196:	248d      	movs	r4, #141
  374198:	447b      	add	r3, pc
  37419a:	589a      	ldr	r2, [r3, r2]
  37419c:	00a4      	lsls	r4, r4, #2
  37419e:	6810      	ldr	r0, [r2, #0]
  3741a0:	4a05      	ldr	r2, [pc, #20]	(3741b8 <nativeStopAllSounds+0x28>)
  3741a2:	6805      	ldr	r5, [r0, #0]
  3741a4:	189b      	adds	r3, r3, r2
  3741a6:	6819      	ldr	r1, [r3, #0]
  3741a8:	6d1a      	ldr	r2, [r3, #80]
  3741aa:	592b      	ldr	r3, [r5, r4]
  3741ac:	4798      	blx	r3
  3741ae:	bd70      	pop	{r4, r5, r6, pc}
  3741b0:	002ff9ec 	.word	0x002ff9ec
  3741b4:	0000357c 	.word	0x0000357c
  3741b8:	00437ebc 	.word	0x00437ebc
