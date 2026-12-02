/* _ZN5Menus8MainMenu8GotFocusEv
 * Menus::MainMenu::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54948
 * Address: 0x0035a619  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54948
 * Status: analysis listing
 */

0035a618 <_ZN5Menus8MainMenu8GotFocusEv>:
  35a618:	b570      	push	{r4, r5, r6, lr}
  35a61a:	b082      	sub	sp, #8
  35a61c:	1c06      	adds	r6, r0, #0
  35a61e:	f7ff ff75 	bl	35a50c <_ZN9MenuState8GotFocusEv>
  35a622:	f7fb fc5b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a626:	23f6      	movs	r3, #246
  35a628:	005b      	lsls	r3, r3, #1
  35a62a:	4d1b      	ldr	r5, [pc, #108]	(35a698 <_ZN5Menus8MainMenu8GotFocusEv+0x80>)
  35a62c:	58c3      	ldr	r3, [r0, r3]
  35a62e:	2400      	movs	r4, #0
  35a630:	447d      	add	r5, pc
  35a632:	2b00      	cmp	r3, #0
  35a634:	dd03      	ble.n	35a63e <_ZN5Menus8MainMenu8GotFocusEv+0x26>
  35a636:	23f4      	movs	r3, #244
  35a638:	005b      	lsls	r3, r3, #1
  35a63a:	58c3      	ldr	r3, [r0, r3]
  35a63c:	681c      	ldr	r4, [r3, #0]
  35a63e:	1c31      	adds	r1, r6, #0
  35a640:	1c20      	adds	r0, r4, #0
  35a642:	f003 fcf5 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35a646:	f771 f841 	bl	2cb6cc <_ZN8SaveGame6ExistsEv>
  35a64a:	2601      	movs	r6, #1
  35a64c:	1c03      	adds	r3, r0, #0
  35a64e:	2100      	movs	r1, #0
  35a650:	1c20      	adds	r0, r4, #0
  35a652:	4a12      	ldr	r2, [pc, #72]	(35a69c <_ZN5Menus8MainMenu8GotFocusEv+0x84>)
  35a654:	9600      	str	r6, [sp, #0]
  35a656:	f004 fb15 	bl	35ec84 <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb>
  35a65a:	1c20      	adds	r0, r4, #0
  35a65c:	2101      	movs	r1, #1
  35a65e:	4a10      	ldr	r2, [pc, #64]	(35a6a0 <_ZN5Menus8MainMenu8GotFocusEv+0x88>)
  35a660:	2301      	movs	r3, #1
  35a662:	9600      	str	r6, [sp, #0]
  35a664:	f004 fb0e 	bl	35ec84 <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb>
  35a668:	1c20      	adds	r0, r4, #0
  35a66a:	2102      	movs	r1, #2
  35a66c:	4a0d      	ldr	r2, [pc, #52]	(35a6a4 <_ZN5Menus8MainMenu8GotFocusEv+0x8c>)
  35a66e:	2301      	movs	r3, #1
  35a670:	9600      	str	r6, [sp, #0]
  35a672:	f004 fb07 	bl	35ec84 <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb>
  35a676:	1c20      	adds	r0, r4, #0
  35a678:	2103      	movs	r1, #3
  35a67a:	4a0b      	ldr	r2, [pc, #44]	(35a6a8 <_ZN5Menus8MainMenu8GotFocusEv+0x90>)
  35a67c:	2301      	movs	r3, #1
  35a67e:	9600      	str	r6, [sp, #0]
  35a680:	f004 fb00 	bl	35ec84 <_ZN7Widgets8MainMenu13SetButtonInfoENS0_7eButtonEibb>
  35a684:	4b09      	ldr	r3, [pc, #36]	(35a6ac <_ZN5Menus8MainMenu8GotFocusEv+0x94>)
  35a686:	2200      	movs	r2, #0
  35a688:	2000      	movs	r0, #0
  35a68a:	58eb      	ldr	r3, [r5, r3]
  35a68c:	771a      	strb	r2, [r3, #28]
  35a68e:	f058 f897 	bl	3b27c0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE>
  35a692:	b002      	add	sp, #8
  35a694:	bd70      	pop	{r4, r5, r6, pc}
  35a696:	46c0      	nop			(mov r8, r8)
  35a698:	00319554 	.word	0x00319554
  35a69c:	0000102a 	.word	0x0000102a
  35a6a0:	00001026 	.word	0x00001026
  35a6a4:	00001033 	.word	0x00001033
  35a6a8:	00001034 	.word	0x00001034
  35a6ac:	000005c4 	.word	0x000005c4
