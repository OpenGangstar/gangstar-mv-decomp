/* _ZN7Vehicle4StopEv
 * Vehicle::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66142
 * Address: 0x00348779  Size: 0x56
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66142
 * Status: analysis listing
 */

00348778 <_ZN7Vehicle4StopEv>:
  348778:	b570      	push	{r4, r5, r6, lr}
  34877a:	1c04      	adds	r4, r0, #0
  34877c:	f756 ffd0 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  348780:	2800      	cmp	r0, #0
  348782:	d023      	beq.n	3487cc <_ZN7Vehicle4StopEv+0x54>
  348784:	1c20      	adds	r0, r4, #0
  348786:	f756 ffc9 	bl	29f71c <_ZN11LevelObject4StopEv>
  34878a:	23c0      	movs	r3, #192
  34878c:	005b      	lsls	r3, r3, #1
  34878e:	58e2      	ldr	r2, [r4, r3]
  348790:	2107      	movs	r1, #7
  348792:	2500      	movs	r5, #0
  348794:	438a      	bics	r2, r1
  348796:	50e2      	str	r2, [r4, r3]
  348798:	239a      	movs	r3, #154
  34879a:	005b      	lsls	r3, r3, #1
  34879c:	50e5      	str	r5, [r4, r3]
  34879e:	239c      	movs	r3, #156
  3487a0:	005b      	lsls	r3, r3, #1
  3487a2:	50e5      	str	r5, [r4, r3]
  3487a4:	239e      	movs	r3, #158
  3487a6:	005b      	lsls	r3, r3, #1
  3487a8:	50e5      	str	r5, [r4, r3]
  3487aa:	2394      	movs	r3, #148
  3487ac:	009b      	lsls	r3, r3, #2
  3487ae:	58e2      	ldr	r2, [r4, r3]
  3487b0:	1c20      	adds	r0, r4, #0
  3487b2:	2100      	movs	r1, #0
  3487b4:	6455      	str	r5, [r2, #68]
  3487b6:	6415      	str	r5, [r2, #64]
  3487b8:	58e3      	ldr	r3, [r4, r3]
  3487ba:	649d      	str	r5, [r3, #72]
  3487bc:	f7fd f9d4 	bl	345b68 <_ZN7Vehicle18_adjustEnginePitchEj>
  3487c0:	23f7      	movs	r3, #247
  3487c2:	009b      	lsls	r3, r3, #2
  3487c4:	50e5      	str	r5, [r4, r3]
  3487c6:	23f8      	movs	r3, #248
  3487c8:	009b      	lsls	r3, r3, #2
  3487ca:	50e5      	str	r5, [r4, r3]
  3487cc:	bd70      	pop	{r4, r5, r6, pc}
