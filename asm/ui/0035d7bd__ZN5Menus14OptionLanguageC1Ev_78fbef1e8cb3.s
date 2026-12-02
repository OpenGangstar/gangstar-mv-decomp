/* _ZN5Menus14OptionLanguageC1Ev
 * Menus::OptionLanguage::OptionLanguage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72203
 * Address: 0x0035d7bd  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72203
 * Status: analysis listing
 */

0035d7bc <_ZN5Menus14OptionLanguageC1Ev>:
  35d7bc:	b530      	push	{r4, r5, lr}
  35d7be:	4c0b      	ldr	r4, [pc, #44]	(35d7ec <_ZN5Menus14OptionLanguageC1Ev+0x30>)
  35d7c0:	490b      	ldr	r1, [pc, #44]	(35d7f0 <_ZN5Menus14OptionLanguageC1Ev+0x34>)
  35d7c2:	b083      	sub	sp, #12
  35d7c4:	447c      	add	r4, pc
  35d7c6:	1861      	adds	r1, r4, r1
  35d7c8:	1c05      	adds	r5, r0, #0
  35d7ca:	f7ff fe4b 	bl	35d464 <_ZN5Menus7OptionsC2EPKc>
  35d7ce:	4b09      	ldr	r3, [pc, #36]	(35d7f4 <_ZN5Menus14OptionLanguageC1Ev+0x38>)
  35d7d0:	1c28      	adds	r0, r5, #0
  35d7d2:	a901      	add	r1, sp, #4
  35d7d4:	58e3      	ldr	r3, [r4, r3]
  35d7d6:	305c      	adds	r0, #92
  35d7d8:	2201      	movs	r2, #1
  35d7da:	3308      	adds	r3, #8
  35d7dc:	602b      	str	r3, [r5, #0]
  35d7de:	2309      	movs	r3, #9
  35d7e0:	9301      	str	r3, [sp, #4]
  35d7e2:	f7ff fa93 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d7e6:	b003      	add	sp, #12
  35d7e8:	1c28      	adds	r0, r5, #0
  35d7ea:	bd30      	pop	{r4, r5, pc}
  35d7ec:	003163c0 	.word	0x003163c0
  35d7f0:	fff4fdd4 	.word	0xfff4fdd4
  35d7f4:	000015c0 	.word	0x000015c0
