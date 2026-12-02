/* nativeSetSfxGain
 * nativeSetSfxGain
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57524
 * Address: 0x003743bd  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57524
 * Status: analysis listing
 */

003743bc <nativeSetSfxGain>:
  3743bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3743be:	4647      	mov	r7, r8
  3743c0:	b480      	push	{r7}
  3743c2:	4b0d      	ldr	r3, [pc, #52]	(3743f8 <nativeSetSfxGain+0x3c>)
  3743c4:	4a0d      	ldr	r2, [pc, #52]	(3743fc <nativeSetSfxGain+0x40>)
  3743c6:	b082      	sub	sp, #8
  3743c8:	447b      	add	r3, pc
  3743ca:	589a      	ldr	r2, [r3, r2]
  3743cc:	2481      	movs	r4, #129
  3743ce:	00a4      	lsls	r4, r4, #2
  3743d0:	6815      	ldr	r5, [r2, #0]
  3743d2:	4a0b      	ldr	r2, [pc, #44]	(374400 <nativeSetSfxGain+0x44>)
  3743d4:	682e      	ldr	r6, [r5, #0]
  3743d6:	189b      	adds	r3, r3, r2
  3743d8:	681f      	ldr	r7, [r3, #0]
  3743da:	6fdb      	ldr	r3, [r3, #124]
  3743dc:	4698      	mov	r8, r3
  3743de:	f70a ec7e 	blx	27ecdc <_stack+0x1fecdc>
  3743e2:	9000      	str	r0, [sp, #0]
  3743e4:	9101      	str	r1, [sp, #4]
  3743e6:	4642      	mov	r2, r8
  3743e8:	5933      	ldr	r3, [r6, r4]
  3743ea:	1c28      	adds	r0, r5, #0
  3743ec:	1c39      	adds	r1, r7, #0
  3743ee:	4798      	blx	r3
  3743f0:	b002      	add	sp, #8
  3743f2:	bc04      	pop	{r2}
  3743f4:	4690      	mov	r8, r2
  3743f6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3743f8:	002ff7bc 	.word	0x002ff7bc
  3743fc:	0000357c 	.word	0x0000357c
  374400:	00437ebc 	.word	0x00437ebc
