/* _Z7drawBoxRKN6glitch4core8aabbox3dIfEE
 * drawBox(glitch::core::aabbox3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52984
 * Address: 0x00292cd9  Size: 0x16a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:drawBox
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52984
 * Status: analysis listing
 */

00292cd8 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEE>:
  292cd8:	b5f0      	push	{r4, r5, r6, r7, lr}
  292cda:	465f      	mov	r7, fp
  292cdc:	4656      	mov	r6, sl
  292cde:	464d      	mov	r5, r9
  292ce0:	4644      	mov	r4, r8
  292ce2:	b4f0      	push	{r4, r5, r6, r7}
  292ce4:	6943      	ldr	r3, [r0, #20]
  292ce6:	b0a7      	sub	sp, #156
  292ce8:	ae17      	add	r6, sp, #92
  292cea:	60b3      	str	r3, [r6, #8]
  292cec:	68c4      	ldr	r4, [r0, #12]
  292cee:	6885      	ldr	r5, [r0, #8]
  292cf0:	6902      	ldr	r2, [r0, #16]
  292cf2:	af11      	add	r7, sp, #68
  292cf4:	46bb      	mov	fp, r7
  292cf6:	9417      	str	r4, [sp, #92]
  292cf8:	a914      	add	r1, sp, #80
  292cfa:	9414      	str	r4, [sp, #80]
  292cfc:	607a      	str	r2, [r7, #4]
  292cfe:	60bd      	str	r5, [r7, #8]
  292d00:	3f0c      	subs	r7, #12
  292d02:	4688      	mov	r8, r1
  292d04:	6072      	str	r2, [r6, #4]
  292d06:	604a      	str	r2, [r1, #4]
  292d08:	608d      	str	r5, [r1, #8]
  292d0a:	607a      	str	r2, [r7, #4]
  292d0c:	6801      	ldr	r1, [r0, #0]
  292d0e:	9700      	str	r7, [sp, #0]
  292d10:	6842      	ldr	r2, [r0, #4]
  292d12:	60bb      	str	r3, [r7, #8]
  292d14:	a80b      	add	r0, sp, #44
  292d16:	af08      	add	r7, sp, #32
  292d18:	4681      	mov	r9, r0
  292d1a:	46ba      	mov	sl, r7
  292d1c:	6042      	str	r2, [r0, #4]
  292d1e:	6085      	str	r5, [r0, #8]
  292d20:	607a      	str	r2, [r7, #4]
  292d22:	60bd      	str	r5, [r7, #8]
  292d24:	3824      	subs	r0, #36
  292d26:	af05      	add	r7, sp, #20
  292d28:	2501      	movs	r5, #1
  292d2a:	426d      	negs	r5, r5
  292d2c:	60bb      	str	r3, [r7, #8]
  292d2e:	9408      	str	r4, [sp, #32]
  292d30:	9405      	str	r4, [sp, #20]
  292d32:	6083      	str	r3, [r0, #8]
  292d34:	2400      	movs	r4, #0
  292d36:	ab25      	add	r3, sp, #148
  292d38:	607a      	str	r2, [r7, #4]
  292d3a:	9111      	str	r1, [sp, #68]
  292d3c:	910e      	str	r1, [sp, #56]
  292d3e:	910b      	str	r1, [sp, #44]
  292d40:	9001      	str	r0, [sp, #4]
  292d42:	9102      	str	r1, [sp, #8]
  292d44:	6042      	str	r2, [r0, #4]
  292d46:	701c      	strb	r4, [r3, #0]
  292d48:	705c      	strb	r4, [r3, #1]
  292d4a:	70dd      	strb	r5, [r3, #3]
  292d4c:	709c      	strb	r4, [r3, #2]
  292d4e:	1c30      	adds	r0, r6, #0
  292d50:	4641      	mov	r1, r8
  292d52:	9a25      	ldr	r2, [sp, #148]
  292d54:	f7ff fd02 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292d58:	ab24      	add	r3, sp, #144
  292d5a:	70dd      	strb	r5, [r3, #3]
  292d5c:	701c      	strb	r4, [r3, #0]
  292d5e:	705c      	strb	r4, [r3, #1]
  292d60:	709c      	strb	r4, [r3, #2]
  292d62:	4640      	mov	r0, r8
  292d64:	4659      	mov	r1, fp
  292d66:	9a24      	ldr	r2, [sp, #144]
  292d68:	f7ff fcf8 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292d6c:	ab23      	add	r3, sp, #140
  292d6e:	70dd      	strb	r5, [r3, #3]
  292d70:	701c      	strb	r4, [r3, #0]
  292d72:	705c      	strb	r4, [r3, #1]
  292d74:	709c      	strb	r4, [r3, #2]
  292d76:	4658      	mov	r0, fp
  292d78:	9900      	ldr	r1, [sp, #0]
  292d7a:	9a23      	ldr	r2, [sp, #140]
  292d7c:	f7ff fcee 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292d80:	ab22      	add	r3, sp, #136
  292d82:	70dd      	strb	r5, [r3, #3]
  292d84:	701c      	strb	r4, [r3, #0]
  292d86:	705c      	strb	r4, [r3, #1]
  292d88:	709c      	strb	r4, [r3, #2]
  292d8a:	1c31      	adds	r1, r6, #0
  292d8c:	9800      	ldr	r0, [sp, #0]
  292d8e:	9a22      	ldr	r2, [sp, #136]
  292d90:	f7ff fce4 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292d94:	ab21      	add	r3, sp, #132
  292d96:	70dd      	strb	r5, [r3, #3]
  292d98:	701c      	strb	r4, [r3, #0]
  292d9a:	705c      	strb	r4, [r3, #1]
  292d9c:	709c      	strb	r4, [r3, #2]
  292d9e:	4648      	mov	r0, r9
  292da0:	4651      	mov	r1, sl
  292da2:	9a21      	ldr	r2, [sp, #132]
  292da4:	f7ff fcda 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292da8:	ab20      	add	r3, sp, #128
  292daa:	70dd      	strb	r5, [r3, #3]
  292dac:	701c      	strb	r4, [r3, #0]
  292dae:	705c      	strb	r4, [r3, #1]
  292db0:	709c      	strb	r4, [r3, #2]
  292db2:	4650      	mov	r0, sl
  292db4:	1c39      	adds	r1, r7, #0
  292db6:	9a20      	ldr	r2, [sp, #128]
  292db8:	f7ff fcd0 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292dbc:	ab1f      	add	r3, sp, #124
  292dbe:	70dd      	strb	r5, [r3, #3]
  292dc0:	701c      	strb	r4, [r3, #0]
  292dc2:	705c      	strb	r4, [r3, #1]
  292dc4:	709c      	strb	r4, [r3, #2]
  292dc6:	1c38      	adds	r0, r7, #0
  292dc8:	9901      	ldr	r1, [sp, #4]
  292dca:	9a1f      	ldr	r2, [sp, #124]
  292dcc:	f7ff fcc6 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292dd0:	ab1e      	add	r3, sp, #120
  292dd2:	70dd      	strb	r5, [r3, #3]
  292dd4:	701c      	strb	r4, [r3, #0]
  292dd6:	705c      	strb	r4, [r3, #1]
  292dd8:	709c      	strb	r4, [r3, #2]
  292dda:	4649      	mov	r1, r9
  292ddc:	9801      	ldr	r0, [sp, #4]
  292dde:	9a1e      	ldr	r2, [sp, #120]
  292de0:	f7ff fcbc 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292de4:	ab1d      	add	r3, sp, #116
  292de6:	70dd      	strb	r5, [r3, #3]
  292de8:	701c      	strb	r4, [r3, #0]
  292dea:	705c      	strb	r4, [r3, #1]
  292dec:	709c      	strb	r4, [r3, #2]
  292dee:	1c30      	adds	r0, r6, #0
  292df0:	1c39      	adds	r1, r7, #0
  292df2:	9a1d      	ldr	r2, [sp, #116]
  292df4:	f7ff fcb2 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292df8:	ab1c      	add	r3, sp, #112
  292dfa:	70dd      	strb	r5, [r3, #3]
  292dfc:	701c      	strb	r4, [r3, #0]
  292dfe:	705c      	strb	r4, [r3, #1]
  292e00:	709c      	strb	r4, [r3, #2]
  292e02:	4640      	mov	r0, r8
  292e04:	4651      	mov	r1, sl
  292e06:	9a1c      	ldr	r2, [sp, #112]
  292e08:	f7ff fca8 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292e0c:	ab1b      	add	r3, sp, #108
  292e0e:	70dd      	strb	r5, [r3, #3]
  292e10:	701c      	strb	r4, [r3, #0]
  292e12:	705c      	strb	r4, [r3, #1]
  292e14:	709c      	strb	r4, [r3, #2]
  292e16:	4648      	mov	r0, r9
  292e18:	4659      	mov	r1, fp
  292e1a:	9a1b      	ldr	r2, [sp, #108]
  292e1c:	f7ff fc9e 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292e20:	ab1a      	add	r3, sp, #104
  292e22:	70dd      	strb	r5, [r3, #3]
  292e24:	701c      	strb	r4, [r3, #0]
  292e26:	705c      	strb	r4, [r3, #1]
  292e28:	709c      	strb	r4, [r3, #2]
  292e2a:	9800      	ldr	r0, [sp, #0]
  292e2c:	9901      	ldr	r1, [sp, #4]
  292e2e:	9a1a      	ldr	r2, [sp, #104]
  292e30:	f7ff fc94 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292e34:	b027      	add	sp, #156
  292e36:	bc3c      	pop	{r2, r3, r4, r5}
  292e38:	4690      	mov	r8, r2
  292e3a:	4699      	mov	r9, r3
  292e3c:	46a2      	mov	sl, r4
  292e3e:	46ab      	mov	fp, r5
  292e40:	bdf0      	pop	{r4, r5, r6, r7, pc}
