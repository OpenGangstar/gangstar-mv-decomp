/* _ZN9MenuStateD1Ev
 * MenuState::~MenuState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72222
 * Address: 0x0035cc7d  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72222
 * Status: analysis listing
 */

0035cc7c <_ZN9MenuStateD1Ev>:
  35cc7c:	b570      	push	{r4, r5, r6, lr}
  35cc7e:	4d1b      	ldr	r5, [pc, #108]	(35ccec <_ZN9MenuStateD1Ev+0x70>)
  35cc80:	4b1b      	ldr	r3, [pc, #108]	(35ccf0 <_ZN9MenuStateD1Ev+0x74>)
  35cc82:	1c04      	adds	r4, r0, #0
  35cc84:	447d      	add	r5, pc
  35cc86:	58eb      	ldr	r3, [r5, r3]
  35cc88:	3308      	adds	r3, #8
  35cc8a:	6003      	str	r3, [r0, #0]
  35cc8c:	6e23      	ldr	r3, [r4, #96]
  35cc8e:	305c      	adds	r0, #92
  35cc90:	2b00      	cmp	r3, #0
  35cc92:	dd20      	ble.n	35ccd6 <_ZN9MenuStateD1Ev+0x5a>
  35cc94:	2300      	movs	r3, #0
  35cc96:	6623      	str	r3, [r4, #96]
  35cc98:	2100      	movs	r1, #0
  35cc9a:	f7fc f8a5 	bl	358de8 <_ZN7gameswf5arrayIiE7reserveEi>
  35cc9e:	4b15      	ldr	r3, [pc, #84]	(35ccf4 <_ZN9MenuStateD1Ev+0x78>)
  35cca0:	6d20      	ldr	r0, [r4, #80]
  35cca2:	58eb      	ldr	r3, [r5, r3]
  35cca4:	3308      	adds	r3, #8
  35cca6:	6023      	str	r3, [r4, #0]
  35cca8:	2800      	cmp	r0, #0
  35ccaa:	d007      	beq.n	35ccbc <_ZN9MenuStateD1Ev+0x40>
  35ccac:	6803      	ldr	r3, [r0, #0]
  35ccae:	3b01      	subs	r3, #1
  35ccb0:	6003      	str	r3, [r0, #0]
  35ccb2:	2b00      	cmp	r3, #0
  35ccb4:	d102      	bne.n	35ccbc <_ZN9MenuStateD1Ev+0x40>
  35ccb6:	2100      	movs	r1, #0
  35ccb8:	f01a fdd4 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  35ccbc:	6ca0      	ldr	r0, [r4, #72]
  35ccbe:	2800      	cmp	r0, #0
  35ccc0:	d007      	beq.n	35ccd2 <_ZN9MenuStateD1Ev+0x56>
  35ccc2:	6803      	ldr	r3, [r0, #0]
  35ccc4:	3b01      	subs	r3, #1
  35ccc6:	6003      	str	r3, [r0, #0]
  35ccc8:	2b00      	cmp	r3, #0
  35ccca:	d102      	bne.n	35ccd2 <_ZN9MenuStateD1Ev+0x56>
  35cccc:	2100      	movs	r1, #0
  35ccce:	f01a fdc9 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  35ccd2:	1c20      	adds	r0, r4, #0
  35ccd4:	bd70      	pop	{r4, r5, r6, pc}
  35ccd6:	2b00      	cmp	r3, #0
  35ccd8:	dadc      	bge.n	35cc94 <_ZN9MenuStateD1Ev+0x18>
  35ccda:	009a      	lsls	r2, r3, #2
  35ccdc:	2600      	movs	r6, #0
  35ccde:	6801      	ldr	r1, [r0, #0]
  35cce0:	3301      	adds	r3, #1
  35cce2:	508e      	str	r6, [r1, r2]
  35cce4:	3204      	adds	r2, #4
  35cce6:	2b00      	cmp	r3, #0
  35cce8:	d1f9      	bne.n	35ccde <_ZN9MenuStateD1Ev+0x62>
  35ccea:	e7d3      	b.n	35cc94 <_ZN9MenuStateD1Ev+0x18>
  35ccec:	00316f00 	.word	0x00316f00
  35ccf0:	00001f78 	.word	0x00001f78
  35ccf4:	00001118 	.word	0x00001118
