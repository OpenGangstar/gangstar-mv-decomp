/* nativeIsSoundLoadedBig
 * nativeIsSoundLoadedBig
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59041
 * Address: 0x00374035  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59041
 * Status: analysis listing
 */

00374034 <nativeIsSoundLoadedBig>:
  374034:	b570      	push	{r4, r5, r6, lr}
  374036:	4a08      	ldr	r2, [pc, #32]	(374058 <nativeIsSoundLoadedBig+0x24>)
  374038:	4908      	ldr	r1, [pc, #32]	(37405c <nativeIsSoundLoadedBig+0x28>)
  37403a:	1c03      	adds	r3, r0, #0
  37403c:	447a      	add	r2, pc
  37403e:	5851      	ldr	r1, [r2, r1]
  374040:	2481      	movs	r4, #129
  374042:	00a4      	lsls	r4, r4, #2
  374044:	6808      	ldr	r0, [r1, #0]
  374046:	4906      	ldr	r1, [pc, #24]	(374060 <nativeIsSoundLoadedBig+0x2c>)
  374048:	6805      	ldr	r5, [r0, #0]
  37404a:	1852      	adds	r2, r2, r1
  37404c:	6811      	ldr	r1, [r2, #0]
  37404e:	592c      	ldr	r4, [r5, r4]
  374050:	6892      	ldr	r2, [r2, #8]
  374052:	47a0      	blx	r4
  374054:	bd70      	pop	{r4, r5, r6, pc}
  374056:	46c0      	nop			(mov r8, r8)
  374058:	002ffb48 	.word	0x002ffb48
  37405c:	0000357c 	.word	0x0000357c
  374060:	00437ebc 	.word	0x00437ebc
