/* nativePauseAllSounds
 * nativePauseAllSounds
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55243
 * Address: 0x003741bd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55243
 * Status: analysis listing
 */

003741bc <nativePauseAllSounds>:
  3741bc:	b570      	push	{r4, r5, r6, lr}
  3741be:	4b07      	ldr	r3, [pc, #28]	(3741dc <nativePauseAllSounds+0x20>)
  3741c0:	4a07      	ldr	r2, [pc, #28]	(3741e0 <nativePauseAllSounds+0x24>)
  3741c2:	248d      	movs	r4, #141
  3741c4:	447b      	add	r3, pc
  3741c6:	589a      	ldr	r2, [r3, r2]
  3741c8:	00a4      	lsls	r4, r4, #2
  3741ca:	6810      	ldr	r0, [r2, #0]
  3741cc:	4a05      	ldr	r2, [pc, #20]	(3741e4 <nativePauseAllSounds+0x28>)
  3741ce:	6805      	ldr	r5, [r0, #0]
  3741d0:	189b      	adds	r3, r3, r2
  3741d2:	6819      	ldr	r1, [r3, #0]
  3741d4:	6d5a      	ldr	r2, [r3, #84]
  3741d6:	592b      	ldr	r3, [r5, r4]
  3741d8:	4798      	blx	r3
  3741da:	bd70      	pop	{r4, r5, r6, pc}
  3741dc:	002ff9c0 	.word	0x002ff9c0
  3741e0:	0000357c 	.word	0x0000357c
  3741e4:	00437ebc 	.word	0x00437ebc
