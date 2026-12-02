/* nativeUnloadSound
 * nativeUnloadSound
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51930
 * Address: 0x00373f95  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51930
 * Status: analysis listing
 */

00373f94 <nativeUnloadSound>:
  373f94:	b570      	push	{r4, r5, r6, lr}
  373f96:	4a0a      	ldr	r2, [pc, #40]	(373fc0 <nativeUnloadSound+0x2c>)
  373f98:	1c0e      	adds	r6, r1, #0
  373f9a:	490a      	ldr	r1, [pc, #40]	(373fc4 <nativeUnloadSound+0x30>)
  373f9c:	447a      	add	r2, pc
  373f9e:	1c03      	adds	r3, r0, #0
  373fa0:	5851      	ldr	r1, [r2, r1]
  373fa2:	b082      	sub	sp, #8
  373fa4:	248d      	movs	r4, #141
  373fa6:	6808      	ldr	r0, [r1, #0]
  373fa8:	4907      	ldr	r1, [pc, #28]	(373fc8 <nativeUnloadSound+0x34>)
  373faa:	00a4      	lsls	r4, r4, #2
  373fac:	6805      	ldr	r5, [r0, #0]
  373fae:	1852      	adds	r2, r2, r1
  373fb0:	6811      	ldr	r1, [r2, #0]
  373fb2:	68d2      	ldr	r2, [r2, #12]
  373fb4:	9600      	str	r6, [sp, #0]
  373fb6:	592c      	ldr	r4, [r5, r4]
  373fb8:	47a0      	blx	r4
  373fba:	b002      	add	sp, #8
  373fbc:	bd70      	pop	{r4, r5, r6, pc}
  373fbe:	46c0      	nop			(mov r8, r8)
  373fc0:	002ffbe8 	.word	0x002ffbe8
  373fc4:	0000357c 	.word	0x0000357c
  373fc8:	00437ebc 	.word	0x00437ebc
