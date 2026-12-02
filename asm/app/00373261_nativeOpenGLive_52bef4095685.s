/* nativeOpenGLive
 * nativeOpenGLive
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50176
 * Address: 0x00373261  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50176
 * Status: analysis listing
 */

00373260 <nativeOpenGLive>:
  373260:	b570      	push	{r4, r5, r6, lr}
  373262:	4a08      	ldr	r2, [pc, #32]	(373284 <nativeOpenGLive+0x24>)
  373264:	4908      	ldr	r1, [pc, #32]	(373288 <nativeOpenGLive+0x28>)
  373266:	1c03      	adds	r3, r0, #0
  373268:	447a      	add	r2, pc
  37326a:	5851      	ldr	r1, [r2, r1]
  37326c:	248d      	movs	r4, #141
  37326e:	00a4      	lsls	r4, r4, #2
  373270:	6808      	ldr	r0, [r1, #0]
  373272:	4906      	ldr	r1, [pc, #24]	(37328c <nativeOpenGLive+0x2c>)
  373274:	6805      	ldr	r5, [r0, #0]
  373276:	1852      	adds	r2, r2, r1
  373278:	6811      	ldr	r1, [r2, #0]
  37327a:	592c      	ldr	r4, [r5, r4]
  37327c:	6892      	ldr	r2, [r2, #8]
  37327e:	47a0      	blx	r4
  373280:	bd70      	pop	{r4, r5, r6, pc}
  373282:	46c0      	nop			(mov r8, r8)
  373284:	0030091c 	.word	0x0030091c
  373288:	0000357c 	.word	0x0000357c
  37328c:	00437e60 	.word	0x00437e60
