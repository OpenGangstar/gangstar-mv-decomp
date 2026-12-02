/* nativeSetVfxGain
 * nativeSetVfxGain
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56078
 * Address: 0x00374405  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56078
 * Status: analysis listing
 */

00374404 <nativeSetVfxGain>:
  374404:	b5f0      	push	{r4, r5, r6, r7, lr}
  374406:	4647      	mov	r7, r8
  374408:	b480      	push	{r7}
  37440a:	4b0d      	ldr	r3, [pc, #52]	(374440 <nativeSetVfxGain+0x3c>)
  37440c:	4a0d      	ldr	r2, [pc, #52]	(374444 <nativeSetVfxGain+0x40>)
  37440e:	b082      	sub	sp, #8
  374410:	447b      	add	r3, pc
  374412:	589a      	ldr	r2, [r3, r2]
  374414:	2481      	movs	r4, #129
  374416:	00a4      	lsls	r4, r4, #2
  374418:	6815      	ldr	r5, [r2, #0]
  37441a:	4a0b      	ldr	r2, [pc, #44]	(374448 <nativeSetVfxGain+0x44>)
  37441c:	682e      	ldr	r6, [r5, #0]
  37441e:	589f      	ldr	r7, [r3, r2]
  374420:	4a0a      	ldr	r2, [pc, #40]	(37444c <nativeSetVfxGain+0x48>)
  374422:	589a      	ldr	r2, [r3, r2]
  374424:	4690      	mov	r8, r2
  374426:	f70a ec5a 	blx	27ecdc <_stack+0x1fecdc>
  37442a:	9000      	str	r0, [sp, #0]
  37442c:	9101      	str	r1, [sp, #4]
  37442e:	4642      	mov	r2, r8
  374430:	5933      	ldr	r3, [r6, r4]
  374432:	1c28      	adds	r0, r5, #0
  374434:	1c39      	adds	r1, r7, #0
  374436:	4798      	blx	r3
  374438:	b002      	add	sp, #8
  37443a:	bc04      	pop	{r2}
  37443c:	4690      	mov	r8, r2
  37443e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  374440:	002ff774 	.word	0x002ff774
  374444:	0000357c 	.word	0x0000357c
  374448:	00437ebc 	.word	0x00437ebc
  37444c:	00437f3c 	.word	0x00437f3c
