/* _ZN7Widgets9Objective18UpdateLocalizationEv
 * Widgets::Objective::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64247
 * Address: 0x0035e865  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64247
 * Status: analysis listing
 */

0035e864 <_ZN7Widgets9Objective18UpdateLocalizationEv>:
  35e864:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35e866:	1c05      	adds	r5, r0, #0
  35e868:	f7ff fbe0 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  35e86c:	f7f7 fb36 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35e870:	f723 fdca 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e874:	4c0f      	ldr	r4, [pc, #60]	(35e8b4 <_ZN7Widgets9Objective18UpdateLocalizationEv+0x50>)
  35e876:	4b10      	ldr	r3, [pc, #64]	(35e8b8 <_ZN7Widgets9Objective18UpdateLocalizationEv+0x54>)
  35e878:	6969      	ldr	r1, [r5, #20]
  35e87a:	447c      	add	r4, pc
  35e87c:	58c6      	ldr	r6, [r0, r3]
  35e87e:	1c4b      	adds	r3, r1, #1
  35e880:	d00a      	beq.n	35e898 <_ZN7Widgets9Objective18UpdateLocalizationEv+0x34>
  35e882:	1c30      	adds	r0, r6, #0
  35e884:	68af      	ldr	r7, [r5, #8]
  35e886:	f008 f873 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e88a:	490c      	ldr	r1, [pc, #48]	(35e8bc <_ZN7Widgets9Objective18UpdateLocalizationEv+0x58>)
  35e88c:	1c02      	adds	r2, r0, #0
  35e88e:	2301      	movs	r3, #1
  35e890:	1861      	adds	r1, r4, r1
  35e892:	1c38      	adds	r0, r7, #0
  35e894:	f053 f8a0 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e898:	1c30      	adds	r0, r6, #0
  35e89a:	4909      	ldr	r1, [pc, #36]	(35e8c0 <_ZN7Widgets9Objective18UpdateLocalizationEv+0x5c>)
  35e89c:	68ad      	ldr	r5, [r5, #8]
  35e89e:	f008 f867 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e8a2:	4908      	ldr	r1, [pc, #32]	(35e8c4 <_ZN7Widgets9Objective18UpdateLocalizationEv+0x60>)
  35e8a4:	1c02      	adds	r2, r0, #0
  35e8a6:	2301      	movs	r3, #1
  35e8a8:	1c28      	adds	r0, r5, #0
  35e8aa:	1861      	adds	r1, r4, r1
  35e8ac:	f053 f894 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e8b0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35e8b2:	46c0      	nop			(mov r8, r8)
  35e8b4:	0031530a 	.word	0x0031530a
  35e8b8:	000179e0 	.word	0x000179e0
  35e8bc:	fff50278 	.word	0xfff50278
  35e8c0:	0000103d 	.word	0x0000103d
  35e8c4:	fff50290 	.word	0xfff50290
