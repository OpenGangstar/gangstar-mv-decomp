/* nativeSetMusicGain
 * nativeSetMusicGain
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48502
 * Address: 0x00374375  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48502
 * Status: analysis listing
 */

00374374 <nativeSetMusicGain>:
  374374:	b5f0      	push	{r4, r5, r6, r7, lr}
  374376:	4647      	mov	r7, r8
  374378:	b480      	push	{r7}
  37437a:	4b0d      	ldr	r3, [pc, #52]	(3743b0 <nativeSetMusicGain+0x3c>)
  37437c:	4a0d      	ldr	r2, [pc, #52]	(3743b4 <nativeSetMusicGain+0x40>)
  37437e:	b082      	sub	sp, #8
  374380:	447b      	add	r3, pc
  374382:	589a      	ldr	r2, [r3, r2]
  374384:	2481      	movs	r4, #129
  374386:	00a4      	lsls	r4, r4, #2
  374388:	6815      	ldr	r5, [r2, #0]
  37438a:	4a0b      	ldr	r2, [pc, #44]	(3743b8 <nativeSetMusicGain+0x44>)
  37438c:	682e      	ldr	r6, [r5, #0]
  37438e:	189b      	adds	r3, r3, r2
  374390:	681f      	ldr	r7, [r3, #0]
  374392:	6f9b      	ldr	r3, [r3, #120]
  374394:	4698      	mov	r8, r3
  374396:	f70a eca2 	blx	27ecdc <_stack+0x1fecdc>
  37439a:	9000      	str	r0, [sp, #0]
  37439c:	9101      	str	r1, [sp, #4]
  37439e:	4642      	mov	r2, r8
  3743a0:	5933      	ldr	r3, [r6, r4]
  3743a2:	1c28      	adds	r0, r5, #0
  3743a4:	1c39      	adds	r1, r7, #0
  3743a6:	4798      	blx	r3
  3743a8:	b002      	add	sp, #8
  3743aa:	bc04      	pop	{r2}
  3743ac:	4690      	mov	r8, r2
  3743ae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3743b0:	002ff804 	.word	0x002ff804
  3743b4:	0000357c 	.word	0x0000357c
  3743b8:	00437ebc 	.word	0x00437ebc
