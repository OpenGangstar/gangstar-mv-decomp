/* _ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi
 * CustomSceneNodeAnimatorFilter::createFilter(glitch::collada::ISceneNodeAnimator*, int, std::vector<char const*, GameAllocator<char const*> >, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69531
 * Address: 0x002dcd15  Size: 0xf4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorFilter
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69531
 * Status: analysis listing
 */

002dcd14 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi>:
  2dcd14:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dcd16:	465f      	mov	r7, fp
  2dcd18:	4656      	mov	r6, sl
  2dcd1a:	464d      	mov	r5, r9
  2dcd1c:	4644      	mov	r4, r8
  2dcd1e:	b4f0      	push	{r4, r5, r6, r7}
  2dcd20:	4c37      	ldr	r4, [pc, #220]	(2dce00 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0xec>)
  2dcd22:	1c06      	adds	r6, r0, #0
  2dcd24:	4837      	ldr	r0, [pc, #220]	(2dce04 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0xf0>)
  2dcd26:	46a3      	mov	fp, r4
  2dcd28:	44fb      	add	fp, pc
  2dcd2a:	1c0c      	adds	r4, r1, #0
  2dcd2c:	4659      	mov	r1, fp
  2dcd2e:	b087      	sub	sp, #28
  2dcd30:	5809      	ldr	r1, [r1, r0]
  2dcd32:	1c15      	adds	r5, r2, #0
  2dcd34:	0062      	lsls	r2, r4, #1
  2dcd36:	9303      	str	r3, [sp, #12]
  2dcd38:	1913      	adds	r3, r2, r4
  2dcd3a:	009b      	lsls	r3, r3, #2
  2dcd3c:	9001      	str	r0, [sp, #4]
  2dcd3e:	468a      	mov	sl, r1
  2dcd40:	1c18      	adds	r0, r3, #0
  2dcd42:	4450      	add	r0, sl
  2dcd44:	4691      	mov	r9, r2
  2dcd46:	6803      	ldr	r3, [r0, #0]
  2dcd48:	6842      	ldr	r2, [r0, #4]
  2dcd4a:	1c07      	adds	r7, r0, #0
  2dcd4c:	4293      	cmp	r3, r2
  2dcd4e:	d048      	beq.n	2dcde2 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0xce>
  2dcd50:	1ad3      	subs	r3, r2, r3
  2dcd52:	109b      	asrs	r3, r3, #2
  2dcd54:	2b00      	cmp	r3, #0
  2dcd56:	d03d      	beq.n	2dcdd4 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0xc0>
  2dcd58:	444c      	add	r4, r9
  2dcd5a:	682f      	ldr	r7, [r5, #0]
  2dcd5c:	686b      	ldr	r3, [r5, #4]
  2dcd5e:	2100      	movs	r1, #0
  2dcd60:	00a4      	lsls	r4, r4, #2
  2dcd62:	468a      	mov	sl, r1
  2dcd64:	46a1      	mov	r9, r4
  2dcd66:	1bda      	subs	r2, r3, r7
  2dcd68:	1092      	asrs	r2, r2, #2
  2dcd6a:	2a00      	cmp	r2, #0
  2dcd6c:	d024      	beq.n	2dcdb8 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0xa4>
  2dcd6e:	0089      	lsls	r1, r1, #2
  2dcd70:	2000      	movs	r0, #0
  2dcd72:	9102      	str	r1, [sp, #8]
  2dcd74:	4680      	mov	r8, r0
  2dcd76:	2400      	movs	r4, #0
  2dcd78:	6833      	ldr	r3, [r6, #0]
  2dcd7a:	4651      	mov	r1, sl
  2dcd7c:	1c30      	adds	r0, r6, #0
  2dcd7e:	6edb      	ldr	r3, [r3, #108]
  2dcd80:	4798      	blx	r3
  2dcd82:	682f      	ldr	r7, [r5, #0]
  2dcd84:	4641      	mov	r1, r8
  2dcd86:	008b      	lsls	r3, r1, #2
  2dcd88:	58f9      	ldr	r1, [r7, r3]
  2dcd8a:	f7a2 e940 	blx	27f00c <_stack+0x1ff00c>
  2dcd8e:	2800      	cmp	r0, #0
  2dcd90:	d00b      	beq.n	2dcdaa <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0x96>
  2dcd92:	9801      	ldr	r0, [sp, #4]
  2dcd94:	465a      	mov	r2, fp
  2dcd96:	4649      	mov	r1, r9
  2dcd98:	5813      	ldr	r3, [r2, r0]
  2dcd9a:	9a02      	ldr	r2, [sp, #8]
  2dcd9c:	9803      	ldr	r0, [sp, #12]
  2dcd9e:	58cb      	ldr	r3, [r1, r3]
  2dcda0:	189b      	adds	r3, r3, r2
  2dcda2:	681a      	ldr	r2, [r3, #0]
  2dcda4:	4302      	orrs	r2, r0
  2dcda6:	601a      	str	r2, [r3, #0]
  2dcda8:	682f      	ldr	r7, [r5, #0]
  2dcdaa:	686b      	ldr	r3, [r5, #4]
  2dcdac:	3401      	adds	r4, #1
  2dcdae:	46a0      	mov	r8, r4
  2dcdb0:	1bda      	subs	r2, r3, r7
  2dcdb2:	1092      	asrs	r2, r2, #2
  2dcdb4:	4294      	cmp	r4, r2
  2dcdb6:	d3df      	bcc.n	2dcd78 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0x64>
  2dcdb8:	9801      	ldr	r0, [sp, #4]
  2dcdba:	465c      	mov	r4, fp
  2dcdbc:	2101      	movs	r1, #1
  2dcdbe:	5822      	ldr	r2, [r4, r0]
  2dcdc0:	464c      	mov	r4, r9
  2dcdc2:	448a      	add	sl, r1
  2dcdc4:	1910      	adds	r0, r2, r4
  2dcdc6:	6840      	ldr	r0, [r0, #4]
  2dcdc8:	58a2      	ldr	r2, [r4, r2]
  2dcdca:	4651      	mov	r1, sl
  2dcdcc:	1a82      	subs	r2, r0, r2
  2dcdce:	1092      	asrs	r2, r2, #2
  2dcdd0:	4552      	cmp	r2, sl
  2dcdd2:	d8c8      	bhi.n	2dcd66 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0x52>
  2dcdd4:	b007      	add	sp, #28
  2dcdd6:	bc3c      	pop	{r2, r3, r4, r5}
  2dcdd8:	4690      	mov	r8, r2
  2dcdda:	4699      	mov	r9, r3
  2dcddc:	46a2      	mov	sl, r4
  2dcdde:	46ab      	mov	fp, r5
  2dcde0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dcde2:	6833      	ldr	r3, [r6, #0]
  2dcde4:	1c30      	adds	r0, r6, #0
  2dcde6:	6f1b      	ldr	r3, [r3, #112]
  2dcde8:	4798      	blx	r3
  2dcdea:	2300      	movs	r3, #0
  2dcdec:	1c01      	adds	r1, r0, #0
  2dcdee:	aa05      	add	r2, sp, #20
  2dcdf0:	1c38      	adds	r0, r7, #0
  2dcdf2:	9305      	str	r3, [sp, #20]
  2dcdf4:	f7ff ff7a 	bl	2dccec <_ZNSt6vectorIi13GameAllocatorIiEE6resizeEjRKi>
  2dcdf8:	687a      	ldr	r2, [r7, #4]
  2dcdfa:	683b      	ldr	r3, [r7, #0]
  2dcdfc:	e7a8      	b.n	2dcd50 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi+0x3c>
  2dcdfe:	46c0      	nop			(mov r8, r8)
  2dce00:	00396e5c 	.word	0x00396e5c
  2dce04:	00001ca4 	.word	0x00001ca4
