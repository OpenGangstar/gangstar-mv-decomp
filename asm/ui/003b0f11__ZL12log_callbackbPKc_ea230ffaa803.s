/* _ZL12log_callbackbPKc
 * log_callback(bool, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20101
 * Address: 0x003b0f11  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:menufx.cpp
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: (20050, 'menufx.cpp')
 * Alias local source evidence: [(20050, 'menufx.cpp')]
 * Alias symbol indices: 20101
 * Status: analysis listing
 */

003b0f10 <_ZL12log_callbackbPKc>:
  3b0f10:	b570      	push	{r4, r5, r6, lr}
  3b0f12:	4c0c      	ldr	r4, [pc, #48]	(3b0f44 <_ZL12log_callbackbPKc+0x34>)
  3b0f14:	1c0d      	adds	r5, r1, #0
  3b0f16:	447c      	add	r4, pc
  3b0f18:	2800      	cmp	r0, #0
  3b0f1a:	d103      	bne.n	3b0f24 <_ZL12log_callbackbPKc+0x14>
  3b0f1c:	1c08      	adds	r0, r1, #0
  3b0f1e:	f7ff ffdf 	bl	3b0ee0 <_ZL11message_logPKc>
  3b0f22:	bd70      	pop	{r4, r5, r6, pc}
  3b0f24:	1c08      	adds	r0, r1, #0
  3b0f26:	f7ff ffdb 	bl	3b0ee0 <_ZL11message_logPKc>
  3b0f2a:	4b07      	ldr	r3, [pc, #28]	(3b0f48 <_ZL12log_callbackbPKc+0x38>)
  3b0f2c:	1c28      	adds	r0, r5, #0
  3b0f2e:	58e3      	ldr	r3, [r4, r3]
  3b0f30:	1c1c      	adds	r4, r3, #0
  3b0f32:	34a8      	adds	r4, #168
  3b0f34:	1c21      	adds	r1, r4, #0
  3b0f36:	f6ce e882 	blx	27f03c <_stack+0x1ff03c>
  3b0f3a:	1c20      	adds	r0, r4, #0
  3b0f3c:	f6cd ed30 	blx	27e9a0 <_stack+0x1fe9a0>
  3b0f40:	e7ef      	b.n	3b0f22 <_ZL12log_callbackbPKc+0x12>
  3b0f42:	46c0      	nop			(mov r8, r8)
  3b0f44:	002c2c6e 	.word	0x002c2c6e
  3b0f48:	000012dc 	.word	0x000012dc
