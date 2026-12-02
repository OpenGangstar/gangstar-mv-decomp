/* nativeSetVolumeBig
 * nativeSetVolumeBig
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55076
 * Address: 0x003740b9  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55076
 * Status: analysis listing
 */

003740b8 <nativeSetVolumeBig>:
  3740b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3740ba:	4657      	mov	r7, sl
  3740bc:	4646      	mov	r6, r8
  3740be:	b4c0      	push	{r6, r7}
  3740c0:	4b0f      	ldr	r3, [pc, #60]	(374100 <nativeSetVolumeBig+0x48>)
  3740c2:	4a10      	ldr	r2, [pc, #64]	(374104 <nativeSetVolumeBig+0x4c>)
  3740c4:	b083      	sub	sp, #12
  3740c6:	447b      	add	r3, pc
  3740c8:	589a      	ldr	r2, [r3, r2]
  3740ca:	4682      	mov	sl, r0
  3740cc:	1c08      	adds	r0, r1, #0
  3740ce:	6815      	ldr	r5, [r2, #0]
  3740d0:	4a0d      	ldr	r2, [pc, #52]	(374108 <nativeSetVolumeBig+0x50>)
  3740d2:	248d      	movs	r4, #141
  3740d4:	682e      	ldr	r6, [r5, #0]
  3740d6:	189b      	adds	r3, r3, r2
  3740d8:	681f      	ldr	r7, [r3, #0]
  3740da:	6c5b      	ldr	r3, [r3, #68]
  3740dc:	00a4      	lsls	r4, r4, #2
  3740de:	4698      	mov	r8, r3
  3740e0:	f70a edfc 	blx	27ecdc <_stack+0x1fecdc>
  3740e4:	9000      	str	r0, [sp, #0]
  3740e6:	9101      	str	r1, [sp, #4]
  3740e8:	4642      	mov	r2, r8
  3740ea:	5934      	ldr	r4, [r6, r4]
  3740ec:	1c28      	adds	r0, r5, #0
  3740ee:	1c39      	adds	r1, r7, #0
  3740f0:	4653      	mov	r3, sl
  3740f2:	47a0      	blx	r4
  3740f4:	b003      	add	sp, #12
  3740f6:	bc0c      	pop	{r2, r3}
  3740f8:	4690      	mov	r8, r2
  3740fa:	469a      	mov	sl, r3
  3740fc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3740fe:	46c0      	nop			(mov r8, r8)
  374100:	002ffabe 	.word	0x002ffabe
  374104:	0000357c 	.word	0x0000357c
  374108:	00437ebc 	.word	0x00437ebc
