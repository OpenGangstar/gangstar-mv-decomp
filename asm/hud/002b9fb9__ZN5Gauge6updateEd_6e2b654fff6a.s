/* _ZN5Gauge6updateEd
 * Gauge::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56264
 * Address: 0x002b9fb9  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56264
 * Status: analysis listing
 */

002b9fb8 <_ZN5Gauge6updateEd>:
  2b9fb8:	b570      	push	{r4, r5, r6, lr}
  2b9fba:	1c1e      	adds	r6, r3, #0
  2b9fbc:	2379      	movs	r3, #121
  2b9fbe:	5cc3      	ldrb	r3, [r0, r3]
  2b9fc0:	1c04      	adds	r4, r0, #0
  2b9fc2:	1c15      	adds	r5, r2, #0
  2b9fc4:	2b00      	cmp	r3, #0
  2b9fc6:	d102      	bne.n	2b9fce <_ZN5Gauge6updateEd+0x16>
  2b9fc8:	2278      	movs	r2, #120
  2b9fca:	5483      	strb	r3, [r0, r2]
  2b9fcc:	bd70      	pop	{r4, r5, r6, pc}
  2b9fce:	f7c8 fa1b 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b9fd2:	4b0c      	ldr	r3, [pc, #48]	(2ba004 <_ZN5Gauge6updateEd+0x4c>)
  2b9fd4:	58c3      	ldr	r3, [r0, r3]
  2b9fd6:	6a18      	ldr	r0, [r3, #32]
  2b9fd8:	6803      	ldr	r3, [r0, #0]
  2b9fda:	691b      	ldr	r3, [r3, #16]
  2b9fdc:	4798      	blx	r3
  2b9fde:	2380      	movs	r3, #128
  2b9fe0:	58e3      	ldr	r3, [r4, r3]
  2b9fe2:	1c5a      	adds	r2, r3, #1
  2b9fe4:	d004      	beq.n	2b9ff0 <_ZN5Gauge6updateEd+0x38>
  2b9fe6:	2284      	movs	r2, #132
  2b9fe8:	58a2      	ldr	r2, [r4, r2]
  2b9fea:	189b      	adds	r3, r3, r2
  2b9fec:	4298      	cmp	r0, r3
  2b9fee:	d205      	bcs.n	2b9ffc <_ZN5Gauge6updateEd+0x44>
  2b9ff0:	1c20      	adds	r0, r4, #0
  2b9ff2:	1c2a      	adds	r2, r5, #0
  2b9ff4:	1c33      	adds	r3, r6, #0
  2b9ff6:	f7ff ff7f 	bl	2b9ef8 <_ZN5Gauge5flashEd>
  2b9ffa:	e7e7      	b.n	2b9fcc <_ZN5Gauge6updateEd+0x14>
  2b9ffc:	2200      	movs	r2, #0
  2b9ffe:	2378      	movs	r3, #120
  2ba000:	54e2      	strb	r2, [r4, r3]
  2ba002:	e7e3      	b.n	2b9fcc <_ZN5Gauge6updateEd+0x14>
  2ba004:	000179bc 	.word	0x000179bc
