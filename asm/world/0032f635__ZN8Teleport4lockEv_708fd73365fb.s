/* _ZN8Teleport4lockEv
 * Teleport::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53521
 * Address: 0x0032f635  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53521
 * Status: analysis listing
 */

0032f634 <_ZN8Teleport4lockEv>:
  32f634:	b510      	push	{r4, lr}
  32f636:	4b09      	ldr	r3, [pc, #36]	(32f65c <_ZN8Teleport4lockEv+0x28>)
  32f638:	4a09      	ldr	r2, [pc, #36]	(32f660 <_ZN8Teleport4lockEv+0x2c>)
  32f63a:	1c04      	adds	r4, r0, #0
  32f63c:	447b      	add	r3, pc
  32f63e:	589b      	ldr	r3, [r3, r2]
  32f640:	681a      	ldr	r2, [r3, #0]
  32f642:	239c      	movs	r3, #156
  32f644:	58d0      	ldr	r0, [r2, r3]
  32f646:	2800      	cmp	r0, #0
  32f648:	d002      	beq.n	32f650 <_ZN8Teleport4lockEv+0x1c>
  32f64a:	1c21      	adds	r1, r4, #0
  32f64c:	f78c fab0 	bl	2bbbb0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  32f650:	6822      	ldr	r2, [r4, #0]
  32f652:	23ac      	movs	r3, #172
  32f654:	1c20      	adds	r0, r4, #0
  32f656:	58d3      	ldr	r3, [r2, r3]
  32f658:	4798      	blx	r3
  32f65a:	bd10      	pop	{r4, pc}
  32f65c:	00344548 	.word	0x00344548
  32f660:	000034a4 	.word	0x000034a4
