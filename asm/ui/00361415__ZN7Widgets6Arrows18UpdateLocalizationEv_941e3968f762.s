/* _ZN7Widgets6Arrows18UpdateLocalizationEv
 * Widgets::Arrows::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62006
 * Address: 0x00361415  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62006
 * Status: analysis listing
 */

00361414 <_ZN7Widgets6Arrows18UpdateLocalizationEv>:
  361414:	b530      	push	{r4, r5, lr}
  361416:	b083      	sub	sp, #12
  361418:	4c08      	ldr	r4, [pc, #32]	(36143c <_ZN7Widgets6Arrows18UpdateLocalizationEv+0x28>)
  36141a:	1c05      	adds	r5, r0, #0
  36141c:	f7fc fe06 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  361420:	4907      	ldr	r1, [pc, #28]	(361440 <_ZN7Widgets6Arrows18UpdateLocalizationEv+0x2c>)
  361422:	4a08      	ldr	r2, [pc, #32]	(361444 <_ZN7Widgets6Arrows18UpdateLocalizationEv+0x30>)
  361424:	447c      	add	r4, pc
  361426:	69ab      	ldr	r3, [r5, #24]
  361428:	1861      	adds	r1, r4, r1
  36142a:	18a2      	adds	r2, r4, r2
  36142c:	696c      	ldr	r4, [r5, #20]
  36142e:	68a8      	ldr	r0, [r5, #8]
  361430:	3301      	adds	r3, #1
  361432:	9400      	str	r4, [sp, #0]
  361434:	f050 fafe 	bl	3b1a34 <_ZN8RenderFX10FormatTextEPKcS1_z>
  361438:	b003      	add	sp, #12
  36143a:	bd30      	pop	{r4, r5, pc}
  36143c:	00312760 	.word	0x00312760
  361440:	fff50b18 	.word	0xfff50b18
  361444:	fff48930 	.word	0xfff48930
