/* _ZN5Menus10InGameMenu8GotFocusEv
 * Menus::InGameMenu::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62849
 * Address: 0x0035a6e1  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62849
 * Status: analysis listing
 */

0035a6e0 <_ZN5Menus10InGameMenu8GotFocusEv>:
  35a6e0:	b570      	push	{r4, r5, r6, lr}
  35a6e2:	1c05      	adds	r5, r0, #0
  35a6e4:	f7ff ff12 	bl	35a50c <_ZN9MenuState8GotFocusEv>
  35a6e8:	f7fb fbf8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a6ec:	23f6      	movs	r3, #246
  35a6ee:	005b      	lsls	r3, r3, #1
  35a6f0:	4c0d      	ldr	r4, [pc, #52]	(35a728 <_ZN5Menus10InGameMenu8GotFocusEv+0x48>)
  35a6f2:	58c2      	ldr	r2, [r0, r3]
  35a6f4:	2300      	movs	r3, #0
  35a6f6:	447c      	add	r4, pc
  35a6f8:	2a01      	cmp	r2, #1
  35a6fa:	dd03      	ble.n	35a704 <_ZN5Menus10InGameMenu8GotFocusEv+0x24>
  35a6fc:	23f4      	movs	r3, #244
  35a6fe:	005b      	lsls	r3, r3, #1
  35a700:	58c3      	ldr	r3, [r0, r3]
  35a702:	685b      	ldr	r3, [r3, #4]
  35a704:	1c18      	adds	r0, r3, #0
  35a706:	1c29      	adds	r1, r5, #0
  35a708:	f003 fc92 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35a70c:	4b07      	ldr	r3, [pc, #28]	(35a72c <_ZN5Menus10InGameMenu8GotFocusEv+0x4c>)
  35a70e:	58e3      	ldr	r3, [r4, r3]
  35a710:	781b      	ldrb	r3, [r3, #0]
  35a712:	2b00      	cmp	r3, #0
  35a714:	d103      	bne.n	35a71e <_ZN5Menus10InGameMenu8GotFocusEv+0x3e>
  35a716:	4b06      	ldr	r3, [pc, #24]	(35a730 <_ZN5Menus10InGameMenu8GotFocusEv+0x50>)
  35a718:	2201      	movs	r2, #1
  35a71a:	58e3      	ldr	r3, [r4, r3]
  35a71c:	771a      	strb	r2, [r3, #28]
  35a71e:	2000      	movs	r0, #0
  35a720:	f058 f84e 	bl	3b27c0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE>
  35a724:	bd70      	pop	{r4, r5, r6, pc}
  35a726:	46c0      	nop			(mov r8, r8)
  35a728:	0031948e 	.word	0x0031948e
  35a72c:	00003344 	.word	0x00003344
  35a730:	000005c4 	.word	0x000005c4
