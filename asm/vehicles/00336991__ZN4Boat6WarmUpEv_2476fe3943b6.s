/* _ZN4Boat6WarmUpEv
 * Boat::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64831
 * Address: 0x00336991  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64831
 * Status: analysis listing
 */

00336990 <_ZN4Boat6WarmUpEv>:
  336990:	b570      	push	{r4, r5, r6, lr}
  336992:	4c0a      	ldr	r4, [pc, #40]	(3369bc <_ZN4Boat6WarmUpEv+0x2c>)
  336994:	1c05      	adds	r5, r0, #0
  336996:	f768 fe65 	bl	29f664 <_ZN11LevelObject6WarmUpEv>
  33699a:	4b09      	ldr	r3, [pc, #36]	(3369c0 <_ZN4Boat6WarmUpEv+0x30>)
  33699c:	447c      	add	r4, pc
  33699e:	2624      	movs	r6, #36
  3369a0:	58e4      	ldr	r4, [r4, r3]
  3369a2:	5dab      	ldrb	r3, [r5, r6]
  3369a4:	5ce3      	ldrb	r3, [r4, r3]
  3369a6:	2bff      	cmp	r3, #255
  3369a8:	d007      	beq.n	3369ba <_ZN4Boat6WarmUpEv+0x2a>
  3369aa:	f77c ffbd 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3369ae:	5dab      	ldrb	r3, [r5, r6]
  3369b0:	1c2a      	adds	r2, r5, #0
  3369b2:	5ce1      	ldrb	r1, [r4, r3]
  3369b4:	231a      	movs	r3, #26
  3369b6:	f77c fee3 	bl	2b3780 <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
  3369ba:	bd70      	pop	{r4, r5, r6, pc}
  3369bc:	0033d1e8 	.word	0x0033d1e8
  3369c0:	00001e74 	.word	0x00001e74
