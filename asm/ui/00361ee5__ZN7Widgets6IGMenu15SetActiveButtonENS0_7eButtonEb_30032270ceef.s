/* _ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb
 * Widgets::IGMenu::SetActiveButton(Widgets::IGMenu::eButton, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48962
 * Address: 0x00361ee5  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48962
 * Status: analysis listing
 */

00361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>:
  361ee4:	b5f0      	push	{r4, r5, r6, r7, lr}
  361ee6:	4647      	mov	r7, r8
  361ee8:	b480      	push	{r7}
  361eea:	4c27      	ldr	r4, [pc, #156]	(361f88 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0xa4>)
  361eec:	4f27      	ldr	r7, [pc, #156]	(361f8c <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0xa8>)
  361eee:	b0a2      	sub	sp, #136
  361ef0:	447c      	add	r4, pc
  361ef2:	59e3      	ldr	r3, [r4, r7]
  361ef4:	1c05      	adds	r5, r0, #0
  361ef6:	1c0e      	adds	r6, r1, #0
  361ef8:	681b      	ldr	r3, [r3, #0]
  361efa:	9321      	str	r3, [sp, #132]
  361efc:	2a00      	cmp	r2, #0
  361efe:	d022      	beq.n	361f46 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x62>
  361f00:	6c42      	ldr	r2, [r0, #68]
  361f02:	2a04      	cmp	r2, #4
  361f04:	dd24      	ble.n	361f50 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x6c>
  361f06:	646e      	str	r6, [r5, #68]
  361f08:	2e04      	cmp	r6, #4
  361f0a:	dc13      	bgt.n	361f34 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x50>
  361f0c:	4920      	ldr	r1, [pc, #128]	(361f90 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0xac>)
  361f0e:	ab01      	add	r3, sp, #4
  361f10:	4698      	mov	r8, r3
  361f12:	1c18      	adds	r0, r3, #0
  361f14:	1861      	adds	r1, r4, r1
  361f16:	1c32      	adds	r2, r6, #0
  361f18:	f71c efe2 	blx	27eee0 <_stack+0x1feee0>
  361f1c:	68a8      	ldr	r0, [r5, #8]
  361f1e:	4641      	mov	r1, r8
  361f20:	2200      	movs	r2, #0
  361f22:	f051 fedb 	bl	3b3cdc <_ZN8RenderFX8SetFocusEPKci>
  361f26:	4a1b      	ldr	r2, [pc, #108]	(361f94 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0xb0>)
  361f28:	68a8      	ldr	r0, [r5, #8]
  361f2a:	4641      	mov	r1, r8
  361f2c:	18a2      	adds	r2, r4, r2
  361f2e:	2300      	movs	r3, #0
  361f30:	f051 fc06 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  361f34:	59e3      	ldr	r3, [r4, r7]
  361f36:	9a21      	ldr	r2, [sp, #132]
  361f38:	681b      	ldr	r3, [r3, #0]
  361f3a:	429a      	cmp	r2, r3
  361f3c:	d121      	bne.n	361f82 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x9e>
  361f3e:	b022      	add	sp, #136
  361f40:	bc04      	pop	{r2}
  361f42:	4690      	mov	r8, r2
  361f44:	bdf0      	pop	{r4, r5, r6, r7, pc}
  361f46:	6c42      	ldr	r2, [r0, #68]
  361f48:	42b2      	cmp	r2, r6
  361f4a:	d0f3      	beq.n	361f34 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x50>
  361f4c:	2a04      	cmp	r2, #4
  361f4e:	dcda      	bgt.n	361f06 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x22>
  361f50:	490f      	ldr	r1, [pc, #60]	(361f90 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0xac>)
  361f52:	ab01      	add	r3, sp, #4
  361f54:	1c18      	adds	r0, r3, #0
  361f56:	1861      	adds	r1, r4, r1
  361f58:	4698      	mov	r8, r3
  361f5a:	f71c efc2 	blx	27eee0 <_stack+0x1feee0>
  361f5e:	6c6b      	ldr	r3, [r5, #68]
  361f60:	68a8      	ldr	r0, [r5, #8]
  361f62:	3302      	adds	r3, #2
  361f64:	00db      	lsls	r3, r3, #3
  361f66:	18eb      	adds	r3, r5, r3
  361f68:	7a1b      	ldrb	r3, [r3, #8]
  361f6a:	2b00      	cmp	r3, #0
  361f6c:	d106      	bne.n	361f7c <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x98>
  361f6e:	4a0a      	ldr	r2, [pc, #40]	(361f98 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0xb4>)
  361f70:	18a2      	adds	r2, r4, r2
  361f72:	4641      	mov	r1, r8
  361f74:	2300      	movs	r3, #0
  361f76:	f051 fbe3 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  361f7a:	e7c4      	b.n	361f06 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x22>
  361f7c:	4a07      	ldr	r2, [pc, #28]	(361f9c <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0xb8>)
  361f7e:	18a2      	adds	r2, r4, r2
  361f80:	e7f7      	b.n	361f72 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb+0x8e>
  361f82:	f71c ec66 	blx	27e850 <_stack+0x1fe850>
  361f86:	46c0      	nop			(mov r8, r8)
  361f88:	00311c94 	.word	0x00311c94
  361f8c:	00002ec8 	.word	0x00002ec8
  361f90:	fff5030c 	.word	0xfff5030c
  361f94:	fff50f44 	.word	0xfff50f44
  361f98:	fff50f2c 	.word	0xfff50f2c
  361f9c:	fff50f38 	.word	0xfff50f38
