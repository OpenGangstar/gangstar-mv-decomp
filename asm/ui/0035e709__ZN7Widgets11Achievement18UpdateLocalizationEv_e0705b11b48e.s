/* _ZN7Widgets11Achievement18UpdateLocalizationEv
 * Widgets::Achievement::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68931
 * Address: 0x0035e709  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68931
 * Status: analysis listing
 */

0035e708 <_ZN7Widgets11Achievement18UpdateLocalizationEv>:
  35e708:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35e70a:	1c05      	adds	r5, r0, #0
  35e70c:	f7ff fc8e 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  35e710:	f723 fe7a 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e714:	4b0e      	ldr	r3, [pc, #56]	(35e750 <_ZN7Widgets11Achievement18UpdateLocalizationEv+0x48>)
  35e716:	490f      	ldr	r1, [pc, #60]	(35e754 <_ZN7Widgets11Achievement18UpdateLocalizationEv+0x4c>)
  35e718:	68af      	ldr	r7, [r5, #8]
  35e71a:	58c6      	ldr	r6, [r0, r3]
  35e71c:	4c0e      	ldr	r4, [pc, #56]	(35e758 <_ZN7Widgets11Achievement18UpdateLocalizationEv+0x50>)
  35e71e:	1c30      	adds	r0, r6, #0
  35e720:	f008 f926 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e724:	490d      	ldr	r1, [pc, #52]	(35e75c <_ZN7Widgets11Achievement18UpdateLocalizationEv+0x54>)
  35e726:	447c      	add	r4, pc
  35e728:	1c02      	adds	r2, r0, #0
  35e72a:	1861      	adds	r1, r4, r1
  35e72c:	1c38      	adds	r0, r7, #0
  35e72e:	2301      	movs	r3, #1
  35e730:	f053 f952 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e734:	6969      	ldr	r1, [r5, #20]
  35e736:	1c30      	adds	r0, r6, #0
  35e738:	68af      	ldr	r7, [r5, #8]
  35e73a:	f008 f919 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e73e:	4908      	ldr	r1, [pc, #32]	(35e760 <_ZN7Widgets11Achievement18UpdateLocalizationEv+0x58>)
  35e740:	1c02      	adds	r2, r0, #0
  35e742:	2301      	movs	r3, #1
  35e744:	1c38      	adds	r0, r7, #0
  35e746:	1861      	adds	r1, r4, r1
  35e748:	f053 f946 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e74c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35e74e:	46c0      	nop			(mov r8, r8)
  35e750:	000179e0 	.word	0x000179e0
  35e754:	000030a9 	.word	0x000030a9
  35e758:	0031545e 	.word	0x0031545e
  35e75c:	fff501e0 	.word	0xfff501e0
  35e760:	fff50208 	.word	0xfff50208
