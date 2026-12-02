/* nativeStopSound
 * nativeStopSound
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58465
 * Address: 0x00373f2d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58465
 * Status: analysis listing
 */

00373f2c <nativeStopSound>:
  373f2c:	b570      	push	{r4, r5, r6, lr}
  373f2e:	4a0a      	ldr	r2, [pc, #40]	(373f58 <nativeStopSound+0x2c>)
  373f30:	1c0e      	adds	r6, r1, #0
  373f32:	490a      	ldr	r1, [pc, #40]	(373f5c <nativeStopSound+0x30>)
  373f34:	447a      	add	r2, pc
  373f36:	1c03      	adds	r3, r0, #0
  373f38:	5851      	ldr	r1, [r2, r1]
  373f3a:	b082      	sub	sp, #8
  373f3c:	248d      	movs	r4, #141
  373f3e:	6808      	ldr	r0, [r1, #0]
  373f40:	4907      	ldr	r1, [pc, #28]	(373f60 <nativeStopSound+0x34>)
  373f42:	00a4      	lsls	r4, r4, #2
  373f44:	6805      	ldr	r5, [r0, #0]
  373f46:	1852      	adds	r2, r2, r1
  373f48:	6811      	ldr	r1, [r2, #0]
  373f4a:	6b92      	ldr	r2, [r2, #56]
  373f4c:	9600      	str	r6, [sp, #0]
  373f4e:	592c      	ldr	r4, [r5, r4]
  373f50:	47a0      	blx	r4
  373f52:	b002      	add	sp, #8
  373f54:	bd70      	pop	{r4, r5, r6, pc}
  373f56:	46c0      	nop			(mov r8, r8)
  373f58:	002ffc50 	.word	0x002ffc50
  373f5c:	0000357c 	.word	0x0000357c
  373f60:	00437ebc 	.word	0x00437ebc
