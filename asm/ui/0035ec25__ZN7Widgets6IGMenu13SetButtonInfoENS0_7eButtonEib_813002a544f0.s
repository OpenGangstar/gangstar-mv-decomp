/* _ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib
 * Widgets::IGMenu::SetButtonInfo(Widgets::IGMenu::eButton, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71276
 * Address: 0x0035ec25  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71276
 * Status: analysis listing
 */

0035ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>:
  35ec24:	b5f0      	push	{r4, r5, r6, r7, lr}
  35ec26:	4647      	mov	r7, r8
  35ec28:	b480      	push	{r7}
  35ec2a:	4f13      	ldr	r7, [pc, #76]	(35ec78 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib+0x54>)
  35ec2c:	4698      	mov	r8, r3
  35ec2e:	4b13      	ldr	r3, [pc, #76]	(35ec7c <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib+0x58>)
  35ec30:	447f      	add	r7, pc
  35ec32:	b092      	sub	sp, #72
  35ec34:	58fc      	ldr	r4, [r7, r3]
  35ec36:	468c      	mov	ip, r1
  35ec38:	ad01      	add	r5, sp, #4
  35ec3a:	6823      	ldr	r3, [r4, #0]
  35ec3c:	1c06      	adds	r6, r0, #0
  35ec3e:	9311      	str	r3, [sp, #68]
  35ec40:	1c0b      	adds	r3, r1, #0
  35ec42:	3302      	adds	r3, #2
  35ec44:	00db      	lsls	r3, r3, #3
  35ec46:	490e      	ldr	r1, [pc, #56]	(35ec80 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib+0x5c>)
  35ec48:	18c3      	adds	r3, r0, r3
  35ec4a:	605a      	str	r2, [r3, #4]
  35ec4c:	4642      	mov	r2, r8
  35ec4e:	721a      	strb	r2, [r3, #8]
  35ec50:	1879      	adds	r1, r7, r1
  35ec52:	4662      	mov	r2, ip
  35ec54:	1c28      	adds	r0, r5, #0
  35ec56:	f720 e944 	blx	27eee0 <_stack+0x1feee0>
  35ec5a:	4642      	mov	r2, r8
  35ec5c:	68b0      	ldr	r0, [r6, #8]
  35ec5e:	1c29      	adds	r1, r5, #0
  35ec60:	f054 fd62 	bl	3b3728 <_ZN8RenderFX10SetEnabledEPKcb>
  35ec64:	9a11      	ldr	r2, [sp, #68]
  35ec66:	6823      	ldr	r3, [r4, #0]
  35ec68:	429a      	cmp	r2, r3
  35ec6a:	d103      	bne.n	35ec74 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib+0x50>
  35ec6c:	b012      	add	sp, #72
  35ec6e:	bc04      	pop	{r2}
  35ec70:	4690      	mov	r8, r2
  35ec72:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35ec74:	f71f edec 	blx	27e850 <_stack+0x1fe850>
  35ec78:	00314f54 	.word	0x00314f54
  35ec7c:	00002ec8 	.word	0x00002ec8
  35ec80:	fff5030c 	.word	0xfff5030c
