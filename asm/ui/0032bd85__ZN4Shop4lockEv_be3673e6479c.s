/* _ZN4Shop4lockEv
 * Shop::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63341
 * Address: 0x0032bd85  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63341
 * Status: analysis listing
 */

0032bd84 <_ZN4Shop4lockEv>:
  32bd84:	b510      	push	{r4, lr}
  32bd86:	4b09      	ldr	r3, [pc, #36]	(32bdac <_ZN4Shop4lockEv+0x28>)
  32bd88:	4a09      	ldr	r2, [pc, #36]	(32bdb0 <_ZN4Shop4lockEv+0x2c>)
  32bd8a:	1c04      	adds	r4, r0, #0
  32bd8c:	447b      	add	r3, pc
  32bd8e:	589b      	ldr	r3, [r3, r2]
  32bd90:	681a      	ldr	r2, [r3, #0]
  32bd92:	239c      	movs	r3, #156
  32bd94:	58d0      	ldr	r0, [r2, r3]
  32bd96:	2800      	cmp	r0, #0
  32bd98:	d002      	beq.n	32bda0 <_ZN4Shop4lockEv+0x1c>
  32bd9a:	1c21      	adds	r1, r4, #0
  32bd9c:	f78f ff08 	bl	2bbbb0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  32bda0:	6822      	ldr	r2, [r4, #0]
  32bda2:	23ac      	movs	r3, #172
  32bda4:	1c20      	adds	r0, r4, #0
  32bda6:	58d3      	ldr	r3, [r2, r3]
  32bda8:	4798      	blx	r3
  32bdaa:	bd10      	pop	{r4, pc}
  32bdac:	00347df8 	.word	0x00347df8
  32bdb0:	000034a4 	.word	0x000034a4
