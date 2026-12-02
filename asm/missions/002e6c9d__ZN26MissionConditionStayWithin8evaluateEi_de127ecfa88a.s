/* _ZN26MissionConditionStayWithin8evaluateEi
 * MissionConditionStayWithin::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66020
 * Address: 0x002e6c9d  Size: 0x230
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: MissionConditionStayWithin.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66020
 * Status: analysis listing
 */

002e6c9c <_ZN26MissionConditionStayWithin8evaluateEi>:
  2e6c9c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e6c9e:	465f      	mov	r7, fp
  2e6ca0:	4656      	mov	r6, sl
  2e6ca2:	464d      	mov	r5, r9
  2e6ca4:	4644      	mov	r4, r8
  2e6ca6:	b4f0      	push	{r4, r5, r6, r7}
  2e6ca8:	4c7f      	ldr	r4, [pc, #508]	(2e6ea8 <_ZN26MissionConditionStayWithin8evaluateEi+0x20c>)
  2e6caa:	4f80      	ldr	r7, [pc, #512]	(2e6eac <_ZN26MissionConditionStayWithin8evaluateEi+0x210>)
  2e6cac:	b093      	sub	sp, #76
  2e6cae:	447c      	add	r4, pc
  2e6cb0:	59e3      	ldr	r3, [r4, r7]
  2e6cb2:	4a7f      	ldr	r2, [pc, #508]	(2e6eb0 <_ZN26MissionConditionStayWithin8evaluateEi+0x214>)
  2e6cb4:	4688      	mov	r8, r1
  2e6cb6:	681b      	ldr	r3, [r3, #0]
  2e6cb8:	58a1      	ldr	r1, [r4, r2]
  2e6cba:	2224      	movs	r2, #36
  2e6cbc:	9311      	str	r3, [sp, #68]
  2e6cbe:	6843      	ldr	r3, [r0, #4]
  2e6cc0:	1c05      	adds	r5, r0, #0
  2e6cc2:	5c9a      	ldrb	r2, [r3, r2]
  2e6cc4:	568a      	ldrsb	r2, [r1, r2]
  2e6cc6:	2a09      	cmp	r2, #9
  2e6cc8:	d003      	beq.n	2e6cd2 <_ZN26MissionConditionStayWithin8evaluateEi+0x36>
  2e6cca:	691b      	ldr	r3, [r3, #16]
  2e6ccc:	2b00      	cmp	r3, #0
  2e6cce:	d100      	bne.n	2e6cd2 <_ZN26MissionConditionStayWithin8evaluateEi+0x36>
  2e6cd0:	e0d4      	b.n	2e6e7c <_ZN26MissionConditionStayWithin8evaluateEi+0x1e0>
  2e6cd2:	4b78      	ldr	r3, [pc, #480]	(2e6eb4 <_ZN26MissionConditionStayWithin8evaluateEi+0x218>)
  2e6cd4:	58e6      	ldr	r6, [r4, r3]
  2e6cd6:	6830      	ldr	r0, [r6, #0]
  2e6cd8:	3004      	adds	r0, #4
  2e6cda:	f7a7 fd39 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2e6cde:	2800      	cmp	r0, #0
  2e6ce0:	d000      	beq.n	2e6ce4 <_ZN26MissionConditionStayWithin8evaluateEi+0x48>
  2e6ce2:	e08c      	b.n	2e6dfe <_ZN26MissionConditionStayWithin8evaluateEi+0x162>
  2e6ce4:	6833      	ldr	r3, [r6, #0]
  2e6ce6:	ae05      	add	r6, sp, #20
  2e6ce8:	1c30      	adds	r0, r6, #0
  2e6cea:	1d19      	adds	r1, r3, #4
  2e6cec:	685b      	ldr	r3, [r3, #4]
  2e6cee:	6ddb      	ldr	r3, [r3, #92]
  2e6cf0:	4798      	blx	r3
  2e6cf2:	6869      	ldr	r1, [r5, #4]
  2e6cf4:	ab02      	add	r3, sp, #8
  2e6cf6:	469a      	mov	sl, r3
  2e6cf8:	680b      	ldr	r3, [r1, #0]
  2e6cfa:	4650      	mov	r0, sl
  2e6cfc:	6ddb      	ldr	r3, [r3, #92]
  2e6cfe:	4798      	blx	r3
  2e6d00:	9902      	ldr	r1, [sp, #8]
  2e6d02:	9805      	ldr	r0, [sp, #20]
  2e6d04:	f797 edce 	blx	27e8a4 <_stack+0x1fe8a4>
  2e6d08:	4652      	mov	r2, sl
  2e6d0a:	6851      	ldr	r1, [r2, #4]
  2e6d0c:	4681      	mov	r9, r0
  2e6d0e:	6870      	ldr	r0, [r6, #4]
  2e6d10:	f797 edc8 	blx	27e8a4 <_stack+0x1fe8a4>
  2e6d14:	4653      	mov	r3, sl
  2e6d16:	4683      	mov	fp, r0
  2e6d18:	6899      	ldr	r1, [r3, #8]
  2e6d1a:	68b0      	ldr	r0, [r6, #8]
  2e6d1c:	f797 edc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2e6d20:	4649      	mov	r1, r9
  2e6d22:	1c06      	adds	r6, r0, #0
  2e6d24:	4648      	mov	r0, r9
  2e6d26:	f798 ea32 	blx	27f18c <_stack+0x1ff18c>
  2e6d2a:	4659      	mov	r1, fp
  2e6d2c:	4682      	mov	sl, r0
  2e6d2e:	4658      	mov	r0, fp
  2e6d30:	f798 ea2c 	blx	27f18c <_stack+0x1ff18c>
  2e6d34:	1c01      	adds	r1, r0, #0
  2e6d36:	4650      	mov	r0, sl
  2e6d38:	f798 e950 	blx	27efdc <_stack+0x1fefdc>
  2e6d3c:	1c31      	adds	r1, r6, #0
  2e6d3e:	4682      	mov	sl, r0
  2e6d40:	1c30      	adds	r0, r6, #0
  2e6d42:	f798 ea24 	blx	27f18c <_stack+0x1ff18c>
  2e6d46:	1c01      	adds	r1, r0, #0
  2e6d48:	4650      	mov	r0, sl
  2e6d4a:	f798 e948 	blx	27efdc <_stack+0x1fefdc>
  2e6d4e:	495a      	ldr	r1, [pc, #360]	(2e6eb8 <_ZN26MissionConditionStayWithin8evaluateEi+0x21c>)
  2e6d50:	f798 e9b0 	blx	27f0b4 <_stack+0x1ff0b4>
  2e6d54:	f797 ee1e 	blx	27e994 <_stack+0x1fe994>
  2e6d58:	68ab      	ldr	r3, [r5, #8]
  2e6d5a:	4298      	cmp	r0, r3
  2e6d5c:	dc00      	bgt.n	2e6d60 <_ZN26MissionConditionStayWithin8evaluateEi+0xc4>
  2e6d5e:	e076      	b.n	2e6e4e <_ZN26MissionConditionStayWithin8evaluateEi+0x1b2>
  2e6d60:	68eb      	ldr	r3, [r5, #12]
  2e6d62:	4642      	mov	r2, r8
  2e6d64:	1a9b      	subs	r3, r3, r2
  2e6d66:	60eb      	str	r3, [r5, #12]
  2e6d68:	f06f f8b8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6d6c:	2111      	movs	r1, #17
  2e6d6e:	f06d fe21 	bl	3549b4 <_ZNK11MenuManager7getTextENS_5eTextE>
  2e6d72:	2800      	cmp	r0, #0
  2e6d74:	d100      	bne.n	2e6d78 <_ZN26MissionConditionStayWithin8evaluateEi+0xdc>
  2e6d76:	e084      	b.n	2e6e82 <_ZN26MissionConditionStayWithin8evaluateEi+0x1e6>
  2e6d78:	68ee      	ldr	r6, [r5, #12]
  2e6d7a:	692b      	ldr	r3, [r5, #16]
  2e6d7c:	429e      	cmp	r6, r3
  2e6d7e:	d05e      	beq.n	2e6e3e <_ZN26MissionConditionStayWithin8evaluateEi+0x1a2>
  2e6d80:	4b4e      	ldr	r3, [pc, #312]	(2e6ebc <_ZN26MissionConditionStayWithin8evaluateEi+0x220>)
  2e6d82:	58e3      	ldr	r3, [r4, r3]
  2e6d84:	781b      	ldrb	r3, [r3, #0]
  2e6d86:	2b00      	cmp	r3, #0
  2e6d88:	d159      	bne.n	2e6e3e <_ZN26MissionConditionStayWithin8evaluateEi+0x1a2>
  2e6d8a:	2e00      	cmp	r6, #0
  2e6d8c:	da00      	bge.n	2e6d90 <_ZN26MissionConditionStayWithin8evaluateEi+0xf4>
  2e6d8e:	e070      	b.n	2e6e72 <_ZN26MissionConditionStayWithin8evaluateEi+0x1d6>
  2e6d90:	494b      	ldr	r1, [pc, #300]	(2e6ec0 <_ZN26MissionConditionStayWithin8evaluateEi+0x224>)
  2e6d92:	1c30      	adds	r0, r6, #0
  2e6d94:	f797 ed32 	blx	27e7fc <_stack+0x1fe7fc>
  2e6d98:	21fa      	movs	r1, #250
  2e6d9a:	0089      	lsls	r1, r1, #2
  2e6d9c:	4680      	mov	r8, r0
  2e6d9e:	1c30      	adds	r0, r6, #0
  2e6da0:	f797 ed2c 	blx	27e7fc <_stack+0x1fe7fc>
  2e6da4:	213c      	movs	r1, #60
  2e6da6:	f797 efc4 	blx	27ed30 <_stack+0x1fed30>
  2e6daa:	468a      	mov	sl, r1
  2e6dac:	21fa      	movs	r1, #250
  2e6dae:	1c30      	adds	r0, r6, #0
  2e6db0:	0089      	lsls	r1, r1, #2
  2e6db2:	f797 efbe 	blx	27ed30 <_stack+0x1fed30>
  2e6db6:	1c08      	adds	r0, r1, #0
  2e6db8:	210a      	movs	r1, #10
  2e6dba:	f797 ed20 	blx	27e7fc <_stack+0x1fe7fc>
  2e6dbe:	4941      	ldr	r1, [pc, #260]	(2e6ec4 <_ZN26MissionConditionStayWithin8evaluateEi+0x228>)
  2e6dc0:	ae0e      	add	r6, sp, #56
  2e6dc2:	4642      	mov	r2, r8
  2e6dc4:	1861      	adds	r1, r4, r1
  2e6dc6:	4653      	mov	r3, sl
  2e6dc8:	9000      	str	r0, [sp, #0]
  2e6dca:	1c30      	adds	r0, r6, #0
  2e6dcc:	f798 e888 	blx	27eee0 <_stack+0x1feee0>
  2e6dd0:	f06f f884 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6dd4:	2110      	movs	r1, #16
  2e6dd6:	1c32      	adds	r2, r6, #0
  2e6dd8:	2300      	movs	r3, #0
  2e6dda:	f06e f815 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e6dde:	68eb      	ldr	r3, [r5, #12]
  2e6de0:	9a11      	ldr	r2, [sp, #68]
  2e6de2:	17d8      	asrs	r0, r3, #31
  2e6de4:	1ac3      	subs	r3, r0, r3
  2e6de6:	0fd8      	lsrs	r0, r3, #31
  2e6de8:	59e3      	ldr	r3, [r4, r7]
  2e6dea:	681b      	ldr	r3, [r3, #0]
  2e6dec:	429a      	cmp	r2, r3
  2e6dee:	d159      	bne.n	2e6ea4 <_ZN26MissionConditionStayWithin8evaluateEi+0x208>
  2e6df0:	b013      	add	sp, #76
  2e6df2:	bc3c      	pop	{r2, r3, r4, r5}
  2e6df4:	4690      	mov	r8, r2
  2e6df6:	4699      	mov	r9, r3
  2e6df8:	46a2      	mov	sl, r4
  2e6dfa:	46ab      	mov	fp, r5
  2e6dfc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e6dfe:	6830      	ldr	r0, [r6, #0]
  2e6e00:	ae0b      	add	r6, sp, #44
  2e6e02:	6803      	ldr	r3, [r0, #0]
  2e6e04:	6c5b      	ldr	r3, [r3, #68]
  2e6e06:	4798      	blx	r3
  2e6e08:	6803      	ldr	r3, [r0, #0]
  2e6e0a:	1c01      	adds	r1, r0, #0
  2e6e0c:	1c30      	adds	r0, r6, #0
  2e6e0e:	6ddb      	ldr	r3, [r3, #92]
  2e6e10:	4798      	blx	r3
  2e6e12:	6869      	ldr	r1, [r5, #4]
  2e6e14:	aa08      	add	r2, sp, #32
  2e6e16:	1c10      	adds	r0, r2, #0
  2e6e18:	680b      	ldr	r3, [r1, #0]
  2e6e1a:	4692      	mov	sl, r2
  2e6e1c:	6ddb      	ldr	r3, [r3, #92]
  2e6e1e:	4798      	blx	r3
  2e6e20:	9908      	ldr	r1, [sp, #32]
  2e6e22:	980b      	ldr	r0, [sp, #44]
  2e6e24:	f797 ed3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2e6e28:	4653      	mov	r3, sl
  2e6e2a:	6859      	ldr	r1, [r3, #4]
  2e6e2c:	4681      	mov	r9, r0
  2e6e2e:	6870      	ldr	r0, [r6, #4]
  2e6e30:	f797 ed38 	blx	27e8a4 <_stack+0x1fe8a4>
  2e6e34:	4652      	mov	r2, sl
  2e6e36:	4683      	mov	fp, r0
  2e6e38:	6891      	ldr	r1, [r2, #8]
  2e6e3a:	68b0      	ldr	r0, [r6, #8]
  2e6e3c:	e76e      	b.n	2e6d1c <_ZN26MissionConditionStayWithin8evaluateEi+0x80>
  2e6e3e:	f06f f84d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6e42:	2110      	movs	r1, #16
  2e6e44:	2200      	movs	r2, #0
  2e6e46:	2300      	movs	r3, #0
  2e6e48:	f06d ffde 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e6e4c:	e7c7      	b.n	2e6dde <_ZN26MissionConditionStayWithin8evaluateEi+0x142>
  2e6e4e:	692b      	ldr	r3, [r5, #16]
  2e6e50:	60eb      	str	r3, [r5, #12]
  2e6e52:	f06f f843 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6e56:	2111      	movs	r1, #17
  2e6e58:	f06d fdac 	bl	3549b4 <_ZNK11MenuManager7getTextENS_5eTextE>
  2e6e5c:	2800      	cmp	r0, #0
  2e6e5e:	d100      	bne.n	2e6e62 <_ZN26MissionConditionStayWithin8evaluateEi+0x1c6>
  2e6e60:	e78a      	b.n	2e6d78 <_ZN26MissionConditionStayWithin8evaluateEi+0xdc>
  2e6e62:	f06f f83b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6e66:	2111      	movs	r1, #17
  2e6e68:	2200      	movs	r2, #0
  2e6e6a:	2300      	movs	r3, #0
  2e6e6c:	f06d ffcc 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e6e70:	e782      	b.n	2e6d78 <_ZN26MissionConditionStayWithin8evaluateEi+0xdc>
  2e6e72:	2000      	movs	r0, #0
  2e6e74:	60eb      	str	r3, [r5, #12]
  2e6e76:	4682      	mov	sl, r0
  2e6e78:	4680      	mov	r8, r0
  2e6e7a:	e7a0      	b.n	2e6dbe <_ZN26MissionConditionStayWithin8evaluateEi+0x122>
  2e6e7c:	2001      	movs	r0, #1
  2e6e7e:	4240      	negs	r0, r0
  2e6e80:	e76a      	b.n	2e6d58 <_ZN26MissionConditionStayWithin8evaluateEi+0xbc>
  2e6e82:	f06f f82b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6e86:	1c06      	adds	r6, r0, #0
  2e6e88:	f79b fabe 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e6e8c:	4b0e      	ldr	r3, [pc, #56]	(2e6ec8 <_ZN26MissionConditionStayWithin8evaluateEi+0x22c>)
  2e6e8e:	6969      	ldr	r1, [r5, #20]
  2e6e90:	58c0      	ldr	r0, [r0, r3]
  2e6e92:	f07f fd6d 	bl	366970 <_ZNK13StringManager9getStringEi>
  2e6e96:	2111      	movs	r1, #17
  2e6e98:	1c02      	adds	r2, r0, #0
  2e6e9a:	2300      	movs	r3, #0
  2e6e9c:	1c30      	adds	r0, r6, #0
  2e6e9e:	f06d ffb3 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e6ea2:	e769      	b.n	2e6d78 <_ZN26MissionConditionStayWithin8evaluateEi+0xdc>
  2e6ea4:	f797 ecd4 	blx	27e850 <_stack+0x1fe850>
  2e6ea8:	0038ced6 	.word	0x0038ced6
  2e6eac:	00002ec8 	.word	0x00002ec8
  2e6eb0:	000005a4 	.word	0x000005a4
  2e6eb4:	00002844 	.word	0x00002844
  2e6eb8:	461c4000 	.word	0x461c4000
  2e6ebc:	00000b18 	.word	0x00000b18
  2e6ec0:	0000ea60 	.word	0x0000ea60
  2e6ec4:	fff47ee4 	.word	0xfff47ee4
  2e6ec8:	000179e0 	.word	0x000179e0
