/* nativePlaySoundBig
 * nativePlaySoundBig
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68808
 * Address: 0x00373dd5  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68808
 * Status: analysis listing
 */

00373dd4 <nativePlaySoundBig>:
  373dd4:	b5f0      	push	{r4, r5, r6, r7, lr}
  373dd6:	4657      	mov	r7, sl
  373dd8:	464e      	mov	r6, r9
  373dda:	4645      	mov	r5, r8
  373ddc:	b4e0      	push	{r5, r6, r7}
  373dde:	4b11      	ldr	r3, [pc, #68]	(373e24 <nativePlaySoundBig+0x50>)
  373de0:	1c16      	adds	r6, r2, #0
  373de2:	4a11      	ldr	r2, [pc, #68]	(373e28 <nativePlaySoundBig+0x54>)
  373de4:	447b      	add	r3, pc
  373de6:	b084      	sub	sp, #16
  373de8:	589a      	ldr	r2, [r3, r2]
  373dea:	4681      	mov	r9, r0
  373dec:	1c08      	adds	r0, r1, #0
  373dee:	6815      	ldr	r5, [r2, #0]
  373df0:	4a0e      	ldr	r2, [pc, #56]	(373e2c <nativePlaySoundBig+0x58>)
  373df2:	248d      	movs	r4, #141
  373df4:	682f      	ldr	r7, [r5, #0]
  373df6:	189b      	adds	r3, r3, r2
  373df8:	681a      	ldr	r2, [r3, #0]
  373dfa:	6a1b      	ldr	r3, [r3, #32]
  373dfc:	00a4      	lsls	r4, r4, #2
  373dfe:	4690      	mov	r8, r2
  373e00:	469a      	mov	sl, r3
  373e02:	f70a ef6c 	blx	27ecdc <_stack+0x1fecdc>
  373e06:	9602      	str	r6, [sp, #8]
  373e08:	9000      	str	r0, [sp, #0]
  373e0a:	9101      	str	r1, [sp, #4]
  373e0c:	593c      	ldr	r4, [r7, r4]
  373e0e:	1c28      	adds	r0, r5, #0
  373e10:	4641      	mov	r1, r8
  373e12:	4652      	mov	r2, sl
  373e14:	464b      	mov	r3, r9
  373e16:	47a0      	blx	r4
  373e18:	b004      	add	sp, #16
  373e1a:	bc1c      	pop	{r2, r3, r4}
  373e1c:	4690      	mov	r8, r2
  373e1e:	4699      	mov	r9, r3
  373e20:	46a2      	mov	sl, r4
  373e22:	bdf0      	pop	{r4, r5, r6, r7, pc}
  373e24:	002ffda0 	.word	0x002ffda0
  373e28:	0000357c 	.word	0x0000357c
  373e2c:	00437ebc 	.word	0x00437ebc
