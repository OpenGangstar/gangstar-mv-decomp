/* _ZN5Menus8InfoHelp8GotFocusEv
 * Menus::InfoHelp::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51222
 * Address: 0x0035a929  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51222
 * Status: analysis listing
 */

0035a928 <_ZN5Menus8InfoHelp8GotFocusEv>:
  35a928:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35a92a:	1c06      	adds	r6, r0, #0
  35a92c:	f7ff ff02 	bl	35a734 <_ZN5Menus5Infos8GotFocusEv>
  35a930:	f7fb fad4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a934:	23f6      	movs	r3, #246
  35a936:	005b      	lsls	r3, r3, #1
  35a938:	4c15      	ldr	r4, [pc, #84]	(35a990 <_ZN5Menus8InfoHelp8GotFocusEv+0x68>)
  35a93a:	58c3      	ldr	r3, [r0, r3]
  35a93c:	1c05      	adds	r5, r0, #0
  35a93e:	447c      	add	r4, pc
  35a940:	2700      	movs	r7, #0
  35a942:	2b12      	cmp	r3, #18
  35a944:	dd03      	ble.n	35a94e <_ZN5Menus8InfoHelp8GotFocusEv+0x26>
  35a946:	23f4      	movs	r3, #244
  35a948:	005b      	lsls	r3, r3, #1
  35a94a:	58c3      	ldr	r3, [r0, r3]
  35a94c:	6c9f      	ldr	r7, [r3, #72]
  35a94e:	1c38      	adds	r0, r7, #0
  35a950:	1c31      	adds	r1, r6, #0
  35a952:	f003 fb6d 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35a956:	4b0f      	ldr	r3, [pc, #60]	(35a994 <_ZN5Menus8InfoHelp8GotFocusEv+0x6c>)
  35a958:	1c38      	adds	r0, r7, #0
  35a95a:	18e4      	adds	r4, r4, r3
  35a95c:	2370      	movs	r3, #112
  35a95e:	5cf2      	ldrb	r2, [r6, r3]
  35a960:	2301      	movs	r3, #1
  35a962:	6a61      	ldr	r1, [r4, #36]
  35a964:	4053      	eors	r3, r2
  35a966:	061b      	lsls	r3, r3, #24
  35a968:	0e1b      	lsrs	r3, r3, #24
  35a96a:	2200      	movs	r2, #0
  35a96c:	f003 fbae 	bl	35e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>
  35a970:	23f6      	movs	r3, #246
  35a972:	005b      	lsls	r3, r3, #1
  35a974:	58eb      	ldr	r3, [r5, r3]
  35a976:	2000      	movs	r0, #0
  35a978:	2b01      	cmp	r3, #1
  35a97a:	dd03      	ble.n	35a984 <_ZN5Menus8InfoHelp8GotFocusEv+0x5c>
  35a97c:	23f4      	movs	r3, #244
  35a97e:	005b      	lsls	r3, r3, #1
  35a980:	58eb      	ldr	r3, [r5, r3]
  35a982:	6858      	ldr	r0, [r3, #4]
  35a984:	2102      	movs	r1, #2
  35a986:	2201      	movs	r2, #1
  35a988:	f007 faac 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35a98c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35a98e:	46c0      	nop			(mov r8, r8)
  35a990:	00319246 	.word	0x00319246
  35a994:	00434e84 	.word	0x00434e84
