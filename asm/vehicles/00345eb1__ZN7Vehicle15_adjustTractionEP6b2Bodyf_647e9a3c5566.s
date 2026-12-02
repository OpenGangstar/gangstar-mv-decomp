/* _ZN7Vehicle15_adjustTractionEP6b2Bodyf
 * Vehicle::_adjustTraction(b2Body*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53922
 * Address: 0x00345eb1  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53922
 * Status: analysis listing
 */

00345eb0 <_ZN7Vehicle15_adjustTractionEP6b2Bodyf>:
  345eb0:	b5f0      	push	{r4, r5, r6, r7, lr}
  345eb2:	4657      	mov	r7, sl
  345eb4:	464e      	mov	r6, r9
  345eb6:	4645      	mov	r5, r8
  345eb8:	b4e0      	push	{r5, r6, r7}
  345eba:	6c4b      	ldr	r3, [r1, #68]
  345ebc:	690f      	ldr	r7, [r1, #16]
  345ebe:	1c0c      	adds	r4, r1, #0
  345ec0:	4698      	mov	r8, r3
  345ec2:	6c0b      	ldr	r3, [r1, #64]
  345ec4:	1c15      	adds	r5, r2, #0
  345ec6:	4699      	mov	r9, r3
  345ec8:	68cb      	ldr	r3, [r1, #12]
  345eca:	4648      	mov	r0, r9
  345ecc:	1c19      	adds	r1, r3, #0
  345ece:	469a      	mov	sl, r3
  345ed0:	f739 e95c 	blx	27f18c <_stack+0x1ff18c>
  345ed4:	1c39      	adds	r1, r7, #0
  345ed6:	1c06      	adds	r6, r0, #0
  345ed8:	4640      	mov	r0, r8
  345eda:	f739 e958 	blx	27f18c <_stack+0x1ff18c>
  345ede:	1c01      	adds	r1, r0, #0
  345ee0:	1c30      	adds	r0, r6, #0
  345ee2:	f739 e87c 	blx	27efdc <_stack+0x1fefdc>
  345ee6:	1c01      	adds	r1, r0, #0
  345ee8:	1c28      	adds	r0, r5, #0
  345eea:	f739 e950 	blx	27f18c <_stack+0x1ff18c>
  345eee:	1c39      	adds	r1, r7, #0
  345ef0:	1c05      	adds	r5, r0, #0
  345ef2:	f739 e94c 	blx	27f18c <_stack+0x1ff18c>
  345ef6:	1c01      	adds	r1, r0, #0
  345ef8:	4640      	mov	r0, r8
  345efa:	f738 ecd4 	blx	27e8a4 <_stack+0x1fe8a4>
  345efe:	4651      	mov	r1, sl
  345f00:	6460      	str	r0, [r4, #68]
  345f02:	1c28      	adds	r0, r5, #0
  345f04:	f739 e942 	blx	27f18c <_stack+0x1ff18c>
  345f08:	1c01      	adds	r1, r0, #0
  345f0a:	4648      	mov	r0, r9
  345f0c:	f738 ecca 	blx	27e8a4 <_stack+0x1fe8a4>
  345f10:	6420      	str	r0, [r4, #64]
  345f12:	bc1c      	pop	{r2, r3, r4}
  345f14:	4690      	mov	r8, r2
  345f16:	4699      	mov	r9, r3
  345f18:	46a2      	mov	sl, r4
  345f1a:	bdf0      	pop	{r4, r5, r6, r7, pc}
