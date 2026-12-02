/* _ZN7Vehicle13LightNodeInfo9ResetAnimEv
 * Vehicle::LightNodeInfo::ResetAnim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65245
 * Address: 0x00347889  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65245
 * Status: analysis listing
 */

00347888 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv>:
  347888:	b570      	push	{r4, r5, r6, lr}
  34788a:	6844      	ldr	r4, [r0, #4]
  34788c:	b082      	sub	sp, #8
  34788e:	ad01      	add	r5, sp, #4
  347890:	9400      	str	r4, [sp, #0]
  347892:	6883      	ldr	r3, [r0, #8]
  347894:	ae02      	add	r6, sp, #8
  347896:	9301      	str	r3, [sp, #4]
  347898:	2c00      	cmp	r4, #0
  34789a:	d021      	beq.n	3478e0 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x58>
  34789c:	1c20      	adds	r0, r4, #0
  34789e:	f0a1 fe29 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3478a2:	6803      	ldr	r3, [r0, #0]
  3478a4:	4283      	cmp	r3, r0
  3478a6:	d01b      	beq.n	3478e0 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x58>
  3478a8:	681b      	ldr	r3, [r3, #0]
  3478aa:	4298      	cmp	r0, r3
  3478ac:	d1fc      	bne.n	3478a8 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x20>
  3478ae:	1c20      	adds	r0, r4, #0
  3478b0:	f0a1 fe20 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3478b4:	6803      	ldr	r3, [r0, #0]
  3478b6:	6898      	ldr	r0, [r3, #8]
  3478b8:	6803      	ldr	r3, [r0, #0]
  3478ba:	6c5b      	ldr	r3, [r3, #68]
  3478bc:	4798      	blx	r3
  3478be:	1e04      	subs	r4, r0, #0
  3478c0:	d00e      	beq.n	3478e0 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x58>
  3478c2:	6823      	ldr	r3, [r4, #0]
  3478c4:	1c20      	adds	r0, r4, #0
  3478c6:	2100      	movs	r1, #0
  3478c8:	6c1b      	ldr	r3, [r3, #64]
  3478ca:	4798      	blx	r3
  3478cc:	6823      	ldr	r3, [r4, #0]
  3478ce:	6921      	ldr	r1, [r4, #16]
  3478d0:	1c20      	adds	r0, r4, #0
  3478d2:	68db      	ldr	r3, [r3, #12]
  3478d4:	4798      	blx	r3
  3478d6:	6823      	ldr	r3, [r4, #0]
  3478d8:	1c20      	adds	r0, r4, #0
  3478da:	2100      	movs	r1, #0
  3478dc:	6c9b      	ldr	r3, [r3, #72]
  3478de:	4798      	blx	r3
  3478e0:	42b5      	cmp	r5, r6
  3478e2:	d001      	beq.n	3478e8 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x60>
  3478e4:	cd10      	ldmia	r5!, {r4}
  3478e6:	e7d7      	b.n	347898 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x10>
  3478e8:	b002      	add	sp, #8
  3478ea:	bd70      	pop	{r4, r5, r6, pc}
