/* _ZN5RadioD1Ev
 * Radio::~Radio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58140
 * Address: 0x002bcd6d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: Radio.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58140
 * Status: analysis listing
 */

002bcd6c <_ZN5RadioD1Ev>:
  2bcd6c:	b570      	push	{r4, r5, r6, lr}
  2bcd6e:	4d11      	ldr	r5, [pc, #68]	(2bcdb4 <_ZN5RadioD1Ev+0x48>)
  2bcd70:	4b11      	ldr	r3, [pc, #68]	(2bcdb8 <_ZN5RadioD1Ev+0x4c>)
  2bcd72:	6dc6      	ldr	r6, [r0, #92]
  2bcd74:	447d      	add	r5, pc
  2bcd76:	58eb      	ldr	r3, [r5, r3]
  2bcd78:	1c04      	adds	r4, r0, #0
  2bcd7a:	1c1a      	adds	r2, r3, #0
  2bcd7c:	3208      	adds	r2, #8
  2bcd7e:	6002      	str	r2, [r0, #0]
  2bcd80:	3370      	adds	r3, #112
  2bcd82:	324c      	adds	r2, #76
  2bcd84:	6042      	str	r2, [r0, #4]
  2bcd86:	6083      	str	r3, [r0, #8]
  2bcd88:	2e00      	cmp	r6, #0
  2bcd8a:	d005      	beq.n	2bcd98 <_ZN5RadioD1Ev+0x2c>
  2bcd8c:	1c30      	adds	r0, r6, #0
  2bcd8e:	f0a6 f993 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bcd92:	1c30      	adds	r0, r6, #0
  2bcd94:	f7c4 fb46 	bl	281424 <_ZdlPv>
  2bcd98:	4b08      	ldr	r3, [pc, #32]	(2bcdbc <_ZN5RadioD1Ev+0x50>)
  2bcd9a:	1c20      	adds	r0, r4, #0
  2bcd9c:	58eb      	ldr	r3, [r5, r3]
  2bcd9e:	1c1a      	adds	r2, r3, #0
  2bcda0:	3208      	adds	r2, #8
  2bcda2:	6022      	str	r2, [r4, #0]
  2bcda4:	3370      	adds	r3, #112
  2bcda6:	324c      	adds	r2, #76
  2bcda8:	6062      	str	r2, [r4, #4]
  2bcdaa:	60a3      	str	r3, [r4, #8]
  2bcdac:	f7fd fd4a 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bcdb0:	1c20      	adds	r0, r4, #0
  2bcdb2:	bd70      	pop	{r4, r5, r6, pc}
  2bcdb4:	003b6e10 	.word	0x003b6e10
  2bcdb8:	00002f28 	.word	0x00002f28
  2bcdbc:	000015ec 	.word	0x000015ec
