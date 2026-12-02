/* _ZN21ManagedBroadPhasePair15isIntersectingZEv
 * ManagedBroadPhasePair::isIntersectingZ()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53845
 * Address: 0x002a6fc5  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ManagedBroadPhasePair; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53845
 * Status: analysis listing
 */

002a6fc4 <_ZN21ManagedBroadPhasePair15isIntersectingZEv>:
  2a6fc4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a6fc6:	4657      	mov	r7, sl
  2a6fc8:	4646      	mov	r6, r8
  2a6fca:	b4c0      	push	{r6, r7}
  2a6fcc:	6803      	ldr	r3, [r0, #0]
  2a6fce:	4d6d      	ldr	r5, [pc, #436]	(2a7184 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x1c0>)
  2a6fd0:	1c04      	adds	r4, r0, #0
  2a6fd2:	68da      	ldr	r2, [r3, #12]
  2a6fd4:	2390      	movs	r3, #144
  2a6fd6:	b08b      	sub	sp, #44
  2a6fd8:	58d7      	ldr	r7, [r2, r3]
  2a6fda:	6842      	ldr	r2, [r0, #4]
  2a6fdc:	447d      	add	r5, pc
  2a6fde:	68d2      	ldr	r2, [r2, #12]
  2a6fe0:	58d6      	ldr	r6, [r2, r3]
  2a6fe2:	6830      	ldr	r0, [r6, #0]
  2a6fe4:	f7f6 fbc6 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a6fe8:	2800      	cmp	r0, #0
  2a6fea:	d15e      	bne.n	2a70aa <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xe6>
  2a6fec:	4966      	ldr	r1, [pc, #408]	(2a7188 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x1c4>)
  2a6fee:	4688      	mov	r8, r1
  2a6ff0:	69ba      	ldr	r2, [r7, #24]
  2a6ff2:	2300      	movs	r3, #0
  2a6ff4:	1c51      	adds	r1, r2, #1
  2a6ff6:	d00a      	beq.n	2a700e <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x4a>
  2a6ff8:	4b64      	ldr	r3, [pc, #400]	(2a718c <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x1c8>)
  2a6ffa:	58eb      	ldr	r3, [r5, r3]
  2a6ffc:	6819      	ldr	r1, [r3, #0]
  2a6ffe:	2396      	movs	r3, #150
  2a7000:	005b      	lsls	r3, r3, #1
  2a7002:	58cb      	ldr	r3, [r1, r3]
  2a7004:	6f19      	ldr	r1, [r3, #112]
  2a7006:	689b      	ldr	r3, [r3, #8]
  2a7008:	434a      	muls	r2, r1
  2a700a:	189a      	adds	r2, r3, r2
  2a700c:	6ad3      	ldr	r3, [r2, #44]
  2a700e:	223a      	movs	r2, #58
  2a7010:	5ca2      	ldrb	r2, [r4, r2]
  2a7012:	2a00      	cmp	r2, #0
  2a7014:	d12d      	bne.n	2a7072 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xae>
  2a7016:	2b00      	cmp	r3, #0
  2a7018:	d003      	beq.n	2a7022 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x5e>
  2a701a:	2200      	movs	r2, #0
  2a701c:	5e9b      	ldrsh	r3, [r3, r2]
  2a701e:	2b0a      	cmp	r3, #10
  2a7020:	d027      	beq.n	2a7072 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xae>
  2a7022:	6831      	ldr	r1, [r6, #0]
  2a7024:	af07      	add	r7, sp, #28
  2a7026:	1c38      	adds	r0, r7, #0
  2a7028:	680b      	ldr	r3, [r1, #0]
  2a702a:	6ddb      	ldr	r3, [r3, #92]
  2a702c:	4798      	blx	r3
  2a702e:	6833      	ldr	r3, [r6, #0]
  2a7030:	699b      	ldr	r3, [r3, #24]
  2a7032:	68d8      	ldr	r0, [r3, #12]
  2a7034:	6919      	ldr	r1, [r3, #16]
  2a7036:	2339      	movs	r3, #57
  2a7038:	5ce3      	ldrb	r3, [r4, r3]
  2a703a:	2b00      	cmp	r3, #0
  2a703c:	d142      	bne.n	2a70c4 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x100>
  2a703e:	4954      	ldr	r1, [pc, #336]	(2a7190 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x1cc>)
  2a7040:	f7d7 efcc 	blx	27efdc <_stack+0x1fefdc>
  2a7044:	6925      	ldr	r5, [r4, #16]
  2a7046:	1c01      	adds	r1, r0, #0
  2a7048:	1c28      	adds	r0, r5, #0
  2a704a:	f7d7 edca 	blx	27ebe0 <_stack+0x1febe0>
  2a704e:	2800      	cmp	r0, #0
  2a7050:	d109      	bne.n	2a7066 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xa2>
  2a7052:	6b66      	ldr	r6, [r4, #52]
  2a7054:	1c29      	adds	r1, r5, #0
  2a7056:	4640      	mov	r0, r8
  2a7058:	f7d7 efc0 	blx	27efdc <_stack+0x1fefdc>
  2a705c:	1c31      	adds	r1, r6, #0
  2a705e:	f7d7 ebec 	blx	27e838 <_stack+0x1fe838>
  2a7062:	2800      	cmp	r0, #0
  2a7064:	d066      	beq.n	2a7134 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x170>
  2a7066:	2000      	movs	r0, #0
  2a7068:	b00b      	add	sp, #44
  2a706a:	bc0c      	pop	{r2, r3}
  2a706c:	4690      	mov	r8, r2
  2a706e:	469a      	mov	sl, r3
  2a7070:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a7072:	6920      	ldr	r0, [r4, #16]
  2a7074:	6b61      	ldr	r1, [r4, #52]
  2a7076:	f7d7 eeaa 	blx	27edcc <_stack+0x1fedcc>
  2a707a:	2800      	cmp	r0, #0
  2a707c:	d0f3      	beq.n	2a7066 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xa2>
  2a707e:	6830      	ldr	r0, [r6, #0]
  2a7080:	69e7      	ldr	r7, [r4, #28]
  2a7082:	f7f6 fb77 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a7086:	2800      	cmp	r0, #0
  2a7088:	d112      	bne.n	2a70b0 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xec>
  2a708a:	6aa5      	ldr	r5, [r4, #40]
  2a708c:	4641      	mov	r1, r8
  2a708e:	1c38      	adds	r0, r7, #0
  2a7090:	f7d7 ec08 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7094:	1c01      	adds	r1, r0, #0
  2a7096:	1c28      	adds	r0, r5, #0
  2a7098:	2400      	movs	r4, #0
  2a709a:	f7d7 ee98 	blx	27edcc <_stack+0x1fedcc>
  2a709e:	2800      	cmp	r0, #0
  2a70a0:	d000      	beq.n	2a70a4 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xe0>
  2a70a2:	2401      	movs	r4, #1
  2a70a4:	0624      	lsls	r4, r4, #24
  2a70a6:	0e20      	lsrs	r0, r4, #24
  2a70a8:	e7de      	b.n	2a7068 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xa4>
  2a70aa:	4a39      	ldr	r2, [pc, #228]	(2a7190 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x1cc>)
  2a70ac:	4690      	mov	r8, r2
  2a70ae:	e79f      	b.n	2a6ff0 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x2c>
  2a70b0:	6aa5      	ldr	r5, [r4, #40]
  2a70b2:	4938      	ldr	r1, [pc, #224]	(2a7194 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x1d0>)
  2a70b4:	1c28      	adds	r0, r5, #0
  2a70b6:	f7d7 ed94 	blx	27ebe0 <_stack+0x1febe0>
  2a70ba:	2800      	cmp	r0, #0
  2a70bc:	d034      	beq.n	2a7128 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x164>
  2a70be:	2200      	movs	r2, #0
  2a70c0:	4690      	mov	r8, r2
  2a70c2:	e7e3      	b.n	2a708c <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xc8>
  2a70c4:	69e5      	ldr	r5, [r4, #28]
  2a70c6:	1c28      	adds	r0, r5, #0
  2a70c8:	f7d7 ebb6 	blx	27e838 <_stack+0x1fe838>
  2a70cc:	2800      	cmp	r0, #0
  2a70ce:	d1ca      	bne.n	2a7066 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xa2>
  2a70d0:	4641      	mov	r1, r8
  2a70d2:	1c28      	adds	r0, r5, #0
  2a70d4:	f7d7 ebe6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a70d8:	6aa1      	ldr	r1, [r4, #40]
  2a70da:	f7d7 ed82 	blx	27ebe0 <_stack+0x1febe0>
  2a70de:	2800      	cmp	r0, #0
  2a70e0:	d1c1      	bne.n	2a7066 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xa2>
  2a70e2:	6878      	ldr	r0, [r7, #4]
  2a70e4:	2100      	movs	r1, #0
  2a70e6:	f7d7 ef7a 	blx	27efdc <_stack+0x1fefdc>
  2a70ea:	68b9      	ldr	r1, [r7, #8]
  2a70ec:	4682      	mov	sl, r0
  2a70ee:	4640      	mov	r0, r8
  2a70f0:	f7d7 ef74 	blx	27efdc <_stack+0x1fefdc>
  2a70f4:	2100      	movs	r1, #0
  2a70f6:	1c06      	adds	r6, r0, #0
  2a70f8:	6838      	ldr	r0, [r7, #0]
  2a70fa:	f7d7 ef70 	blx	27efdc <_stack+0x1fefdc>
  2a70fe:	ad01      	add	r5, sp, #4
  2a7100:	4651      	mov	r1, sl
  2a7102:	9001      	str	r0, [sp, #4]
  2a7104:	6069      	str	r1, [r5, #4]
  2a7106:	1c20      	adds	r0, r4, #0
  2a7108:	1c29      	adds	r1, r5, #0
  2a710a:	60ae      	str	r6, [r5, #8]
  2a710c:	f7ff fd30 	bl	2a6b70 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE>
  2a7110:	2100      	movs	r1, #0
  2a7112:	2400      	movs	r4, #0
  2a7114:	f7d7 ec32 	blx	27e97c <_stack+0x1fe97c>
  2a7118:	2800      	cmp	r0, #0
  2a711a:	d000      	beq.n	2a711e <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x15a>
  2a711c:	2401      	movs	r4, #1
  2a711e:	2001      	movs	r0, #1
  2a7120:	4044      	eors	r4, r0
  2a7122:	0620      	lsls	r0, r4, #24
  2a7124:	0e00      	lsrs	r0, r0, #24
  2a7126:	e79f      	b.n	2a7068 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xa4>
  2a7128:	4640      	mov	r0, r8
  2a712a:	491b      	ldr	r1, [pc, #108]	(2a7198 <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x1d4>)
  2a712c:	f7d7 ef56 	blx	27efdc <_stack+0x1fefdc>
  2a7130:	4680      	mov	r8, r0
  2a7132:	e7ab      	b.n	2a708c <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0xc8>
  2a7134:	6aa1      	ldr	r1, [r4, #40]
  2a7136:	1c30      	adds	r0, r6, #0
  2a7138:	f7d7 ebb4 	blx	27e8a4 <_stack+0x1fe8a4>
  2a713c:	4641      	mov	r1, r8
  2a713e:	f7d7 ebb2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7142:	2100      	movs	r1, #0
  2a7144:	1c05      	adds	r5, r0, #0
  2a7146:	6878      	ldr	r0, [r7, #4]
  2a7148:	f7d7 ef48 	blx	27efdc <_stack+0x1fefdc>
  2a714c:	68b9      	ldr	r1, [r7, #8]
  2a714e:	4680      	mov	r8, r0
  2a7150:	1c28      	adds	r0, r5, #0
  2a7152:	f7d7 ef44 	blx	27efdc <_stack+0x1fefdc>
  2a7156:	2100      	movs	r1, #0
  2a7158:	1c06      	adds	r6, r0, #0
  2a715a:	6838      	ldr	r0, [r7, #0]
  2a715c:	f7d7 ef3e 	blx	27efdc <_stack+0x1fefdc>
  2a7160:	ad04      	add	r5, sp, #16
  2a7162:	4643      	mov	r3, r8
  2a7164:	9004      	str	r0, [sp, #16]
  2a7166:	1c29      	adds	r1, r5, #0
  2a7168:	1c20      	adds	r0, r4, #0
  2a716a:	606b      	str	r3, [r5, #4]
  2a716c:	60ae      	str	r6, [r5, #8]
  2a716e:	f7ff fcff 	bl	2a6b70 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE>
  2a7172:	2100      	movs	r1, #0
  2a7174:	2400      	movs	r4, #0
  2a7176:	f7d7 ee2a 	blx	27edcc <_stack+0x1fedcc>
  2a717a:	2800      	cmp	r0, #0
  2a717c:	d0cf      	beq.n	2a711e <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x15a>
  2a717e:	2401      	movs	r4, #1
  2a7180:	e7cd      	b.n	2a711e <_ZN21ManagedBroadPhasePair15isIntersectingZEv+0x15a>
  2a7182:	46c0      	nop			(mov r8, r8)
  2a7184:	003ccba8 	.word	0x003ccba8
  2a7188:	42200000 	.word	0x42200000
  2a718c:	000029ec 	.word	0x000029ec
  2a7190:	41f00000 	.word	0x41f00000
  2a7194:	44bb8000 	.word	0x44bb8000
  2a7198:	41a00000 	.word	0x41a00000
