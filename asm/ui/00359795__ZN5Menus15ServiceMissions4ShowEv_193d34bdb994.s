/* _ZN5Menus15ServiceMissions4ShowEv
 * Menus::ServiceMissions::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66181
 * Address: 0x00359795  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66181
 * Status: analysis listing
 */

00359794 <_ZN5Menus15ServiceMissions4ShowEv>:
  359794:	b570      	push	{r4, r5, r6, lr}
  359796:	1c05      	adds	r5, r0, #0
  359798:	f7fc fba0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35979c:	23f6      	movs	r3, #246
  35979e:	005b      	lsls	r3, r3, #1
  3597a0:	58c3      	ldr	r3, [r0, r3]
  3597a2:	2400      	movs	r4, #0
  3597a4:	2b12      	cmp	r3, #18
  3597a6:	dd03      	ble.n	3597b0 <_ZN5Menus15ServiceMissions4ShowEv+0x1c>
  3597a8:	23f4      	movs	r3, #244
  3597aa:	005b      	lsls	r3, r3, #1
  3597ac:	58c3      	ldr	r3, [r0, r3]
  3597ae:	6c9c      	ldr	r4, [r3, #72]
  3597b0:	1c29      	adds	r1, r5, #0
  3597b2:	1c20      	adds	r0, r4, #0
  3597b4:	f004 fc3c 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  3597b8:	1c20      	adds	r0, r4, #0
  3597ba:	f004 fc83 	bl	35e0c4 <_ZN7Widgets6Arrows16ResetCurrentPageEv>
  3597be:	1c20      	adds	r0, r4, #0
  3597c0:	f004 fc46 	bl	35e050 <_ZN10MenuWidget11GetListenerEv>
  3597c4:	6803      	ldr	r3, [r0, #0]
  3597c6:	1c21      	adds	r1, r4, #0
  3597c8:	2201      	movs	r2, #1
  3597ca:	6bdb      	ldr	r3, [r3, #60]
  3597cc:	4798      	blx	r3
  3597ce:	bd70      	pop	{r4, r5, r6, pc}
