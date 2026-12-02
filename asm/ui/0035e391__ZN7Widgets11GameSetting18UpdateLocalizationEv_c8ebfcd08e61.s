/* _ZN7Widgets11GameSetting18UpdateLocalizationEv
 * Widgets::GameSetting::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69727
 * Address: 0x0035e391  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69727
 * Status: analysis listing
 */

0035e390 <_ZN7Widgets11GameSetting18UpdateLocalizationEv>:
  35e390:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35e392:	1c05      	adds	r5, r0, #0
  35e394:	f724 f838 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e398:	4c10      	ldr	r4, [pc, #64]	(35e3dc <_ZN7Widgets11GameSetting18UpdateLocalizationEv+0x4c>)
  35e39a:	4b11      	ldr	r3, [pc, #68]	(35e3e0 <_ZN7Widgets11GameSetting18UpdateLocalizationEv+0x50>)
  35e39c:	6969      	ldr	r1, [r5, #20]
  35e39e:	447c      	add	r4, pc
  35e3a0:	58c6      	ldr	r6, [r0, r3]
  35e3a2:	1c4b      	adds	r3, r1, #1
  35e3a4:	d00a      	beq.n	35e3bc <_ZN7Widgets11GameSetting18UpdateLocalizationEv+0x2c>
  35e3a6:	1c30      	adds	r0, r6, #0
  35e3a8:	68af      	ldr	r7, [r5, #8]
  35e3aa:	f008 fae1 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e3ae:	490d      	ldr	r1, [pc, #52]	(35e3e4 <_ZN7Widgets11GameSetting18UpdateLocalizationEv+0x54>)
  35e3b0:	1c02      	adds	r2, r0, #0
  35e3b2:	2301      	movs	r3, #1
  35e3b4:	1861      	adds	r1, r4, r1
  35e3b6:	1c38      	adds	r0, r7, #0
  35e3b8:	f053 fb0e 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e3bc:	69a9      	ldr	r1, [r5, #24]
  35e3be:	1c4b      	adds	r3, r1, #1
  35e3c0:	d00a      	beq.n	35e3d8 <_ZN7Widgets11GameSetting18UpdateLocalizationEv+0x48>
  35e3c2:	1c30      	adds	r0, r6, #0
  35e3c4:	68ad      	ldr	r5, [r5, #8]
  35e3c6:	f008 fad3 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e3ca:	4907      	ldr	r1, [pc, #28]	(35e3e8 <_ZN7Widgets11GameSetting18UpdateLocalizationEv+0x58>)
  35e3cc:	1c02      	adds	r2, r0, #0
  35e3ce:	2301      	movs	r3, #1
  35e3d0:	1861      	adds	r1, r4, r1
  35e3d2:	1c28      	adds	r0, r5, #0
  35e3d4:	f053 fb00 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e3d8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35e3da:	46c0      	nop			(mov r8, r8)
  35e3dc:	003157e6 	.word	0x003157e6
  35e3e0:	000179e0 	.word	0x000179e0
  35e3e4:	fff50080 	.word	0xfff50080
  35e3e8:	fff5009c 	.word	0xfff5009c
