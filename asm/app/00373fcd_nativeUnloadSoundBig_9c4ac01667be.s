/* nativeUnloadSoundBig
 * nativeUnloadSoundBig
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68897
 * Address: 0x00373fcd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68897
 * Status: analysis listing
 */

00373fcc <nativeUnloadSoundBig>:
  373fcc:	b570      	push	{r4, r5, r6, lr}
  373fce:	4a08      	ldr	r2, [pc, #32]	(373ff0 <nativeUnloadSoundBig+0x24>)
  373fd0:	4908      	ldr	r1, [pc, #32]	(373ff4 <nativeUnloadSoundBig+0x28>)
  373fd2:	1c03      	adds	r3, r0, #0
  373fd4:	447a      	add	r2, pc
  373fd6:	5851      	ldr	r1, [r2, r1]
  373fd8:	248d      	movs	r4, #141
  373fda:	00a4      	lsls	r4, r4, #2
  373fdc:	6808      	ldr	r0, [r1, #0]
  373fde:	4906      	ldr	r1, [pc, #24]	(373ff8 <nativeUnloadSoundBig+0x2c>)
  373fe0:	6805      	ldr	r5, [r0, #0]
  373fe2:	1852      	adds	r2, r2, r1
  373fe4:	6811      	ldr	r1, [r2, #0]
  373fe6:	592c      	ldr	r4, [r5, r4]
  373fe8:	6912      	ldr	r2, [r2, #16]
  373fea:	47a0      	blx	r4
  373fec:	bd70      	pop	{r4, r5, r6, pc}
  373fee:	46c0      	nop			(mov r8, r8)
  373ff0:	002ffbb0 	.word	0x002ffbb0
  373ff4:	0000357c 	.word	0x0000357c
  373ff8:	00437ebc 	.word	0x00437ebc
