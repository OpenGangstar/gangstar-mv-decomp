/* _ZN5Menus12loadProgressEv
 * Menus::loadProgress()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58188
 * Address: 0x0035a4d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58188
 * Status: analysis listing
 */

0035a4d8 <_ZN5Menus12loadProgressEv>:
  35a4d8:	b510      	push	{r4, lr}
  35a4da:	4c0a      	ldr	r4, [pc, #40]	(35a504 <_ZN5Menus12loadProgressEv+0x2c>)
  35a4dc:	f7fb fcfe 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a4e0:	4909      	ldr	r1, [pc, #36]	(35a508 <_ZN5Menus12loadProgressEv+0x30>)
  35a4e2:	447c      	add	r4, pc
  35a4e4:	1861      	adds	r1, r4, r1
  35a4e6:	f7fa ff1d 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35a4ea:	f7fe fb31 	bl	358b50 <_ZNK5Menus8MainMenu12GameContinueEv>
  35a4ee:	1c04      	adds	r4, r0, #0
  35a4f0:	f773 fc32 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35a4f4:	2101      	movs	r1, #1
  35a4f6:	404c      	eors	r4, r1
  35a4f8:	0621      	lsls	r1, r4, #24
  35a4fa:	0e09      	lsrs	r1, r1, #24
  35a4fc:	f773 fe68 	bl	2ce1d0 <_ZN12StoryManager8gameLoadEb>
  35a500:	bd10      	pop	{r4, pc}
  35a502:	46c0      	nop			(mov r8, r8)
  35a504:	003196a2 	.word	0x003196a2
  35a508:	fff45298 	.word	0xfff45298
