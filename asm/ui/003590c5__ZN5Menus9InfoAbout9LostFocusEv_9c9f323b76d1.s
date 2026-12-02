/* _ZN5Menus9InfoAbout9LostFocusEv
 * Menus::InfoAbout::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48176
 * Address: 0x003590c5  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48176
 * Status: analysis listing
 */

003590c4 <_ZN5Menus9InfoAbout9LostFocusEv>:
  3590c4:	b510      	push	{r4, lr}
  3590c6:	f7fc ff09 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3590ca:	4c15      	ldr	r4, [pc, #84]	(359120 <_ZN5Menus9InfoAbout9LostFocusEv+0x5c>)
  3590cc:	f7fb fc50 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  3590d0:	4914      	ldr	r1, [pc, #80]	(359124 <_ZN5Menus9InfoAbout9LostFocusEv+0x60>)
  3590d2:	447c      	add	r4, pc
  3590d4:	2200      	movs	r2, #0
  3590d6:	1861      	adds	r1, r4, r1
  3590d8:	f058 fc2c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3590dc:	f7fc fefe 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3590e0:	23f6      	movs	r3, #246
  3590e2:	005b      	lsls	r3, r3, #1
  3590e4:	58c2      	ldr	r2, [r0, r3]
  3590e6:	2300      	movs	r3, #0
  3590e8:	2a12      	cmp	r2, #18
  3590ea:	dd03      	ble.n	3590f4 <_ZN5Menus9InfoAbout9LostFocusEv+0x30>
  3590ec:	23f4      	movs	r3, #244
  3590ee:	005b      	lsls	r3, r3, #1
  3590f0:	58c3      	ldr	r3, [r0, r3]
  3590f2:	6c9b      	ldr	r3, [r3, #72]
  3590f4:	1c18      	adds	r0, r3, #0
  3590f6:	2100      	movs	r1, #0
  3590f8:	f004 ff9a 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  3590fc:	f7fc feee 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359100:	23f6      	movs	r3, #246
  359102:	005b      	lsls	r3, r3, #1
  359104:	58c2      	ldr	r2, [r0, r3]
  359106:	2300      	movs	r3, #0
  359108:	2a0e      	cmp	r2, #14
  35910a:	dd03      	ble.n	359114 <_ZN5Menus9InfoAbout9LostFocusEv+0x50>
  35910c:	23f4      	movs	r3, #244
  35910e:	005b      	lsls	r3, r3, #1
  359110:	58c3      	ldr	r3, [r0, r3]
  359112:	6b9b      	ldr	r3, [r3, #56]
  359114:	1c18      	adds	r0, r3, #0
  359116:	2100      	movs	r1, #0
  359118:	f004 ff8a 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35911c:	bd10      	pop	{r4, pc}
  35911e:	46c0      	nop			(mov r8, r8)
  359120:	0031aab2 	.word	0x0031aab2
  359124:	fff452c0 	.word	0xfff452c0
