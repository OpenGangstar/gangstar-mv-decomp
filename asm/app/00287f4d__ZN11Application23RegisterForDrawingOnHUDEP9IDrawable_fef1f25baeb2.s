/* _ZN11Application23RegisterForDrawingOnHUDEP9IDrawable
 * Application::RegisterForDrawingOnHUD(IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70636
 * Address: 0x00287f4d  Size: 0x2e8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70636
 * Status: analysis listing
 */

00287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>:
  287f4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  287f4e:	465f      	mov	r7, fp
  287f50:	4656      	mov	r6, sl
  287f52:	464d      	mov	r5, r9
  287f54:	4644      	mov	r4, r8
  287f56:	b4f0      	push	{r4, r5, r6, r7}
  287f58:	4cb0      	ldr	r4, [pc, #704]	(28821c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2d0>)
  287f5a:	4ab1      	ldr	r2, [pc, #708]	(288220 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2d4>)
  287f5c:	4bb1      	ldr	r3, [pc, #708]	(288224 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2d8>)
  287f5e:	44a5      	add	sp, r4
  287f60:	447a      	add	r2, pc
  287f62:	9301      	str	r3, [sp, #4]
  287f64:	58d3      	ldr	r3, [r2, r3]
  287f66:	9200      	str	r2, [sp, #0]
  287f68:	4683      	mov	fp, r0
  287f6a:	681b      	ldr	r3, [r3, #0]
  287f6c:	1c0c      	adds	r4, r1, #0
  287f6e:	9385      	str	r3, [sp, #532]
  287f70:	2900      	cmp	r1, #0
  287f72:	d100      	bne.n	287f76 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2a>
  287f74:	e120      	b.n	2881b8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x26c>
  287f76:	48ac      	ldr	r0, [pc, #688]	(288228 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2dc>)
  287f78:	4681      	mov	r9, r0
  287f7a:	200c      	movs	r0, #12
  287f7c:	f7f9 fb94 	bl	2816a8 <_Z11CustomAllocj>
  287f80:	4baa      	ldr	r3, [pc, #680]	(28822c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2e0>)
  287f82:	6084      	str	r4, [r0, #8]
  287f84:	4659      	mov	r1, fp
  287f86:	58ca      	ldr	r2, [r1, r3]
  287f88:	44d9      	add	r9, fp
  287f8a:	464c      	mov	r4, r9
  287f8c:	6004      	str	r4, [r0, #0]
  287f8e:	6042      	str	r2, [r0, #4]
  287f90:	6010      	str	r0, [r2, #0]
  287f92:	50c8      	str	r0, [r1, r3]
  287f94:	3b04      	subs	r3, #4
  287f96:	58cb      	ldr	r3, [r1, r3]
  287f98:	4599      	cmp	r9, r3
  287f9a:	d100      	bne.n	287f9e <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x52>
  287f9c:	e10c      	b.n	2881b8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x26c>
  287f9e:	681b      	ldr	r3, [r3, #0]
  287fa0:	4599      	cmp	r9, r3
  287fa2:	d100      	bne.n	287fa6 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x5a>
  287fa4:	e108      	b.n	2881b8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x26c>
  287fa6:	2085      	movs	r0, #133
  287fa8:	0080      	lsls	r0, r0, #2
  287faa:	af05      	add	r7, sp, #20
  287fac:	ad03      	add	r5, sp, #12
  287fae:	4468      	add	r0, sp
  287fb0:	1c3e      	adds	r6, r7, #0
  287fb2:	46b8      	mov	r8, r7
  287fb4:	9503      	str	r5, [sp, #12]
  287fb6:	606d      	str	r5, [r5, #4]
  287fb8:	1c07      	adds	r7, r0, #0
  287fba:	6036      	str	r6, [r6, #0]
  287fbc:	682c      	ldr	r4, [r5, #0]
  287fbe:	6076      	str	r6, [r6, #4]
  287fc0:	42ac      	cmp	r4, r5
  287fc2:	d00c      	beq.n	287fde <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x92>
  287fc4:	200c      	movs	r0, #12
  287fc6:	f7f9 fb6f 	bl	2816a8 <_Z11CustomAllocj>
  287fca:	68a3      	ldr	r3, [r4, #8]
  287fcc:	6006      	str	r6, [r0, #0]
  287fce:	6083      	str	r3, [r0, #8]
  287fd0:	6873      	ldr	r3, [r6, #4]
  287fd2:	6018      	str	r0, [r3, #0]
  287fd4:	6824      	ldr	r4, [r4, #0]
  287fd6:	6043      	str	r3, [r0, #4]
  287fd8:	6070      	str	r0, [r6, #4]
  287fda:	42ac      	cmp	r4, r5
  287fdc:	d1f2      	bne.n	287fc4 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x78>
  287fde:	3608      	adds	r6, #8
  287fe0:	42be      	cmp	r6, r7
  287fe2:	d1ea      	bne.n	287fba <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x6e>
  287fe4:	2300      	movs	r3, #0
  287fe6:	46ba      	mov	sl, r7
  287fe8:	4647      	mov	r7, r8
  287fea:	4698      	mov	r8, r3
  287fec:	464c      	mov	r4, r9
  287fee:	6823      	ldr	r3, [r4, #0]
  287ff0:	454b      	cmp	r3, r9
  287ff2:	d100      	bne.n	287ff6 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xaa>
  287ff4:	e088      	b.n	288108 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x1bc>
  287ff6:	682a      	ldr	r2, [r5, #0]
  287ff8:	6819      	ldr	r1, [r3, #0]
  287ffa:	429a      	cmp	r2, r3
  287ffc:	d00b      	beq.n	288016 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xca>
  287ffe:	428a      	cmp	r2, r1
  288000:	d009      	beq.n	288016 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xca>
  288002:	6858      	ldr	r0, [r3, #4]
  288004:	684c      	ldr	r4, [r1, #4]
  288006:	6022      	str	r2, [r4, #0]
  288008:	6001      	str	r1, [r0, #0]
  28800a:	6850      	ldr	r0, [r2, #4]
  28800c:	6054      	str	r4, [r2, #4]
  28800e:	685a      	ldr	r2, [r3, #4]
  288010:	6003      	str	r3, [r0, #0]
  288012:	604a      	str	r2, [r1, #4]
  288014:	6058      	str	r0, [r3, #4]
  288016:	4641      	mov	r1, r8
  288018:	2900      	cmp	r1, #0
  28801a:	d102      	bne.n	288022 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xd6>
  28801c:	2300      	movs	r3, #0
  28801e:	2600      	movs	r6, #0
  288020:	e024      	b.n	28806c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x120>
  288022:	683b      	ldr	r3, [r7, #0]
  288024:	42bb      	cmp	r3, r7
  288026:	d0f9      	beq.n	28801c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xd0>
  288028:	2600      	movs	r6, #0
  28802a:	2400      	movs	r4, #0
  28802c:	193c      	adds	r4, r7, r4
  28802e:	1c29      	adds	r1, r5, #0
  288030:	1c20      	adds	r0, r4, #0
  288032:	f7fd fe35 	bl	285ca0 <_ZN9stlp_priv8_S_mergeIP9IDrawable13GameAllocatorIS2_EPFbS2_S2_EEEvRSt4listIT_T0_ESB_T1_.clone.15>
  288036:	6821      	ldr	r1, [r4, #0]
  288038:	3601      	adds	r6, #1
  28803a:	42a1      	cmp	r1, r4
  28803c:	d049      	beq.n	2880d2 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x186>
  28803e:	682a      	ldr	r2, [r5, #0]
  288040:	42aa      	cmp	r2, r5
  288042:	d051      	beq.n	2880e8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x19c>
  288044:	6029      	str	r1, [r5, #0]
  288046:	686b      	ldr	r3, [r5, #4]
  288048:	6861      	ldr	r1, [r4, #4]
  28804a:	6069      	str	r1, [r5, #4]
  28804c:	6063      	str	r3, [r4, #4]
  28804e:	6022      	str	r2, [r4, #0]
  288050:	686a      	ldr	r2, [r5, #4]
  288052:	6818      	ldr	r0, [r3, #0]
  288054:	6811      	ldr	r1, [r2, #0]
  288056:	6010      	str	r0, [r2, #0]
  288058:	6019      	str	r1, [r3, #0]
  28805a:	682a      	ldr	r2, [r5, #0]
  28805c:	6823      	ldr	r3, [r4, #0]
  28805e:	6851      	ldr	r1, [r2, #4]
  288060:	6858      	ldr	r0, [r3, #4]
  288062:	6050      	str	r0, [r2, #4]
  288064:	6059      	str	r1, [r3, #4]
  288066:	4546      	cmp	r6, r8
  288068:	db23      	blt.n	2880b2 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x166>
  28806a:	00f3      	lsls	r3, r6, #3
  28806c:	18fb      	adds	r3, r7, r3
  28806e:	6819      	ldr	r1, [r3, #0]
  288070:	4299      	cmp	r1, r3
  288072:	d023      	beq.n	2880bc <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x170>
  288074:	6828      	ldr	r0, [r5, #0]
  288076:	42a8      	cmp	r0, r5
  288078:	d03e      	beq.n	2880f8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x1ac>
  28807a:	6029      	str	r1, [r5, #0]
  28807c:	6859      	ldr	r1, [r3, #4]
  28807e:	686a      	ldr	r2, [r5, #4]
  288080:	6069      	str	r1, [r5, #4]
  288082:	605a      	str	r2, [r3, #4]
  288084:	6869      	ldr	r1, [r5, #4]
  288086:	6018      	str	r0, [r3, #0]
  288088:	6814      	ldr	r4, [r2, #0]
  28808a:	6808      	ldr	r0, [r1, #0]
  28808c:	600c      	str	r4, [r1, #0]
  28808e:	6010      	str	r0, [r2, #0]
  288090:	682a      	ldr	r2, [r5, #0]
  288092:	681b      	ldr	r3, [r3, #0]
  288094:	6851      	ldr	r1, [r2, #4]
  288096:	6858      	ldr	r0, [r3, #4]
  288098:	6050      	str	r0, [r2, #4]
  28809a:	6059      	str	r1, [r3, #4]
  28809c:	4546      	cmp	r6, r8
  28809e:	d1a5      	bne.n	287fec <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xa0>
  2880a0:	3601      	adds	r6, #1
  2880a2:	46b0      	mov	r8, r6
  2880a4:	2e40      	cmp	r6, #64
  2880a6:	d1a1      	bne.n	287fec <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xa0>
  2880a8:	4861      	ldr	r0, [pc, #388]	(288230 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2e4>)
  2880aa:	9a00      	ldr	r2, [sp, #0]
  2880ac:	1810      	adds	r0, r2, r0
  2880ae:	f31e fe91 	bl	5a6dd4 <_ZSt26__stl_throw_overflow_errorPKc>
  2880b2:	00f4      	lsls	r4, r6, #3
  2880b4:	193b      	adds	r3, r7, r4
  2880b6:	6819      	ldr	r1, [r3, #0]
  2880b8:	4299      	cmp	r1, r3
  2880ba:	d1b7      	bne.n	28802c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xe0>
  2880bc:	682a      	ldr	r2, [r5, #0]
  2880be:	42aa      	cmp	r2, r5
  2880c0:	d0ec      	beq.n	28809c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x150>
  2880c2:	6051      	str	r1, [r2, #4]
  2880c4:	601a      	str	r2, [r3, #0]
  2880c6:	686a      	ldr	r2, [r5, #4]
  2880c8:	605a      	str	r2, [r3, #4]
  2880ca:	6011      	str	r1, [r2, #0]
  2880cc:	606d      	str	r5, [r5, #4]
  2880ce:	602d      	str	r5, [r5, #0]
  2880d0:	e7e4      	b.n	28809c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x150>
  2880d2:	682b      	ldr	r3, [r5, #0]
  2880d4:	42ab      	cmp	r3, r5
  2880d6:	d0c6      	beq.n	288066 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x11a>
  2880d8:	6059      	str	r1, [r3, #4]
  2880da:	600b      	str	r3, [r1, #0]
  2880dc:	686b      	ldr	r3, [r5, #4]
  2880de:	604b      	str	r3, [r1, #4]
  2880e0:	6019      	str	r1, [r3, #0]
  2880e2:	606d      	str	r5, [r5, #4]
  2880e4:	602d      	str	r5, [r5, #0]
  2880e6:	e7be      	b.n	288066 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x11a>
  2880e8:	604d      	str	r5, [r1, #4]
  2880ea:	6863      	ldr	r3, [r4, #4]
  2880ec:	6029      	str	r1, [r5, #0]
  2880ee:	606b      	str	r3, [r5, #4]
  2880f0:	601d      	str	r5, [r3, #0]
  2880f2:	6064      	str	r4, [r4, #4]
  2880f4:	6024      	str	r4, [r4, #0]
  2880f6:	e7b6      	b.n	288066 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x11a>
  2880f8:	604d      	str	r5, [r1, #4]
  2880fa:	685a      	ldr	r2, [r3, #4]
  2880fc:	6029      	str	r1, [r5, #0]
  2880fe:	606a      	str	r2, [r5, #4]
  288100:	6015      	str	r5, [r2, #0]
  288102:	605b      	str	r3, [r3, #4]
  288104:	601b      	str	r3, [r3, #0]
  288106:	e7c9      	b.n	28809c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x150>
  288108:	4640      	mov	r0, r8
  28810a:	2801      	cmp	r0, #1
  28810c:	dd10      	ble.n	288130 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x1e4>
  28810e:	1c2b      	adds	r3, r5, #0
  288110:	2600      	movs	r6, #0
  288112:	4645      	mov	r5, r8
  288114:	2401      	movs	r4, #1
  288116:	4698      	mov	r8, r3
  288118:	00e0      	lsls	r0, r4, #3
  28811a:	19b9      	adds	r1, r7, r6
  28811c:	1838      	adds	r0, r7, r0
  28811e:	3401      	adds	r4, #1
  288120:	f7fd fdbe 	bl	285ca0 <_ZN9stlp_priv8_S_mergeIP9IDrawable13GameAllocatorIS2_EPFbS2_S2_EEEvRSt4listIT_T0_ESB_T1_.clone.15>
  288124:	3608      	adds	r6, #8
  288126:	42ac      	cmp	r4, r5
  288128:	dbf6      	blt.n	288118 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x1cc>
  28812a:	4643      	mov	r3, r8
  28812c:	46a8      	mov	r8, r5
  28812e:	1c1d      	adds	r5, r3, #0
  288130:	4643      	mov	r3, r8
  288132:	3b01      	subs	r3, #1
  288134:	00db      	lsls	r3, r3, #3
  288136:	18fb      	adds	r3, r7, r3
  288138:	681a      	ldr	r2, [r3, #0]
  28813a:	429a      	cmp	r2, r3
  28813c:	d058      	beq.n	2881f0 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2a4>
  28813e:	493a      	ldr	r1, [pc, #232]	(288228 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2dc>)
  288140:	465c      	mov	r4, fp
  288142:	5866      	ldr	r6, [r4, r1]
  288144:	45b1      	cmp	r9, r6
  288146:	d047      	beq.n	2881d8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x28c>
  288148:	4c38      	ldr	r4, [pc, #224]	(28822c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2e0>)
  28814a:	46a4      	mov	ip, r4
  28814c:	465c      	mov	r4, fp
  28814e:	4464      	add	r4, ip
  288150:	6820      	ldr	r0, [r4, #0]
  288152:	465c      	mov	r4, fp
  288154:	5062      	str	r2, [r4, r1]
  288156:	685a      	ldr	r2, [r3, #4]
  288158:	464c      	mov	r4, r9
  28815a:	6062      	str	r2, [r4, #4]
  28815c:	465c      	mov	r4, fp
  28815e:	6058      	str	r0, [r3, #4]
  288160:	4464      	add	r4, ip
  288162:	6822      	ldr	r2, [r4, #0]
  288164:	601e      	str	r6, [r3, #0]
  288166:	6806      	ldr	r6, [r0, #0]
  288168:	6814      	ldr	r4, [r2, #0]
  28816a:	6016      	str	r6, [r2, #0]
  28816c:	6004      	str	r4, [r0, #0]
  28816e:	4658      	mov	r0, fp
  288170:	5842      	ldr	r2, [r0, r1]
  288172:	681b      	ldr	r3, [r3, #0]
  288174:	1c2e      	adds	r6, r5, #0
  288176:	6851      	ldr	r1, [r2, #4]
  288178:	6858      	ldr	r0, [r3, #4]
  28817a:	4655      	mov	r5, sl
  28817c:	6050      	str	r0, [r2, #4]
  28817e:	6059      	str	r1, [r3, #4]
  288180:	6838      	ldr	r0, [r7, #0]
  288182:	4287      	cmp	r7, r0
  288184:	d101      	bne.n	28818a <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x23e>
  288186:	e006      	b.n	288196 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x24a>
  288188:	1c20      	adds	r0, r4, #0
  28818a:	6804      	ldr	r4, [r0, #0]
  28818c:	2100      	movs	r1, #0
  28818e:	f7f9 f913 	bl	2813b8 <_Z10CustomFreePvi>
  288192:	42a7      	cmp	r7, r4
  288194:	d1f8      	bne.n	288188 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x23c>
  288196:	603f      	str	r7, [r7, #0]
  288198:	607f      	str	r7, [r7, #4]
  28819a:	3708      	adds	r7, #8
  28819c:	42af      	cmp	r7, r5
  28819e:	d1ef      	bne.n	288180 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x234>
  2881a0:	9803      	ldr	r0, [sp, #12]
  2881a2:	1c35      	adds	r5, r6, #0
  2881a4:	42a8      	cmp	r0, r5
  2881a6:	d101      	bne.n	2881ac <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x260>
  2881a8:	e006      	b.n	2881b8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x26c>
  2881aa:	1c20      	adds	r0, r4, #0
  2881ac:	6804      	ldr	r4, [r0, #0]
  2881ae:	2100      	movs	r1, #0
  2881b0:	f7f9 f902 	bl	2813b8 <_Z10CustomFreePvi>
  2881b4:	42ac      	cmp	r4, r5
  2881b6:	d1f8      	bne.n	2881aa <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x25e>
  2881b8:	9a01      	ldr	r2, [sp, #4]
  2881ba:	9900      	ldr	r1, [sp, #0]
  2881bc:	588b      	ldr	r3, [r1, r2]
  2881be:	9a85      	ldr	r2, [sp, #532]
  2881c0:	681b      	ldr	r3, [r3, #0]
  2881c2:	429a      	cmp	r2, r3
  2881c4:	d128      	bne.n	288218 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2cc>
  2881c6:	2387      	movs	r3, #135
  2881c8:	009b      	lsls	r3, r3, #2
  2881ca:	449d      	add	sp, r3
  2881cc:	bc3c      	pop	{r2, r3, r4, r5}
  2881ce:	4690      	mov	r8, r2
  2881d0:	4699      	mov	r9, r3
  2881d2:	46a2      	mov	sl, r4
  2881d4:	46ab      	mov	fp, r5
  2881d6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2881d8:	4648      	mov	r0, r9
  2881da:	6050      	str	r0, [r2, #4]
  2881dc:	5062      	str	r2, [r4, r1]
  2881de:	685a      	ldr	r2, [r3, #4]
  2881e0:	3104      	adds	r1, #4
  2881e2:	1c2e      	adds	r6, r5, #0
  2881e4:	5062      	str	r2, [r4, r1]
  2881e6:	6010      	str	r0, [r2, #0]
  2881e8:	605b      	str	r3, [r3, #4]
  2881ea:	601b      	str	r3, [r3, #0]
  2881ec:	4655      	mov	r5, sl
  2881ee:	e7c7      	b.n	288180 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x234>
  2881f0:	490d      	ldr	r1, [pc, #52]	(288228 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2dc>)
  2881f2:	465c      	mov	r4, fp
  2881f4:	5863      	ldr	r3, [r4, r1]
  2881f6:	4599      	cmp	r9, r3
  2881f8:	d00b      	beq.n	288212 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2c6>
  2881fa:	605a      	str	r2, [r3, #4]
  2881fc:	6013      	str	r3, [r2, #0]
  2881fe:	4b0b      	ldr	r3, [pc, #44]	(28822c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2e0>)
  288200:	1c2e      	adds	r6, r5, #0
  288202:	4655      	mov	r5, sl
  288204:	58e0      	ldr	r0, [r4, r3]
  288206:	6050      	str	r0, [r2, #4]
  288208:	6002      	str	r2, [r0, #0]
  28820a:	4648      	mov	r0, r9
  28820c:	5060      	str	r0, [r4, r1]
  28820e:	50e0      	str	r0, [r4, r3]
  288210:	e7b6      	b.n	288180 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x234>
  288212:	1c2e      	adds	r6, r5, #0
  288214:	4655      	mov	r5, sl
  288216:	e7b3      	b.n	288180 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x234>
  288218:	f7f6 eb1a 	blx	27e850 <_stack+0x1fe850>
  28821c:	fffffde4 	.word	0xfffffde4
  288220:	003ebc24 	.word	0x003ebc24
  288224:	00002ec8 	.word	0x00002ec8
  288228:	000179ac 	.word	0x000179ac
  28822c:	000179b0 	.word	0x000179b0
  288230:	fff43d20 	.word	0xfff43d20
