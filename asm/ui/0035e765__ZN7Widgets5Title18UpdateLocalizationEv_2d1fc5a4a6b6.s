/* _ZN7Widgets5Title18UpdateLocalizationEv
 * Widgets::Title::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48144
 * Address: 0x0035e765  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48144
 * Status: analysis listing
 */

0035e764 <_ZN7Widgets5Title18UpdateLocalizationEv>:
  35e764:	b570      	push	{r4, r5, r6, lr}
  35e766:	1c05      	adds	r5, r0, #0
  35e768:	4c0b      	ldr	r4, [pc, #44]	(35e798 <_ZN7Widgets5Title18UpdateLocalizationEv+0x34>)
  35e76a:	f7ff fc5f 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  35e76e:	696b      	ldr	r3, [r5, #20]
  35e770:	447c      	add	r4, pc
  35e772:	3301      	adds	r3, #1
  35e774:	d00e      	beq.n	35e794 <_ZN7Widgets5Title18UpdateLocalizationEv+0x30>
  35e776:	f723 fe47 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e77a:	4b08      	ldr	r3, [pc, #32]	(35e79c <_ZN7Widgets5Title18UpdateLocalizationEv+0x38>)
  35e77c:	6969      	ldr	r1, [r5, #20]
  35e77e:	68ae      	ldr	r6, [r5, #8]
  35e780:	58c0      	ldr	r0, [r0, r3]
  35e782:	f008 f8f5 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e786:	4906      	ldr	r1, [pc, #24]	(35e7a0 <_ZN7Widgets5Title18UpdateLocalizationEv+0x3c>)
  35e788:	1c02      	adds	r2, r0, #0
  35e78a:	2301      	movs	r3, #1
  35e78c:	1861      	adds	r1, r4, r1
  35e78e:	1c30      	adds	r0, r6, #0
  35e790:	f053 f922 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e794:	bd70      	pop	{r4, r5, r6, pc}
  35e796:	46c0      	nop			(mov r8, r8)
  35e798:	00315414 	.word	0x00315414
  35e79c:	000179e0 	.word	0x000179e0
  35e7a0:	fff50228 	.word	0xfff50228
