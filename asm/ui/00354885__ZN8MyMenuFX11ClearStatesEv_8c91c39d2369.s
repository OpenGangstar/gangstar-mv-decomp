/* _ZN8MyMenuFX11ClearStatesEv
 * MyMenuFX::ClearStates()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64506
 * Address: 0x00354885  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMenuFX
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64506
 * Status: analysis listing
 */

00354884 <_ZN8MyMenuFX11ClearStatesEv>:
  354884:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  354886:	2784      	movs	r7, #132
  354888:	007f      	lsls	r7, r7, #1
  35488a:	59c3      	ldr	r3, [r0, r7]
  35488c:	1c05      	adds	r5, r0, #0
  35488e:	2b00      	cmp	r3, #0
  354890:	dd15      	ble.n	3548be <_ZN8MyMenuFX11ClearStatesEv+0x3a>
  354892:	2682      	movs	r6, #130
  354894:	2400      	movs	r4, #0
  354896:	0076      	lsls	r6, r6, #1
  354898:	59ab      	ldr	r3, [r5, r6]
  35489a:	00a2      	lsls	r2, r4, #2
  35489c:	58d0      	ldr	r0, [r2, r3]
  35489e:	2800      	cmp	r0, #0
  3548a0:	d002      	beq.n	3548a8 <_ZN8MyMenuFX11ClearStatesEv+0x24>
  3548a2:	6803      	ldr	r3, [r0, #0]
  3548a4:	685b      	ldr	r3, [r3, #4]
  3548a6:	4798      	blx	r3
  3548a8:	59eb      	ldr	r3, [r5, r7]
  3548aa:	3401      	adds	r4, #1
  3548ac:	429c      	cmp	r4, r3
  3548ae:	dbf3      	blt.n	354898 <_ZN8MyMenuFX11ClearStatesEv+0x14>
  3548b0:	2b00      	cmp	r3, #0
  3548b2:	dd04      	ble.n	3548be <_ZN8MyMenuFX11ClearStatesEv+0x3a>
  3548b4:	2384      	movs	r3, #132
  3548b6:	005b      	lsls	r3, r3, #1
  3548b8:	2200      	movs	r2, #0
  3548ba:	50ea      	str	r2, [r5, r3]
  3548bc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3548be:	2b00      	cmp	r3, #0
  3548c0:	daf8      	bge.n	3548b4 <_ZN8MyMenuFX11ClearStatesEv+0x30>
  3548c2:	2082      	movs	r0, #130
  3548c4:	009a      	lsls	r2, r3, #2
  3548c6:	0040      	lsls	r0, r0, #1
  3548c8:	2400      	movs	r4, #0
  3548ca:	5829      	ldr	r1, [r5, r0]
  3548cc:	3301      	adds	r3, #1
  3548ce:	508c      	str	r4, [r1, r2]
  3548d0:	3204      	adds	r2, #4
  3548d2:	2b00      	cmp	r3, #0
  3548d4:	d1f9      	bne.n	3548ca <_ZN8MyMenuFX11ClearStatesEv+0x46>
  3548d6:	e7ed      	b.n	3548b4 <_ZN8MyMenuFX11ClearStatesEv+0x30>
