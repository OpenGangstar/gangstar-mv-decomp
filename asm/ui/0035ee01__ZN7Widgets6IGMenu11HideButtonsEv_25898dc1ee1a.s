/* _ZN7Widgets6IGMenu11HideButtonsEv
 * Widgets::IGMenu::HideButtons()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61569
 * Address: 0x0035ee01  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61569
 * Status: analysis listing
 */

0035ee00 <_ZN7Widgets6IGMenu11HideButtonsEv>:
  35ee00:	b5f0      	push	{r4, r5, r6, r7, lr}
  35ee02:	4657      	mov	r7, sl
  35ee04:	4646      	mov	r6, r8
  35ee06:	b4c0      	push	{r6, r7}
  35ee08:	4f13      	ldr	r7, [pc, #76]	(35ee58 <_ZN7Widgets6IGMenu11HideButtonsEv+0x58>)
  35ee0a:	4a14      	ldr	r2, [pc, #80]	(35ee5c <_ZN7Widgets6IGMenu11HideButtonsEv+0x5c>)
  35ee0c:	b093      	sub	sp, #76
  35ee0e:	447f      	add	r7, pc
  35ee10:	58bb      	ldr	r3, [r7, r2]
  35ee12:	1c06      	adds	r6, r0, #0
  35ee14:	4692      	mov	sl, r2
  35ee16:	681b      	ldr	r3, [r3, #0]
  35ee18:	2400      	movs	r4, #0
  35ee1a:	ad01      	add	r5, sp, #4
  35ee1c:	9311      	str	r3, [sp, #68]
  35ee1e:	4b10      	ldr	r3, [pc, #64]	(35ee60 <_ZN7Widgets6IGMenu11HideButtonsEv+0x60>)
  35ee20:	19db      	adds	r3, r3, r7
  35ee22:	4698      	mov	r8, r3
  35ee24:	1c22      	adds	r2, r4, #0
  35ee26:	4641      	mov	r1, r8
  35ee28:	1c28      	adds	r0, r5, #0
  35ee2a:	f720 e85a 	blx	27eee0 <_stack+0x1feee0>
  35ee2e:	3401      	adds	r4, #1
  35ee30:	68b0      	ldr	r0, [r6, #8]
  35ee32:	1c29      	adds	r1, r5, #0
  35ee34:	2200      	movs	r2, #0
  35ee36:	f052 fd7d 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ee3a:	2c05      	cmp	r4, #5
  35ee3c:	d1f2      	bne.n	35ee24 <_ZN7Widgets6IGMenu11HideButtonsEv+0x24>
  35ee3e:	4652      	mov	r2, sl
  35ee40:	58bb      	ldr	r3, [r7, r2]
  35ee42:	9a11      	ldr	r2, [sp, #68]
  35ee44:	681b      	ldr	r3, [r3, #0]
  35ee46:	429a      	cmp	r2, r3
  35ee48:	d104      	bne.n	35ee54 <_ZN7Widgets6IGMenu11HideButtonsEv+0x54>
  35ee4a:	b013      	add	sp, #76
  35ee4c:	bc0c      	pop	{r2, r3}
  35ee4e:	4690      	mov	r8, r2
  35ee50:	469a      	mov	sl, r3
  35ee52:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35ee54:	f71f ecfc 	blx	27e850 <_stack+0x1fe850>
  35ee58:	00314d76 	.word	0x00314d76
  35ee5c:	00002ec8 	.word	0x00002ec8
  35ee60:	fff5030c 	.word	0xfff5030c
