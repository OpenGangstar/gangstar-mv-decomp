/* NotifyTrophy
 * NotifyTrophy
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69088
 * Address: 0x00373291  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69088
 * Status: analysis listing
 */

00373290 <NotifyTrophy>:
  373290:	b570      	push	{r4, r5, r6, lr}
  373292:	4a08      	ldr	r2, [pc, #32]	(3732b4 <NotifyTrophy+0x24>)
  373294:	4908      	ldr	r1, [pc, #32]	(3732b8 <NotifyTrophy+0x28>)
  373296:	1c03      	adds	r3, r0, #0
  373298:	447a      	add	r2, pc
  37329a:	5851      	ldr	r1, [r2, r1]
  37329c:	248d      	movs	r4, #141
  37329e:	00a4      	lsls	r4, r4, #2
  3732a0:	6808      	ldr	r0, [r1, #0]
  3732a2:	4906      	ldr	r1, [pc, #24]	(3732bc <NotifyTrophy+0x2c>)
  3732a4:	6805      	ldr	r5, [r0, #0]
  3732a6:	1852      	adds	r2, r2, r1
  3732a8:	6811      	ldr	r1, [r2, #0]
  3732aa:	592c      	ldr	r4, [r5, r4]
  3732ac:	68d2      	ldr	r2, [r2, #12]
  3732ae:	47a0      	blx	r4
  3732b0:	bd70      	pop	{r4, r5, r6, pc}
  3732b2:	46c0      	nop			(mov r8, r8)
  3732b4:	003008ec 	.word	0x003008ec
  3732b8:	0000357c 	.word	0x0000357c
  3732bc:	00437e60 	.word	0x00437e60
