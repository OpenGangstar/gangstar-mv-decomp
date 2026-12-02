/* _ZN5Menus7Options6NotifyEPK10MenuWidgeti
 * Menus::Options::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60869
 * Address: 0x003598f1  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60869
 * Status: analysis listing
 */

003598f0 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti>:
  3598f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3598f2:	4c23      	ldr	r4, [pc, #140]	(359980 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x90>)
  3598f4:	b083      	sub	sp, #12
  3598f6:	1c0d      	adds	r5, r1, #0
  3598f8:	447c      	add	r4, pc
  3598fa:	1c16      	adds	r6, r2, #0
  3598fc:	f7ff ff7a 	bl	3597f4 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti>
  359900:	2800      	cmp	r0, #0
  359902:	d002      	beq.n	35990a <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x1a>
  359904:	2001      	movs	r0, #1
  359906:	b003      	add	sp, #12
  359908:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35990a:	f7fc fae7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35990e:	23f6      	movs	r3, #246
  359910:	005b      	lsls	r3, r3, #1
  359912:	58c2      	ldr	r2, [r0, r3]
  359914:	1c07      	adds	r7, r0, #0
  359916:	2300      	movs	r3, #0
  359918:	2a01      	cmp	r2, #1
  35991a:	dd03      	ble.n	359924 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x34>
  35991c:	23f4      	movs	r3, #244
  35991e:	005b      	lsls	r3, r3, #1
  359920:	58c3      	ldr	r3, [r0, r3]
  359922:	685b      	ldr	r3, [r3, #4]
  359924:	429d      	cmp	r5, r3
  359926:	d001      	beq.n	35992c <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x3c>
  359928:	2000      	movs	r0, #0
  35992a:	e7ec      	b.n	359906 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x16>
  35992c:	2e02      	cmp	r6, #2
  35992e:	d1fb      	bne.n	359928 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x38>
  359930:	4b14      	ldr	r3, [pc, #80]	(359984 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x94>)
  359932:	58e3      	ldr	r3, [r4, r3]
  359934:	781e      	ldrb	r6, [r3, #0]
  359936:	2e00      	cmp	r6, #0
  359938:	d1f6      	bne.n	359928 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x38>
  35993a:	f72b fb2f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35993e:	2163      	movs	r1, #99
  359940:	2200      	movs	r2, #0
  359942:	2300      	movs	r3, #0
  359944:	9600      	str	r6, [sp, #0]
  359946:	f014 fff1 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35994a:	1c28      	adds	r0, r5, #0
  35994c:	f004 fbb6 	bl	35e0bc <_ZNK7Widgets6IGMenu20GetLastPressedButtonEv>
  359950:	2801      	cmp	r0, #1
  359952:	d00c      	beq.n	35996e <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x7e>
  359954:	2801      	cmp	r0, #1
  359956:	dd0e      	ble.n	359976 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x86>
  359958:	2802      	cmp	r0, #2
  35995a:	d00a      	beq.n	359972 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x82>
  35995c:	2803      	cmp	r0, #3
  35995e:	d1d1      	bne.n	359904 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x14>
  359960:	4909      	ldr	r1, [pc, #36]	(359988 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x98>)
  359962:	1861      	adds	r1, r4, r1
  359964:	1c38      	adds	r0, r7, #0
  359966:	2200      	movs	r2, #0
  359968:	f7fc fae2 	bl	355f30 <_ZN11MenuManager8switchToEPKcb>
  35996c:	e7ca      	b.n	359904 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x14>
  35996e:	4907      	ldr	r1, [pc, #28]	(35998c <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x9c>)
  359970:	e7f7      	b.n	359962 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x72>
  359972:	4907      	ldr	r1, [pc, #28]	(359990 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0xa0>)
  359974:	e7f5      	b.n	359962 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x72>
  359976:	2800      	cmp	r0, #0
  359978:	d1c4      	bne.n	359904 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x14>
  35997a:	4906      	ldr	r1, [pc, #24]	(359994 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0xa4>)
  35997c:	e7f1      	b.n	359962 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti+0x72>
  35997e:	46c0      	nop			(mov r8, r8)
  359980:	0031a28c 	.word	0x0031a28c
  359984:	000020a0 	.word	0x000020a0
  359988:	fff4f748 	.word	0xfff4f748
  35998c:	fff4fdc4 	.word	0xfff4fdc4
  359990:	fff4fdd4 	.word	0xfff4fdd4
  359994:	fff43b30 	.word	0xfff43b30
