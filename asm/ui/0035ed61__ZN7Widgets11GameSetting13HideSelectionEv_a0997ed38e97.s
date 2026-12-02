/* _ZN7Widgets11GameSetting13HideSelectionEv
 * Widgets::GameSetting::HideSelection()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48272
 * Address: 0x0035ed61  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48272
 * Status: analysis listing
 */

0035ed60 <_ZN7Widgets11GameSetting13HideSelectionEv>:
  35ed60:	b570      	push	{r4, r5, r6, lr}
  35ed62:	4c0e      	ldr	r4, [pc, #56]	(35ed9c <_ZN7Widgets11GameSetting13HideSelectionEv+0x3c>)
  35ed64:	490e      	ldr	r1, [pc, #56]	(35eda0 <_ZN7Widgets11GameSetting13HideSelectionEv+0x40>)
  35ed66:	1c05      	adds	r5, r0, #0
  35ed68:	447c      	add	r4, pc
  35ed6a:	1861      	adds	r1, r4, r1
  35ed6c:	6880      	ldr	r0, [r0, #8]
  35ed6e:	2200      	movs	r2, #0
  35ed70:	f052 fde0 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ed74:	490b      	ldr	r1, [pc, #44]	(35eda4 <_ZN7Widgets11GameSetting13HideSelectionEv+0x44>)
  35ed76:	68a8      	ldr	r0, [r5, #8]
  35ed78:	2200      	movs	r2, #0
  35ed7a:	1861      	adds	r1, r4, r1
  35ed7c:	f052 fdda 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ed80:	4909      	ldr	r1, [pc, #36]	(35eda8 <_ZN7Widgets11GameSetting13HideSelectionEv+0x48>)
  35ed82:	68a8      	ldr	r0, [r5, #8]
  35ed84:	2200      	movs	r2, #0
  35ed86:	1861      	adds	r1, r4, r1
  35ed88:	f052 fdd4 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ed8c:	4907      	ldr	r1, [pc, #28]	(35edac <_ZN7Widgets11GameSetting13HideSelectionEv+0x4c>)
  35ed8e:	68a8      	ldr	r0, [r5, #8]
  35ed90:	2200      	movs	r2, #0
  35ed92:	1861      	adds	r1, r4, r1
  35ed94:	f052 fdce 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ed98:	bd70      	pop	{r4, r5, r6, pc}
  35ed9a:	46c0      	nop			(mov r8, r8)
  35ed9c:	00314e1c 	.word	0x00314e1c
  35eda0:	fff50384 	.word	0xfff50384
  35eda4:	fff503a0 	.word	0xfff503a0
  35eda8:	fff5009c 	.word	0xfff5009c
  35edac:	fff503bc 	.word	0xfff503bc
