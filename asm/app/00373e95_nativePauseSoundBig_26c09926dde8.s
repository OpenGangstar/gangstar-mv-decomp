/* nativePauseSoundBig
 * nativePauseSoundBig
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59291
 * Address: 0x00373e95  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59291
 * Status: analysis listing
 */

00373e94 <nativePauseSoundBig>:
  373e94:	b570      	push	{r4, r5, r6, lr}
  373e96:	4a08      	ldr	r2, [pc, #32]	(373eb8 <nativePauseSoundBig+0x24>)
  373e98:	4908      	ldr	r1, [pc, #32]	(373ebc <nativePauseSoundBig+0x28>)
  373e9a:	1c03      	adds	r3, r0, #0
  373e9c:	447a      	add	r2, pc
  373e9e:	5851      	ldr	r1, [r2, r1]
  373ea0:	248d      	movs	r4, #141
  373ea2:	00a4      	lsls	r4, r4, #2
  373ea4:	6808      	ldr	r0, [r1, #0]
  373ea6:	4906      	ldr	r1, [pc, #24]	(373ec0 <nativePauseSoundBig+0x2c>)
  373ea8:	6805      	ldr	r5, [r0, #0]
  373eaa:	1852      	adds	r2, r2, r1
  373eac:	6811      	ldr	r1, [r2, #0]
  373eae:	592c      	ldr	r4, [r5, r4]
  373eb0:	6ad2      	ldr	r2, [r2, #44]
  373eb2:	47a0      	blx	r4
  373eb4:	bd70      	pop	{r4, r5, r6, pc}
  373eb6:	46c0      	nop			(mov r8, r8)
  373eb8:	002ffce8 	.word	0x002ffce8
  373ebc:	0000357c 	.word	0x0000357c
  373ec0:	00437ebc 	.word	0x00437ebc
