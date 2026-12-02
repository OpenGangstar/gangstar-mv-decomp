/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56700
 * Address: 0x00372e41  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56700
 * Status: analysis listing
 */

00372e40 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer>:
  372e40:	b5f0      	push	{r4, r5, r6, r7, lr}
  372e42:	4647      	mov	r7, r8
  372e44:	b480      	push	{r7}
  372e46:	1c1e      	adds	r6, r3, #0
  372e48:	9b06      	ldr	r3, [sp, #24]
  372e4a:	4c23      	ldr	r4, [pc, #140]	(372ed8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0x98>)
  372e4c:	1c10      	adds	r0, r2, #0
  372e4e:	4698      	mov	r8, r3
  372e50:	4b22      	ldr	r3, [pc, #136]	(372edc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0x9c>)
  372e52:	447c      	add	r4, pc
  372e54:	4922      	ldr	r1, [pc, #136]	(372ee0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xa0>)
  372e56:	1c15      	adds	r5, r2, #0
  372e58:	58e7      	ldr	r7, [r4, r3]
  372e5a:	f70c e92c 	blx	27f0b4 <_stack+0x1ff0b4>
  372e5e:	4b21      	ldr	r3, [pc, #132]	(372ee4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xa4>)
  372e60:	6038      	str	r0, [r7, #0]
  372e62:	491f      	ldr	r1, [pc, #124]	(372ee0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xa0>)
  372e64:	1c30      	adds	r0, r6, #0
  372e66:	58e7      	ldr	r7, [r4, r3]
  372e68:	f70c e924 	blx	27f0b4 <_stack+0x1ff0b4>
  372e6c:	4b1e      	ldr	r3, [pc, #120]	(372ee8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xa8>)
  372e6e:	6038      	str	r0, [r7, #0]
  372e70:	491e      	ldr	r1, [pc, #120]	(372eec <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xac>)
  372e72:	4640      	mov	r0, r8
  372e74:	58e4      	ldr	r4, [r4, r3]
  372e76:	f70c e91e 	blx	27f0b4 <_stack+0x1ff0b4>
  372e7a:	21ff      	movs	r1, #255
  372e7c:	0589      	lsls	r1, r1, #22
  372e7e:	f70b ed12 	blx	27e8a4 <_stack+0x1fe8a4>
  372e82:	491b      	ldr	r1, [pc, #108]	(372ef0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xb0>)
  372e84:	6020      	str	r0, [r4, #0]
  372e86:	1c28      	adds	r0, r5, #0
  372e88:	f70c e914 	blx	27f0b4 <_stack+0x1ff0b4>
  372e8c:	4919      	ldr	r1, [pc, #100]	(372ef4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xb4>)
  372e8e:	1c04      	adds	r4, r0, #0
  372e90:	1c30      	adds	r0, r6, #0
  372e92:	f70c e910 	blx	27f0b4 <_stack+0x1ff0b4>
  372e96:	4912      	ldr	r1, [pc, #72]	(372ee0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xa0>)
  372e98:	1c06      	adds	r6, r0, #0
  372e9a:	4640      	mov	r0, r8
  372e9c:	f70c e90a 	blx	27f0b4 <_stack+0x1ff0b4>
  372ea0:	1c31      	adds	r1, r6, #0
  372ea2:	1c02      	adds	r2, r0, #0
  372ea4:	1c20      	adds	r0, r4, #0
  372ea6:	f1a2 fc3f 	bl	515728 <_Z18AndroidAddAccEventfff>
  372eaa:	1c28      	adds	r0, r5, #0
  372eac:	4912      	ldr	r1, [pc, #72]	(372ef8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xb8>)
  372eae:	f70b ecc4 	blx	27e838 <_stack+0x1fe838>
  372eb2:	2800      	cmp	r0, #0
  372eb4:	d10c      	bne.n	372ed0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0x90>
  372eb6:	1c28      	adds	r0, r5, #0
  372eb8:	4910      	ldr	r1, [pc, #64]	(372efc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0xbc>)
  372eba:	f70b ee92 	blx	27ebe0 <_stack+0x1febe0>
  372ebe:	2800      	cmp	r0, #0
  372ec0:	d102      	bne.n	372ec8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0x88>
  372ec2:	bc04      	pop	{r2}
  372ec4:	4690      	mov	r8, r2
  372ec6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  372ec8:	2004      	movs	r0, #4
  372eca:	f710 fc3f 	bl	28374c <_Z14SetOrientationN3glf5EventE>
  372ece:	e7f8      	b.n	372ec2 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0x82>
  372ed0:	2003      	movs	r0, #3
  372ed2:	f710 fc3b 	bl	28374c <_Z14SetOrientationN3glf5EventE>
  372ed6:	e7f4      	b.n	372ec2 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeAccelerometer+0x82>
  372ed8:	00300d32 	.word	0x00300d32
  372edc:	0000133c 	.word	0x0000133c
  372ee0:	c1200000 	.word	0xc1200000
  372ee4:	00001988 	.word	0x00001988
  372ee8:	00000618 	.word	0x00000618
  372eec:	41200000 	.word	0x41200000
  372ef0:	c1400000 	.word	0xc1400000
  372ef4:	c0e00000 	.word	0xc0e00000
  372ef8:	40c00000 	.word	0x40c00000
  372efc:	c0c00000 	.word	0xc0c00000
