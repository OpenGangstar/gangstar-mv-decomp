/* _ZN7Widgets4Help18UpdateLocalizationEv
 * Widgets::Help::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54110
 * Address: 0x0035e355  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54110
 * Status: analysis listing
 */

0035e354 <_ZN7Widgets4Help18UpdateLocalizationEv>:
  35e354:	b570      	push	{r4, r5, r6, lr}
  35e356:	4c0b      	ldr	r4, [pc, #44]	(35e384 <_ZN7Widgets4Help18UpdateLocalizationEv+0x30>)
  35e358:	6943      	ldr	r3, [r0, #20]
  35e35a:	1c05      	adds	r5, r0, #0
  35e35c:	447c      	add	r4, pc
  35e35e:	3301      	adds	r3, #1
  35e360:	d00e      	beq.n	35e380 <_ZN7Widgets4Help18UpdateLocalizationEv+0x2c>
  35e362:	f724 f851 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e366:	4b08      	ldr	r3, [pc, #32]	(35e388 <_ZN7Widgets4Help18UpdateLocalizationEv+0x34>)
  35e368:	6969      	ldr	r1, [r5, #20]
  35e36a:	68ae      	ldr	r6, [r5, #8]
  35e36c:	58c0      	ldr	r0, [r0, r3]
  35e36e:	f008 faff 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e372:	4906      	ldr	r1, [pc, #24]	(35e38c <_ZN7Widgets4Help18UpdateLocalizationEv+0x38>)
  35e374:	1c02      	adds	r2, r0, #0
  35e376:	2301      	movs	r3, #1
  35e378:	1861      	adds	r1, r4, r1
  35e37a:	1c30      	adds	r0, r6, #0
  35e37c:	f053 fb2c 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e380:	bd70      	pop	{r4, r5, r6, pc}
  35e382:	46c0      	nop			(mov r8, r8)
  35e384:	00315828 	.word	0x00315828
  35e388:	000179e0 	.word	0x000179e0
  35e38c:	fff50070 	.word	0xfff50070
