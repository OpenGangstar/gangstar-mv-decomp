/* _ZN7Widgets11GameSetting12HideButtonOkEv
 * Widgets::GameSetting::HideButtonOk()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51466
 * Address: 0x0035ecf9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51466
 * Status: analysis listing
 */

0035ecf8 <_ZN7Widgets11GameSetting12HideButtonOkEv>:
  35ecf8:	b510      	push	{r4, lr}
  35ecfa:	4b04      	ldr	r3, [pc, #16]	(35ed0c <_ZN7Widgets11GameSetting12HideButtonOkEv+0x14>)
  35ecfc:	4904      	ldr	r1, [pc, #16]	(35ed10 <_ZN7Widgets11GameSetting12HideButtonOkEv+0x18>)
  35ecfe:	6880      	ldr	r0, [r0, #8]
  35ed00:	447b      	add	r3, pc
  35ed02:	1859      	adds	r1, r3, r1
  35ed04:	2200      	movs	r2, #0
  35ed06:	f052 fe15 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ed0a:	bd10      	pop	{r4, pc}
  35ed0c:	00314e84 	.word	0x00314e84
  35ed10:	fff5034c 	.word	0xfff5034c
