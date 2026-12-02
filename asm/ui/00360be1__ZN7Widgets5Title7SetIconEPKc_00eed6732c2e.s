/* _ZN7Widgets5Title7SetIconEPKc
 * Widgets::Title::SetIcon(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64044
 * Address: 0x00360be1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64044
 * Status: analysis listing
 */

00360be0 <_ZN7Widgets5Title7SetIconEPKc>:
  360be0:	b510      	push	{r4, lr}
  360be2:	4b09      	ldr	r3, [pc, #36]	(360c08 <_ZN7Widgets5Title7SetIconEPKc+0x28>)
  360be4:	447b      	add	r3, pc
  360be6:	1e0a      	subs	r2, r1, #0
  360be8:	d006      	beq.n	360bf8 <_ZN7Widgets5Title7SetIconEPKc+0x18>
  360bea:	4908      	ldr	r1, [pc, #32]	(360c0c <_ZN7Widgets5Title7SetIconEPKc+0x2c>)
  360bec:	6880      	ldr	r0, [r0, #8]
  360bee:	1859      	adds	r1, r3, r1
  360bf0:	2300      	movs	r3, #0
  360bf2:	f052 fda5 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  360bf6:	bd10      	pop	{r4, pc}
  360bf8:	4904      	ldr	r1, [pc, #16]	(360c0c <_ZN7Widgets5Title7SetIconEPKc+0x2c>)
  360bfa:	6880      	ldr	r0, [r0, #8]
  360bfc:	2200      	movs	r2, #0
  360bfe:	1859      	adds	r1, r3, r1
  360c00:	2300      	movs	r3, #0
  360c02:	f050 fe7f 	bl	3b1904 <_ZN8RenderFX9GotoFrameEPKcib>
  360c06:	e7f6      	b.n	360bf6 <_ZN7Widgets5Title7SetIconEPKc+0x16>
  360c08:	00312fa0 	.word	0x00312fa0
  360c0c:	fff5081c 	.word	0xfff5081c
