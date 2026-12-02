/* nativePlaySound
 * nativePlaySound
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52469
 * Address: 0x00373d69  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52469
 * Status: analysis listing
 */

00373d68 <nativePlaySound>:
  373d68:	b5f0      	push	{r4, r5, r6, r7, lr}
  373d6a:	4657      	mov	r7, sl
  373d6c:	464e      	mov	r6, r9
  373d6e:	4645      	mov	r5, r8
  373d70:	b4e0      	push	{r5, r6, r7}
  373d72:	4c15      	ldr	r4, [pc, #84]	(373dc8 <nativePlaySound+0x60>)
  373d74:	1c1e      	adds	r6, r3, #0
  373d76:	4b15      	ldr	r3, [pc, #84]	(373dcc <nativePlaySound+0x64>)
  373d78:	46a4      	mov	ip, r4
  373d7a:	44fc      	add	ip, pc
  373d7c:	4681      	mov	r9, r0
  373d7e:	4660      	mov	r0, ip
  373d80:	58c3      	ldr	r3, [r0, r3]
  373d82:	b086      	sub	sp, #24
  373d84:	248d      	movs	r4, #141
  373d86:	681d      	ldr	r5, [r3, #0]
  373d88:	4b11      	ldr	r3, [pc, #68]	(373dd0 <nativePlaySound+0x68>)
  373d8a:	00a4      	lsls	r4, r4, #2
  373d8c:	682f      	ldr	r7, [r5, #0]
  373d8e:	4463      	add	r3, ip
  373d90:	6818      	ldr	r0, [r3, #0]
  373d92:	69db      	ldr	r3, [r3, #28]
  373d94:	9100      	str	r1, [sp, #0]
  373d96:	4680      	mov	r8, r0
  373d98:	1c10      	adds	r0, r2, #0
  373d9a:	469a      	mov	sl, r3
  373d9c:	f70a ef9e 	blx	27ecdc <_stack+0x1fecdc>
  373da0:	9002      	str	r0, [sp, #8]
  373da2:	9103      	str	r1, [sp, #12]
  373da4:	1c30      	adds	r0, r6, #0
  373da6:	f70a ef9a 	blx	27ecdc <_stack+0x1fecdc>
  373daa:	9004      	str	r0, [sp, #16]
  373dac:	9105      	str	r1, [sp, #20]
  373dae:	593c      	ldr	r4, [r7, r4]
  373db0:	1c28      	adds	r0, r5, #0
  373db2:	4641      	mov	r1, r8
  373db4:	4652      	mov	r2, sl
  373db6:	464b      	mov	r3, r9
  373db8:	47a0      	blx	r4
  373dba:	b006      	add	sp, #24
  373dbc:	bc1c      	pop	{r2, r3, r4}
  373dbe:	4690      	mov	r8, r2
  373dc0:	4699      	mov	r9, r3
  373dc2:	46a2      	mov	sl, r4
  373dc4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  373dc6:	46c0      	nop			(mov r8, r8)
  373dc8:	002ffe0a 	.word	0x002ffe0a
  373dcc:	0000357c 	.word	0x0000357c
  373dd0:	00437ebc 	.word	0x00437ebc
