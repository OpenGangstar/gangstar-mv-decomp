/* _ZN5Menus13OptionVolumesC2Ev
 * Menus::OptionVolumes::OptionVolumes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71634
 * Address: 0x0035d8f1  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71634
 * Status: analysis listing
 */

0035d8f0 <_ZN5Menus13OptionVolumesC2Ev>:
  35d8f0:	b530      	push	{r4, r5, lr}
  35d8f2:	4d0d      	ldr	r5, [pc, #52]	(35d928 <_ZN5Menus13OptionVolumesC2Ev+0x38>)
  35d8f4:	490d      	ldr	r1, [pc, #52]	(35d92c <_ZN5Menus13OptionVolumesC2Ev+0x3c>)
  35d8f6:	b083      	sub	sp, #12
  35d8f8:	447d      	add	r5, pc
  35d8fa:	1869      	adds	r1, r5, r1
  35d8fc:	1c04      	adds	r4, r0, #0
  35d8fe:	f7ff fdb1 	bl	35d464 <_ZN5Menus7OptionsC2EPKc>
  35d902:	4b0b      	ldr	r3, [pc, #44]	(35d930 <_ZN5Menus13OptionVolumesC2Ev+0x40>)
  35d904:	1c20      	adds	r0, r4, #0
  35d906:	a901      	add	r1, sp, #4
  35d908:	58eb      	ldr	r3, [r5, r3]
  35d90a:	305c      	adds	r0, #92
  35d90c:	2201      	movs	r2, #1
  35d90e:	3308      	adds	r3, #8
  35d910:	6023      	str	r3, [r4, #0]
  35d912:	2302      	movs	r3, #2
  35d914:	425b      	negs	r3, r3
  35d916:	6723      	str	r3, [r4, #112]
  35d918:	2307      	movs	r3, #7
  35d91a:	9301      	str	r3, [sp, #4]
  35d91c:	f7ff f9f6 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d920:	b003      	add	sp, #12
  35d922:	1c20      	adds	r0, r4, #0
  35d924:	bd30      	pop	{r4, r5, pc}
  35d926:	46c0      	nop			(mov r8, r8)
  35d928:	0031628c 	.word	0x0031628c
  35d92c:	fff43b30 	.word	0xfff43b30
  35d930:	00001320 	.word	0x00001320
