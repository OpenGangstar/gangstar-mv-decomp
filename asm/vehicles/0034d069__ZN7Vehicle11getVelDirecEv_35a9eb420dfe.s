/* _ZN7Vehicle11getVelDirecEv
 * Vehicle::getVelDirec()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63893
 * Address: 0x0034d069  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63893
 * Status: analysis listing
 */

0034d068 <_ZN7Vehicle11getVelDirecEv>:
  34d068:	b5f0      	push	{r4, r5, r6, r7, lr}
  34d06a:	4657      	mov	r7, sl
  34d06c:	4646      	mov	r6, r8
  34d06e:	b4c0      	push	{r6, r7}
  34d070:	b085      	sub	sp, #20
  34d072:	1c04      	adds	r4, r0, #0
  34d074:	f752 fb54 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  34d078:	2800      	cmp	r0, #0
  34d07a:	d052      	beq.n	34d122 <_ZN7Vehicle11getVelDirecEv+0xba>
  34d07c:	2394      	movs	r3, #148
  34d07e:	009b      	lsls	r3, r3, #2
  34d080:	58e3      	ldr	r3, [r4, r3]
  34d082:	ad01      	add	r5, sp, #4
  34d084:	1c28      	adds	r0, r5, #0
  34d086:	6c5f      	ldr	r7, [r3, #68]
  34d088:	6c1e      	ldr	r6, [r3, #64]
  34d08a:	6823      	ldr	r3, [r4, #0]
  34d08c:	1c21      	adds	r1, r4, #0
  34d08e:	6e9b      	ldr	r3, [r3, #104]
  34d090:	4798      	blx	r3
  34d092:	9b01      	ldr	r3, [sp, #4]
  34d094:	1c31      	adds	r1, r6, #0
  34d096:	1c30      	adds	r0, r6, #0
  34d098:	4698      	mov	r8, r3
  34d09a:	686b      	ldr	r3, [r5, #4]
  34d09c:	68ad      	ldr	r5, [r5, #8]
  34d09e:	469a      	mov	sl, r3
  34d0a0:	f732 e874 	blx	27f18c <_stack+0x1ff18c>
  34d0a4:	1c39      	adds	r1, r7, #0
  34d0a6:	1c04      	adds	r4, r0, #0
  34d0a8:	1c38      	adds	r0, r7, #0
  34d0aa:	f732 e870 	blx	27f18c <_stack+0x1ff18c>
  34d0ae:	1c01      	adds	r1, r0, #0
  34d0b0:	1c20      	adds	r0, r4, #0
  34d0b2:	f731 ef94 	blx	27efdc <_stack+0x1fefdc>
  34d0b6:	2100      	movs	r1, #0
  34d0b8:	f731 ef90 	blx	27efdc <_stack+0x1fefdc>
  34d0bc:	f731 ee0e 	blx	27ecdc <_stack+0x1fecdc>
  34d0c0:	f731 eb36 	blx	27e730 <_stack+0x1fe730>
  34d0c4:	f731 ed6e 	blx	27eba4 <_stack+0x1feba4>
  34d0c8:	4919      	ldr	r1, [pc, #100]	(34d130 <_ZN7Vehicle11getVelDirecEv+0xc8>)
  34d0ca:	f731 ebb6 	blx	27e838 <_stack+0x1fe838>
  34d0ce:	2800      	cmp	r0, #0
  34d0d0:	d027      	beq.n	34d122 <_ZN7Vehicle11getVelDirecEv+0xba>
  34d0d2:	1c31      	adds	r1, r6, #0
  34d0d4:	4640      	mov	r0, r8
  34d0d6:	f732 e85a 	blx	27f18c <_stack+0x1ff18c>
  34d0da:	4651      	mov	r1, sl
  34d0dc:	1c04      	adds	r4, r0, #0
  34d0de:	1c38      	adds	r0, r7, #0
  34d0e0:	f732 e854 	blx	27f18c <_stack+0x1ff18c>
  34d0e4:	1c01      	adds	r1, r0, #0
  34d0e6:	1c20      	adds	r0, r4, #0
  34d0e8:	f731 ef78 	blx	27efdc <_stack+0x1fefdc>
  34d0ec:	2100      	movs	r1, #0
  34d0ee:	1c04      	adds	r4, r0, #0
  34d0f0:	1c28      	adds	r0, r5, #0
  34d0f2:	f732 e84c 	blx	27f18c <_stack+0x1ff18c>
  34d0f6:	1c01      	adds	r1, r0, #0
  34d0f8:	1c20      	adds	r0, r4, #0
  34d0fa:	f731 ef70 	blx	27efdc <_stack+0x1fefdc>
  34d0fe:	2100      	movs	r1, #0
  34d100:	1c04      	adds	r4, r0, #0
  34d102:	f731 ea3e 	blx	27e580 <_stack+0x1fe580>
  34d106:	1c03      	adds	r3, r0, #0
  34d108:	2002      	movs	r0, #2
  34d10a:	2b00      	cmp	r3, #0
  34d10c:	d10a      	bne.n	34d124 <_ZN7Vehicle11getVelDirecEv+0xbc>
  34d10e:	1c20      	adds	r0, r4, #0
  34d110:	2100      	movs	r1, #0
  34d112:	f731 eb92 	blx	27e838 <_stack+0x1fe838>
  34d116:	1c03      	adds	r3, r0, #0
  34d118:	2001      	movs	r0, #1
  34d11a:	2b00      	cmp	r3, #0
  34d11c:	d102      	bne.n	34d124 <_ZN7Vehicle11getVelDirecEv+0xbc>
  34d11e:	2003      	movs	r0, #3
  34d120:	e000      	b.n	34d124 <_ZN7Vehicle11getVelDirecEv+0xbc>
  34d122:	2000      	movs	r0, #0
  34d124:	b005      	add	sp, #20
  34d126:	bc0c      	pop	{r2, r3}
  34d128:	4690      	mov	r8, r2
  34d12a:	469a      	mov	sl, r3
  34d12c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34d12e:	46c0      	nop			(mov r8, r8)
  34d130:	3727c5ac 	.word	0x3727c5ac
