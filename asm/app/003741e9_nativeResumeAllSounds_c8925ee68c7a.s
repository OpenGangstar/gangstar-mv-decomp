/* nativeResumeAllSounds
 * nativeResumeAllSounds
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48624
 * Address: 0x003741e9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48624
 * Status: analysis listing
 */

003741e8 <nativeResumeAllSounds>:
  3741e8:	b570      	push	{r4, r5, r6, lr}
  3741ea:	4b07      	ldr	r3, [pc, #28]	(374208 <nativeResumeAllSounds+0x20>)
  3741ec:	4a07      	ldr	r2, [pc, #28]	(37420c <nativeResumeAllSounds+0x24>)
  3741ee:	248d      	movs	r4, #141
  3741f0:	447b      	add	r3, pc
  3741f2:	589a      	ldr	r2, [r3, r2]
  3741f4:	00a4      	lsls	r4, r4, #2
  3741f6:	6810      	ldr	r0, [r2, #0]
  3741f8:	4a05      	ldr	r2, [pc, #20]	(374210 <nativeResumeAllSounds+0x28>)
  3741fa:	6805      	ldr	r5, [r0, #0]
  3741fc:	189b      	adds	r3, r3, r2
  3741fe:	6819      	ldr	r1, [r3, #0]
  374200:	6d9a      	ldr	r2, [r3, #88]
  374202:	592b      	ldr	r3, [r5, r4]
  374204:	4798      	blx	r3
  374206:	bd70      	pop	{r4, r5, r6, pc}
  374208:	002ff994 	.word	0x002ff994
  37420c:	0000357c 	.word	0x0000357c
  374210:	00437ebc 	.word	0x00437ebc
