/* _ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE
 * CustomBillboardSceneNode::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58870
 * Address: 0x002dba81  Size: 0x15c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58870
 * Status: analysis listing
 */

002dba80 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE>:
  2dba80:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dba82:	465f      	mov	r7, fp
  2dba84:	4656      	mov	r6, sl
  2dba86:	464d      	mov	r5, r9
  2dba88:	4644      	mov	r4, r8
  2dba8a:	b4f0      	push	{r4, r5, r6, r7}
  2dba8c:	23dc      	movs	r3, #220
  2dba8e:	005b      	lsls	r3, r3, #1
  2dba90:	58c3      	ldr	r3, [r0, r3]
  2dba92:	b09f      	sub	sp, #124
  2dba94:	1c05      	adds	r5, r0, #0
  2dba96:	2b00      	cmp	r3, #0
  2dba98:	d100      	bne.n	2dba9c <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x1c>
  2dba9a:	e096      	b.n	2dbbca <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x14a>
  2dba9c:	6803      	ldr	r3, [r0, #0]
  2dba9e:	ac04      	add	r4, sp, #16
  2dbaa0:	2600      	movs	r6, #0
  2dbaa2:	6b9b      	ldr	r3, [r3, #56]
  2dbaa4:	4798      	blx	r3
  2dbaa6:	2740      	movs	r7, #64
  2dbaa8:	1c01      	adds	r1, r0, #0
  2dbaaa:	55e6      	strb	r6, [r4, r7]
  2dbaac:	1c20      	adds	r0, r4, #0
  2dbaae:	2241      	movs	r2, #65
  2dbab0:	f7a3 e8fc 	blx	27ecac <_stack+0x1fecac>
  2dbab4:	9a04      	ldr	r2, [sp, #16]
  2dbab6:	68a3      	ldr	r3, [r4, #8]
  2dbab8:	55e6      	strb	r6, [r4, r7]
  2dbaba:	4692      	mov	sl, r2
  2dbabc:	6922      	ldr	r2, [r4, #16]
  2dbabe:	4698      	mov	r8, r3
  2dbac0:	6963      	ldr	r3, [r4, #20]
  2dbac2:	9203      	str	r2, [sp, #12]
  2dbac4:	69a2      	ldr	r2, [r4, #24]
  2dbac6:	6867      	ldr	r7, [r4, #4]
  2dbac8:	4699      	mov	r9, r3
  2dbaca:	4693      	mov	fp, r2
  2dbacc:	6a23      	ldr	r3, [r4, #32]
  2dbace:	6a62      	ldr	r2, [r4, #36]
  2dbad0:	6aa4      	ldr	r4, [r4, #40]
  2dbad2:	1c29      	adds	r1, r5, #0
  2dbad4:	9302      	str	r3, [sp, #8]
  2dbad6:	9400      	str	r4, [sp, #0]
  2dbad8:	ac18      	add	r4, sp, #96
  2dbada:	1c20      	adds	r0, r4, #0
  2dbadc:	9201      	str	r2, [sp, #4]
  2dbade:	f10d fd5f 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2dbae2:	1c38      	adds	r0, r7, #0
  2dbae4:	493c      	ldr	r1, [pc, #240]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbae6:	f7a3 eb52 	blx	27f18c <_stack+0x1ff18c>
  2dbaea:	6861      	ldr	r1, [r4, #4]
  2dbaec:	f7a3 ea76 	blx	27efdc <_stack+0x1fefdc>
  2dbaf0:	4939      	ldr	r1, [pc, #228]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbaf2:	1c07      	adds	r7, r0, #0
  2dbaf4:	4640      	mov	r0, r8
  2dbaf6:	f7a3 eb4a 	blx	27f18c <_stack+0x1ff18c>
  2dbafa:	68a1      	ldr	r1, [r4, #8]
  2dbafc:	f7a3 ea6e 	blx	27efdc <_stack+0x1fefdc>
  2dbb00:	4935      	ldr	r1, [pc, #212]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbb02:	4680      	mov	r8, r0
  2dbb04:	4650      	mov	r0, sl
  2dbb06:	f7a3 eb42 	blx	27f18c <_stack+0x1ff18c>
  2dbb0a:	9918      	ldr	r1, [sp, #96]
  2dbb0c:	f7a3 ea66 	blx	27efdc <_stack+0x1fefdc>
  2dbb10:	ad15      	add	r5, sp, #84
  2dbb12:	606f      	str	r7, [r5, #4]
  2dbb14:	4643      	mov	r3, r8
  2dbb16:	2701      	movs	r7, #1
  2dbb18:	60ab      	str	r3, [r5, #8]
  2dbb1a:	427f      	negs	r7, r7
  2dbb1c:	ab1d      	add	r3, sp, #116
  2dbb1e:	9015      	str	r0, [sp, #84]
  2dbb20:	701f      	strb	r7, [r3, #0]
  2dbb22:	705e      	strb	r6, [r3, #1]
  2dbb24:	709e      	strb	r6, [r3, #2]
  2dbb26:	70df      	strb	r7, [r3, #3]
  2dbb28:	9a1d      	ldr	r2, [sp, #116]
  2dbb2a:	1c20      	adds	r0, r4, #0
  2dbb2c:	1c29      	adds	r1, r5, #0
  2dbb2e:	f7b6 fe15 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2dbb32:	4929      	ldr	r1, [pc, #164]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbb34:	4648      	mov	r0, r9
  2dbb36:	f7a3 eb2a 	blx	27f18c <_stack+0x1ff18c>
  2dbb3a:	6861      	ldr	r1, [r4, #4]
  2dbb3c:	f7a3 ea4e 	blx	27efdc <_stack+0x1fefdc>
  2dbb40:	4925      	ldr	r1, [pc, #148]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbb42:	4680      	mov	r8, r0
  2dbb44:	4658      	mov	r0, fp
  2dbb46:	f7a3 eb22 	blx	27f18c <_stack+0x1ff18c>
  2dbb4a:	68a1      	ldr	r1, [r4, #8]
  2dbb4c:	f7a3 ea46 	blx	27efdc <_stack+0x1fefdc>
  2dbb50:	4921      	ldr	r1, [pc, #132]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbb52:	4682      	mov	sl, r0
  2dbb54:	9803      	ldr	r0, [sp, #12]
  2dbb56:	f7a3 eb1a 	blx	27f18c <_stack+0x1ff18c>
  2dbb5a:	9918      	ldr	r1, [sp, #96]
  2dbb5c:	f7a3 ea3e 	blx	27efdc <_stack+0x1fefdc>
  2dbb60:	4643      	mov	r3, r8
  2dbb62:	606b      	str	r3, [r5, #4]
  2dbb64:	4652      	mov	r2, sl
  2dbb66:	ab1c      	add	r3, sp, #112
  2dbb68:	9015      	str	r0, [sp, #84]
  2dbb6a:	60aa      	str	r2, [r5, #8]
  2dbb6c:	701e      	strb	r6, [r3, #0]
  2dbb6e:	705f      	strb	r7, [r3, #1]
  2dbb70:	709e      	strb	r6, [r3, #2]
  2dbb72:	70df      	strb	r7, [r3, #3]
  2dbb74:	9a1c      	ldr	r2, [sp, #112]
  2dbb76:	1c20      	adds	r0, r4, #0
  2dbb78:	1c29      	adds	r1, r5, #0
  2dbb7a:	f7b6 fdef 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2dbb7e:	9801      	ldr	r0, [sp, #4]
  2dbb80:	4915      	ldr	r1, [pc, #84]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbb82:	f7a3 eb04 	blx	27f18c <_stack+0x1ff18c>
  2dbb86:	6861      	ldr	r1, [r4, #4]
  2dbb88:	f7a3 ea28 	blx	27efdc <_stack+0x1fefdc>
  2dbb8c:	4912      	ldr	r1, [pc, #72]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbb8e:	4680      	mov	r8, r0
  2dbb90:	9800      	ldr	r0, [sp, #0]
  2dbb92:	f7a3 eafc 	blx	27f18c <_stack+0x1ff18c>
  2dbb96:	68a1      	ldr	r1, [r4, #8]
  2dbb98:	f7a3 ea20 	blx	27efdc <_stack+0x1fefdc>
  2dbb9c:	490e      	ldr	r1, [pc, #56]	(2dbbd8 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x158>)
  2dbb9e:	4682      	mov	sl, r0
  2dbba0:	9802      	ldr	r0, [sp, #8]
  2dbba2:	f7a3 eaf4 	blx	27f18c <_stack+0x1ff18c>
  2dbba6:	9918      	ldr	r1, [sp, #96]
  2dbba8:	f7a3 ea18 	blx	27efdc <_stack+0x1fefdc>
  2dbbac:	4643      	mov	r3, r8
  2dbbae:	606b      	str	r3, [r5, #4]
  2dbbb0:	4652      	mov	r2, sl
  2dbbb2:	ab1b      	add	r3, sp, #108
  2dbbb4:	9015      	str	r0, [sp, #84]
  2dbbb6:	60aa      	str	r2, [r5, #8]
  2dbbb8:	701e      	strb	r6, [r3, #0]
  2dbbba:	705e      	strb	r6, [r3, #1]
  2dbbbc:	709f      	strb	r7, [r3, #2]
  2dbbbe:	70df      	strb	r7, [r3, #3]
  2dbbc0:	1c20      	adds	r0, r4, #0
  2dbbc2:	1c29      	adds	r1, r5, #0
  2dbbc4:	9a1b      	ldr	r2, [sp, #108]
  2dbbc6:	f7b6 fdc9 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2dbbca:	b01f      	add	sp, #124
  2dbbcc:	bc3c      	pop	{r2, r3, r4, r5}
  2dbbce:	4690      	mov	r8, r2
  2dbbd0:	4699      	mov	r9, r3
  2dbbd2:	46a2      	mov	sl, r4
  2dbbd4:	46ab      	mov	fp, r5
  2dbbd6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dbbd8:	43960000 	.word	0x43960000
