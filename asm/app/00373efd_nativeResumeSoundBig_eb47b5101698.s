/* nativeResumeSoundBig
 * nativeResumeSoundBig
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68519
 * Address: 0x00373efd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68519
 * Status: analysis listing
 */

00373efc <nativeResumeSoundBig>:
  373efc:	b570      	push	{r4, r5, r6, lr}
  373efe:	4a08      	ldr	r2, [pc, #32]	(373f20 <nativeResumeSoundBig+0x24>)
  373f00:	4908      	ldr	r1, [pc, #32]	(373f24 <nativeResumeSoundBig+0x28>)
  373f02:	1c03      	adds	r3, r0, #0
  373f04:	447a      	add	r2, pc
  373f06:	5851      	ldr	r1, [r2, r1]
  373f08:	248d      	movs	r4, #141
  373f0a:	00a4      	lsls	r4, r4, #2
  373f0c:	6808      	ldr	r0, [r1, #0]
  373f0e:	4906      	ldr	r1, [pc, #24]	(373f28 <nativeResumeSoundBig+0x2c>)
  373f10:	6805      	ldr	r5, [r0, #0]
  373f12:	1852      	adds	r2, r2, r1
  373f14:	6811      	ldr	r1, [r2, #0]
  373f16:	592c      	ldr	r4, [r5, r4]
  373f18:	6b52      	ldr	r2, [r2, #52]
  373f1a:	47a0      	blx	r4
  373f1c:	bd70      	pop	{r4, r5, r6, pc}
  373f1e:	46c0      	nop			(mov r8, r8)
  373f20:	002ffc80 	.word	0x002ffc80
  373f24:	0000357c 	.word	0x0000357c
  373f28:	00437ebc 	.word	0x00437ebc
