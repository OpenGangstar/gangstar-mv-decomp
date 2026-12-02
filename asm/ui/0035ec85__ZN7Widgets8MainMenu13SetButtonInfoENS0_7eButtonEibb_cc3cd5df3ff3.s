/* _ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb
 * Widgets::MainMenu::SetButtonInfo(Widgets::MainMenu::eButton, int, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49937
 * Address: 0x0035ec85  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49937
 * Status: analysis listing
 */

0035ec84 <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb>:
  35ec84:	b5f0      	push	{r4, r5, r6, r7, lr}
  35ec86:	4657      	mov	r7, sl
  35ec88:	4646      	mov	r6, r8
  35ec8a:	b4c0      	push	{r6, r7}
  35ec8c:	b093      	sub	sp, #76
  35ec8e:	4698      	mov	r8, r3
  35ec90:	ab1a      	add	r3, sp, #104
  35ec92:	781b      	ldrb	r3, [r3, #0]
  35ec94:	4f15      	ldr	r7, [pc, #84]	(35ecec <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb+0x68>)
  35ec96:	468c      	mov	ip, r1
  35ec98:	469a      	mov	sl, r3
  35ec9a:	4b15      	ldr	r3, [pc, #84]	(35ecf0 <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb+0x6c>)
  35ec9c:	447f      	add	r7, pc
  35ec9e:	ac01      	add	r4, sp, #4
  35eca0:	58fe      	ldr	r6, [r7, r3]
  35eca2:	1c05      	adds	r5, r0, #0
  35eca4:	6833      	ldr	r3, [r6, #0]
  35eca6:	9311      	str	r3, [sp, #68]
  35eca8:	1c0b      	adds	r3, r1, #0
  35ecaa:	3302      	adds	r3, #2
  35ecac:	00db      	lsls	r3, r3, #3
  35ecae:	4911      	ldr	r1, [pc, #68]	(35ecf4 <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb+0x70>)
  35ecb0:	18c3      	adds	r3, r0, r3
  35ecb2:	605a      	str	r2, [r3, #4]
  35ecb4:	4642      	mov	r2, r8
  35ecb6:	721a      	strb	r2, [r3, #8]
  35ecb8:	1879      	adds	r1, r7, r1
  35ecba:	4662      	mov	r2, ip
  35ecbc:	1c20      	adds	r0, r4, #0
  35ecbe:	f720 e910 	blx	27eee0 <_stack+0x1feee0>
  35ecc2:	68a8      	ldr	r0, [r5, #8]
  35ecc4:	1c21      	adds	r1, r4, #0
  35ecc6:	4642      	mov	r2, r8
  35ecc8:	f054 fd2e 	bl	3b3728 <_ZN8RenderFX10SetEnabledEPKcb>
  35eccc:	4652      	mov	r2, sl
  35ecce:	68a8      	ldr	r0, [r5, #8]
  35ecd0:	1c21      	adds	r1, r4, #0
  35ecd2:	f052 fe2f 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ecd6:	9a11      	ldr	r2, [sp, #68]
  35ecd8:	6833      	ldr	r3, [r6, #0]
  35ecda:	429a      	cmp	r2, r3
  35ecdc:	d104      	bne.n	35ece8 <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb+0x64>
  35ecde:	b013      	add	sp, #76
  35ece0:	bc0c      	pop	{r2, r3}
  35ece2:	4690      	mov	r8, r2
  35ece4:	469a      	mov	sl, r3
  35ece6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35ece8:	f71f edb2 	blx	27e850 <_stack+0x1fe850>
  35ecec:	00314ee8 	.word	0x00314ee8
  35ecf0:	00002ec8 	.word	0x00002ec8
  35ecf4:	fff50330 	.word	0xfff50330
