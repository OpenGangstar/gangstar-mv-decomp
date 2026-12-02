/* _ZN7Vehicle6WarmUpEv
 * Vehicle::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70627
 * Address: 0x00348a09  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70627
 * Status: analysis listing
 */

00348a08 <_ZN7Vehicle6WarmUpEv>:
  348a08:	b570      	push	{r4, r5, r6, lr}
  348a0a:	4c0a      	ldr	r4, [pc, #40]	(348a34 <_ZN7Vehicle6WarmUpEv+0x2c>)
  348a0c:	1c05      	adds	r5, r0, #0
  348a0e:	f756 fe29 	bl	29f664 <_ZN11LevelObject6WarmUpEv>
  348a12:	4b09      	ldr	r3, [pc, #36]	(348a38 <_ZN7Vehicle6WarmUpEv+0x30>)
  348a14:	447c      	add	r4, pc
  348a16:	2624      	movs	r6, #36
  348a18:	58e4      	ldr	r4, [r4, r3]
  348a1a:	5dab      	ldrb	r3, [r5, r6]
  348a1c:	5ce3      	ldrb	r3, [r4, r3]
  348a1e:	2bff      	cmp	r3, #255
  348a20:	d007      	beq.n	348a32 <_ZN7Vehicle6WarmUpEv+0x2a>
  348a22:	f76a ff81 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  348a26:	5dab      	ldrb	r3, [r5, r6]
  348a28:	1c2a      	adds	r2, r5, #0
  348a2a:	5ce1      	ldrb	r1, [r4, r3]
  348a2c:	2311      	movs	r3, #17
  348a2e:	f76a fea7 	bl	2b3780 <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
  348a32:	bd70      	pop	{r4, r5, r6, pc}
  348a34:	0032b170 	.word	0x0032b170
  348a38:	00001e74 	.word	0x00001e74
