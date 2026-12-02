/* nativeDestroySoundPool
 * nativeDestroySoundPool
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56597
 * Address: 0x00374275  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56597
 * Status: analysis listing
 */

00374274 <nativeDestroySoundPool>:
  374274:	b570      	push	{r4, r5, r6, lr}
  374276:	4b07      	ldr	r3, [pc, #28]	(374294 <nativeDestroySoundPool+0x20>)
  374278:	4a07      	ldr	r2, [pc, #28]	(374298 <nativeDestroySoundPool+0x24>)
  37427a:	248d      	movs	r4, #141
  37427c:	447b      	add	r3, pc
  37427e:	589a      	ldr	r2, [r3, r2]
  374280:	00a4      	lsls	r4, r4, #2
  374282:	6810      	ldr	r0, [r2, #0]
  374284:	4a05      	ldr	r2, [pc, #20]	(37429c <nativeDestroySoundPool+0x28>)
  374286:	6805      	ldr	r5, [r0, #0]
  374288:	189b      	adds	r3, r3, r2
  37428a:	6819      	ldr	r1, [r3, #0]
  37428c:	6e5a      	ldr	r2, [r3, #100]
  37428e:	592b      	ldr	r3, [r5, r4]
  374290:	4798      	blx	r3
  374292:	bd70      	pop	{r4, r5, r6, pc}
  374294:	002ff908 	.word	0x002ff908
  374298:	0000357c 	.word	0x0000357c
  37429c:	00437ebc 	.word	0x00437ebc
