/* _ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff
 * AnimatorTreeSelector::setBlend2_5Weights(int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66199
 * Address: 0x00333095  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66199
 * Status: analysis listing
 */

00333094 <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff>:
  333094:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  333096:	1c04      	adds	r4, r0, #0
  333098:	1c0e      	adds	r6, r1, #0
  33309a:	1c18      	adds	r0, r3, #0
  33309c:	2100      	movs	r1, #0
  33309e:	1c17      	adds	r7, r2, #0
  3330a0:	1c1d      	adds	r5, r3, #0
  3330a2:	f74b ebca 	blx	27e838 <_stack+0x1fe838>
  3330a6:	2800      	cmp	r0, #0
  3330a8:	d13e      	bne.n	333128 <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff+0x94>
  3330aa:	1c28      	adds	r0, r5, #0
  3330ac:	2100      	movs	r1, #0
  3330ae:	f74b ed98 	blx	27ebe0 <_stack+0x1febe0>
  3330b2:	2800      	cmp	r0, #0
  3330b4:	d136      	bne.n	333124 <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff+0x90>
  3330b6:	1c20      	adds	r0, r4, #0
  3330b8:	2102      	movs	r1, #2
  3330ba:	1c32      	adds	r2, r6, #0
  3330bc:	f7ff fd96 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  3330c0:	1c20      	adds	r0, r4, #0
  3330c2:	2103      	movs	r1, #3
  3330c4:	1c32      	adds	r2, r6, #0
  3330c6:	f7ff fd91 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  3330ca:	4918      	ldr	r1, [pc, #96]	(33312c <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff+0x98>)
  3330cc:	1c38      	adds	r0, r7, #0
  3330ce:	f74b eff2 	blx	27f0b4 <_stack+0x1ff0b4>
  3330d2:	21fe      	movs	r1, #254
  3330d4:	0589      	lsls	r1, r1, #22
  3330d6:	1c05      	adds	r5, r0, #0
  3330d8:	f74b ebae 	blx	27e838 <_stack+0x1fe838>
  3330dc:	2800      	cmp	r0, #0
  3330de:	d001      	beq.n	3330e4 <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff+0x50>
  3330e0:	25fe      	movs	r5, #254
  3330e2:	05ad      	lsls	r5, r5, #22
  3330e4:	1c2b      	adds	r3, r5, #0
  3330e6:	1c20      	adds	r0, r4, #0
  3330e8:	2200      	movs	r2, #0
  3330ea:	2101      	movs	r1, #1
  3330ec:	f7ff fd8e 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  3330f0:	20fe      	movs	r0, #254
  3330f2:	1c29      	adds	r1, r5, #0
  3330f4:	0580      	lsls	r0, r0, #22
  3330f6:	f74b ebd6 	blx	27e8a4 <_stack+0x1fe8a4>
  3330fa:	2101      	movs	r1, #1
  3330fc:	1c03      	adds	r3, r0, #0
  3330fe:	2201      	movs	r2, #1
  333100:	1c20      	adds	r0, r4, #0
  333102:	f7ff fd83 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  333106:	23fc      	movs	r3, #252
  333108:	1c20      	adds	r0, r4, #0
  33310a:	2102      	movs	r1, #2
  33310c:	2200      	movs	r2, #0
  33310e:	059b      	lsls	r3, r3, #22
  333110:	f7ff fd7c 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  333114:	23fc      	movs	r3, #252
  333116:	1c20      	adds	r0, r4, #0
  333118:	2102      	movs	r1, #2
  33311a:	2201      	movs	r2, #1
  33311c:	059b      	lsls	r3, r3, #22
  33311e:	f7ff fd75 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  333122:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  333124:	3602      	adds	r6, #2
  333126:	e7c6      	b.n	3330b6 <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff+0x22>
  333128:	3601      	adds	r6, #1
  33312a:	e7c4      	b.n	3330b6 <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff+0x22>
  33312c:	43200000 	.word	0x43200000
