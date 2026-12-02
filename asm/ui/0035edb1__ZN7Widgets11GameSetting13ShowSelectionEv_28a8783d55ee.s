/* _ZN7Widgets11GameSetting13ShowSelectionEv
 * Widgets::GameSetting::ShowSelection()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62674
 * Address: 0x0035edb1  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62674
 * Status: analysis listing
 */

0035edb0 <_ZN7Widgets11GameSetting13ShowSelectionEv>:
  35edb0:	b570      	push	{r4, r5, r6, lr}
  35edb2:	4c0e      	ldr	r4, [pc, #56]	(35edec <_ZN7Widgets11GameSetting13ShowSelectionEv+0x3c>)
  35edb4:	490e      	ldr	r1, [pc, #56]	(35edf0 <_ZN7Widgets11GameSetting13ShowSelectionEv+0x40>)
  35edb6:	1c05      	adds	r5, r0, #0
  35edb8:	447c      	add	r4, pc
  35edba:	1861      	adds	r1, r4, r1
  35edbc:	6880      	ldr	r0, [r0, #8]
  35edbe:	2201      	movs	r2, #1
  35edc0:	f052 fdb8 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35edc4:	490b      	ldr	r1, [pc, #44]	(35edf4 <_ZN7Widgets11GameSetting13ShowSelectionEv+0x44>)
  35edc6:	68a8      	ldr	r0, [r5, #8]
  35edc8:	2201      	movs	r2, #1
  35edca:	1861      	adds	r1, r4, r1
  35edcc:	f052 fdb2 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35edd0:	4909      	ldr	r1, [pc, #36]	(35edf8 <_ZN7Widgets11GameSetting13ShowSelectionEv+0x48>)
  35edd2:	68a8      	ldr	r0, [r5, #8]
  35edd4:	2201      	movs	r2, #1
  35edd6:	1861      	adds	r1, r4, r1
  35edd8:	f052 fdac 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35eddc:	4907      	ldr	r1, [pc, #28]	(35edfc <_ZN7Widgets11GameSetting13ShowSelectionEv+0x4c>)
  35edde:	68a8      	ldr	r0, [r5, #8]
  35ede0:	2201      	movs	r2, #1
  35ede2:	1861      	adds	r1, r4, r1
  35ede4:	f052 fda6 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ede8:	bd70      	pop	{r4, r5, r6, pc}
  35edea:	46c0      	nop			(mov r8, r8)
  35edec:	00314dcc 	.word	0x00314dcc
  35edf0:	fff50384 	.word	0xfff50384
  35edf4:	fff503a0 	.word	0xfff503a0
  35edf8:	fff5009c 	.word	0xfff5009c
  35edfc:	fff503bc 	.word	0xfff503bc
