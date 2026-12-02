/* _ZN7Widgets11GameSetting8SetTitleEPKc
 * Widgets::GameSetting::SetTitle(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47221
 * Address: 0x0035e411  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47221
 * Status: analysis listing
 */

0035e410 <_ZN7Widgets11GameSetting8SetTitleEPKc>:
  35e410:	b510      	push	{r4, lr}
  35e412:	4b05      	ldr	r3, [pc, #20]	(35e428 <_ZN7Widgets11GameSetting8SetTitleEPKc+0x18>)
  35e414:	447b      	add	r3, pc
  35e416:	1e0a      	subs	r2, r1, #0
  35e418:	d005      	beq.n	35e426 <_ZN7Widgets11GameSetting8SetTitleEPKc+0x16>
  35e41a:	4904      	ldr	r1, [pc, #16]	(35e42c <_ZN7Widgets11GameSetting8SetTitleEPKc+0x1c>)
  35e41c:	6880      	ldr	r0, [r0, #8]
  35e41e:	1859      	adds	r1, r3, r1
  35e420:	2301      	movs	r3, #1
  35e422:	f053 fad9 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e426:	bd10      	pop	{r4, pc}
  35e428:	00315770 	.word	0x00315770
  35e42c:	fff50080 	.word	0xfff50080
