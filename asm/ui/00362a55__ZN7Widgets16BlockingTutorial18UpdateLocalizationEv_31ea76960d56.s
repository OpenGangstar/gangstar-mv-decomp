/* _ZN7Widgets16BlockingTutorial18UpdateLocalizationEv
 * Widgets::BlockingTutorial::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64233
 * Address: 0x00362a55  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64233
 * Status: analysis listing
 */

00362a54 <_ZN7Widgets16BlockingTutorial18UpdateLocalizationEv>:
  362a54:	b570      	push	{r4, r5, r6, lr}
  362a56:	1c05      	adds	r5, r0, #0
  362a58:	f7ff ff10 	bl	36287c <_ZN7Widgets8Tutorial18UpdateLocalizationEv>
  362a5c:	f71f fcd4 	bl	282408 <_ZN11Application11GetInstanceEv>
  362a60:	4b07      	ldr	r3, [pc, #28]	(362a80 <_ZN7Widgets16BlockingTutorial18UpdateLocalizationEv+0x2c>)
  362a62:	4908      	ldr	r1, [pc, #32]	(362a84 <_ZN7Widgets16BlockingTutorial18UpdateLocalizationEv+0x30>)
  362a64:	68ad      	ldr	r5, [r5, #8]
  362a66:	58c0      	ldr	r0, [r0, r3]
  362a68:	f003 ff82 	bl	366970 <_ZNK13StringManager9getStringEi>
  362a6c:	4c06      	ldr	r4, [pc, #24]	(362a88 <_ZN7Widgets16BlockingTutorial18UpdateLocalizationEv+0x34>)
  362a6e:	4907      	ldr	r1, [pc, #28]	(362a8c <_ZN7Widgets16BlockingTutorial18UpdateLocalizationEv+0x38>)
  362a70:	1c02      	adds	r2, r0, #0
  362a72:	447c      	add	r4, pc
  362a74:	1c28      	adds	r0, r5, #0
  362a76:	1861      	adds	r1, r4, r1
  362a78:	2301      	movs	r3, #1
  362a7a:	f04e ffad 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  362a7e:	bd70      	pop	{r4, r5, r6, pc}
  362a80:	000179e0 	.word	0x000179e0
  362a84:	00001030 	.word	0x00001030
  362a88:	00311112 	.word	0x00311112
  362a8c:	fff51074 	.word	0xfff51074
