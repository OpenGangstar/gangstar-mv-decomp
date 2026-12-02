/* _ZN4Moto6WarmUpEv
 * Moto::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45958
 * Address: 0x00343ea1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45958
 * Status: analysis listing
 */

00343ea0 <_ZN4Moto6WarmUpEv>:
  343ea0:	b570      	push	{r4, r5, r6, lr}
  343ea2:	4c0a      	ldr	r4, [pc, #40]	(343ecc <_ZN4Moto6WarmUpEv+0x2c>)
  343ea4:	1c05      	adds	r5, r0, #0
  343ea6:	f75b fbdd 	bl	29f664 <_ZN11LevelObject6WarmUpEv>
  343eaa:	4b09      	ldr	r3, [pc, #36]	(343ed0 <_ZN4Moto6WarmUpEv+0x30>)
  343eac:	447c      	add	r4, pc
  343eae:	2624      	movs	r6, #36
  343eb0:	58e4      	ldr	r4, [r4, r3]
  343eb2:	5dab      	ldrb	r3, [r5, r6]
  343eb4:	5ce3      	ldrb	r3, [r4, r3]
  343eb6:	2bff      	cmp	r3, #255
  343eb8:	d007      	beq.n	343eca <_ZN4Moto6WarmUpEv+0x2a>
  343eba:	f76f fd35 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  343ebe:	5dab      	ldrb	r3, [r5, r6]
  343ec0:	1c2a      	adds	r2, r5, #0
  343ec2:	5ce1      	ldrb	r1, [r4, r3]
  343ec4:	2315      	movs	r3, #21
  343ec6:	f76f fc5b 	bl	2b3780 <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
  343eca:	bd70      	pop	{r4, r5, r6, pc}
  343ecc:	0032fcd8 	.word	0x0032fcd8
  343ed0:	00001e74 	.word	0x00001e74
