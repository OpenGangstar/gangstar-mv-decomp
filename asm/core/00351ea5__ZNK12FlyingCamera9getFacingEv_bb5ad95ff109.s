/* _ZNK12FlyingCamera9getFacingEv
 * FlyingCamera::getFacing() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62544
 * Address: 0x00351ea5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62544
 * Status: analysis listing
 */

00351ea4 <_ZNK12FlyingCamera9getFacingEv>:
  351ea4:	b530      	push	{r4, r5, lr}
  351ea6:	2300      	movs	r3, #0
  351ea8:	6003      	str	r3, [r0, #0]
  351eaa:	6043      	str	r3, [r0, #4]
  351eac:	6083      	str	r3, [r0, #8]
  351eae:	6849      	ldr	r1, [r1, #4]
  351eb0:	b085      	sub	sp, #20
  351eb2:	1c04      	adds	r4, r0, #0
  351eb4:	2900      	cmp	r1, #0
  351eb6:	d00a      	beq.n	351ece <_ZNK12FlyingCamera9getFacingEv+0x2a>
  351eb8:	680b      	ldr	r3, [r1, #0]
  351eba:	ad01      	add	r5, sp, #4
  351ebc:	1c28      	adds	r0, r5, #0
  351ebe:	6e9b      	ldr	r3, [r3, #104]
  351ec0:	4798      	blx	r3
  351ec2:	9b01      	ldr	r3, [sp, #4]
  351ec4:	6023      	str	r3, [r4, #0]
  351ec6:	686b      	ldr	r3, [r5, #4]
  351ec8:	6063      	str	r3, [r4, #4]
  351eca:	68ab      	ldr	r3, [r5, #8]
  351ecc:	60a3      	str	r3, [r4, #8]
  351ece:	b005      	add	sp, #20
  351ed0:	1c20      	adds	r0, r4, #0
  351ed2:	bd30      	pop	{r4, r5, pc}
