/* nativePauseSound
 * nativePauseSound
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58412
 * Address: 0x00373e5d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58412
 * Status: analysis listing
 */

00373e5c <nativePauseSound>:
  373e5c:	b570      	push	{r4, r5, r6, lr}
  373e5e:	4a0a      	ldr	r2, [pc, #40]	(373e88 <nativePauseSound+0x2c>)
  373e60:	1c0e      	adds	r6, r1, #0
  373e62:	490a      	ldr	r1, [pc, #40]	(373e8c <nativePauseSound+0x30>)
  373e64:	447a      	add	r2, pc
  373e66:	1c03      	adds	r3, r0, #0
  373e68:	5851      	ldr	r1, [r2, r1]
  373e6a:	b082      	sub	sp, #8
  373e6c:	248d      	movs	r4, #141
  373e6e:	6808      	ldr	r0, [r1, #0]
  373e70:	4907      	ldr	r1, [pc, #28]	(373e90 <nativePauseSound+0x34>)
  373e72:	00a4      	lsls	r4, r4, #2
  373e74:	6805      	ldr	r5, [r0, #0]
  373e76:	1852      	adds	r2, r2, r1
  373e78:	6811      	ldr	r1, [r2, #0]
  373e7a:	6a92      	ldr	r2, [r2, #40]
  373e7c:	9600      	str	r6, [sp, #0]
  373e7e:	592c      	ldr	r4, [r5, r4]
  373e80:	47a0      	blx	r4
  373e82:	b002      	add	sp, #8
  373e84:	bd70      	pop	{r4, r5, r6, pc}
  373e86:	46c0      	nop			(mov r8, r8)
  373e88:	002ffd20 	.word	0x002ffd20
  373e8c:	0000357c 	.word	0x0000357c
  373e90:	00437ebc 	.word	0x00437ebc
