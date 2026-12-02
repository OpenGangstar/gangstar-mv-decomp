/* _ZN17SceneAnimationSet18getColladaDatabaseEiPKc
 * SceneAnimationSet::getColladaDatabase(int, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71572
 * Address: 0x00335a45  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71572
 * Status: analysis listing
 */

00335a44 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc>:
  335a44:	b5f0      	push	{r4, r5, r6, r7, lr}
  335a46:	4647      	mov	r7, r8
  335a48:	b480      	push	{r7}
  335a4a:	4c0e      	ldr	r4, [pc, #56]	(335a84 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x40>)
  335a4c:	4b0e      	ldr	r3, [pc, #56]	(335a88 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x44>)
  335a4e:	0086      	lsls	r6, r0, #2
  335a50:	447c      	add	r4, pc
  335a52:	58e7      	ldr	r7, [r4, r3]
  335a54:	4688      	mov	r8, r1
  335a56:	59f5      	ldr	r5, [r6, r7]
  335a58:	2d00      	cmp	r5, #0
  335a5a:	d003      	beq.n	335a64 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x20>
  335a5c:	1c28      	adds	r0, r5, #0
  335a5e:	bc04      	pop	{r2}
  335a60:	4690      	mov	r8, r2
  335a62:	bdf0      	pop	{r4, r5, r6, r7, pc}
  335a64:	4909      	ldr	r1, [pc, #36]	(335a8c <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x48>)
  335a66:	220d      	movs	r2, #13
  335a68:	2301      	movs	r3, #1
  335a6a:	1861      	adds	r1, r4, r1
  335a6c:	2008      	movs	r0, #8
  335a6e:	f74b fd57 	bl	281520 <_Z11CustomAllocjPKcii>
  335a72:	4b07      	ldr	r3, [pc, #28]	(335a90 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x4c>)
  335a74:	1c05      	adds	r5, r0, #0
  335a76:	4641      	mov	r1, r8
  335a78:	58e2      	ldr	r2, [r4, r3]
  335a7a:	f137 f947 	bl	46cd0c <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  335a7e:	51f5      	str	r5, [r6, r7]
  335a80:	e7ec      	b.n	335a5c <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x18>
  335a82:	46c0      	nop			(mov r8, r8)
  335a84:	0033e134 	.word	0x0033e134
  335a88:	00002678 	.word	0x00002678
  335a8c:	fff4dd58 	.word	0xfff4dd58
  335a90:	00003310 	.word	0x00003310
