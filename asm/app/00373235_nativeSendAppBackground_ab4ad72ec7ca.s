/* nativeSendAppBackground
 * nativeSendAppBackground
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72248
 * Address: 0x00373235  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72248
 * Status: analysis listing
 */

00373234 <nativeSendAppBackground>:
  373234:	b570      	push	{r4, r5, r6, lr}
  373236:	4b07      	ldr	r3, [pc, #28]	(373254 <nativeSendAppBackground+0x20>)
  373238:	4a07      	ldr	r2, [pc, #28]	(373258 <nativeSendAppBackground+0x24>)
  37323a:	248d      	movs	r4, #141
  37323c:	447b      	add	r3, pc
  37323e:	589a      	ldr	r2, [r3, r2]
  373240:	00a4      	lsls	r4, r4, #2
  373242:	6810      	ldr	r0, [r2, #0]
  373244:	4a05      	ldr	r2, [pc, #20]	(37325c <nativeSendAppBackground+0x28>)
  373246:	6805      	ldr	r5, [r0, #0]
  373248:	189b      	adds	r3, r3, r2
  37324a:	6819      	ldr	r1, [r3, #0]
  37324c:	685a      	ldr	r2, [r3, #4]
  37324e:	592b      	ldr	r3, [r5, r4]
  373250:	4798      	blx	r3
  373252:	bd70      	pop	{r4, r5, r6, pc}
  373254:	00300948 	.word	0x00300948
  373258:	0000357c 	.word	0x0000357c
  37325c:	00437e60 	.word	0x00437e60
