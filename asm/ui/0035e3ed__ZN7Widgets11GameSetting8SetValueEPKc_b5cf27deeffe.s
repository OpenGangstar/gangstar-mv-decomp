/* _ZN7Widgets11GameSetting8SetValueEPKc
 * Widgets::GameSetting::SetValue(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59556
 * Address: 0x0035e3ed  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59556
 * Status: analysis listing
 */

0035e3ec <_ZN7Widgets11GameSetting8SetValueEPKc>:
  35e3ec:	b510      	push	{r4, lr}
  35e3ee:	1c0a      	adds	r2, r1, #0
  35e3f0:	2101      	movs	r1, #1
  35e3f2:	4249      	negs	r1, r1
  35e3f4:	4b04      	ldr	r3, [pc, #16]	(35e408 <_ZN7Widgets11GameSetting8SetValueEPKc+0x1c>)
  35e3f6:	6181      	str	r1, [r0, #24]
  35e3f8:	4904      	ldr	r1, [pc, #16]	(35e40c <_ZN7Widgets11GameSetting8SetValueEPKc+0x20>)
  35e3fa:	447b      	add	r3, pc
  35e3fc:	6880      	ldr	r0, [r0, #8]
  35e3fe:	1859      	adds	r1, r3, r1
  35e400:	2301      	movs	r3, #1
  35e402:	f053 fae9 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e406:	bd10      	pop	{r4, pc}
  35e408:	0031578a 	.word	0x0031578a
  35e40c:	fff5009c 	.word	0xfff5009c
