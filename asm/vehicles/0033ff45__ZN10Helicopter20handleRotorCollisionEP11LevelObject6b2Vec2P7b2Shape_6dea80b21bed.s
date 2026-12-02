/* _ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape
 * Helicopter::handleRotorCollision(LevelObject*, b2Vec2, b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57742
 * Address: 0x0033ff45  Size: 0x498
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57742
 * Status: analysis listing
 */

0033ff44 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>:
  33ff44:	b5f0      	push	{r4, r5, r6, r7, lr}
  33ff46:	465f      	mov	r7, fp
  33ff48:	4656      	mov	r6, sl
  33ff4a:	464d      	mov	r5, r9
  33ff4c:	4644      	mov	r4, r8
  33ff4e:	b4f0      	push	{r4, r5, r6, r7}
  33ff50:	b0ad      	sub	sp, #180
  33ff52:	1c0d      	adds	r5, r1, #0
  33ff54:	a906      	add	r1, sp, #24
  33ff56:	604b      	str	r3, [r1, #4]
  33ff58:	2388      	movs	r3, #136
  33ff5a:	9206      	str	r2, [sp, #24]
  33ff5c:	00db      	lsls	r3, r3, #3
  33ff5e:	6849      	ldr	r1, [r1, #4]
  33ff60:	58c3      	ldr	r3, [r0, r3]
  33ff62:	1c04      	adds	r4, r0, #0
  33ff64:	9f06      	ldr	r7, [sp, #24]
  33ff66:	4688      	mov	r8, r1
  33ff68:	2b00      	cmp	r3, #0
  33ff6a:	d106      	bne.n	33ff7a <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x36>
  33ff6c:	b02d      	add	sp, #180
  33ff6e:	bc3c      	pop	{r2, r3, r4, r5}
  33ff70:	4690      	mov	r8, r2
  33ff72:	4699      	mov	r9, r3
  33ff74:	46a2      	mov	sl, r4
  33ff76:	46ab      	mov	fp, r5
  33ff78:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33ff7a:	4be5      	ldr	r3, [pc, #916]	(340310 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x3cc>)
  33ff7c:	ae23      	add	r6, sp, #140
  33ff7e:	58c1      	ldr	r1, [r0, r3]
  33ff80:	1c30      	adds	r0, r6, #0
  33ff82:	f0a9 fb0d 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  33ff86:	1c38      	adds	r0, r7, #0
  33ff88:	49e2      	ldr	r1, [pc, #904]	(340314 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x3d0>)
  33ff8a:	f73f e900 	blx	27f18c <_stack+0x1ff18c>
  33ff8e:	49e1      	ldr	r1, [pc, #900]	(340314 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x3d0>)
  33ff90:	1c07      	adds	r7, r0, #0
  33ff92:	4640      	mov	r0, r8
  33ff94:	f73f e8fa 	blx	27f18c <_stack+0x1ff18c>
  33ff98:	4680      	mov	r8, r0
  33ff9a:	6920      	ldr	r0, [r4, #16]
  33ff9c:	6803      	ldr	r3, [r0, #0]
  33ff9e:	6b9b      	ldr	r3, [r3, #56]
  33ffa0:	4798      	blx	r3
  33ffa2:	68b2      	ldr	r2, [r6, #8]
  33ffa4:	4682      	mov	sl, r0
  33ffa6:	9923      	ldr	r1, [sp, #140]
  33ffa8:	1c38      	adds	r0, r7, #0
  33ffaa:	4693      	mov	fp, r2
  33ffac:	f73e ec7a 	blx	27e8a4 <_stack+0x1fe8a4>
  33ffb0:	6871      	ldr	r1, [r6, #4]
  33ffb2:	1c07      	adds	r7, r0, #0
  33ffb4:	4640      	mov	r0, r8
  33ffb6:	f73e ec76 	blx	27e8a4 <_stack+0x1fe8a4>
  33ffba:	4653      	mov	r3, sl
  33ffbc:	6a19      	ldr	r1, [r3, #32]
  33ffbe:	4680      	mov	r8, r0
  33ffc0:	1c38      	adds	r0, r7, #0
  33ffc2:	f73f e8e4 	blx	27f18c <_stack+0x1ff18c>
  33ffc6:	4652      	mov	r2, sl
  33ffc8:	6a51      	ldr	r1, [r2, #36]
  33ffca:	4681      	mov	r9, r0
  33ffcc:	4640      	mov	r0, r8
  33ffce:	f73f e8de 	blx	27f18c <_stack+0x1ff18c>
  33ffd2:	1c01      	adds	r1, r0, #0
  33ffd4:	4648      	mov	r0, r9
  33ffd6:	f73f e802 	blx	27efdc <_stack+0x1fefdc>
  33ffda:	4653      	mov	r3, sl
  33ffdc:	6a99      	ldr	r1, [r3, #40]
  33ffde:	f73f e86a 	blx	27f0b4 <_stack+0x1ff0b4>
  33ffe2:	1c01      	adds	r1, r0, #0
  33ffe4:	4658      	mov	r0, fp
  33ffe6:	f73e ec5e 	blx	27e8a4 <_stack+0x1fe8a4>
  33ffea:	4659      	mov	r1, fp
  33ffec:	f73e ec5a 	blx	27e8a4 <_stack+0x1fe8a4>
  33fff0:	aa20      	add	r2, sp, #128
  33fff2:	4643      	mov	r3, r8
  33fff4:	6090      	str	r0, [r2, #8]
  33fff6:	6053      	str	r3, [r2, #4]
  33fff8:	4682      	mov	sl, r0
  33fffa:	1c39      	adds	r1, r7, #0
  33fffc:	1c38      	adds	r0, r7, #0
  33fffe:	4691      	mov	r9, r2
  340000:	9720      	str	r7, [sp, #128]
  340002:	f73f e8c4 	blx	27f18c <_stack+0x1ff18c>
  340006:	4641      	mov	r1, r8
  340008:	1c07      	adds	r7, r0, #0
  34000a:	4640      	mov	r0, r8
  34000c:	f73f e8be 	blx	27f18c <_stack+0x1ff18c>
  340010:	1c01      	adds	r1, r0, #0
  340012:	1c38      	adds	r0, r7, #0
  340014:	f73e efe2 	blx	27efdc <_stack+0x1fefdc>
  340018:	4651      	mov	r1, sl
  34001a:	1c07      	adds	r7, r0, #0
  34001c:	4650      	mov	r0, sl
  34001e:	f73f e8b6 	blx	27f18c <_stack+0x1ff18c>
  340022:	1c01      	adds	r1, r0, #0
  340024:	1c38      	adds	r0, r7, #0
  340026:	f73e efda 	blx	27efdc <_stack+0x1fefdc>
  34002a:	f73e ee58 	blx	27ecdc <_stack+0x1fecdc>
  34002e:	f73e eb80 	blx	27e730 <_stack+0x1fe730>
  340032:	f73e edb8 	blx	27eba4 <_stack+0x1feba4>
  340036:	278b      	movs	r7, #139
  340038:	00ff      	lsls	r7, r7, #3
  34003a:	1c01      	adds	r1, r0, #0
  34003c:	59e0      	ldr	r0, [r4, r7]
  34003e:	f73e edd0 	blx	27ebe0 <_stack+0x1febe0>
  340042:	2800      	cmp	r0, #0
  340044:	d192      	bne.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  340046:	4648      	mov	r0, r9
  340048:	f74f ff16 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  34004c:	59e7      	ldr	r7, [r4, r7]
  34004e:	9a23      	ldr	r2, [sp, #140]
  340050:	9920      	ldr	r1, [sp, #128]
  340052:	1c38      	adds	r0, r7, #0
  340054:	4690      	mov	r8, r2
  340056:	f73f e89a 	blx	27f18c <_stack+0x1ff18c>
  34005a:	4641      	mov	r1, r8
  34005c:	f73e efbe 	blx	27efdc <_stack+0x1fefdc>
  340060:	6873      	ldr	r3, [r6, #4]
  340062:	464a      	mov	r2, r9
  340064:	6851      	ldr	r1, [r2, #4]
  340066:	469a      	mov	sl, r3
  340068:	9000      	str	r0, [sp, #0]
  34006a:	1c38      	adds	r0, r7, #0
  34006c:	f73f e88e 	blx	27f18c <_stack+0x1ff18c>
  340070:	4651      	mov	r1, sl
  340072:	f73e efb4 	blx	27efdc <_stack+0x1fefdc>
  340076:	68b3      	ldr	r3, [r6, #8]
  340078:	464a      	mov	r2, r9
  34007a:	6891      	ldr	r1, [r2, #8]
  34007c:	469b      	mov	fp, r3
  34007e:	9001      	str	r0, [sp, #4]
  340080:	1c38      	adds	r0, r7, #0
  340082:	f73f e884 	blx	27f18c <_stack+0x1ff18c>
  340086:	4659      	mov	r1, fp
  340088:	f73e efa8 	blx	27efdc <_stack+0x1fefdc>
  34008c:	4643      	mov	r3, r8
  34008e:	af09      	add	r7, sp, #36
  340090:	4652      	mov	r2, sl
  340092:	9309      	str	r3, [sp, #36]
  340094:	465b      	mov	r3, fp
  340096:	607a      	str	r2, [r7, #4]
  340098:	60bb      	str	r3, [r7, #8]
  34009a:	9a00      	ldr	r2, [sp, #0]
  34009c:	9b01      	ldr	r3, [sp, #4]
  34009e:	6178      	str	r0, [r7, #20]
  3400a0:	60fa      	str	r2, [r7, #12]
  3400a2:	613b      	str	r3, [r7, #16]
  3400a4:	2d00      	cmp	r5, #0
  3400a6:	d100      	bne.n	3400aa <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x166>
  3400a8:	e0a0      	b.n	3401ec <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x2a8>
  3400aa:	682b      	ldr	r3, [r5, #0]
  3400ac:	a81d      	add	r0, sp, #116
  3400ae:	1c29      	adds	r1, r5, #0
  3400b0:	6ddb      	ldr	r3, [r3, #92]
  3400b2:	4798      	blx	r3
  3400b4:	1c28      	adds	r0, r5, #0
  3400b6:	f75d fbc3 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  3400ba:	2800      	cmp	r0, #0
  3400bc:	d01d      	beq.n	3400fa <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x1b6>
  3400be:	682b      	ldr	r3, [r5, #0]
  3400c0:	1c28      	adds	r0, r5, #0
  3400c2:	6fdb      	ldr	r3, [r3, #124]
  3400c4:	4798      	blx	r3
  3400c6:	2390      	movs	r3, #144
  3400c8:	58c3      	ldr	r3, [r0, r3]
  3400ca:	6818      	ldr	r0, [r3, #0]
  3400cc:	239c      	movs	r3, #156
  3400ce:	6802      	ldr	r2, [r0, #0]
  3400d0:	58d3      	ldr	r3, [r2, r3]
  3400d2:	4798      	blx	r3
  3400d4:	1c39      	adds	r1, r7, #0
  3400d6:	aa2b      	add	r2, sp, #172
  3400d8:	ab2a      	add	r3, sp, #168
  3400da:	f764 fa9b 	bl	2a4614 <_ZNK6glitch4core8aabbox3dIfE21intersectsWithSegmentERKNS0_6line3dIfEERfS7_>
  3400de:	2800      	cmp	r0, #0
  3400e0:	d100      	bne.n	3400e4 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x1a0>
  3400e2:	e743      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  3400e4:	6829      	ldr	r1, [r5, #0]
  3400e6:	23a0      	movs	r3, #160
  3400e8:	22b8      	movs	r2, #184
  3400ea:	009b      	lsls	r3, r3, #2
  3400ec:	58e3      	ldr	r3, [r4, r3]
  3400ee:	1c28      	adds	r0, r5, #0
  3400f0:	588c      	ldr	r4, [r1, r2]
  3400f2:	2100      	movs	r1, #0
  3400f4:	2209      	movs	r2, #9
  3400f6:	47a0      	blx	r4
  3400f8:	e738      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  3400fa:	1c28      	adds	r0, r5, #0
  3400fc:	f75d fb3a 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  340100:	2800      	cmp	r0, #0
  340102:	d100      	bne.n	340106 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x1c2>
  340104:	e732      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  340106:	1c28      	adds	r0, r5, #0
  340108:	f005 fcda 	bl	345ac0 <_ZN7Vehicle7getMeshEv>
  34010c:	6803      	ldr	r3, [r0, #0]
  34010e:	6b1b      	ldr	r3, [r3, #48]
  340110:	4798      	blx	r3
  340112:	6802      	ldr	r2, [r0, #0]
  340114:	1c29      	adds	r1, r5, #0
  340116:	9202      	str	r2, [sp, #8]
  340118:	6843      	ldr	r3, [r0, #4]
  34011a:	9303      	str	r3, [sp, #12]
  34011c:	68c3      	ldr	r3, [r0, #12]
  34011e:	6882      	ldr	r2, [r0, #8]
  340120:	9305      	str	r3, [sp, #20]
  340122:	4693      	mov	fp, r2
  340124:	6902      	ldr	r2, [r0, #16]
  340126:	ab1a      	add	r3, sp, #104
  340128:	4698      	mov	r8, r3
  34012a:	9204      	str	r2, [sp, #16]
  34012c:	6940      	ldr	r0, [r0, #20]
  34012e:	682b      	ldr	r3, [r5, #0]
  340130:	4682      	mov	sl, r0
  340132:	6ddb      	ldr	r3, [r3, #92]
  340134:	4640      	mov	r0, r8
  340136:	4798      	blx	r3
  340138:	9a1a      	ldr	r2, [sp, #104]
  34013a:	4643      	mov	r3, r8
  34013c:	685b      	ldr	r3, [r3, #4]
  34013e:	9200      	str	r2, [sp, #0]
  340140:	4642      	mov	r2, r8
  340142:	6892      	ldr	r2, [r2, #8]
  340144:	4650      	mov	r0, sl
  340146:	9301      	str	r3, [sp, #4]
  340148:	1c11      	adds	r1, r2, #0
  34014a:	4691      	mov	r9, r2
  34014c:	f73e ef46 	blx	27efdc <_stack+0x1fefdc>
  340150:	68bb      	ldr	r3, [r7, #8]
  340152:	4682      	mov	sl, r0
  340154:	4651      	mov	r1, sl
  340156:	1c18      	adds	r0, r3, #0
  340158:	4698      	mov	r8, r3
  34015a:	f73e eb6e 	blx	27e838 <_stack+0x1fe838>
  34015e:	2800      	cmp	r0, #0
  340160:	d006      	beq.n	340170 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x22c>
  340162:	6978      	ldr	r0, [r7, #20]
  340164:	4651      	mov	r1, sl
  340166:	f73e eb68 	blx	27e838 <_stack+0x1fe838>
  34016a:	2800      	cmp	r0, #0
  34016c:	d000      	beq.n	340170 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x22c>
  34016e:	e6fd      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  340170:	4649      	mov	r1, r9
  340172:	4658      	mov	r0, fp
  340174:	f73e ef32 	blx	27efdc <_stack+0x1fefdc>
  340178:	4681      	mov	r9, r0
  34017a:	4649      	mov	r1, r9
  34017c:	4640      	mov	r0, r8
  34017e:	f73e ed30 	blx	27ebe0 <_stack+0x1febe0>
  340182:	2800      	cmp	r0, #0
  340184:	d006      	beq.n	340194 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x250>
  340186:	6978      	ldr	r0, [r7, #20]
  340188:	4649      	mov	r1, r9
  34018a:	f73e ed2a 	blx	27ebe0 <_stack+0x1febe0>
  34018e:	2800      	cmp	r0, #0
  340190:	d000      	beq.n	340194 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x250>
  340192:	e6eb      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  340194:	4640      	mov	r0, r8
  340196:	4651      	mov	r1, sl
  340198:	f73e ed22 	blx	27ebe0 <_stack+0x1febe0>
  34019c:	2800      	cmp	r0, #0
  34019e:	d02e      	beq.n	3401fe <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x2ba>
  3401a0:	697a      	ldr	r2, [r7, #20]
  3401a2:	4651      	mov	r1, sl
  3401a4:	1c10      	adds	r0, r2, #0
  3401a6:	4693      	mov	fp, r2
  3401a8:	f73e ed1a 	blx	27ebe0 <_stack+0x1febe0>
  3401ac:	2800      	cmp	r0, #0
  3401ae:	d026      	beq.n	3401fe <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x2ba>
  3401b0:	4640      	mov	r0, r8
  3401b2:	4649      	mov	r1, r9
  3401b4:	f73e eb40 	blx	27e838 <_stack+0x1fe838>
  3401b8:	2800      	cmp	r0, #0
  3401ba:	d020      	beq.n	3401fe <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x2ba>
  3401bc:	4658      	mov	r0, fp
  3401be:	4649      	mov	r1, r9
  3401c0:	f73e eb3a 	blx	27e838 <_stack+0x1fe838>
  3401c4:	2800      	cmp	r0, #0
  3401c6:	d01a      	beq.n	3401fe <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x2ba>
  3401c8:	6823      	ldr	r3, [r4, #0]
  3401ca:	26b8      	movs	r6, #184
  3401cc:	1c20      	adds	r0, r4, #0
  3401ce:	599f      	ldr	r7, [r3, r6]
  3401d0:	2101      	movs	r1, #1
  3401d2:	2202      	movs	r2, #2
  3401d4:	2300      	movs	r3, #0
  3401d6:	47b8      	blx	r7
  3401d8:	682a      	ldr	r2, [r5, #0]
  3401da:	23a0      	movs	r3, #160
  3401dc:	009b      	lsls	r3, r3, #2
  3401de:	58e3      	ldr	r3, [r4, r3]
  3401e0:	1c28      	adds	r0, r5, #0
  3401e2:	5994      	ldr	r4, [r2, r6]
  3401e4:	2101      	movs	r1, #1
  3401e6:	2202      	movs	r2, #2
  3401e8:	47a0      	blx	r4
  3401ea:	e6bf      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  3401ec:	6822      	ldr	r2, [r4, #0]
  3401ee:	23b8      	movs	r3, #184
  3401f0:	1c20      	adds	r0, r4, #0
  3401f2:	58d5      	ldr	r5, [r2, r3]
  3401f4:	2101      	movs	r1, #1
  3401f6:	2202      	movs	r2, #2
  3401f8:	2300      	movs	r3, #0
  3401fa:	47a8      	blx	r5
  3401fc:	e6b6      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  3401fe:	ab13      	add	r3, sp, #76
  340200:	2200      	movs	r2, #0
  340202:	605a      	str	r2, [r3, #4]
  340204:	4690      	mov	r8, r2
  340206:	9213      	str	r2, [sp, #76]
  340208:	22fe      	movs	r2, #254
  34020a:	0592      	lsls	r2, r2, #22
  34020c:	609a      	str	r2, [r3, #8]
  34020e:	9900      	ldr	r1, [sp, #0]
  340210:	9802      	ldr	r0, [sp, #8]
  340212:	469b      	mov	fp, r3
  340214:	f73e eee2 	blx	27efdc <_stack+0x1fefdc>
  340218:	4641      	mov	r1, r8
  34021a:	f73e efb8 	blx	27f18c <_stack+0x1ff18c>
  34021e:	9901      	ldr	r1, [sp, #4]
  340220:	9002      	str	r0, [sp, #8]
  340222:	9803      	ldr	r0, [sp, #12]
  340224:	f73e eeda 	blx	27efdc <_stack+0x1fefdc>
  340228:	4641      	mov	r1, r8
  34022a:	f73e efb0 	blx	27f18c <_stack+0x1ff18c>
  34022e:	1c01      	adds	r1, r0, #0
  340230:	9802      	ldr	r0, [sp, #8]
  340232:	f73e eed4 	blx	27efdc <_stack+0x1fefdc>
  340236:	1c01      	adds	r1, r0, #0
  340238:	4648      	mov	r0, r9
  34023a:	f73e eed0 	blx	27efdc <_stack+0x1fefdc>
  34023e:	2380      	movs	r3, #128
  340240:	061b      	lsls	r3, r3, #24
  340242:	18c0      	adds	r0, r0, r3
  340244:	465a      	mov	r2, fp
  340246:	ab0f      	add	r3, sp, #60
  340248:	60d0      	str	r0, [r2, #12]
  34024a:	4642      	mov	r2, r8
  34024c:	605a      	str	r2, [r3, #4]
  34024e:	920f      	str	r2, [sp, #60]
  340250:	22fe      	movs	r2, #254
  340252:	0592      	lsls	r2, r2, #22
  340254:	609a      	str	r2, [r3, #8]
  340256:	9900      	ldr	r1, [sp, #0]
  340258:	9805      	ldr	r0, [sp, #20]
  34025a:	4699      	mov	r9, r3
  34025c:	f73e eebe 	blx	27efdc <_stack+0x1fefdc>
  340260:	4641      	mov	r1, r8
  340262:	f73e ef94 	blx	27f18c <_stack+0x1ff18c>
  340266:	9901      	ldr	r1, [sp, #4]
  340268:	9000      	str	r0, [sp, #0]
  34026a:	9804      	ldr	r0, [sp, #16]
  34026c:	f73e eeb6 	blx	27efdc <_stack+0x1fefdc>
  340270:	4641      	mov	r1, r8
  340272:	f73e ef8c 	blx	27f18c <_stack+0x1ff18c>
  340276:	1c01      	adds	r1, r0, #0
  340278:	9800      	ldr	r0, [sp, #0]
  34027a:	f73e eeb0 	blx	27efdc <_stack+0x1fefdc>
  34027e:	1c01      	adds	r1, r0, #0
  340280:	4650      	mov	r0, sl
  340282:	f73e eeac 	blx	27efdc <_stack+0x1fefdc>
  340286:	2380      	movs	r3, #128
  340288:	061b      	lsls	r3, r3, #24
  34028a:	18c0      	adds	r0, r0, r3
  34028c:	464a      	mov	r2, r9
  34028e:	ab17      	add	r3, sp, #92
  340290:	60d0      	str	r0, [r2, #12]
  340292:	4642      	mov	r2, r8
  340294:	605a      	str	r2, [r3, #4]
  340296:	609a      	str	r2, [r3, #8]
  340298:	9217      	str	r2, [sp, #92]
  34029a:	9a36      	ldr	r2, [sp, #216]
  34029c:	469a      	mov	sl, r3
  34029e:	6853      	ldr	r3, [r2, #4]
  3402a0:	2b00      	cmp	r3, #0
  3402a2:	d139      	bne.n	340318 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x3d4>
  3402a4:	ab0c      	add	r3, sp, #48
  3402a6:	4698      	mov	r8, r3
  3402a8:	1c1a      	adds	r2, r3, #0
  3402aa:	4648      	mov	r0, r9
  3402ac:	1c39      	adds	r1, r7, #0
  3402ae:	4653      	mov	r3, sl
  3402b0:	f7fe f8cc 	bl	33e44c <_ZNK6glitch4core7plane3dIfE30getIntersectionWithLimitedLineERKNS0_8vector3dIfEES6_RS4_>
  3402b4:	2800      	cmp	r0, #0
  3402b6:	d05b      	beq.n	340370 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x42c>
  3402b8:	4652      	mov	r2, sl
  3402ba:	6810      	ldr	r0, [r2, #0]
  3402bc:	9923      	ldr	r1, [sp, #140]
  3402be:	6857      	ldr	r7, [r2, #4]
  3402c0:	f73e eaf0 	blx	27e8a4 <_stack+0x1fe8a4>
  3402c4:	6876      	ldr	r6, [r6, #4]
  3402c6:	46b0      	mov	r8, r6
  3402c8:	4641      	mov	r1, r8
  3402ca:	1c06      	adds	r6, r0, #0
  3402cc:	1c38      	adds	r0, r7, #0
  3402ce:	f73e eaea 	blx	27e8a4 <_stack+0x1fe8a4>
  3402d2:	9b36      	ldr	r3, [sp, #216]
  3402d4:	1c07      	adds	r7, r0, #0
  3402d6:	490f      	ldr	r1, [pc, #60]	(340314 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x3d0>)
  3402d8:	6b98      	ldr	r0, [r3, #56]
  3402da:	f73e ef58 	blx	27f18c <_stack+0x1ff18c>
  3402de:	1c01      	adds	r1, r0, #0
  3402e0:	f73e ef54 	blx	27f18c <_stack+0x1ff18c>
  3402e4:	1c31      	adds	r1, r6, #0
  3402e6:	4680      	mov	r8, r0
  3402e8:	1c30      	adds	r0, r6, #0
  3402ea:	f73e ef50 	blx	27f18c <_stack+0x1ff18c>
  3402ee:	1c39      	adds	r1, r7, #0
  3402f0:	1c06      	adds	r6, r0, #0
  3402f2:	1c38      	adds	r0, r7, #0
  3402f4:	f73e ef4a 	blx	27f18c <_stack+0x1ff18c>
  3402f8:	1c01      	adds	r1, r0, #0
  3402fa:	1c30      	adds	r0, r6, #0
  3402fc:	f73e ee6e 	blx	27efdc <_stack+0x1fefdc>
  340300:	1c01      	adds	r1, r0, #0
  340302:	4640      	mov	r0, r8
  340304:	f73e ea98 	blx	27e838 <_stack+0x1fe838>
  340308:	2800      	cmp	r0, #0
  34030a:	d000      	beq.n	34030e <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x3ca>
  34030c:	e75c      	b.n	3401c8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x284>
  34030e:	e62d      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  340310:	00000424 	.word	0x00000424
  340314:	42c80000 	.word	0x42c80000
  340318:	2b01      	cmp	r3, #1
  34031a:	d000      	beq.n	34031e <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x3da>
  34031c:	e626      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  34031e:	ae0c      	add	r6, sp, #48
  340320:	4648      	mov	r0, r9
  340322:	1c39      	adds	r1, r7, #0
  340324:	1c32      	adds	r2, r6, #0
  340326:	4653      	mov	r3, sl
  340328:	f7fe f890 	bl	33e44c <_ZNK6glitch4core7plane3dIfE30getIntersectionWithLimitedLineERKNS0_8vector3dIfEES6_RS4_>
  34032c:	2800      	cmp	r0, #0
  34032e:	d029      	beq.n	340384 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x440>
  340330:	9a36      	ldr	r2, [sp, #216]
  340332:	23b8      	movs	r3, #184
  340334:	4928      	ldr	r1, [pc, #160]	(3403d8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x494>)
  340336:	4691      	mov	r9, r2
  340338:	2258      	movs	r2, #88
  34033a:	4491      	add	r9, r2
  34033c:	9a36      	ldr	r2, [sp, #216]
  34033e:	ae28      	add	r6, sp, #160
  340340:	58d3      	ldr	r3, [r2, r3]
  340342:	4698      	mov	r8, r3
  340344:	4653      	mov	r3, sl
  340346:	6858      	ldr	r0, [r3, #4]
  340348:	f73e eeb4 	blx	27f0b4 <_stack+0x1ff0b4>
  34034c:	4652      	mov	r2, sl
  34034e:	1c07      	adds	r7, r0, #0
  340350:	4921      	ldr	r1, [pc, #132]	(3403d8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x494>)
  340352:	6810      	ldr	r0, [r2, #0]
  340354:	f73e eeae 	blx	27f0b4 <_stack+0x1ff0b4>
  340358:	6077      	str	r7, [r6, #4]
  34035a:	9028      	str	r0, [sp, #160]
  34035c:	4649      	mov	r1, r9
  34035e:	1c20      	adds	r0, r4, #0
  340360:	4642      	mov	r2, r8
  340362:	1c33      	adds	r3, r6, #0
  340364:	f7fd fe6c 	bl	33e040 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_>
  340368:	2800      	cmp	r0, #0
  34036a:	d000      	beq.n	34036e <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x42a>
  34036c:	e72c      	b.n	3401c8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x284>
  34036e:	e5fd      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  340370:	4658      	mov	r0, fp
  340372:	1c39      	adds	r1, r7, #0
  340374:	4642      	mov	r2, r8
  340376:	4653      	mov	r3, sl
  340378:	f7fe f868 	bl	33e44c <_ZNK6glitch4core7plane3dIfE30getIntersectionWithLimitedLineERKNS0_8vector3dIfEES6_RS4_>
  34037c:	2800      	cmp	r0, #0
  34037e:	d100      	bne.n	340382 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x43e>
  340380:	e5f4      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  340382:	e799      	b.n	3402b8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x374>
  340384:	4658      	mov	r0, fp
  340386:	1c39      	adds	r1, r7, #0
  340388:	1c32      	adds	r2, r6, #0
  34038a:	4653      	mov	r3, sl
  34038c:	f7fe f85e 	bl	33e44c <_ZNK6glitch4core7plane3dIfE30getIntersectionWithLimitedLineERKNS0_8vector3dIfEES6_RS4_>
  340390:	2800      	cmp	r0, #0
  340392:	d100      	bne.n	340396 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x452>
  340394:	e5ea      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  340396:	9b36      	ldr	r3, [sp, #216]
  340398:	9a36      	ldr	r2, [sp, #216]
  34039a:	490f      	ldr	r1, [pc, #60]	(3403d8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x494>)
  34039c:	4698      	mov	r8, r3
  34039e:	2358      	movs	r3, #88
  3403a0:	4498      	add	r8, r3
  3403a2:	23b8      	movs	r3, #184
  3403a4:	58d3      	ldr	r3, [r2, r3]
  3403a6:	ae26      	add	r6, sp, #152
  3403a8:	4699      	mov	r9, r3
  3403aa:	4653      	mov	r3, sl
  3403ac:	6858      	ldr	r0, [r3, #4]
  3403ae:	f73e ee82 	blx	27f0b4 <_stack+0x1ff0b4>
  3403b2:	4652      	mov	r2, sl
  3403b4:	1c07      	adds	r7, r0, #0
  3403b6:	4908      	ldr	r1, [pc, #32]	(3403d8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x494>)
  3403b8:	6810      	ldr	r0, [r2, #0]
  3403ba:	f73e ee7c 	blx	27f0b4 <_stack+0x1ff0b4>
  3403be:	6077      	str	r7, [r6, #4]
  3403c0:	9026      	str	r0, [sp, #152]
  3403c2:	4641      	mov	r1, r8
  3403c4:	1c20      	adds	r0, r4, #0
  3403c6:	464a      	mov	r2, r9
  3403c8:	1c33      	adds	r3, r6, #0
  3403ca:	f7fd fe39 	bl	33e040 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_>
  3403ce:	2800      	cmp	r0, #0
  3403d0:	d100      	bne.n	3403d4 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x490>
  3403d2:	e5cb      	b.n	33ff6c <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x28>
  3403d4:	e6f8      	b.n	3401c8 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape+0x284>
  3403d6:	46c0      	nop			(mov r8, r8)
  3403d8:	42c80000 	.word	0x42c80000
