/* _ZN9Character8canClimbEv
 * Character::canClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47339
 * Address: 0x0030d649  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47339
 * Status: analysis listing
 */

0030d648 <_ZN9Character8canClimbEv>:
  30d648:	b570      	push	{r4, r5, r6, lr}
  30d64a:	1c04      	adds	r4, r0, #0
  30d64c:	f774 fedc 	bl	282408 <_ZN11Application11GetInstanceEv>
  30d650:	4b0b      	ldr	r3, [pc, #44]	(30d680 <_ZN9Character8canClimbEv+0x38>)
  30d652:	2596      	movs	r5, #150
  30d654:	006d      	lsls	r5, r5, #1
  30d656:	58c3      	ldr	r3, [r0, r3]
  30d658:	6a18      	ldr	r0, [r3, #32]
  30d65a:	6803      	ldr	r3, [r0, #0]
  30d65c:	691b      	ldr	r3, [r3, #16]
  30d65e:	4798      	blx	r3
  30d660:	23d3      	movs	r3, #211
  30d662:	00db      	lsls	r3, r3, #3
  30d664:	58e2      	ldr	r2, [r4, r3]
  30d666:	1951      	adds	r1, r2, r5
  30d668:	4288      	cmp	r0, r1
  30d66a:	d902      	bls.n	30d672 <_ZN9Character8canClimbEv+0x2a>
  30d66c:	50e0      	str	r0, [r4, r3]
  30d66e:	2000      	movs	r0, #0
  30d670:	bd70      	pop	{r4, r5, r6, pc}
  30d672:	1c13      	adds	r3, r2, #0
  30d674:	3396      	adds	r3, #150
  30d676:	2200      	movs	r2, #0
  30d678:	4298      	cmp	r0, r3
  30d67a:	4152      	adcs	r2, r2
  30d67c:	1c10      	adds	r0, r2, #0
  30d67e:	e7f7      	b.n	30d670 <_ZN9Character8canClimbEv+0x28>
  30d680:	000179bc 	.word	0x000179bc
