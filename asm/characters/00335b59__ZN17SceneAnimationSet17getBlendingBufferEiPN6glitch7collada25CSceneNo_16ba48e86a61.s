/* _ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE
 * SceneAnimationSet::getBlendingBuffer(int, glitch::collada::CSceneNodeAnimatorBlender*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54339
 * Address: 0x00335b59  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54339
 * Status: analysis listing
 */

00335b58 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE>:
  335b58:	b530      	push	{r4, r5, lr}
  335b5a:	004b      	lsls	r3, r1, #1
  335b5c:	1859      	adds	r1, r3, r1
  335b5e:	0089      	lsls	r1, r1, #2
  335b60:	1c0c      	adds	r4, r1, #0
  335b62:	1841      	adds	r1, r0, r1
  335b64:	68cd      	ldr	r5, [r1, #12]
  335b66:	688b      	ldr	r3, [r1, #8]
  335b68:	3408      	adds	r4, #8
  335b6a:	b083      	sub	sp, #12
  335b6c:	1904      	adds	r4, r0, r4
  335b6e:	429d      	cmp	r5, r3
  335b70:	d002      	beq.n	335b78 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE+0x20>
  335b72:	b003      	add	sp, #12
  335b74:	1c20      	adds	r0, r4, #0
  335b76:	bd30      	pop	{r4, r5, pc}
  335b78:	6a93      	ldr	r3, [r2, #40]
  335b7a:	6ad5      	ldr	r5, [r2, #44]
  335b7c:	1c10      	adds	r0, r2, #0
  335b7e:	1aed      	subs	r5, r5, r3
  335b80:	6813      	ldr	r3, [r2, #0]
  335b82:	10ad      	asrs	r5, r5, #2
  335b84:	6f9b      	ldr	r3, [r3, #120]
  335b86:	4798      	blx	r3
  335b88:	4345      	muls	r5, r0
  335b8a:	1c20      	adds	r0, r4, #0
  335b8c:	1c29      	adds	r1, r5, #0
  335b8e:	f7ff fdbf 	bl	335710 <_ZNSt6vectorIhN6glitch4core10SAllocatorIhLNS0_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  335b92:	466a      	mov	r2, sp
  335b94:	3207      	adds	r2, #7
  335b96:	2300      	movs	r3, #0
  335b98:	7013      	strb	r3, [r2, #0]
  335b9a:	1c20      	adds	r0, r4, #0
  335b9c:	1c29      	adds	r1, r5, #0
  335b9e:	f7ff ffc9 	bl	335b34 <_ZNSt6vectorIhN6glitch4core10SAllocatorIhLNS0_6memory13E_MEMORY_HINTE0EEEE6resizeEjRKh>
  335ba2:	e7e6      	b.n	335b72 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE+0x1a>
