/* _ZL11message_logPKc
 * message_log(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20098
 * Address: 0x003b0ee1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:menufx.cpp
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: (20050, 'menufx.cpp')
 * Alias local source evidence: [(20050, 'menufx.cpp')]
 * Alias symbol indices: 20098
 * Status: analysis listing
 */

003b0ee0 <_ZL11message_logPKc>:
  3b0ee0:	b570      	push	{r4, r5, r6, lr}
  3b0ee2:	4c09      	ldr	r4, [pc, #36]	(3b0f08 <_ZL11message_logPKc+0x28>)
  3b0ee4:	1c05      	adds	r5, r0, #0
  3b0ee6:	447c      	add	r4, pc
  3b0ee8:	f7ca f93c 	bl	37b164 <_ZN7gameswf17get_verbose_parseEv>
  3b0eec:	2800      	cmp	r0, #0
  3b0eee:	d00a      	beq.n	3b0f06 <_ZL11message_logPKc+0x26>
  3b0ef0:	4b06      	ldr	r3, [pc, #24]	(3b0f0c <_ZL11message_logPKc+0x2c>)
  3b0ef2:	1c28      	adds	r0, r5, #0
  3b0ef4:	58e3      	ldr	r3, [r4, r3]
  3b0ef6:	1c1c      	adds	r4, r3, #0
  3b0ef8:	3454      	adds	r4, #84
  3b0efa:	1c21      	adds	r1, r4, #0
  3b0efc:	f6ce e89e 	blx	27f03c <_stack+0x1ff03c>
  3b0f00:	1c20      	adds	r0, r4, #0
  3b0f02:	f6cd ed4e 	blx	27e9a0 <_stack+0x1fe9a0>
  3b0f06:	bd70      	pop	{r4, r5, r6, pc}
  3b0f08:	002c2c9e 	.word	0x002c2c9e
  3b0f0c:	000012dc 	.word	0x000012dc
