/* _ZN5Menus8Services8GotFocusEv
 * Menus::Services::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52238
 * Address: 0x0035abc1  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52238
 * Status: analysis listing
 */

0035abc0 <_ZN5Menus8Services8GotFocusEv>:
  35abc0:	b570      	push	{r4, r5, r6, lr}
  35abc2:	f7ff fd8d 	bl	35a6e0 <_ZN5Menus10InGameMenu8GotFocusEv>
  35abc6:	f7fb f989 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35abca:	23f6      	movs	r3, #246
  35abcc:	005b      	lsls	r3, r3, #1
  35abce:	4d1f      	ldr	r5, [pc, #124]	(35ac4c <_ZN5Menus8Services8GotFocusEv+0x8c>)
  35abd0:	58c3      	ldr	r3, [r0, r3]
  35abd2:	1c06      	adds	r6, r0, #0
  35abd4:	447d      	add	r5, pc
  35abd6:	2400      	movs	r4, #0
  35abd8:	2b01      	cmp	r3, #1
  35abda:	dd03      	ble.n	35abe4 <_ZN5Menus8Services8GotFocusEv+0x24>
  35abdc:	23f4      	movs	r3, #244
  35abde:	005b      	lsls	r3, r3, #1
  35abe0:	58c3      	ldr	r3, [r0, r3]
  35abe2:	685c      	ldr	r4, [r3, #4]
  35abe4:	1c20      	adds	r0, r4, #0
  35abe6:	2100      	movs	r1, #0
  35abe8:	4a19      	ldr	r2, [pc, #100]	(35ac50 <_ZN5Menus8Services8GotFocusEv+0x90>)
  35abea:	2301      	movs	r3, #1
  35abec:	f004 f81a 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35abf0:	1c20      	adds	r0, r4, #0
  35abf2:	2101      	movs	r1, #1
  35abf4:	4a17      	ldr	r2, [pc, #92]	(35ac54 <_ZN5Menus8Services8GotFocusEv+0x94>)
  35abf6:	2301      	movs	r3, #1
  35abf8:	f004 f814 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35abfc:	1c20      	adds	r0, r4, #0
  35abfe:	2102      	movs	r1, #2
  35ac00:	4a15      	ldr	r2, [pc, #84]	(35ac58 <_ZN5Menus8Services8GotFocusEv+0x98>)
  35ac02:	2301      	movs	r3, #1
  35ac04:	f004 f80e 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35ac08:	2301      	movs	r3, #1
  35ac0a:	4a14      	ldr	r2, [pc, #80]	(35ac5c <_ZN5Menus8Services8GotFocusEv+0x9c>)
  35ac0c:	1c20      	adds	r0, r4, #0
  35ac0e:	2103      	movs	r1, #3
  35ac10:	f004 f808 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35ac14:	1c20      	adds	r0, r4, #0
  35ac16:	4912      	ldr	r1, [pc, #72]	(35ac60 <_ZN5Menus8Services8GotFocusEv+0xa0>)
  35ac18:	f003 fa4c 	bl	35e0b4 <_ZN7Widgets6IGMenu12SetTitleTextEi>
  35ac1c:	1c20      	adds	r0, r4, #0
  35ac1e:	4911      	ldr	r1, [pc, #68]	(35ac64 <_ZN5Menus8Services8GotFocusEv+0xa4>)
  35ac20:	f003 fa4a 	bl	35e0b8 <_ZN7Widgets6IGMenu17SetBackButtonTextEi>
  35ac24:	4910      	ldr	r1, [pc, #64]	(35ac68 <_ZN5Menus8Services8GotFocusEv+0xa8>)
  35ac26:	1c20      	adds	r0, r4, #0
  35ac28:	1869      	adds	r1, r5, r1
  35ac2a:	f005 fbf7 	bl	36041c <_ZN7Widgets6IGMenu9GoToFrameEPKc>
  35ac2e:	23f6      	movs	r3, #246
  35ac30:	005b      	lsls	r3, r3, #1
  35ac32:	58f3      	ldr	r3, [r6, r3]
  35ac34:	2000      	movs	r0, #0
  35ac36:	2b1d      	cmp	r3, #29
  35ac38:	dd03      	ble.n	35ac42 <_ZN5Menus8Services8GotFocusEv+0x82>
  35ac3a:	23f4      	movs	r3, #244
  35ac3c:	005b      	lsls	r3, r3, #1
  35ac3e:	58f3      	ldr	r3, [r6, r3]
  35ac40:	6f58      	ldr	r0, [r3, #116]
  35ac42:	2100      	movs	r1, #0
  35ac44:	f007 faae 	bl	3621a4 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE>
  35ac48:	bd70      	pop	{r4, r5, r6, pc}
  35ac4a:	46c0      	nop			(mov r8, r8)
  35ac4c:	00318fb0 	.word	0x00318fb0
  35ac50:	00001042 	.word	0x00001042
  35ac54:	0000103e 	.word	0x0000103e
  35ac58:	0000103f 	.word	0x0000103f
  35ac5c:	00001041 	.word	0x00001041
  35ac60:	0000103a 	.word	0x0000103a
  35ac64:	0000102c 	.word	0x0000102c
  35ac68:	fff4fe1c 	.word	0xfff4fe1c
