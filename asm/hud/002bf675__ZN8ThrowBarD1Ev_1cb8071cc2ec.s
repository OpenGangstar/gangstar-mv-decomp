/* _ZN8ThrowBarD1Ev
 * ThrowBar::~ThrowBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53812
 * Address: 0x002bf675  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: ThrowBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53812
 * Status: analysis listing
 */

002bf674 <_ZN8ThrowBarD1Ev>:
  2bf674:	b510      	push	{r4, lr}
  2bf676:	4b08      	ldr	r3, [pc, #32]	(2bf698 <_ZN8ThrowBarD1Ev+0x24>)
  2bf678:	4a08      	ldr	r2, [pc, #32]	(2bf69c <_ZN8ThrowBarD1Ev+0x28>)
  2bf67a:	1c04      	adds	r4, r0, #0
  2bf67c:	447b      	add	r3, pc
  2bf67e:	589a      	ldr	r2, [r3, r2]
  2bf680:	1c13      	adds	r3, r2, #0
  2bf682:	3308      	adds	r3, #8
  2bf684:	3270      	adds	r2, #112
  2bf686:	6003      	str	r3, [r0, #0]
  2bf688:	334c      	adds	r3, #76
  2bf68a:	6043      	str	r3, [r0, #4]
  2bf68c:	6082      	str	r2, [r0, #8]
  2bf68e:	f7fa fd31 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2bf692:	1c20      	adds	r0, r4, #0
  2bf694:	bd10      	pop	{r4, pc}
  2bf696:	46c0      	nop			(mov r8, r8)
  2bf698:	003b4508 	.word	0x003b4508
  2bf69c:	00002708 	.word	0x00002708
