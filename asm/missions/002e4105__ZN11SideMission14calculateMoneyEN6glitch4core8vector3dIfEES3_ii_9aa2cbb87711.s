/* _ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii
 * SideMission::calculateMoney(glitch::core::vector3d<float>, glitch::core::vector3d<float>, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50737
 * Address: 0x002e4105  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50737
 * Status: analysis listing
 */

002e4104 <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>:
  2e4104:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e4106:	4657      	mov	r7, sl
  2e4108:	4646      	mov	r6, r8
  2e410a:	b4c0      	push	{r6, r7}
  2e410c:	1c05      	adds	r5, r0, #0
  2e410e:	1c0c      	adds	r4, r1, #0
  2e4110:	6800      	ldr	r0, [r0, #0]
  2e4112:	6809      	ldr	r1, [r1, #0]
  2e4114:	4690      	mov	r8, r2
  2e4116:	469a      	mov	sl, r3
  2e4118:	f79a ebc4 	blx	27e8a4 <_stack+0x1fe8a4>
  2e411c:	6861      	ldr	r1, [r4, #4]
  2e411e:	1c06      	adds	r6, r0, #0
  2e4120:	6868      	ldr	r0, [r5, #4]
  2e4122:	f79a ebc0 	blx	27e8a4 <_stack+0x1fe8a4>
  2e4126:	68a1      	ldr	r1, [r4, #8]
  2e4128:	1c07      	adds	r7, r0, #0
  2e412a:	68a8      	ldr	r0, [r5, #8]
  2e412c:	f79a ebba 	blx	27e8a4 <_stack+0x1fe8a4>
  2e4130:	1c31      	adds	r1, r6, #0
  2e4132:	1c04      	adds	r4, r0, #0
  2e4134:	1c30      	adds	r0, r6, #0
  2e4136:	f79b e82a 	blx	27f18c <_stack+0x1ff18c>
  2e413a:	1c39      	adds	r1, r7, #0
  2e413c:	1c05      	adds	r5, r0, #0
  2e413e:	1c38      	adds	r0, r7, #0
  2e4140:	f79b e824 	blx	27f18c <_stack+0x1ff18c>
  2e4144:	1c01      	adds	r1, r0, #0
  2e4146:	1c28      	adds	r0, r5, #0
  2e4148:	f79a ef48 	blx	27efdc <_stack+0x1fefdc>
  2e414c:	1c21      	adds	r1, r4, #0
  2e414e:	1c05      	adds	r5, r0, #0
  2e4150:	1c20      	adds	r0, r4, #0
  2e4152:	f79b e81c 	blx	27f18c <_stack+0x1ff18c>
  2e4156:	1c01      	adds	r1, r0, #0
  2e4158:	1c28      	adds	r0, r5, #0
  2e415a:	f79a ef40 	blx	27efdc <_stack+0x1fefdc>
  2e415e:	f79a edbe 	blx	27ecdc <_stack+0x1fecdc>
  2e4162:	f79a eae6 	blx	27e730 <_stack+0x1fe730>
  2e4166:	1c04      	adds	r4, r0, #0
  2e4168:	4640      	mov	r0, r8
  2e416a:	1c0d      	adds	r5, r1, #0
  2e416c:	f79a ee10 	blx	27ed90 <_stack+0x1fed90>
  2e4170:	1c29      	adds	r1, r5, #0
  2e4172:	1c06      	adds	r6, r0, #0
  2e4174:	1c20      	adds	r0, r4, #0
  2e4176:	f79a ed16 	blx	27eba4 <_stack+0x1feba4>
  2e417a:	4909      	ldr	r1, [pc, #36]	(2e41a0 <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii+0x9c>)
  2e417c:	f79a ef9a 	blx	27f0b4 <_stack+0x1ff0b4>
  2e4180:	1c01      	adds	r1, r0, #0
  2e4182:	1c30      	adds	r0, r6, #0
  2e4184:	f79b e802 	blx	27f18c <_stack+0x1ff18c>
  2e4188:	1c04      	adds	r4, r0, #0
  2e418a:	4650      	mov	r0, sl
  2e418c:	f79a ee00 	blx	27ed90 <_stack+0x1fed90>
  2e4190:	1c01      	adds	r1, r0, #0
  2e4192:	1c20      	adds	r0, r4, #0
  2e4194:	f79a effa 	blx	27f18c <_stack+0x1ff18c>
  2e4198:	bc0c      	pop	{r2, r3}
  2e419a:	4690      	mov	r8, r2
  2e419c:	469a      	mov	sl, r3
  2e419e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e41a0:	47c35000 	.word	0x47c35000
