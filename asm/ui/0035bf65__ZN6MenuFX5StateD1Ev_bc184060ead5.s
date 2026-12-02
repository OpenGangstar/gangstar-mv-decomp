/* _ZN6MenuFX5StateD1Ev
 * MenuFX::State::~State()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66969
 * Address: 0x0035bf65  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66969
 * Status: analysis listing
 */

0035bf64 <_ZN6MenuFX5StateD1Ev>:
  35bf64:	b510      	push	{r4, lr}
  35bf66:	4b0f      	ldr	r3, [pc, #60]	(35bfa4 <_ZN6MenuFX5StateD1Ev+0x40>)
  35bf68:	4a0f      	ldr	r2, [pc, #60]	(35bfa8 <_ZN6MenuFX5StateD1Ev+0x44>)
  35bf6a:	1c04      	adds	r4, r0, #0
  35bf6c:	447b      	add	r3, pc
  35bf6e:	589a      	ldr	r2, [r3, r2]
  35bf70:	3208      	adds	r2, #8
  35bf72:	6002      	str	r2, [r0, #0]
  35bf74:	6d00      	ldr	r0, [r0, #80]
  35bf76:	2800      	cmp	r0, #0
  35bf78:	d007      	beq.n	35bf8a <_ZN6MenuFX5StateD1Ev+0x26>
  35bf7a:	6803      	ldr	r3, [r0, #0]
  35bf7c:	3b01      	subs	r3, #1
  35bf7e:	6003      	str	r3, [r0, #0]
  35bf80:	2b00      	cmp	r3, #0
  35bf82:	d102      	bne.n	35bf8a <_ZN6MenuFX5StateD1Ev+0x26>
  35bf84:	2100      	movs	r1, #0
  35bf86:	f01b fc6d 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  35bf8a:	6ca0      	ldr	r0, [r4, #72]
  35bf8c:	2800      	cmp	r0, #0
  35bf8e:	d007      	beq.n	35bfa0 <_ZN6MenuFX5StateD1Ev+0x3c>
  35bf90:	6803      	ldr	r3, [r0, #0]
  35bf92:	3b01      	subs	r3, #1
  35bf94:	6003      	str	r3, [r0, #0]
  35bf96:	2b00      	cmp	r3, #0
  35bf98:	d102      	bne.n	35bfa0 <_ZN6MenuFX5StateD1Ev+0x3c>
  35bf9a:	2100      	movs	r1, #0
  35bf9c:	f01b fc62 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  35bfa0:	1c20      	adds	r0, r4, #0
  35bfa2:	bd10      	pop	{r4, pc}
  35bfa4:	00317c18 	.word	0x00317c18
  35bfa8:	00001118 	.word	0x00001118
