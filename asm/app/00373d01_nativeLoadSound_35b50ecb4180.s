/* nativeLoadSound
 * nativeLoadSound
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48126
 * Address: 0x00373d01  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48126
 * Status: analysis listing
 */

00373d00 <nativeLoadSound>:
  373d00:	b570      	push	{r4, r5, r6, lr}
  373d02:	4a0a      	ldr	r2, [pc, #40]	(373d2c <nativeLoadSound+0x2c>)
  373d04:	1c0e      	adds	r6, r1, #0
  373d06:	490a      	ldr	r1, [pc, #40]	(373d30 <nativeLoadSound+0x30>)
  373d08:	447a      	add	r2, pc
  373d0a:	1c03      	adds	r3, r0, #0
  373d0c:	5851      	ldr	r1, [r2, r1]
  373d0e:	b082      	sub	sp, #8
  373d10:	248d      	movs	r4, #141
  373d12:	6808      	ldr	r0, [r1, #0]
  373d14:	4907      	ldr	r1, [pc, #28]	(373d34 <nativeLoadSound+0x34>)
  373d16:	00a4      	lsls	r4, r4, #2
  373d18:	6805      	ldr	r5, [r0, #0]
  373d1a:	1852      	adds	r2, r2, r1
  373d1c:	6811      	ldr	r1, [r2, #0]
  373d1e:	6952      	ldr	r2, [r2, #20]
  373d20:	9600      	str	r6, [sp, #0]
  373d22:	592c      	ldr	r4, [r5, r4]
  373d24:	47a0      	blx	r4
  373d26:	b002      	add	sp, #8
  373d28:	bd70      	pop	{r4, r5, r6, pc}
  373d2a:	46c0      	nop			(mov r8, r8)
  373d2c:	002ffe7c 	.word	0x002ffe7c
  373d30:	0000357c 	.word	0x0000357c
  373d34:	00437ebc 	.word	0x00437ebc
