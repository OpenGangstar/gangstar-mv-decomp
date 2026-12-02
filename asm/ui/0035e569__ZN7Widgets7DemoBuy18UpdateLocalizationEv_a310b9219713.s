/* _ZN7Widgets7DemoBuy18UpdateLocalizationEv
 * Widgets::DemoBuy::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63066
 * Address: 0x0035e569  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63066
 * Status: analysis listing
 */

0035e568 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv>:
  35e568:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35e56a:	1c05      	adds	r5, r0, #0
  35e56c:	f7ff fd5e 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  35e570:	f723 ff4a 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e574:	4b1a      	ldr	r3, [pc, #104]	(35e5e0 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x78>)
  35e576:	491b      	ldr	r1, [pc, #108]	(35e5e4 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x7c>)
  35e578:	68af      	ldr	r7, [r5, #8]
  35e57a:	58c6      	ldr	r6, [r0, r3]
  35e57c:	4c1a      	ldr	r4, [pc, #104]	(35e5e8 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x80>)
  35e57e:	1c30      	adds	r0, r6, #0
  35e580:	f008 f9f6 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e584:	4919      	ldr	r1, [pc, #100]	(35e5ec <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x84>)
  35e586:	447c      	add	r4, pc
  35e588:	1c02      	adds	r2, r0, #0
  35e58a:	1861      	adds	r1, r4, r1
  35e58c:	1c38      	adds	r0, r7, #0
  35e58e:	2301      	movs	r3, #1
  35e590:	f053 fa22 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e594:	1c30      	adds	r0, r6, #0
  35e596:	4916      	ldr	r1, [pc, #88]	(35e5f0 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x88>)
  35e598:	68af      	ldr	r7, [r5, #8]
  35e59a:	f008 f9e9 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e59e:	4915      	ldr	r1, [pc, #84]	(35e5f4 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x8c>)
  35e5a0:	1c02      	adds	r2, r0, #0
  35e5a2:	2301      	movs	r3, #1
  35e5a4:	1861      	adds	r1, r4, r1
  35e5a6:	1c38      	adds	r0, r7, #0
  35e5a8:	f053 fa16 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e5ac:	1c30      	adds	r0, r6, #0
  35e5ae:	4912      	ldr	r1, [pc, #72]	(35e5f8 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x90>)
  35e5b0:	68af      	ldr	r7, [r5, #8]
  35e5b2:	f008 f9dd 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e5b6:	4911      	ldr	r1, [pc, #68]	(35e5fc <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x94>)
  35e5b8:	1c02      	adds	r2, r0, #0
  35e5ba:	2301      	movs	r3, #1
  35e5bc:	1c38      	adds	r0, r7, #0
  35e5be:	1861      	adds	r1, r4, r1
  35e5c0:	f053 fa0a 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e5c4:	1c30      	adds	r0, r6, #0
  35e5c6:	490e      	ldr	r1, [pc, #56]	(35e600 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x98>)
  35e5c8:	68ad      	ldr	r5, [r5, #8]
  35e5ca:	f008 f9d1 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e5ce:	490d      	ldr	r1, [pc, #52]	(35e604 <_ZN7Widgets7DemoBuy18UpdateLocalizationEv+0x9c>)
  35e5d0:	1c02      	adds	r2, r0, #0
  35e5d2:	2301      	movs	r3, #1
  35e5d4:	1c28      	adds	r0, r5, #0
  35e5d6:	1861      	adds	r1, r4, r1
  35e5d8:	f053 f9fe 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e5dc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35e5de:	46c0      	nop			(mov r8, r8)
  35e5e0:	000179e0 	.word	0x000179e0
  35e5e4:	00001089 	.word	0x00001089
  35e5e8:	003155fe 	.word	0x003155fe
  35e5ec:	fff50148 	.word	0xfff50148
  35e5f0:	0000102c 	.word	0x0000102c
  35e5f4:	fff50160 	.word	0xfff50160
  35e5f8:	0000108b 	.word	0x0000108b
  35e5fc:	fff50178 	.word	0xfff50178
  35e600:	0000108c 	.word	0x0000108c
  35e604:	fff50194 	.word	0xfff50194
