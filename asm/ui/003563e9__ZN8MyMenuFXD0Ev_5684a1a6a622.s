/* _ZN8MyMenuFXD0Ev
 * MyMenuFX::~MyMenuFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72509
 * Address: 0x003563e9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMenuFX
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72509
 * Status: analysis listing
 */

003563e8 <_ZN8MyMenuFXD0Ev>:
  3563e8:	b510      	push	{r4, lr}
  3563ea:	4b09      	ldr	r3, [pc, #36]	(356410 <_ZN8MyMenuFXD0Ev+0x28>)
  3563ec:	4a09      	ldr	r2, [pc, #36]	(356414 <_ZN8MyMenuFXD0Ev+0x2c>)
  3563ee:	1c04      	adds	r4, r0, #0
  3563f0:	447b      	add	r3, pc
  3563f2:	589a      	ldr	r2, [r3, r2]
  3563f4:	1c13      	adds	r3, r2, #0
  3563f6:	3308      	adds	r3, #8
  3563f8:	6003      	str	r3, [r0, #0]
  3563fa:	2380      	movs	r3, #128
  3563fc:	005b      	lsls	r3, r3, #1
  3563fe:	3244      	adds	r2, #68
  356400:	50c2      	str	r2, [r0, r3]
  356402:	f05d fa37 	bl	3b3874 <_ZN6MenuFXD2Ev>
  356406:	1c20      	adds	r0, r4, #0
  356408:	f72b f80c 	bl	281424 <_ZdlPv>
  35640c:	1c20      	adds	r0, r4, #0
  35640e:	bd10      	pop	{r4, pc}
  356410:	0031d794 	.word	0x0031d794
  356414:	00002588 	.word	0x00002588
