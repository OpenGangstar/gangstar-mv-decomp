/* nativeStopAllBigSound
 * nativeStopAllBigSound
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58535
 * Address: 0x00374245  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58535
 * Status: analysis listing
 */

00374244 <nativeStopAllBigSound>:
  374244:	b570      	push	{r4, r5, r6, lr}
  374246:	4a08      	ldr	r2, [pc, #32]	(374268 <nativeStopAllBigSound+0x24>)
  374248:	4908      	ldr	r1, [pc, #32]	(37426c <nativeStopAllBigSound+0x28>)
  37424a:	1c03      	adds	r3, r0, #0
  37424c:	447a      	add	r2, pc
  37424e:	5851      	ldr	r1, [r2, r1]
  374250:	248d      	movs	r4, #141
  374252:	00a4      	lsls	r4, r4, #2
  374254:	6808      	ldr	r0, [r1, #0]
  374256:	4906      	ldr	r1, [pc, #24]	(374270 <nativeStopAllBigSound+0x2c>)
  374258:	6805      	ldr	r5, [r0, #0]
  37425a:	1852      	adds	r2, r2, r1
  37425c:	6811      	ldr	r1, [r2, #0]
  37425e:	592c      	ldr	r4, [r5, r4]
  374260:	6e12      	ldr	r2, [r2, #96]
  374262:	47a0      	blx	r4
  374264:	bd70      	pop	{r4, r5, r6, pc}
  374266:	46c0      	nop			(mov r8, r8)
  374268:	002ff938 	.word	0x002ff938
  37426c:	0000357c 	.word	0x0000357c
  374270:	00437ebc 	.word	0x00437ebc
