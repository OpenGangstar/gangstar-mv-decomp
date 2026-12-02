/* nativeStopSoundBig
 * nativeStopSoundBig
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60774
 * Address: 0x00373f65  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60774
 * Status: analysis listing
 */

00373f64 <nativeStopSoundBig>:
  373f64:	b570      	push	{r4, r5, r6, lr}
  373f66:	4a08      	ldr	r2, [pc, #32]	(373f88 <nativeStopSoundBig+0x24>)
  373f68:	4908      	ldr	r1, [pc, #32]	(373f8c <nativeStopSoundBig+0x28>)
  373f6a:	1c03      	adds	r3, r0, #0
  373f6c:	447a      	add	r2, pc
  373f6e:	5851      	ldr	r1, [r2, r1]
  373f70:	248d      	movs	r4, #141
  373f72:	00a4      	lsls	r4, r4, #2
  373f74:	6808      	ldr	r0, [r1, #0]
  373f76:	4906      	ldr	r1, [pc, #24]	(373f90 <nativeStopSoundBig+0x2c>)
  373f78:	6805      	ldr	r5, [r0, #0]
  373f7a:	1852      	adds	r2, r2, r1
  373f7c:	6811      	ldr	r1, [r2, #0]
  373f7e:	592c      	ldr	r4, [r5, r4]
  373f80:	6bd2      	ldr	r2, [r2, #60]
  373f82:	47a0      	blx	r4
  373f84:	bd70      	pop	{r4, r5, r6, pc}
  373f86:	46c0      	nop			(mov r8, r8)
  373f88:	002ffc18 	.word	0x002ffc18
  373f8c:	0000357c 	.word	0x0000357c
  373f90:	00437ebc 	.word	0x00437ebc
