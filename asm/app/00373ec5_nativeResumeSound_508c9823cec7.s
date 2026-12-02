/* nativeResumeSound
 * nativeResumeSound
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58077
 * Address: 0x00373ec5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58077
 * Status: analysis listing
 */

00373ec4 <nativeResumeSound>:
  373ec4:	b570      	push	{r4, r5, r6, lr}
  373ec6:	4a0a      	ldr	r2, [pc, #40]	(373ef0 <nativeResumeSound+0x2c>)
  373ec8:	1c0e      	adds	r6, r1, #0
  373eca:	490a      	ldr	r1, [pc, #40]	(373ef4 <nativeResumeSound+0x30>)
  373ecc:	447a      	add	r2, pc
  373ece:	1c03      	adds	r3, r0, #0
  373ed0:	5851      	ldr	r1, [r2, r1]
  373ed2:	b082      	sub	sp, #8
  373ed4:	248d      	movs	r4, #141
  373ed6:	6808      	ldr	r0, [r1, #0]
  373ed8:	4907      	ldr	r1, [pc, #28]	(373ef8 <nativeResumeSound+0x34>)
  373eda:	00a4      	lsls	r4, r4, #2
  373edc:	6805      	ldr	r5, [r0, #0]
  373ede:	1852      	adds	r2, r2, r1
  373ee0:	6811      	ldr	r1, [r2, #0]
  373ee2:	6b12      	ldr	r2, [r2, #48]
  373ee4:	9600      	str	r6, [sp, #0]
  373ee6:	592c      	ldr	r4, [r5, r4]
  373ee8:	47a0      	blx	r4
  373eea:	b002      	add	sp, #8
  373eec:	bd70      	pop	{r4, r5, r6, pc}
  373eee:	46c0      	nop			(mov r8, r8)
  373ef0:	002ffcb8 	.word	0x002ffcb8
  373ef4:	0000357c 	.word	0x0000357c
  373ef8:	00437ebc 	.word	0x00437ebc
