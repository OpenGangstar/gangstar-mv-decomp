/* _ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti
 * Menus::OptionVolumes::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62007
 * Address: 0x00359c6d  Size: 0x8a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62007
 * Status: analysis listing
 */

00359c6c <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti>:
  359c6c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  359c6e:	1c05      	adds	r5, r0, #0
  359c70:	1c0c      	adds	r4, r1, #0
  359c72:	1c16      	adds	r6, r2, #0
  359c74:	f7ff fe3c 	bl	3598f0 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti>
  359c78:	2301      	movs	r3, #1
  359c7a:	2800      	cmp	r0, #0
  359c7c:	d001      	beq.n	359c82 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x16>
  359c7e:	1c18      	adds	r0, r3, #0
  359c80:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  359c82:	f7fc f92b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359c86:	23f6      	movs	r3, #246
  359c88:	005b      	lsls	r3, r3, #1
  359c8a:	58c3      	ldr	r3, [r0, r3]
  359c8c:	2700      	movs	r7, #0
  359c8e:	2b07      	cmp	r3, #7
  359c90:	dc03      	bgt.n	359c9a <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x2e>
  359c92:	42bc      	cmp	r4, r7
  359c94:	d007      	beq.n	359ca6 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x3a>
  359c96:	2300      	movs	r3, #0
  359c98:	e7f1      	b.n	359c7e <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x12>
  359c9a:	23f4      	movs	r3, #244
  359c9c:	005b      	lsls	r3, r3, #1
  359c9e:	58c3      	ldr	r3, [r0, r3]
  359ca0:	69df      	ldr	r7, [r3, #28]
  359ca2:	42bc      	cmp	r4, r7
  359ca4:	d1f7      	bne.n	359c96 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x2a>
  359ca6:	6f2c      	ldr	r4, [r5, #112]
  359ca8:	2e01      	cmp	r6, #1
  359caa:	d015      	beq.n	359cd8 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x6c>
  359cac:	2e02      	cmp	r6, #2
  359cae:	d1f2      	bne.n	359c96 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x2a>
  359cb0:	1c66      	adds	r6, r4, #1
  359cb2:	672e      	str	r6, [r5, #112]
  359cb4:	f72b f972 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359cb8:	f014 fb06 	bl	36e2c8 <_ZNK12SoundManager16getPlaylistCountEv>
  359cbc:	4286      	cmp	r6, r0
  359cbe:	da16      	bge.n	359cee <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x82>
  359cc0:	6f29      	ldr	r1, [r5, #112]
  359cc2:	428c      	cmp	r4, r1
  359cc4:	d0e7      	beq.n	359c96 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x2a>
  359cc6:	1c38      	adds	r0, r7, #0
  359cc8:	f004 fa50 	bl	35e16c <_ZN7Widgets7Volumes11SetPlaylistEi>
  359ccc:	683b      	ldr	r3, [r7, #0]
  359cce:	1c38      	adds	r0, r7, #0
  359cd0:	699b      	ldr	r3, [r3, #24]
  359cd2:	4798      	blx	r3
  359cd4:	2301      	movs	r3, #1
  359cd6:	e7d2      	b.n	359c7e <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x12>
  359cd8:	1e61      	subs	r1, r4, #1
  359cda:	6729      	str	r1, [r5, #112]
  359cdc:	1c8b      	adds	r3, r1, #2
  359cde:	daf0      	bge.n	359cc2 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x56>
  359ce0:	f72b f95c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359ce4:	f014 faf0 	bl	36e2c8 <_ZNK12SoundManager16getPlaylistCountEv>
  359ce8:	1e41      	subs	r1, r0, #1
  359cea:	6729      	str	r1, [r5, #112]
  359cec:	e7e9      	b.n	359cc2 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x56>
  359cee:	2102      	movs	r1, #2
  359cf0:	4249      	negs	r1, r1
  359cf2:	6729      	str	r1, [r5, #112]
  359cf4:	e7e5      	b.n	359cc2 <_ZN5Menus13OptionVolumes6NotifyEPK10MenuWidgeti+0x56>
