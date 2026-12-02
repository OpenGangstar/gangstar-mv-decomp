/* _ZN7Widgets6IGMenu11ShowButtonsEv
 * Widgets::IGMenu::ShowButtons()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69416
 * Address: 0x0035ee65  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69416
 * Status: analysis listing
 */

0035ee64 <_ZN7Widgets6IGMenu11ShowButtonsEv>:
  35ee64:	b5f0      	push	{r4, r5, r6, r7, lr}
  35ee66:	4657      	mov	r7, sl
  35ee68:	4646      	mov	r6, r8
  35ee6a:	b4c0      	push	{r6, r7}
  35ee6c:	4f13      	ldr	r7, [pc, #76]	(35eebc <_ZN7Widgets6IGMenu11ShowButtonsEv+0x58>)
  35ee6e:	4a14      	ldr	r2, [pc, #80]	(35eec0 <_ZN7Widgets6IGMenu11ShowButtonsEv+0x5c>)
  35ee70:	b093      	sub	sp, #76
  35ee72:	447f      	add	r7, pc
  35ee74:	58bb      	ldr	r3, [r7, r2]
  35ee76:	1c06      	adds	r6, r0, #0
  35ee78:	4692      	mov	sl, r2
  35ee7a:	681b      	ldr	r3, [r3, #0]
  35ee7c:	2400      	movs	r4, #0
  35ee7e:	ad01      	add	r5, sp, #4
  35ee80:	9311      	str	r3, [sp, #68]
  35ee82:	4b10      	ldr	r3, [pc, #64]	(35eec4 <_ZN7Widgets6IGMenu11ShowButtonsEv+0x60>)
  35ee84:	19db      	adds	r3, r3, r7
  35ee86:	4698      	mov	r8, r3
  35ee88:	1c22      	adds	r2, r4, #0
  35ee8a:	4641      	mov	r1, r8
  35ee8c:	1c28      	adds	r0, r5, #0
  35ee8e:	f720 e828 	blx	27eee0 <_stack+0x1feee0>
  35ee92:	3401      	adds	r4, #1
  35ee94:	68b0      	ldr	r0, [r6, #8]
  35ee96:	1c29      	adds	r1, r5, #0
  35ee98:	2201      	movs	r2, #1
  35ee9a:	f052 fd4b 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ee9e:	2c05      	cmp	r4, #5
  35eea0:	d1f2      	bne.n	35ee88 <_ZN7Widgets6IGMenu11ShowButtonsEv+0x24>
  35eea2:	4652      	mov	r2, sl
  35eea4:	58bb      	ldr	r3, [r7, r2]
  35eea6:	9a11      	ldr	r2, [sp, #68]
  35eea8:	681b      	ldr	r3, [r3, #0]
  35eeaa:	429a      	cmp	r2, r3
  35eeac:	d104      	bne.n	35eeb8 <_ZN7Widgets6IGMenu11ShowButtonsEv+0x54>
  35eeae:	b013      	add	sp, #76
  35eeb0:	bc0c      	pop	{r2, r3}
  35eeb2:	4690      	mov	r8, r2
  35eeb4:	469a      	mov	sl, r3
  35eeb6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35eeb8:	f71f ecca 	blx	27e850 <_stack+0x1fe850>
  35eebc:	00314d12 	.word	0x00314d12
  35eec0:	00002ec8 	.word	0x00002ec8
  35eec4:	fff5030c 	.word	0xfff5030c
