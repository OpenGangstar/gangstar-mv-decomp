/* nativeIsSoundLoaded
 * nativeIsSoundLoaded
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69874
 * Address: 0x00373ffd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69874
 * Status: analysis listing
 */

00373ffc <nativeIsSoundLoaded>:
  373ffc:	b570      	push	{r4, r5, r6, lr}
  373ffe:	4a0a      	ldr	r2, [pc, #40]	(374028 <nativeIsSoundLoaded+0x2c>)
  374000:	1c0e      	adds	r6, r1, #0
  374002:	490a      	ldr	r1, [pc, #40]	(37402c <nativeIsSoundLoaded+0x30>)
  374004:	447a      	add	r2, pc
  374006:	1c03      	adds	r3, r0, #0
  374008:	5851      	ldr	r1, [r2, r1]
  37400a:	b082      	sub	sp, #8
  37400c:	2481      	movs	r4, #129
  37400e:	6808      	ldr	r0, [r1, #0]
  374010:	4907      	ldr	r1, [pc, #28]	(374030 <nativeIsSoundLoaded+0x34>)
  374012:	00a4      	lsls	r4, r4, #2
  374014:	6805      	ldr	r5, [r0, #0]
  374016:	1852      	adds	r2, r2, r1
  374018:	6811      	ldr	r1, [r2, #0]
  37401a:	6852      	ldr	r2, [r2, #4]
  37401c:	9600      	str	r6, [sp, #0]
  37401e:	592c      	ldr	r4, [r5, r4]
  374020:	47a0      	blx	r4
  374022:	b002      	add	sp, #8
  374024:	bd70      	pop	{r4, r5, r6, pc}
  374026:	46c0      	nop			(mov r8, r8)
  374028:	002ffb80 	.word	0x002ffb80
  37402c:	0000357c 	.word	0x0000357c
  374030:	00437ebc 	.word	0x00437ebc
