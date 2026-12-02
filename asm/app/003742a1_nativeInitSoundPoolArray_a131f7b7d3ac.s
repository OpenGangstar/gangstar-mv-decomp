/* nativeInitSoundPoolArray
 * nativeInitSoundPoolArray
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54275
 * Address: 0x003742a1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54275
 * Status: analysis listing
 */

003742a0 <nativeInitSoundPoolArray>:
  3742a0:	b570      	push	{r4, r5, r6, lr}
  3742a2:	4b07      	ldr	r3, [pc, #28]	(3742c0 <nativeInitSoundPoolArray+0x20>)
  3742a4:	4a07      	ldr	r2, [pc, #28]	(3742c4 <nativeInitSoundPoolArray+0x24>)
  3742a6:	248d      	movs	r4, #141
  3742a8:	447b      	add	r3, pc
  3742aa:	589a      	ldr	r2, [r3, r2]
  3742ac:	00a4      	lsls	r4, r4, #2
  3742ae:	6810      	ldr	r0, [r2, #0]
  3742b0:	4a05      	ldr	r2, [pc, #20]	(3742c8 <nativeInitSoundPoolArray+0x28>)
  3742b2:	6805      	ldr	r5, [r0, #0]
  3742b4:	189b      	adds	r3, r3, r2
  3742b6:	6819      	ldr	r1, [r3, #0]
  3742b8:	6e9a      	ldr	r2, [r3, #104]
  3742ba:	592b      	ldr	r3, [r5, r4]
  3742bc:	4798      	blx	r3
  3742be:	bd70      	pop	{r4, r5, r6, pc}
  3742c0:	002ff8dc 	.word	0x002ff8dc
  3742c4:	0000357c 	.word	0x0000357c
  3742c8:	00437ebc 	.word	0x00437ebc
