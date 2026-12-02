/* _ZN20AnimatorTreeSelector16setBlend2WeightsEiff
 * AnimatorTreeSelector::setBlend2Weights(int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59385
 * Address: 0x00332fad  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59385
 * Status: analysis listing
 */

00332fac <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff>:
  332fac:	b5f0      	push	{r4, r5, r6, r7, lr}
  332fae:	4647      	mov	r7, r8
  332fb0:	b480      	push	{r7}
  332fb2:	1c04      	adds	r4, r0, #0
  332fb4:	1c0d      	adds	r5, r1, #0
  332fb6:	1c10      	adds	r0, r2, #0
  332fb8:	2100      	movs	r1, #0
  332fba:	1c17      	adds	r7, r2, #0
  332fbc:	1c1e      	adds	r6, r3, #0
  332fbe:	f74b ec3c 	blx	27e838 <_stack+0x1fe838>
  332fc2:	2800      	cmp	r0, #0
  332fc4:	d15e      	bne.n	333084 <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0xd8>
  332fc6:	1c38      	adds	r0, r7, #0
  332fc8:	2100      	movs	r1, #0
  332fca:	f74b ee0a 	blx	27ebe0 <_stack+0x1febe0>
  332fce:	2800      	cmp	r0, #0
  332fd0:	d141      	bne.n	333056 <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0xaa>
  332fd2:	1c20      	adds	r0, r4, #0
  332fd4:	2102      	movs	r1, #2
  332fd6:	1c2a      	adds	r2, r5, #0
  332fd8:	f7ff fe08 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332fdc:	1c30      	adds	r0, r6, #0
  332fde:	2100      	movs	r1, #0
  332fe0:	f74b ec2a 	blx	27e838 <_stack+0x1fe838>
  332fe4:	2800      	cmp	r0, #0
  332fe6:	d141      	bne.n	33306c <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0xc0>
  332fe8:	1c30      	adds	r0, r6, #0
  332fea:	2100      	movs	r1, #0
  332fec:	f74b edf8 	blx	27ebe0 <_stack+0x1febe0>
  332ff0:	2800      	cmp	r0, #0
  332ff2:	d141      	bne.n	333078 <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0xcc>
  332ff4:	1c20      	adds	r0, r4, #0
  332ff6:	2103      	movs	r1, #3
  332ff8:	1c2a      	adds	r2, r5, #0
  332ffa:	f7ff fdf7 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332ffe:	4d24      	ldr	r5, [pc, #144]	(333090 <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0xe4>)
  333000:	402f      	ands	r7, r5
  333002:	46b8      	mov	r8, r7
  333004:	1c2f      	adds	r7, r5, #0
  333006:	4037      	ands	r7, r6
  333008:	1c39      	adds	r1, r7, #0
  33300a:	4640      	mov	r0, r8
  33300c:	f74b efe6 	blx	27efdc <_stack+0x1fefdc>
  333010:	1c03      	adds	r3, r0, #0
  333012:	402b      	ands	r3, r5
  333014:	1c06      	adds	r6, r0, #0
  333016:	2200      	movs	r2, #0
  333018:	1c20      	adds	r0, r4, #0
  33301a:	2101      	movs	r1, #1
  33301c:	f7ff fdf6 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  333020:	20fe      	movs	r0, #254
  333022:	1c31      	adds	r1, r6, #0
  333024:	0580      	lsls	r0, r0, #22
  333026:	f74b ec3e 	blx	27e8a4 <_stack+0x1fe8a4>
  33302a:	1c03      	adds	r3, r0, #0
  33302c:	402b      	ands	r3, r5
  33302e:	1c20      	adds	r0, r4, #0
  333030:	2101      	movs	r1, #1
  333032:	2201      	movs	r2, #1
  333034:	f7ff fdea 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  333038:	4643      	mov	r3, r8
  33303a:	1c20      	adds	r0, r4, #0
  33303c:	2102      	movs	r1, #2
  33303e:	2200      	movs	r2, #0
  333040:	f7ff fde4 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  333044:	1c3b      	adds	r3, r7, #0
  333046:	1c20      	adds	r0, r4, #0
  333048:	2102      	movs	r1, #2
  33304a:	2201      	movs	r2, #1
  33304c:	f7ff fdde 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  333050:	bc04      	pop	{r2}
  333052:	4690      	mov	r8, r2
  333054:	bdf0      	pop	{r4, r5, r6, r7, pc}
  333056:	1c20      	adds	r0, r4, #0
  333058:	2102      	movs	r1, #2
  33305a:	1c6a      	adds	r2, r5, #1
  33305c:	f7ff fdc6 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  333060:	1c30      	adds	r0, r6, #0
  333062:	2100      	movs	r1, #0
  333064:	f74b ebe8 	blx	27e838 <_stack+0x1fe838>
  333068:	2800      	cmp	r0, #0
  33306a:	d0bd      	beq.n	332fe8 <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0x3c>
  33306c:	1d2a      	adds	r2, r5, #4
  33306e:	1c20      	adds	r0, r4, #0
  333070:	2103      	movs	r1, #3
  333072:	f7ff fdbb 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  333076:	e7c2      	b.n	332ffe <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0x52>
  333078:	1cea      	adds	r2, r5, #3
  33307a:	1c20      	adds	r0, r4, #0
  33307c:	2103      	movs	r1, #3
  33307e:	f7ff fdb5 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  333082:	e7bc      	b.n	332ffe <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0x52>
  333084:	1caa      	adds	r2, r5, #2
  333086:	1c20      	adds	r0, r4, #0
  333088:	2102      	movs	r1, #2
  33308a:	f7ff fdaf 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  33308e:	e7a5      	b.n	332fdc <_ZN20AnimatorTreeSelector16setBlend2WeightsEiff+0x30>
  333090:	7fffffff 	.word	0x7fffffff
