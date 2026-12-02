/* nativeStopAllSoundPool
 * nativeStopAllSoundPool
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61744
 * Address: 0x00374215  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61744
 * Status: analysis listing
 */

00374214 <nativeStopAllSoundPool>:
  374214:	b570      	push	{r4, r5, r6, lr}
  374216:	4a08      	ldr	r2, [pc, #32]	(374238 <nativeStopAllSoundPool+0x24>)
  374218:	4908      	ldr	r1, [pc, #32]	(37423c <nativeStopAllSoundPool+0x28>)
  37421a:	1c03      	adds	r3, r0, #0
  37421c:	447a      	add	r2, pc
  37421e:	5851      	ldr	r1, [r2, r1]
  374220:	248d      	movs	r4, #141
  374222:	00a4      	lsls	r4, r4, #2
  374224:	6808      	ldr	r0, [r1, #0]
  374226:	4906      	ldr	r1, [pc, #24]	(374240 <nativeStopAllSoundPool+0x2c>)
  374228:	6805      	ldr	r5, [r0, #0]
  37422a:	1852      	adds	r2, r2, r1
  37422c:	6811      	ldr	r1, [r2, #0]
  37422e:	592c      	ldr	r4, [r5, r4]
  374230:	6dd2      	ldr	r2, [r2, #92]
  374232:	47a0      	blx	r4
  374234:	bd70      	pop	{r4, r5, r6, pc}
  374236:	46c0      	nop			(mov r8, r8)
  374238:	002ff968 	.word	0x002ff968
  37423c:	0000357c 	.word	0x0000357c
  374240:	00437ebc 	.word	0x00437ebc
