/* nativeExit
 * nativeExit
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69303
 * Address: 0x00373831  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69303
 * Status: analysis listing
 */

00373830 <nativeExit>:
  373830:	b570      	push	{r4, r5, r6, lr}
  373832:	4c0a      	ldr	r4, [pc, #40]	(37385c <nativeExit+0x2c>)
  373834:	480a      	ldr	r0, [pc, #40]	(373860 <nativeExit+0x30>)
  373836:	490b      	ldr	r1, [pc, #44]	(373864 <nativeExit+0x34>)
  373838:	447c      	add	r4, pc
  37383a:	1820      	adds	r0, r4, r0
  37383c:	1861      	adds	r1, r4, r1
  37383e:	f7ff ffef 	bl	373820 <appDebugLog>
  373842:	4b09      	ldr	r3, [pc, #36]	(373868 <nativeExit+0x38>)
  373844:	4a09      	ldr	r2, [pc, #36]	(37386c <nativeExit+0x3c>)
  373846:	58e3      	ldr	r3, [r4, r3]
  373848:	18a4      	adds	r4, r4, r2
  37384a:	6821      	ldr	r1, [r4, #0]
  37384c:	6818      	ldr	r0, [r3, #0]
  37384e:	238d      	movs	r3, #141
  373850:	009b      	lsls	r3, r3, #2
  373852:	6805      	ldr	r5, [r0, #0]
  373854:	6922      	ldr	r2, [r4, #16]
  373856:	58eb      	ldr	r3, [r5, r3]
  373858:	4798      	blx	r3
  37385a:	bd70      	pop	{r4, r5, r6, pc}
  37385c:	0030034c 	.word	0x0030034c
  373860:	fff52210 	.word	0xfff52210
  373864:	fff5221c 	.word	0xfff5221c
  373868:	0000357c 	.word	0x0000357c
  37386c:	00437e60 	.word	0x00437e60
