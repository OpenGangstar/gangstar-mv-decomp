/* _ZN10Helicopter6WarmUpEv
 * Helicopter::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55011
 * Address: 0x00340935  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55011
 * Status: analysis listing
 */

00340934 <_ZN10Helicopter6WarmUpEv>:
  340934:	b570      	push	{r4, r5, r6, lr}
  340936:	4c0a      	ldr	r4, [pc, #40]	(340960 <_ZN10Helicopter6WarmUpEv+0x2c>)
  340938:	1c05      	adds	r5, r0, #0
  34093a:	f75e fe93 	bl	29f664 <_ZN11LevelObject6WarmUpEv>
  34093e:	4b09      	ldr	r3, [pc, #36]	(340964 <_ZN10Helicopter6WarmUpEv+0x30>)
  340940:	447c      	add	r4, pc
  340942:	2624      	movs	r6, #36
  340944:	58e4      	ldr	r4, [r4, r3]
  340946:	5dab      	ldrb	r3, [r5, r6]
  340948:	5ce3      	ldrb	r3, [r4, r3]
  34094a:	2bff      	cmp	r3, #255
  34094c:	d007      	beq.n	34095e <_ZN10Helicopter6WarmUpEv+0x2a>
  34094e:	f772 ffeb 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  340952:	5dab      	ldrb	r3, [r5, r6]
  340954:	1c2a      	adds	r2, r5, #0
  340956:	5ce1      	ldrb	r1, [r4, r3]
  340958:	231c      	movs	r3, #28
  34095a:	f772 ff11 	bl	2b3780 <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
  34095e:	bd70      	pop	{r4, r5, r6, pc}
  340960:	00333244 	.word	0x00333244
  340964:	00001e74 	.word	0x00001e74
