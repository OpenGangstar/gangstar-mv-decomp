/* _ZN9Character6rotateEff
 * Character::rotate(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71203
 * Address: 0x003139d5  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71203
 * Status: analysis listing
 */

003139d4 <_ZN9Character6rotateEff>:
  3139d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3139d6:	4657      	mov	r7, sl
  3139d8:	464e      	mov	r6, r9
  3139da:	4645      	mov	r5, r8
  3139dc:	b4e0      	push	{r5, r6, r7}
  3139de:	1c05      	adds	r5, r0, #0
  3139e0:	6900      	ldr	r0, [r0, #16]
  3139e2:	b0a6      	sub	sp, #152
  3139e4:	1c0e      	adds	r6, r1, #0
  3139e6:	6803      	ldr	r3, [r0, #0]
  3139e8:	ac1e      	add	r4, sp, #120
  3139ea:	af22      	add	r7, sp, #136
  3139ec:	6b9b      	ldr	r3, [r3, #56]
  3139ee:	4798      	blx	r3
  3139f0:	aa01      	add	r2, sp, #4
  3139f2:	4690      	mov	r8, r2
  3139f4:	1c01      	adds	r1, r0, #0
  3139f6:	1c10      	adds	r0, r2, #0
  3139f8:	f7ff ffe2 	bl	3139c0 <_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2>
  3139fc:	4641      	mov	r1, r8
  3139fe:	1c20      	adds	r0, r4, #0
  313a00:	f7c7 fed2 	bl	2db7a8 <_ZN6glitch4core10quaternionaSERKNS0_8CMatrix4IfEE>
  313a04:	1c30      	adds	r0, r6, #0
  313a06:	4925      	ldr	r1, [pc, #148]	(313a9c <_ZN9Character6rotateEff+0xc8>)
  313a08:	f76b ebc0 	blx	27f18c <_stack+0x1ff18c>
  313a0c:	4681      	mov	r9, r0
  313a0e:	ae16      	add	r6, sp, #88
  313a10:	4649      	mov	r1, r9
  313a12:	1c38      	adds	r0, r7, #0
  313a14:	f7ff fc28 	bl	313268 <_ZN6glitch4core10quaternion3setEfff.clone.1>
  313a18:	1c30      	adds	r0, r6, #0
  313a1a:	1c39      	adds	r1, r7, #0
  313a1c:	1c22      	adds	r2, r4, #0
  313a1e:	f7f8 f9ff 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  313a22:	9b16      	ldr	r3, [sp, #88]
  313a24:	6928      	ldr	r0, [r5, #16]
  313a26:	229c      	movs	r2, #156
  313a28:	931e      	str	r3, [sp, #120]
  313a2a:	6873      	ldr	r3, [r6, #4]
  313a2c:	27ba      	movs	r7, #186
  313a2e:	1c21      	adds	r1, r4, #0
  313a30:	6063      	str	r3, [r4, #4]
  313a32:	68b3      	ldr	r3, [r6, #8]
  313a34:	00bf      	lsls	r7, r7, #2
  313a36:	4692      	mov	sl, r2
  313a38:	60a3      	str	r3, [r4, #8]
  313a3a:	68f3      	ldr	r3, [r6, #12]
  313a3c:	ae12      	add	r6, sp, #72
  313a3e:	60e3      	str	r3, [r4, #12]
  313a40:	6803      	ldr	r3, [r0, #0]
  313a42:	589b      	ldr	r3, [r3, r2]
  313a44:	4798      	blx	r3
  313a46:	59e8      	ldr	r0, [r5, r7]
  313a48:	6803      	ldr	r3, [r0, #0]
  313a4a:	6c1b      	ldr	r3, [r3, #64]
  313a4c:	4798      	blx	r3
  313a4e:	1c01      	adds	r1, r0, #0
  313a50:	4640      	mov	r0, r8
  313a52:	f7ff ffb5 	bl	3139c0 <_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2>
  313a56:	4641      	mov	r1, r8
  313a58:	1c20      	adds	r0, r4, #0
  313a5a:	f7c7 fea5 	bl	2db7a8 <_ZN6glitch4core10quaternionaSERKNS0_8CMatrix4IfEE>
  313a5e:	ab1a      	add	r3, sp, #104
  313a60:	4698      	mov	r8, r3
  313a62:	4649      	mov	r1, r9
  313a64:	1c18      	adds	r0, r3, #0
  313a66:	f7ff fbff 	bl	313268 <_ZN6glitch4core10quaternion3setEfff.clone.1>
  313a6a:	1c30      	adds	r0, r6, #0
  313a6c:	4641      	mov	r1, r8
  313a6e:	1c22      	adds	r2, r4, #0
  313a70:	f7f8 f9d6 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  313a74:	9b12      	ldr	r3, [sp, #72]
  313a76:	59e8      	ldr	r0, [r5, r7]
  313a78:	4652      	mov	r2, sl
  313a7a:	931e      	str	r3, [sp, #120]
  313a7c:	6873      	ldr	r3, [r6, #4]
  313a7e:	1c21      	adds	r1, r4, #0
  313a80:	6063      	str	r3, [r4, #4]
  313a82:	68b3      	ldr	r3, [r6, #8]
  313a84:	60a3      	str	r3, [r4, #8]
  313a86:	68f3      	ldr	r3, [r6, #12]
  313a88:	60e3      	str	r3, [r4, #12]
  313a8a:	6803      	ldr	r3, [r0, #0]
  313a8c:	589b      	ldr	r3, [r3, r2]
  313a8e:	4798      	blx	r3
  313a90:	b026      	add	sp, #152
  313a92:	bc1c      	pop	{r2, r3, r4}
  313a94:	4690      	mov	r8, r2
  313a96:	4699      	mov	r9, r3
  313a98:	46a2      	mov	sl, r4
  313a9a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  313a9c:	3c8efa35 	.word	0x3c8efa35
