/* _ZN8RenderFX11SearchIndex5ClearEv
 * RenderFX::SearchIndex::Clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55722
 * Address: 0x003b2649  Size: 0x76
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55722
 * Status: analysis listing
 */

003b2648 <_ZN8RenderFX11SearchIndex5ClearEv>:
  3b2648:	b570      	push	{r4, r5, r6, lr}
  3b264a:	6802      	ldr	r2, [r0, #0]
  3b264c:	1c05      	adds	r5, r0, #0
  3b264e:	2a00      	cmp	r2, #0
  3b2650:	d00a      	beq.n	3b2668 <_ZN8RenderFX11SearchIndex5ClearEv+0x20>
  3b2652:	6853      	ldr	r3, [r2, #4]
  3b2654:	2400      	movs	r4, #0
  3b2656:	2b00      	cmp	r3, #0
  3b2658:	da0a      	bge.n	3b2670 <_ZN8RenderFX11SearchIndex5ClearEv+0x28>
  3b265a:	2d00      	cmp	r5, #0
  3b265c:	d004      	beq.n	3b2668 <_ZN8RenderFX11SearchIndex5ClearEv+0x20>
  3b265e:	2a00      	cmp	r2, #0
  3b2660:	d002      	beq.n	3b2668 <_ZN8RenderFX11SearchIndex5ClearEv+0x20>
  3b2662:	6853      	ldr	r3, [r2, #4]
  3b2664:	429c      	cmp	r4, r3
  3b2666:	dd10      	ble.n	3b268a <_ZN8RenderFX11SearchIndex5ClearEv+0x42>
  3b2668:	1c28      	adds	r0, r5, #0
  3b266a:	f7ff ffb1 	bl	3b25d0 <_ZN7gameswf4hashINS_9tu_stringEPNS_5arrayIN8RenderFX11SearchIndex5EntryEEENS_19string_hash_functorIS1_EEE5clearEv>
  3b266e:	bd70      	pop	{r4, r5, r6, pc}
  3b2670:	2008      	movs	r0, #8
  3b2672:	1811      	adds	r1, r2, r0
  3b2674:	680e      	ldr	r6, [r1, #0]
  3b2676:	3602      	adds	r6, #2
  3b2678:	d002      	beq.n	3b2680 <_ZN8RenderFX11SearchIndex5ClearEv+0x38>
  3b267a:	6849      	ldr	r1, [r1, #4]
  3b267c:	3101      	adds	r1, #1
  3b267e:	d1ec      	bne.n	3b265a <_ZN8RenderFX11SearchIndex5ClearEv+0x12>
  3b2680:	3401      	adds	r4, #1
  3b2682:	3020      	adds	r0, #32
  3b2684:	429c      	cmp	r4, r3
  3b2686:	ddf4      	ble.n	3b2672 <_ZN8RenderFX11SearchIndex5ClearEv+0x2a>
  3b2688:	e7e7      	b.n	3b265a <_ZN8RenderFX11SearchIndex5ClearEv+0x12>
  3b268a:	0163      	lsls	r3, r4, #5
  3b268c:	18d2      	adds	r2, r2, r3
  3b268e:	6a50      	ldr	r0, [r2, #36]
  3b2690:	f7ff fb66 	bl	3b1d60 <_ZN7gameswf8destructINS_5arrayIN8RenderFX11SearchIndex5EntryEEEEEvPKT_>
  3b2694:	682a      	ldr	r2, [r5, #0]
  3b2696:	6853      	ldr	r3, [r2, #4]
  3b2698:	429c      	cmp	r4, r3
  3b269a:	dce5      	bgt.n	3b2668 <_ZN8RenderFX11SearchIndex5ClearEv+0x20>
  3b269c:	3401      	adds	r4, #1
  3b269e:	42a3      	cmp	r3, r4
  3b26a0:	dbdd      	blt.n	3b265e <_ZN8RenderFX11SearchIndex5ClearEv+0x16>
  3b26a2:	0160      	lsls	r0, r4, #5
  3b26a4:	3008      	adds	r0, #8
  3b26a6:	1811      	adds	r1, r2, r0
  3b26a8:	680e      	ldr	r6, [r1, #0]
  3b26aa:	3602      	adds	r6, #2
  3b26ac:	d002      	beq.n	3b26b4 <_ZN8RenderFX11SearchIndex5ClearEv+0x6c>
  3b26ae:	6849      	ldr	r1, [r1, #4]
  3b26b0:	3101      	adds	r1, #1
  3b26b2:	d1d4      	bne.n	3b265e <_ZN8RenderFX11SearchIndex5ClearEv+0x16>
  3b26b4:	3401      	adds	r4, #1
  3b26b6:	3020      	adds	r0, #32
  3b26b8:	42a3      	cmp	r3, r4
  3b26ba:	daf4      	bge.n	3b26a6 <_ZN8RenderFX11SearchIndex5ClearEv+0x5e>
  3b26bc:	e7cf      	b.n	3b265e <_ZN8RenderFX11SearchIndex5ClearEv+0x16>
