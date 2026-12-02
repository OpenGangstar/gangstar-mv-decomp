/* _ZN4NodeD1Ev
 * Node::~Node()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63815
 * Address: 0x002b357d  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Node; source-marker subsystem differs:world
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63815
 * Status: analysis listing
 */

002b357c <_ZN4NodeD1Ev>:
  2b357c:	b570      	push	{r4, r5, r6, lr}
  2b357e:	6841      	ldr	r1, [r0, #4]
  2b3580:	1c04      	adds	r4, r0, #0
  2b3582:	2900      	cmp	r1, #0
  2b3584:	d010      	beq.n	2b35a8 <_ZN4NodeD1Ev+0x2c>
  2b3586:	6905      	ldr	r5, [r0, #16]
  2b3588:	2d00      	cmp	r5, #0
  2b358a:	d004      	beq.n	2b3596 <_ZN4NodeD1Ev+0x1a>
  2b358c:	6883      	ldr	r3, [r0, #8]
  2b358e:	2200      	movs	r2, #0
  2b3590:	2000      	movs	r0, #0
  2b3592:	47a8      	blx	r5
  2b3594:	6861      	ldr	r1, [r4, #4]
  2b3596:	680b      	ldr	r3, [r1, #0]
  2b3598:	1c08      	adds	r0, r1, #0
  2b359a:	6e9b      	ldr	r3, [r3, #104]
  2b359c:	4798      	blx	r3
  2b359e:	6860      	ldr	r0, [r4, #4]
  2b35a0:	f058 fd78 	bl	30c094 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE>
  2b35a4:	2300      	movs	r3, #0
  2b35a6:	6063      	str	r3, [r4, #4]
  2b35a8:	68a0      	ldr	r0, [r4, #8]
  2b35aa:	2800      	cmp	r0, #0
  2b35ac:	d003      	beq.n	2b35b6 <_ZN4NodeD1Ev+0x3a>
  2b35ae:	f7cd ff33 	bl	281418 <_ZdaPv>
  2b35b2:	2300      	movs	r3, #0
  2b35b4:	60a3      	str	r3, [r4, #8]
  2b35b6:	1c20      	adds	r0, r4, #0
  2b35b8:	bd70      	pop	{r4, r5, r6, pc}
