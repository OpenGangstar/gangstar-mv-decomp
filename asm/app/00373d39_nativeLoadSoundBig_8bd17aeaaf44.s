/* nativeLoadSoundBig
 * nativeLoadSoundBig
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67208
 * Address: 0x00373d39  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67208
 * Status: analysis listing
 */

00373d38 <nativeLoadSoundBig>:
  373d38:	b570      	push	{r4, r5, r6, lr}
  373d3a:	4a08      	ldr	r2, [pc, #32]	(373d5c <nativeLoadSoundBig+0x24>)
  373d3c:	4908      	ldr	r1, [pc, #32]	(373d60 <nativeLoadSoundBig+0x28>)
  373d3e:	1c03      	adds	r3, r0, #0
  373d40:	447a      	add	r2, pc
  373d42:	5851      	ldr	r1, [r2, r1]
  373d44:	248d      	movs	r4, #141
  373d46:	00a4      	lsls	r4, r4, #2
  373d48:	6808      	ldr	r0, [r1, #0]
  373d4a:	4906      	ldr	r1, [pc, #24]	(373d64 <nativeLoadSoundBig+0x2c>)
  373d4c:	6805      	ldr	r5, [r0, #0]
  373d4e:	1852      	adds	r2, r2, r1
  373d50:	6811      	ldr	r1, [r2, #0]
  373d52:	592c      	ldr	r4, [r5, r4]
  373d54:	6992      	ldr	r2, [r2, #24]
  373d56:	47a0      	blx	r4
  373d58:	bd70      	pop	{r4, r5, r6, pc}
  373d5a:	46c0      	nop			(mov r8, r8)
  373d5c:	002ffe44 	.word	0x002ffe44
  373d60:	0000357c 	.word	0x0000357c
  373d64:	00437ebc 	.word	0x00437ebc
