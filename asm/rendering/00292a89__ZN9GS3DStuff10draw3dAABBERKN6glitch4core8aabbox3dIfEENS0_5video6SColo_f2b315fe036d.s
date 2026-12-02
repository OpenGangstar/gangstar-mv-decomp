/* _ZN9GS3DStuff10draw3dAABBERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE
 * GS3DStuff::draw3dAABB(glitch::core::aabbox3d<float> const&, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46788
 * Address: 0x00292a89  Size: 0xfa
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46788
 * Status: analysis listing
 */

00292a88 <_ZN9GS3DStuff10draw3dAABBERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>:
  292a88:	b5f0      	push	{r4, r5, r6, r7, lr}
  292a8a:	465f      	mov	r7, fp
  292a8c:	4656      	mov	r6, sl
  292a8e:	464d      	mov	r5, r9
  292a90:	4644      	mov	r4, r8
  292a92:	b4f0      	push	{r4, r5, r6, r7}
  292a94:	b09b      	sub	sp, #108
  292a96:	1c04      	adds	r4, r0, #0
  292a98:	9101      	str	r1, [sp, #4]
  292a9a:	f7ef fcb5 	bl	282408 <_ZN11Application11GetInstanceEv>
  292a9e:	68e0      	ldr	r0, [r4, #12]
  292aa0:	6965      	ldr	r5, [r4, #20]
  292aa2:	68a3      	ldr	r3, [r4, #8]
  292aa4:	4684      	mov	ip, r0
  292aa6:	6920      	ldr	r0, [r4, #16]
  292aa8:	6821      	ldr	r1, [r4, #0]
  292aaa:	6862      	ldr	r2, [r4, #4]
  292aac:	4664      	mov	r4, ip
  292aae:	9417      	str	r4, [sp, #92]
  292ab0:	9414      	str	r4, [sp, #80]
  292ab2:	ac11      	add	r4, sp, #68
  292ab4:	46a2      	mov	sl, r4
  292ab6:	6060      	str	r0, [r4, #4]
  292ab8:	60a5      	str	r5, [r4, #8]
  292aba:	ac0e      	add	r4, sp, #56
  292abc:	46a3      	mov	fp, r4
  292abe:	6062      	str	r2, [r4, #4]
  292ac0:	60a5      	str	r5, [r4, #8]
  292ac2:	4664      	mov	r4, ip
  292ac4:	940b      	str	r4, [sp, #44]
  292ac6:	ac08      	add	r4, sp, #32
  292ac8:	46a0      	mov	r8, r4
  292aca:	4664      	mov	r4, ip
  292acc:	9408      	str	r4, [sp, #32]
  292ace:	4644      	mov	r4, r8
  292ad0:	60a3      	str	r3, [r4, #8]
  292ad2:	ae17      	add	r6, sp, #92
  292ad4:	af14      	add	r7, sp, #80
  292ad6:	6062      	str	r2, [r4, #4]
  292ad8:	ac05      	add	r4, sp, #20
  292ada:	60a3      	str	r3, [r4, #8]
  292adc:	46a1      	mov	r9, r4
  292ade:	60b5      	str	r5, [r6, #8]
  292ae0:	60bd      	str	r5, [r7, #8]
  292ae2:	6060      	str	r0, [r4, #4]
  292ae4:	ad0b      	add	r5, sp, #44
  292ae6:	ac02      	add	r4, sp, #8
  292ae8:	60ab      	str	r3, [r5, #8]
  292aea:	60a3      	str	r3, [r4, #8]
  292aec:	6070      	str	r0, [r6, #4]
  292aee:	607a      	str	r2, [r7, #4]
  292af0:	6068      	str	r0, [r5, #4]
  292af2:	9111      	str	r1, [sp, #68]
  292af4:	1c30      	adds	r0, r6, #0
  292af6:	910e      	str	r1, [sp, #56]
  292af8:	9105      	str	r1, [sp, #20]
  292afa:	9102      	str	r1, [sp, #8]
  292afc:	6062      	str	r2, [r4, #4]
  292afe:	1c39      	adds	r1, r7, #0
  292b00:	9a01      	ldr	r2, [sp, #4]
  292b02:	f7ff fe2b 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b06:	1c38      	adds	r0, r7, #0
  292b08:	4651      	mov	r1, sl
  292b0a:	9a01      	ldr	r2, [sp, #4]
  292b0c:	f7ff fe26 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b10:	4650      	mov	r0, sl
  292b12:	4659      	mov	r1, fp
  292b14:	9a01      	ldr	r2, [sp, #4]
  292b16:	f7ff fe21 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b1a:	4658      	mov	r0, fp
  292b1c:	1c31      	adds	r1, r6, #0
  292b1e:	9a01      	ldr	r2, [sp, #4]
  292b20:	f7ff fe1c 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b24:	1c28      	adds	r0, r5, #0
  292b26:	4641      	mov	r1, r8
  292b28:	9a01      	ldr	r2, [sp, #4]
  292b2a:	f7ff fe17 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b2e:	4640      	mov	r0, r8
  292b30:	4649      	mov	r1, r9
  292b32:	9a01      	ldr	r2, [sp, #4]
  292b34:	f7ff fe12 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b38:	4648      	mov	r0, r9
  292b3a:	1c21      	adds	r1, r4, #0
  292b3c:	9a01      	ldr	r2, [sp, #4]
  292b3e:	f7ff fe0d 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b42:	1c29      	adds	r1, r5, #0
  292b44:	1c20      	adds	r0, r4, #0
  292b46:	9a01      	ldr	r2, [sp, #4]
  292b48:	f7ff fe08 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b4c:	1c30      	adds	r0, r6, #0
  292b4e:	1c29      	adds	r1, r5, #0
  292b50:	9a01      	ldr	r2, [sp, #4]
  292b52:	f7ff fe03 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b56:	1c38      	adds	r0, r7, #0
  292b58:	4641      	mov	r1, r8
  292b5a:	9a01      	ldr	r2, [sp, #4]
  292b5c:	f7ff fdfe 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b60:	4650      	mov	r0, sl
  292b62:	4649      	mov	r1, r9
  292b64:	9a01      	ldr	r2, [sp, #4]
  292b66:	f7ff fdf9 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b6a:	4658      	mov	r0, fp
  292b6c:	9a01      	ldr	r2, [sp, #4]
  292b6e:	1c21      	adds	r1, r4, #0
  292b70:	f7ff fdf4 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292b74:	b01b      	add	sp, #108
  292b76:	bc3c      	pop	{r2, r3, r4, r5}
  292b78:	4690      	mov	r8, r2
  292b7a:	4699      	mov	r9, r3
  292b7c:	46a2      	mov	sl, r4
  292b7e:	46ab      	mov	fp, r5
  292b80:	bdf0      	pop	{r4, r5, r6, r7, pc}
