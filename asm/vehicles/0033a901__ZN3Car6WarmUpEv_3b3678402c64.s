/* _ZN3Car6WarmUpEv
 * Car::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64359
 * Address: 0x0033a901  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64359
 * Status: analysis listing
 */

0033a900 <_ZN3Car6WarmUpEv>:
  33a900:	b570      	push	{r4, r5, r6, lr}
  33a902:	4c0a      	ldr	r4, [pc, #40]	(33a92c <_ZN3Car6WarmUpEv+0x2c>)
  33a904:	1c05      	adds	r5, r0, #0
  33a906:	f764 fead 	bl	29f664 <_ZN11LevelObject6WarmUpEv>
  33a90a:	4b09      	ldr	r3, [pc, #36]	(33a930 <_ZN3Car6WarmUpEv+0x30>)
  33a90c:	447c      	add	r4, pc
  33a90e:	2624      	movs	r6, #36
  33a910:	58e4      	ldr	r4, [r4, r3]
  33a912:	5dab      	ldrb	r3, [r5, r6]
  33a914:	5ce3      	ldrb	r3, [r4, r3]
  33a916:	2bff      	cmp	r3, #255
  33a918:	d007      	beq.n	33a92a <_ZN3Car6WarmUpEv+0x2a>
  33a91a:	f779 f805 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a91e:	5dab      	ldrb	r3, [r5, r6]
  33a920:	1c2a      	adds	r2, r5, #0
  33a922:	5ce1      	ldrb	r1, [r4, r3]
  33a924:	231a      	movs	r3, #26
  33a926:	f778 ff2b 	bl	2b3780 <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
  33a92a:	bd70      	pop	{r4, r5, r6, pc}
  33a92c:	00339278 	.word	0x00339278
  33a930:	00001e74 	.word	0x00001e74
