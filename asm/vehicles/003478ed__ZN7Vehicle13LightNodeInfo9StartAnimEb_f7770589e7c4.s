/* _ZN7Vehicle13LightNodeInfo9StartAnimEb
 * Vehicle::LightNodeInfo::StartAnim(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51526
 * Address: 0x003478ed  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51526
 * Status: analysis listing
 */

003478ec <_ZN7Vehicle13LightNodeInfo9StartAnimEb>:
  3478ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  3478ee:	6844      	ldr	r4, [r0, #4]
  3478f0:	b083      	sub	sp, #12
  3478f2:	1c0f      	adds	r7, r1, #0
  3478f4:	9400      	str	r4, [sp, #0]
  3478f6:	6883      	ldr	r3, [r0, #8]
  3478f8:	ad01      	add	r5, sp, #4
  3478fa:	ae02      	add	r6, sp, #8
  3478fc:	9301      	str	r3, [sp, #4]
  3478fe:	2c00      	cmp	r4, #0
  347900:	d022      	beq.n	347948 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x5c>
  347902:	1c20      	adds	r0, r4, #0
  347904:	f0a1 fdf6 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  347908:	6803      	ldr	r3, [r0, #0]
  34790a:	4283      	cmp	r3, r0
  34790c:	d01c      	beq.n	347948 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x5c>
  34790e:	681b      	ldr	r3, [r3, #0]
  347910:	4298      	cmp	r0, r3
  347912:	d1fc      	bne.n	34790e <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x22>
  347914:	1c20      	adds	r0, r4, #0
  347916:	f0a1 fded 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34791a:	6803      	ldr	r3, [r0, #0]
  34791c:	6898      	ldr	r0, [r3, #8]
  34791e:	6803      	ldr	r3, [r0, #0]
  347920:	6c5b      	ldr	r3, [r3, #68]
  347922:	4798      	blx	r3
  347924:	1e04      	subs	r4, r0, #0
  347926:	d00f      	beq.n	347948 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x5c>
  347928:	6823      	ldr	r3, [r4, #0]
  34792a:	1c20      	adds	r0, r4, #0
  34792c:	1c39      	adds	r1, r7, #0
  34792e:	6c1b      	ldr	r3, [r3, #64]
  347930:	4798      	blx	r3
  347932:	6823      	ldr	r3, [r4, #0]
  347934:	6921      	ldr	r1, [r4, #16]
  347936:	1c20      	adds	r0, r4, #0
  347938:	68db      	ldr	r3, [r3, #12]
  34793a:	4798      	blx	r3
  34793c:	6823      	ldr	r3, [r4, #0]
  34793e:	21fe      	movs	r1, #254
  347940:	1c20      	adds	r0, r4, #0
  347942:	6c9b      	ldr	r3, [r3, #72]
  347944:	0589      	lsls	r1, r1, #22
  347946:	4798      	blx	r3
  347948:	42b5      	cmp	r5, r6
  34794a:	d001      	beq.n	347950 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x64>
  34794c:	cd10      	ldmia	r5!, {r4}
  34794e:	e7d6      	b.n	3478fe <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x12>
  347950:	b003      	add	sp, #12
  347952:	bdf0      	pop	{r4, r5, r6, r7, pc}
