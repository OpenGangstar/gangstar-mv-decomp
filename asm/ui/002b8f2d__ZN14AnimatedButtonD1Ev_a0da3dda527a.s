/* _ZN14AnimatedButtonD1Ev
 * AnimatedButton::~AnimatedButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67801
 * Address: 0x002b8f2d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67801
 * Status: analysis listing
 */

002b8f2c <_ZN14AnimatedButtonD1Ev>:
  2b8f2c:	b570      	push	{r4, r5, r6, lr}
  2b8f2e:	4d12      	ldr	r5, [pc, #72]	(2b8f78 <_ZN14AnimatedButtonD1Ev+0x4c>)
  2b8f30:	4b12      	ldr	r3, [pc, #72]	(2b8f7c <_ZN14AnimatedButtonD1Ev+0x50>)
  2b8f32:	6dc6      	ldr	r6, [r0, #92]
  2b8f34:	447d      	add	r5, pc
  2b8f36:	58eb      	ldr	r3, [r5, r3]
  2b8f38:	1c04      	adds	r4, r0, #0
  2b8f3a:	1c1a      	adds	r2, r3, #0
  2b8f3c:	3208      	adds	r2, #8
  2b8f3e:	6002      	str	r2, [r0, #0]
  2b8f40:	3370      	adds	r3, #112
  2b8f42:	324c      	adds	r2, #76
  2b8f44:	6042      	str	r2, [r0, #4]
  2b8f46:	6083      	str	r3, [r0, #8]
  2b8f48:	2e00      	cmp	r6, #0
  2b8f4a:	d005      	beq.n	2b8f58 <_ZN14AnimatedButtonD1Ev+0x2c>
  2b8f4c:	1c30      	adds	r0, r6, #0
  2b8f4e:	f0aa f8b3 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2b8f52:	1c30      	adds	r0, r6, #0
  2b8f54:	f7c8 fa66 	bl	281424 <_ZdlPv>
  2b8f58:	2300      	movs	r3, #0
  2b8f5a:	65e3      	str	r3, [r4, #92]
  2b8f5c:	4b08      	ldr	r3, [pc, #32]	(2b8f80 <_ZN14AnimatedButtonD1Ev+0x54>)
  2b8f5e:	1c20      	adds	r0, r4, #0
  2b8f60:	58eb      	ldr	r3, [r5, r3]
  2b8f62:	1c1a      	adds	r2, r3, #0
  2b8f64:	3208      	adds	r2, #8
  2b8f66:	6022      	str	r2, [r4, #0]
  2b8f68:	3370      	adds	r3, #112
  2b8f6a:	324c      	adds	r2, #76
  2b8f6c:	6062      	str	r2, [r4, #4]
  2b8f6e:	60a3      	str	r3, [r4, #8]
  2b8f70:	f001 fc68 	bl	2ba844 <_ZN10HudElementD2Ev>
  2b8f74:	1c20      	adds	r0, r4, #0
  2b8f76:	bd70      	pop	{r4, r5, r6, pc}
  2b8f78:	003bac50 	.word	0x003bac50
  2b8f7c:	00002938 	.word	0x00002938
  2b8f80:	0000329c 	.word	0x0000329c
