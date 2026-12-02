/* _ZN5Menus14OptionLanguageC2Ev
 * Menus::OptionLanguage::OptionLanguage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47971
 * Address: 0x0035d7f9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47971
 * Status: analysis listing
 */

0035d7f8 <_ZN5Menus14OptionLanguageC2Ev>:
  35d7f8:	b530      	push	{r4, r5, lr}
  35d7fa:	4c0b      	ldr	r4, [pc, #44]	(35d828 <_ZN5Menus14OptionLanguageC2Ev+0x30>)
  35d7fc:	490b      	ldr	r1, [pc, #44]	(35d82c <_ZN5Menus14OptionLanguageC2Ev+0x34>)
  35d7fe:	b083      	sub	sp, #12
  35d800:	447c      	add	r4, pc
  35d802:	1861      	adds	r1, r4, r1
  35d804:	1c05      	adds	r5, r0, #0
  35d806:	f7ff fe2d 	bl	35d464 <_ZN5Menus7OptionsC2EPKc>
  35d80a:	4b09      	ldr	r3, [pc, #36]	(35d830 <_ZN5Menus14OptionLanguageC2Ev+0x38>)
  35d80c:	1c28      	adds	r0, r5, #0
  35d80e:	a901      	add	r1, sp, #4
  35d810:	58e3      	ldr	r3, [r4, r3]
  35d812:	305c      	adds	r0, #92
  35d814:	2201      	movs	r2, #1
  35d816:	3308      	adds	r3, #8
  35d818:	602b      	str	r3, [r5, #0]
  35d81a:	2309      	movs	r3, #9
  35d81c:	9301      	str	r3, [sp, #4]
  35d81e:	f7ff fa75 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d822:	b003      	add	sp, #12
  35d824:	1c28      	adds	r0, r5, #0
  35d826:	bd30      	pop	{r4, r5, pc}
  35d828:	00316384 	.word	0x00316384
  35d82c:	fff4fdd4 	.word	0xfff4fdd4
  35d830:	000015c0 	.word	0x000015c0
