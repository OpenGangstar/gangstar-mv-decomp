/* _ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint
 * SideMission::isInCheckpointRange(glitch::core::vector3d<float>, Checkpoint*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63711
 * Address: 0x002e401d  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63711
 * Status: analysis listing
 */

002e401c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>:
  2e401c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e401e:	4647      	mov	r7, r8
  2e4020:	b480      	push	{r7}
  2e4022:	680b      	ldr	r3, [r1, #0]
  2e4024:	b084      	sub	sp, #16
  2e4026:	ad01      	add	r5, sp, #4
  2e4028:	6ddb      	ldr	r3, [r3, #92]
  2e402a:	1c06      	adds	r6, r0, #0
  2e402c:	1c28      	adds	r0, r5, #0
  2e402e:	1c0c      	adds	r4, r1, #0
  2e4030:	4798      	blx	r3
  2e4032:	6830      	ldr	r0, [r6, #0]
  2e4034:	9901      	ldr	r1, [sp, #4]
  2e4036:	f79a ec36 	blx	27e8a4 <_stack+0x1fe8a4>
  2e403a:	6869      	ldr	r1, [r5, #4]
  2e403c:	1c07      	adds	r7, r0, #0
  2e403e:	6870      	ldr	r0, [r6, #4]
  2e4040:	f79a ec30 	blx	27e8a4 <_stack+0x1fe8a4>
  2e4044:	68a9      	ldr	r1, [r5, #8]
  2e4046:	4680      	mov	r8, r0
  2e4048:	68b0      	ldr	r0, [r6, #8]
  2e404a:	f79a ec2c 	blx	27e8a4 <_stack+0x1fe8a4>
  2e404e:	1c39      	adds	r1, r7, #0
  2e4050:	1c05      	adds	r5, r0, #0
  2e4052:	1c38      	adds	r0, r7, #0
  2e4054:	f79b e89a 	blx	27f18c <_stack+0x1ff18c>
  2e4058:	4641      	mov	r1, r8
  2e405a:	1c06      	adds	r6, r0, #0
  2e405c:	4640      	mov	r0, r8
  2e405e:	f79b e896 	blx	27f18c <_stack+0x1ff18c>
  2e4062:	1c01      	adds	r1, r0, #0
  2e4064:	1c30      	adds	r0, r6, #0
  2e4066:	f79a efba 	blx	27efdc <_stack+0x1fefdc>
  2e406a:	1c29      	adds	r1, r5, #0
  2e406c:	1c06      	adds	r6, r0, #0
  2e406e:	1c28      	adds	r0, r5, #0
  2e4070:	f79b e88c 	blx	27f18c <_stack+0x1ff18c>
  2e4074:	1c01      	adds	r1, r0, #0
  2e4076:	1c30      	adds	r0, r6, #0
  2e4078:	f79a efb0 	blx	27efdc <_stack+0x1fefdc>
  2e407c:	f79a ee2e 	blx	27ecdc <_stack+0x1fecdc>
  2e4080:	f79a eb56 	blx	27e730 <_stack+0x1fe730>
  2e4084:	1c06      	adds	r6, r0, #0
  2e4086:	6ce0      	ldr	r0, [r4, #76]
  2e4088:	1c0f      	adds	r7, r1, #0
  2e408a:	f79a ee82 	blx	27ed90 <_stack+0x1fed90>
  2e408e:	1c39      	adds	r1, r7, #0
  2e4090:	1c04      	adds	r4, r0, #0
  2e4092:	1c30      	adds	r0, r6, #0
  2e4094:	f79a ed86 	blx	27eba4 <_stack+0x1feba4>
  2e4098:	1c01      	adds	r1, r0, #0
  2e409a:	1c20      	adds	r0, r4, #0
  2e409c:	2500      	movs	r5, #0
  2e409e:	f79a ec6e 	blx	27e97c <_stack+0x1fe97c>
  2e40a2:	2800      	cmp	r0, #0
  2e40a4:	d000      	beq.n	2e40a8 <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint+0x8c>
  2e40a6:	2501      	movs	r5, #1
  2e40a8:	062d      	lsls	r5, r5, #24
  2e40aa:	b004      	add	sp, #16
  2e40ac:	0e28      	lsrs	r0, r5, #24
  2e40ae:	bc04      	pop	{r2}
  2e40b0:	4690      	mov	r8, r2
  2e40b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
