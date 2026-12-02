/* _ZN9Character26closeVehicleDoorFromInsideEb
 * Character::closeVehicleDoorFromInside(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53183
 * Address: 0x00315dbd  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53183
 * Status: analysis listing
 */

00315dbc <_ZN9Character26closeVehicleDoorFromInsideEb>:
  315dbc:	b5f0      	push	{r4, r5, r6, r7, lr}
  315dbe:	23ab      	movs	r3, #171
  315dc0:	00db      	lsls	r3, r3, #3
  315dc2:	58c2      	ldr	r2, [r0, r3]
  315dc4:	b085      	sub	sp, #20
  315dc6:	1c04      	adds	r4, r0, #0
  315dc8:	1c0e      	adds	r6, r1, #0
  315dca:	2a00      	cmp	r2, #0
  315dcc:	d039      	beq.n	315e42 <_ZN9Character26closeVehicleDoorFromInsideEb+0x86>
  315dce:	23ac      	movs	r3, #172
  315dd0:	005b      	lsls	r3, r3, #1
  315dd2:	58d1      	ldr	r1, [r2, r3]
  315dd4:	2900      	cmp	r1, #0
  315dd6:	d002      	beq.n	315dde <_ZN9Character26closeVehicleDoorFromInsideEb+0x22>
  315dd8:	6902      	ldr	r2, [r0, #16]
  315dda:	f7ff fd69 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  315dde:	2e00      	cmp	r6, #0
  315de0:	d131      	bne.n	315e46 <_ZN9Character26closeVehicleDoorFromInsideEb+0x8a>
  315de2:	23ce      	movs	r3, #206
  315de4:	00db      	lsls	r3, r3, #3
  315de6:	2202      	movs	r2, #2
  315de8:	50e2      	str	r2, [r4, r3]
  315dea:	23ab      	movs	r3, #171
  315dec:	00db      	lsls	r3, r3, #3
  315dee:	58e0      	ldr	r0, [r4, r3]
  315df0:	f030 fb8c 	bl	34650c <_ZN7Vehicle36getRightCloseDoorFromInsideAnimationEv>
  315df4:	1c07      	adds	r7, r0, #0
  315df6:	25ab      	movs	r5, #171
  315df8:	00ed      	lsls	r5, r5, #3
  315dfa:	5960      	ldr	r0, [r4, r5]
  315dfc:	23be      	movs	r3, #190
  315dfe:	005b      	lsls	r3, r3, #1
  315e00:	6802      	ldr	r2, [r0, #0]
  315e02:	1c31      	adds	r1, r6, #0
  315e04:	58d3      	ldr	r3, [r2, r3]
  315e06:	4798      	blx	r3
  315e08:	2800      	cmp	r0, #0
  315e0a:	d01a      	beq.n	315e42 <_ZN9Character26closeVehicleDoorFromInsideEb+0x86>
  315e0c:	f789 fa1e 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  315e10:	1c23      	adds	r3, r4, #0
  315e12:	332c      	adds	r3, #44
  315e14:	1c19      	adds	r1, r3, #0
  315e16:	228e      	movs	r2, #142
  315e18:	9700      	str	r7, [sp, #0]
  315e1a:	f01a f80d 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  315e1e:	6821      	ldr	r1, [r4, #0]
  315e20:	2200      	movs	r2, #0
  315e22:	23c4      	movs	r3, #196
  315e24:	9200      	str	r2, [sp, #0]
  315e26:	9201      	str	r2, [sp, #4]
  315e28:	9202      	str	r2, [sp, #8]
  315e2a:	005b      	lsls	r3, r3, #1
  315e2c:	22fe      	movs	r2, #254
  315e2e:	58cf      	ldr	r7, [r1, r3]
  315e30:	1c20      	adds	r0, r4, #0
  315e32:	218e      	movs	r1, #142
  315e34:	0592      	lsls	r2, r2, #22
  315e36:	2300      	movs	r3, #0
  315e38:	47b8      	blx	r7
  315e3a:	5960      	ldr	r0, [r4, r5]
  315e3c:	1c31      	adds	r1, r6, #0
  315e3e:	f030 fae3 	bl	346408 <_ZN7Vehicle9closeDoorEb>
  315e42:	b005      	add	sp, #20
  315e44:	bdf0      	pop	{r4, r5, r6, r7, pc}
  315e46:	23ce      	movs	r3, #206
  315e48:	00db      	lsls	r3, r3, #3
  315e4a:	2201      	movs	r2, #1
  315e4c:	50e2      	str	r2, [r4, r3]
  315e4e:	23ab      	movs	r3, #171
  315e50:	00db      	lsls	r3, r3, #3
  315e52:	58e0      	ldr	r0, [r4, r3]
  315e54:	f030 fb58 	bl	346508 <_ZN7Vehicle35getLeftCloseDoorFromInsideAnimationEv>
  315e58:	1c07      	adds	r7, r0, #0
  315e5a:	e7cc      	b.n	315df6 <_ZN9Character26closeVehicleDoorFromInsideEb+0x3a>
