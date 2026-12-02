/* _ZN7Widgets11GameSetting12ShowButtonOkEv
 * Widgets::GameSetting::ShowButtonOk()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47601
 * Address: 0x0035ed15  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47601
 * Status: analysis listing
 */

0035ed14 <_ZN7Widgets11GameSetting12ShowButtonOkEv>:
  35ed14:	b570      	push	{r4, r5, r6, lr}
  35ed16:	1c05      	adds	r5, r0, #0
  35ed18:	f723 fb76 	bl	282408 <_ZN11Application11GetInstanceEv>
  35ed1c:	4b0b      	ldr	r3, [pc, #44]	(35ed4c <_ZN7Widgets11GameSetting12ShowButtonOkEv+0x38>)
  35ed1e:	4c0c      	ldr	r4, [pc, #48]	(35ed50 <_ZN7Widgets11GameSetting12ShowButtonOkEv+0x3c>)
  35ed20:	490c      	ldr	r1, [pc, #48]	(35ed54 <_ZN7Widgets11GameSetting12ShowButtonOkEv+0x40>)
  35ed22:	58c6      	ldr	r6, [r0, r3]
  35ed24:	447c      	add	r4, pc
  35ed26:	68a8      	ldr	r0, [r5, #8]
  35ed28:	1861      	adds	r1, r4, r1
  35ed2a:	2201      	movs	r2, #1
  35ed2c:	f052 fe02 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35ed30:	1c30      	adds	r0, r6, #0
  35ed32:	4909      	ldr	r1, [pc, #36]	(35ed58 <_ZN7Widgets11GameSetting12ShowButtonOkEv+0x44>)
  35ed34:	68ad      	ldr	r5, [r5, #8]
  35ed36:	f007 fe1b 	bl	366970 <_ZNK13StringManager9getStringEi>
  35ed3a:	4908      	ldr	r1, [pc, #32]	(35ed5c <_ZN7Widgets11GameSetting12ShowButtonOkEv+0x48>)
  35ed3c:	1c02      	adds	r2, r0, #0
  35ed3e:	2301      	movs	r3, #1
  35ed40:	1c28      	adds	r0, r5, #0
  35ed42:	1861      	adds	r1, r4, r1
  35ed44:	f052 fe48 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35ed48:	bd70      	pop	{r4, r5, r6, pc}
  35ed4a:	46c0      	nop			(mov r8, r8)
  35ed4c:	000179e0 	.word	0x000179e0
  35ed50:	00314e60 	.word	0x00314e60
  35ed54:	fff5034c 	.word	0xfff5034c
  35ed58:	00001030 	.word	0x00001030
  35ed5c:	fff50364 	.word	0xfff50364
