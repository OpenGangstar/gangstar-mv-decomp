/* _ZN14AnimatedButtonD2Ev
 * AnimatedButton::~AnimatedButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46393
 * Address: 0x002c0735  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton; source-marker subsystem differs:hud
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46393
 * Status: analysis listing
 */

002c0734 <_ZN14AnimatedButtonD2Ev>:
  2c0734:	b570      	push	{r4, r5, r6, lr}
  2c0736:	4d12      	ldr	r5, [pc, #72]	(2c0780 <_ZN14AnimatedButtonD2Ev+0x4c>)
  2c0738:	4b12      	ldr	r3, [pc, #72]	(2c0784 <_ZN14AnimatedButtonD2Ev+0x50>)
  2c073a:	6dc6      	ldr	r6, [r0, #92]
  2c073c:	447d      	add	r5, pc
  2c073e:	58eb      	ldr	r3, [r5, r3]
  2c0740:	1c04      	adds	r4, r0, #0
  2c0742:	1c1a      	adds	r2, r3, #0
  2c0744:	3208      	adds	r2, #8
  2c0746:	6002      	str	r2, [r0, #0]
  2c0748:	3370      	adds	r3, #112
  2c074a:	324c      	adds	r2, #76
  2c074c:	6042      	str	r2, [r0, #4]
  2c074e:	6083      	str	r3, [r0, #8]
  2c0750:	2e00      	cmp	r6, #0
  2c0752:	d005      	beq.n	2c0760 <_ZN14AnimatedButtonD2Ev+0x2c>
  2c0754:	1c30      	adds	r0, r6, #0
  2c0756:	f0a2 fcaf 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2c075a:	1c30      	adds	r0, r6, #0
  2c075c:	f7c0 fe62 	bl	281424 <_ZdlPv>
  2c0760:	2300      	movs	r3, #0
  2c0762:	65e3      	str	r3, [r4, #92]
  2c0764:	4b08      	ldr	r3, [pc, #32]	(2c0788 <_ZN14AnimatedButtonD2Ev+0x54>)
  2c0766:	1c20      	adds	r0, r4, #0
  2c0768:	58eb      	ldr	r3, [r5, r3]
  2c076a:	1c1a      	adds	r2, r3, #0
  2c076c:	3208      	adds	r2, #8
  2c076e:	6022      	str	r2, [r4, #0]
  2c0770:	3370      	adds	r3, #112
  2c0772:	324c      	adds	r2, #76
  2c0774:	6062      	str	r2, [r4, #4]
  2c0776:	60a3      	str	r3, [r4, #8]
  2c0778:	f7fa f864 	bl	2ba844 <_ZN10HudElementD2Ev>
  2c077c:	1c20      	adds	r0, r4, #0
  2c077e:	bd70      	pop	{r4, r5, r6, pc}
  2c0780:	003b3448 	.word	0x003b3448
  2c0784:	00002938 	.word	0x00002938
  2c0788:	0000329c 	.word	0x0000329c
