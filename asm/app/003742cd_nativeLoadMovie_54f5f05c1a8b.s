/* nativeLoadMovie
 * nativeLoadMovie
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48903
 * Address: 0x003742cd  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48903
 * Status: analysis listing
 */

003742cc <nativeLoadMovie>:
  3742cc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3742ce:	4c0f      	ldr	r4, [pc, #60]	(37430c <nativeLoadMovie+0x40>)
  3742d0:	4b0f      	ldr	r3, [pc, #60]	(374310 <nativeLoadMovie+0x44>)
  3742d2:	1c01      	adds	r1, r0, #0
  3742d4:	447c      	add	r4, pc
  3742d6:	58e5      	ldr	r5, [r4, r3]
  3742d8:	23a7      	movs	r3, #167
  3742da:	009b      	lsls	r3, r3, #2
  3742dc:	6828      	ldr	r0, [r5, #0]
  3742de:	6802      	ldr	r2, [r0, #0]
  3742e0:	58d3      	ldr	r3, [r2, r3]
  3742e2:	4798      	blx	r3
  3742e4:	1c06      	adds	r6, r0, #0
  3742e6:	6828      	ldr	r0, [r5, #0]
  3742e8:	4a0a      	ldr	r2, [pc, #40]	(374314 <nativeLoadMovie+0x48>)
  3742ea:	2381      	movs	r3, #129
  3742ec:	6807      	ldr	r7, [r0, #0]
  3742ee:	18a4      	adds	r4, r4, r2
  3742f0:	009b      	lsls	r3, r3, #2
  3742f2:	6ee2      	ldr	r2, [r4, #108]
  3742f4:	6821      	ldr	r1, [r4, #0]
  3742f6:	58fc      	ldr	r4, [r7, r3]
  3742f8:	1c33      	adds	r3, r6, #0
  3742fa:	47a0      	blx	r4
  3742fc:	1c04      	adds	r4, r0, #0
  3742fe:	6828      	ldr	r0, [r5, #0]
  374300:	1c31      	adds	r1, r6, #0
  374302:	6803      	ldr	r3, [r0, #0]
  374304:	6ddb      	ldr	r3, [r3, #92]
  374306:	4798      	blx	r3
  374308:	1c20      	adds	r0, r4, #0
  37430a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  37430c:	002ff8b0 	.word	0x002ff8b0
  374310:	0000357c 	.word	0x0000357c
  374314:	00437ebc 	.word	0x00437ebc
