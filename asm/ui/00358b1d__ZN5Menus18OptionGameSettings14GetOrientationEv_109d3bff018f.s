/* _ZN5Menus18OptionGameSettings14GetOrientationEv
 * Menus::OptionGameSettings::GetOrientation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69525
 * Address: 0x00358b1d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69525
 * Status: analysis listing
 */

00358b1c <_ZN5Menus18OptionGameSettings14GetOrientationEv>:
  358b1c:	4b07      	ldr	r3, [pc, #28]	(358b3c <_ZN5Menus18OptionGameSettings14GetOrientationEv+0x20>)
  358b1e:	4a08      	ldr	r2, [pc, #32]	(358b40 <_ZN5Menus18OptionGameSettings14GetOrientationEv+0x24>)
  358b20:	2002      	movs	r0, #2
  358b22:	447b      	add	r3, pc
  358b24:	589a      	ldr	r2, [r3, r2]
  358b26:	7812      	ldrb	r2, [r2, #0]
  358b28:	2a00      	cmp	r2, #0
  358b2a:	d105      	bne.n	358b38 <_ZN5Menus18OptionGameSettings14GetOrientationEv+0x1c>
  358b2c:	4a05      	ldr	r2, [pc, #20]	(358b44 <_ZN5Menus18OptionGameSettings14GetOrientationEv+0x28>)
  358b2e:	589b      	ldr	r3, [r3, r2]
  358b30:	6818      	ldr	r0, [r3, #0]
  358b32:	3803      	subs	r0, #3
  358b34:	1e43      	subs	r3, r0, #1
  358b36:	4198      	sbcs	r0, r3
  358b38:	4770      	bx	lr
  358b3a:	46c0      	nop			(mov r8, r8)
  358b3c:	0031b062 	.word	0x0031b062
  358b40:	000027e0 	.word	0x000027e0
  358b44:	00000984 	.word	0x00000984
