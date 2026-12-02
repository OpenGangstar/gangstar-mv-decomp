/* _ZN7Widgets14ConfirmPayment18UpdateLocalizationEv
 * Widgets::ConfirmPayment::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68053
 * Address: 0x00360fc9  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68053
 * Status: analysis listing
 */

00360fc8 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv>:
  360fc8:	b5f0      	push	{r4, r5, r6, r7, lr}
  360fca:	4647      	mov	r7, r8
  360fcc:	b480      	push	{r7}
  360fce:	4c20      	ldr	r4, [pc, #128]	(361050 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x88>)
  360fd0:	4f20      	ldr	r7, [pc, #128]	(361054 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x8c>)
  360fd2:	4921      	ldr	r1, [pc, #132]	(361058 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x90>)
  360fd4:	44a5      	add	sp, r4
  360fd6:	4c21      	ldr	r4, [pc, #132]	(36105c <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x94>)
  360fd8:	4469      	add	r1, sp
  360fda:	1c05      	adds	r5, r0, #0
  360fdc:	447c      	add	r4, pc
  360fde:	59e3      	ldr	r3, [r4, r7]
  360fe0:	681b      	ldr	r3, [r3, #0]
  360fe2:	600b      	str	r3, [r1, #0]
  360fe4:	f7fd fb10 	bl	35e608 <_ZN7Widgets7Confirm18UpdateLocalizationEv>
  360fe8:	f721 fa0e 	bl	282408 <_ZN11Application11GetInstanceEv>
  360fec:	4b1c      	ldr	r3, [pc, #112]	(361060 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x98>)
  360fee:	6969      	ldr	r1, [r5, #20]
  360ff0:	58c6      	ldr	r6, [r0, r3]
  360ff2:	1c4a      	adds	r2, r1, #1
  360ff4:	d025      	beq.n	361042 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x7a>
  360ff6:	1c30      	adds	r0, r6, #0
  360ff8:	f005 fcba 	bl	366970 <_ZNK13StringManager9getStringEi>
  360ffc:	4680      	mov	r8, r0
  360ffe:	69e9      	ldr	r1, [r5, #28]
  361000:	1c30      	adds	r0, r6, #0
  361002:	2201      	movs	r2, #1
  361004:	2301      	movs	r3, #1
  361006:	f004 ffb7 	bl	365f78 <_ZNK13StringManager12formatAmountEibb>
  36100a:	4916      	ldr	r1, [pc, #88]	(361064 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x9c>)
  36100c:	ae01      	add	r6, sp, #4
  36100e:	1c03      	adds	r3, r0, #0
  361010:	1861      	adds	r1, r4, r1
  361012:	4642      	mov	r2, r8
  361014:	1c30      	adds	r0, r6, #0
  361016:	f71d ef64 	blx	27eee0 <_stack+0x1feee0>
  36101a:	4913      	ldr	r1, [pc, #76]	(361068 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0xa0>)
  36101c:	1c32      	adds	r2, r6, #0
  36101e:	2301      	movs	r3, #1
  361020:	1861      	adds	r1, r4, r1
  361022:	68a8      	ldr	r0, [r5, #8]
  361024:	f050 fcd8 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361028:	490b      	ldr	r1, [pc, #44]	(361058 <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x90>)
  36102a:	59e3      	ldr	r3, [r4, r7]
  36102c:	4469      	add	r1, sp
  36102e:	680a      	ldr	r2, [r1, #0]
  361030:	681b      	ldr	r3, [r3, #0]
  361032:	429a      	cmp	r2, r3
  361034:	d109      	bne.n	36104a <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x82>
  361036:	2381      	movs	r3, #129
  361038:	00db      	lsls	r3, r3, #3
  36103a:	449d      	add	sp, r3
  36103c:	bc04      	pop	{r2}
  36103e:	4690      	mov	r8, r2
  361040:	bdf0      	pop	{r4, r5, r6, r7, pc}
  361042:	4b0a      	ldr	r3, [pc, #40]	(36106c <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0xa4>)
  361044:	191b      	adds	r3, r3, r4
  361046:	4698      	mov	r8, r3
  361048:	e7d9      	b.n	360ffe <_ZN7Widgets14ConfirmPayment18UpdateLocalizationEv+0x36>
  36104a:	f71d ec02 	blx	27e850 <_stack+0x1fe850>
  36104e:	46c0      	nop			(mov r8, r8)
  361050:	fffffbf8 	.word	0xfffffbf8
  361054:	00002ec8 	.word	0x00002ec8
  361058:	00000404 	.word	0x00000404
  36105c:	00312ba8 	.word	0x00312ba8
  361060:	000179e0 	.word	0x000179e0
  361064:	fff509f8 	.word	0xfff509f8
  361068:	fff50a1c 	.word	0xfff50a1c
  36106c:	fff87614 	.word	0xfff87614
