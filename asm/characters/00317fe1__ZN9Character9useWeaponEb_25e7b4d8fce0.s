/* _ZN9Character9useWeaponEb
 * Character::useWeapon(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71939
 * Address: 0x00317fe1  Size: 0x950
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71939
 * Status: analysis listing
 */

00317fe0 <_ZN9Character9useWeaponEb>:
  317fe0:	b5f0      	push	{r4, r5, r6, r7, lr}
  317fe2:	465f      	mov	r7, fp
  317fe4:	4656      	mov	r6, sl
  317fe6:	464d      	mov	r5, r9
  317fe8:	4644      	mov	r4, r8
  317fea:	b4f0      	push	{r4, r5, r6, r7}
  317fec:	6802      	ldr	r2, [r0, #0]
  317fee:	239e      	movs	r3, #158
  317ff0:	005b      	lsls	r3, r3, #1
  317ff2:	b0c7      	sub	sp, #284
  317ff4:	58d3      	ldr	r3, [r2, r3]
  317ff6:	1c0d      	adds	r5, r1, #0
  317ff8:	1c04      	adds	r4, r0, #0
  317ffa:	4798      	blx	r3
  317ffc:	f7ad fa92 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  318000:	280a      	cmp	r0, #10
  318002:	d100      	bne.n	318006 <_ZN9Character9useWeaponEb+0x26>
  318004:	e0ea      	b.n	3181dc <_ZN9Character9useWeaponEb+0x1fc>
  318006:	4b77      	ldr	r3, [pc, #476]	(3181e4 <_ZN9Character9useWeaponEb+0x204>)
  318008:	2200      	movs	r2, #0
  31800a:	1c20      	adds	r0, r4, #0
  31800c:	54e2      	strb	r2, [r4, r3]
  31800e:	f7f4 fa2f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  318012:	2800      	cmp	r0, #0
  318014:	d000      	beq.n	318018 <_ZN9Character9useWeaponEb+0x38>
  318016:	e081      	b.n	31811c <_ZN9Character9useWeaponEb+0x13c>
  318018:	6822      	ldr	r2, [r4, #0]
  31801a:	23ba      	movs	r3, #186
  31801c:	005b      	lsls	r3, r3, #1
  31801e:	58d3      	ldr	r3, [r2, r3]
  318020:	1c20      	adds	r0, r4, #0
  318022:	4798      	blx	r3
  318024:	2800      	cmp	r0, #0
  318026:	d02a      	beq.n	31807e <_ZN9Character9useWeaponEb+0x9e>
  318028:	1c20      	adds	r0, r4, #0
  31802a:	2100      	movs	r1, #0
  31802c:	f7ff fed8 	bl	317de0 <_ZN9Character5shootEb>
  318030:	f76a f9ea 	bl	282408 <_ZN11Application11GetInstanceEv>
  318034:	4b6c      	ldr	r3, [pc, #432]	(3181e8 <_ZN9Character9useWeaponEb+0x208>)
  318036:	269e      	movs	r6, #158
  318038:	0076      	lsls	r6, r6, #1
  31803a:	58c3      	ldr	r3, [r0, r3]
  31803c:	6a18      	ldr	r0, [r3, #32]
  31803e:	6803      	ldr	r3, [r0, #0]
  318040:	691b      	ldr	r3, [r3, #16]
  318042:	4798      	blx	r3
  318044:	4b69      	ldr	r3, [pc, #420]	(3181ec <_ZN9Character9useWeaponEb+0x20c>)
  318046:	50e0      	str	r0, [r4, r3]
  318048:	6823      	ldr	r3, [r4, #0]
  31804a:	1c20      	adds	r0, r4, #0
  31804c:	599b      	ldr	r3, [r3, r6]
  31804e:	4798      	blx	r3
  318050:	2800      	cmp	r0, #0
  318052:	d00d      	beq.n	318070 <_ZN9Character9useWeaponEb+0x90>
  318054:	6823      	ldr	r3, [r4, #0]
  318056:	1c20      	adds	r0, r4, #0
  318058:	599b      	ldr	r3, [r3, r6]
  31805a:	4798      	blx	r3
  31805c:	f7ad fad0 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  318060:	2800      	cmp	r0, #0
  318062:	d005      	beq.n	318070 <_ZN9Character9useWeaponEb+0x90>
  318064:	4b5f      	ldr	r3, [pc, #380]	(3181e4 <_ZN9Character9useWeaponEb+0x204>)
  318066:	2200      	movs	r2, #0
  318068:	54e2      	strb	r2, [r4, r3]
  31806a:	2d00      	cmp	r5, #0
  31806c:	d000      	beq.n	318070 <_ZN9Character9useWeaponEb+0x90>
  31806e:	e0cb      	b.n	318208 <_ZN9Character9useWeaponEb+0x228>
  318070:	b047      	add	sp, #284
  318072:	bc3c      	pop	{r2, r3, r4, r5}
  318074:	4690      	mov	r8, r2
  318076:	4699      	mov	r9, r3
  318078:	46a2      	mov	sl, r4
  31807a:	46ab      	mov	fp, r5
  31807c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31807e:	6822      	ldr	r2, [r4, #0]
  318080:	2388      	movs	r3, #136
  318082:	005b      	lsls	r3, r3, #1
  318084:	58d3      	ldr	r3, [r2, r3]
  318086:	1c20      	adds	r0, r4, #0
  318088:	4798      	blx	r3
  31808a:	2800      	cmp	r0, #0
  31808c:	d000      	beq.n	318090 <_ZN9Character9useWeaponEb+0xb0>
  31808e:	e252      	b.n	318536 <_ZN9Character9useWeaponEb+0x556>
  318090:	6922      	ldr	r2, [r4, #16]
  318092:	2a00      	cmp	r2, #0
  318094:	d0c8      	beq.n	318028 <_ZN9Character9useWeaponEb+0x48>
  318096:	238e      	movs	r3, #142
  318098:	005b      	lsls	r3, r3, #1
  31809a:	58d3      	ldr	r3, [r2, r3]
  31809c:	2601      	movs	r6, #1
  31809e:	4233      	tst	r3, r6
  3180a0:	d0c2      	beq.n	318028 <_ZN9Character9useWeaponEb+0x48>
  3180a2:	1c27      	adds	r7, r4, #0
  3180a4:	372c      	adds	r7, #44
  3180a6:	1c38      	adds	r0, r7, #0
  3180a8:	2101      	movs	r1, #1
  3180aa:	f01d faa5 	bl	3355f8 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  3180ae:	2800      	cmp	r0, #0
  3180b0:	d000      	beq.n	3180b4 <_ZN9Character9useWeaponEb+0xd4>
  3180b2:	e2bc      	b.n	31862e <_ZN9Character9useWeaponEb+0x64e>
  3180b4:	1c20      	adds	r0, r4, #0
  3180b6:	f776 fb4b 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3180ba:	2800      	cmp	r0, #0
  3180bc:	d000      	beq.n	3180c0 <_ZN9Character9useWeaponEb+0xe0>
  3180be:	e3a2      	b.n	318806 <_ZN9Character9useWeaponEb+0x826>
  3180c0:	1c20      	adds	r0, r4, #0
  3180c2:	f776 fb45 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3180c6:	2800      	cmp	r0, #0
  3180c8:	d0b2      	beq.n	318030 <_ZN9Character9useWeaponEb+0x50>
  3180ca:	26ab      	movs	r6, #171
  3180cc:	00f6      	lsls	r6, r6, #3
  3180ce:	59a0      	ldr	r0, [r4, r6]
  3180d0:	f786 fa24 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  3180d4:	2800      	cmp	r0, #0
  3180d6:	d104      	bne.n	3180e2 <_ZN9Character9useWeaponEb+0x102>
  3180d8:	59a0      	ldr	r0, [r4, r6]
  3180da:	f786 fa13 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  3180de:	2800      	cmp	r0, #0
  3180e0:	d0a6      	beq.n	318030 <_ZN9Character9useWeaponEb+0x50>
  3180e2:	1c38      	adds	r0, r7, #0
  3180e4:	219f      	movs	r1, #159
  3180e6:	f01d fa97 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3180ea:	2800      	cmp	r0, #0
  3180ec:	d100      	bne.n	3180f0 <_ZN9Character9useWeaponEb+0x110>
  3180ee:	e3e0      	b.n	3188b2 <_ZN9Character9useWeaponEb+0x8d2>
  3180f0:	1c38      	adds	r0, r7, #0
  3180f2:	f01c fd69 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  3180f6:	2800      	cmp	r0, #0
  3180f8:	d09a      	beq.n	318030 <_ZN9Character9useWeaponEb+0x50>
  3180fa:	2106      	movs	r1, #6
  3180fc:	6822      	ldr	r2, [r4, #0]
  3180fe:	9100      	str	r1, [sp, #0]
  318100:	217d      	movs	r1, #125
  318102:	9101      	str	r1, [sp, #4]
  318104:	23c4      	movs	r3, #196
  318106:	2100      	movs	r1, #0
  318108:	9102      	str	r1, [sp, #8]
  31810a:	005b      	lsls	r3, r3, #1
  31810c:	58d6      	ldr	r6, [r2, r3]
  31810e:	22fe      	movs	r2, #254
  318110:	1c20      	adds	r0, r4, #0
  318112:	2102      	movs	r1, #2
  318114:	0592      	lsls	r2, r2, #22
  318116:	2300      	movs	r3, #0
  318118:	47b0      	blx	r6
  31811a:	e789      	b.n	318030 <_ZN9Character9useWeaponEb+0x50>
  31811c:	6822      	ldr	r2, [r4, #0]
  31811e:	23ba      	movs	r3, #186
  318120:	005b      	lsls	r3, r3, #1
  318122:	58d3      	ldr	r3, [r2, r3]
  318124:	1c20      	adds	r0, r4, #0
  318126:	4798      	blx	r3
  318128:	2800      	cmp	r0, #0
  31812a:	d000      	beq.n	31812e <_ZN9Character9useWeaponEb+0x14e>
  31812c:	e774      	b.n	318018 <_ZN9Character9useWeaponEb+0x38>
  31812e:	4b30      	ldr	r3, [pc, #192]	(3181f0 <_ZN9Character9useWeaponEb+0x210>)
  318130:	5ce3      	ldrb	r3, [r4, r3]
  318132:	2b00      	cmp	r3, #0
  318134:	d000      	beq.n	318138 <_ZN9Character9useWeaponEb+0x158>
  318136:	e76f      	b.n	318018 <_ZN9Character9useWeaponEb+0x38>
  318138:	4b2e      	ldr	r3, [pc, #184]	(3181f4 <_ZN9Character9useWeaponEb+0x214>)
  31813a:	5ce3      	ldrb	r3, [r4, r3]
  31813c:	2b00      	cmp	r3, #0
  31813e:	d000      	beq.n	318142 <_ZN9Character9useWeaponEb+0x162>
  318140:	e76a      	b.n	318018 <_ZN9Character9useWeaponEb+0x38>
  318142:	4b2d      	ldr	r3, [pc, #180]	(3181f8 <_ZN9Character9useWeaponEb+0x218>)
  318144:	58e3      	ldr	r3, [r4, r3]
  318146:	2b00      	cmp	r3, #0
  318148:	d000      	beq.n	31814c <_ZN9Character9useWeaponEb+0x16c>
  31814a:	e765      	b.n	318018 <_ZN9Character9useWeaponEb+0x38>
  31814c:	6823      	ldr	r3, [r4, #0]
  31814e:	269e      	movs	r6, #158
  318150:	0076      	lsls	r6, r6, #1
  318152:	599b      	ldr	r3, [r3, r6]
  318154:	1c20      	adds	r0, r4, #0
  318156:	4798      	blx	r3
  318158:	f7ad f9e4 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  31815c:	280e      	cmp	r0, #14
  31815e:	d000      	beq.n	318162 <_ZN9Character9useWeaponEb+0x182>
  318160:	e39c      	b.n	31889c <_ZN9Character9useWeaponEb+0x8bc>
  318162:	6823      	ldr	r3, [r4, #0]
  318164:	2688      	movs	r6, #136
  318166:	0076      	lsls	r6, r6, #1
  318168:	599b      	ldr	r3, [r3, r6]
  31816a:	1c20      	adds	r0, r4, #0
  31816c:	4798      	blx	r3
  31816e:	1c27      	adds	r7, r4, #0
  318170:	372c      	adds	r7, #44
  318172:	1c02      	adds	r2, r0, #0
  318174:	2179      	movs	r1, #121
  318176:	1c38      	adds	r0, r7, #0
  318178:	f01d fa66 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  31817c:	2800      	cmp	r0, #0
  31817e:	d000      	beq.n	318182 <_ZN9Character9useWeaponEb+0x1a2>
  318180:	e2c3      	b.n	31870a <_ZN9Character9useWeaponEb+0x72a>
  318182:	4b1e      	ldr	r3, [pc, #120]	(3181fc <_ZN9Character9useWeaponEb+0x21c>)
  318184:	58e1      	ldr	r1, [r4, r3]
  318186:	2900      	cmp	r1, #0
  318188:	d100      	bne.n	31818c <_ZN9Character9useWeaponEb+0x1ac>
  31818a:	e2d2      	b.n	318732 <_ZN9Character9useWeaponEb+0x752>
  31818c:	680b      	ldr	r3, [r1, #0]
  31818e:	ae3f      	add	r6, sp, #252
  318190:	1c30      	adds	r0, r6, #0
  318192:	6ddb      	ldr	r3, [r3, #92]
  318194:	4798      	blx	r3
  318196:	1c20      	adds	r0, r4, #0
  318198:	1c31      	adds	r1, r6, #0
  31819a:	2200      	movs	r2, #0
  31819c:	f7f5 f8fa 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  3181a0:	2100      	movs	r1, #0
  3181a2:	1c20      	adds	r0, r4, #0
  3181a4:	1c0a      	adds	r2, r1, #0
  3181a6:	f7ff fafb 	bl	3177a0 <_ZN9Character3aimEff>
  3181aa:	6822      	ldr	r2, [r4, #0]
  3181ac:	2388      	movs	r3, #136
  3181ae:	005b      	lsls	r3, r3, #1
  3181b0:	58d3      	ldr	r3, [r2, r3]
  3181b2:	1c20      	adds	r0, r4, #0
  3181b4:	4798      	blx	r3
  3181b6:	2800      	cmp	r0, #0
  3181b8:	d100      	bne.n	3181bc <_ZN9Character9useWeaponEb+0x1dc>
  3181ba:	e2b2      	b.n	318722 <_ZN9Character9useWeaponEb+0x742>
  3181bc:	4b09      	ldr	r3, [pc, #36]	(3181e4 <_ZN9Character9useWeaponEb+0x204>)
  3181be:	2201      	movs	r2, #1
  3181c0:	54e2      	strb	r2, [r4, r3]
  3181c2:	f76a f921 	bl	282408 <_ZN11Application11GetInstanceEv>
  3181c6:	4b08      	ldr	r3, [pc, #32]	(3181e8 <_ZN9Character9useWeaponEb+0x208>)
  3181c8:	58c3      	ldr	r3, [r0, r3]
  3181ca:	6a18      	ldr	r0, [r3, #32]
  3181cc:	6803      	ldr	r3, [r0, #0]
  3181ce:	691b      	ldr	r3, [r3, #16]
  3181d0:	4798      	blx	r3
  3181d2:	4b0b      	ldr	r3, [pc, #44]	(318200 <_ZN9Character9useWeaponEb+0x220>)
  3181d4:	302d      	adds	r0, #45
  3181d6:	30ff      	adds	r0, #255
  3181d8:	50e0      	str	r0, [r4, r3]
  3181da:	e729      	b.n	318030 <_ZN9Character9useWeaponEb+0x50>
  3181dc:	4b09      	ldr	r3, [pc, #36]	(318204 <_ZN9Character9useWeaponEb+0x224>)
  3181de:	2200      	movs	r2, #0
  3181e0:	54e2      	strb	r2, [r4, r3]
  3181e2:	e710      	b.n	318006 <_ZN9Character9useWeaponEb+0x26>
  3181e4:	000006ab 	.word	0x000006ab
  3181e8:	000179bc 	.word	0x000179bc
  3181ec:	00000684 	.word	0x00000684
  3181f0:	00000455 	.word	0x00000455
  3181f4:	00000456 	.word	0x00000456
  3181f8:	0000048c 	.word	0x0000048c
  3181fc:	0000064c 	.word	0x0000064c
  318200:	0000068c 	.word	0x0000068c
  318204:	00000444 	.word	0x00000444
  318208:	6821      	ldr	r1, [r4, #0]
  31820a:	2006      	movs	r0, #6
  31820c:	23c4      	movs	r3, #196
  31820e:	257d      	movs	r5, #125
  318210:	9000      	str	r0, [sp, #0]
  318212:	9202      	str	r2, [sp, #8]
  318214:	005b      	lsls	r3, r3, #1
  318216:	9501      	str	r5, [sp, #4]
  318218:	22fe      	movs	r2, #254
  31821a:	58ce      	ldr	r6, [r1, r3]
  31821c:	0592      	lsls	r2, r2, #22
  31821e:	2300      	movs	r3, #0
  318220:	1c20      	adds	r0, r4, #0
  318222:	217f      	movs	r1, #127
  318224:	47b0      	blx	r6
  318226:	6822      	ldr	r2, [r4, #0]
  318228:	2388      	movs	r3, #136
  31822a:	005b      	lsls	r3, r3, #1
  31822c:	58d3      	ldr	r3, [r2, r3]
  31822e:	1c20      	adds	r0, r4, #0
  318230:	4798      	blx	r3
  318232:	2800      	cmp	r0, #0
  318234:	d100      	bne.n	318238 <_ZN9Character9useWeaponEb+0x258>
  318236:	e19b      	b.n	318570 <_ZN9Character9useWeaponEb+0x590>
  318238:	4bee      	ldr	r3, [pc, #952]	(3185f4 <_ZN9Character9useWeaponEb+0x614>)
  31823a:	58e3      	ldr	r3, [r4, r3]
  31823c:	2b00      	cmp	r3, #0
  31823e:	d100      	bne.n	318242 <_ZN9Character9useWeaponEb+0x262>
  318240:	e2da      	b.n	3187f8 <_ZN9Character9useWeaponEb+0x818>
  318242:	2300      	movs	r3, #0
  318244:	ae27      	add	r6, sp, #156
  318246:	6073      	str	r3, [r6, #4]
  318248:	60b3      	str	r3, [r6, #8]
  31824a:	9327      	str	r3, [sp, #156]
  31824c:	4be9      	ldr	r3, [pc, #932]	(3185f4 <_ZN9Character9useWeaponEb+0x614>)
  31824e:	58e5      	ldr	r5, [r4, r3]
  318250:	2d00      	cmp	r5, #0
  318252:	d100      	bne.n	318256 <_ZN9Character9useWeaponEb+0x276>
  318254:	e250      	b.n	3186f8 <_ZN9Character9useWeaponEb+0x718>
  318256:	682b      	ldr	r3, [r5, #0]
  318258:	af24      	add	r7, sp, #144
  31825a:	1c29      	adds	r1, r5, #0
  31825c:	6ddb      	ldr	r3, [r3, #92]
  31825e:	1c38      	adds	r0, r7, #0
  318260:	4798      	blx	r3
  318262:	6823      	ldr	r3, [r4, #0]
  318264:	ad21      	add	r5, sp, #132
  318266:	1c28      	adds	r0, r5, #0
  318268:	6ddb      	ldr	r3, [r3, #92]
  31826a:	1c21      	adds	r1, r4, #0
  31826c:	4798      	blx	r3
  31826e:	9921      	ldr	r1, [sp, #132]
  318270:	9824      	ldr	r0, [sp, #144]
  318272:	f766 eb18 	blx	27e8a4 <_stack+0x1fe8a4>
  318276:	6869      	ldr	r1, [r5, #4]
  318278:	4680      	mov	r8, r0
  31827a:	6878      	ldr	r0, [r7, #4]
  31827c:	f766 eb12 	blx	27e8a4 <_stack+0x1fe8a4>
  318280:	68a9      	ldr	r1, [r5, #8]
  318282:	4682      	mov	sl, r0
  318284:	68b8      	ldr	r0, [r7, #8]
  318286:	f766 eb0e 	blx	27e8a4 <_stack+0x1fe8a4>
  31828a:	4642      	mov	r2, r8
  31828c:	4653      	mov	r3, sl
  31828e:	9227      	str	r2, [sp, #156]
  318290:	6073      	str	r3, [r6, #4]
  318292:	60b0      	str	r0, [r6, #8]
  318294:	4643      	mov	r3, r8
  318296:	931b      	str	r3, [sp, #108]
  318298:	6873      	ldr	r3, [r6, #4]
  31829a:	ad1b      	add	r5, sp, #108
  31829c:	1c28      	adds	r0, r5, #0
  31829e:	606b      	str	r3, [r5, #4]
  3182a0:	2300      	movs	r3, #0
  3182a2:	60ab      	str	r3, [r5, #8]
  3182a4:	f777 fde8 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3182a8:	23ba      	movs	r3, #186
  3182aa:	009b      	lsls	r3, r3, #2
  3182ac:	58e0      	ldr	r0, [r4, r3]
  3182ae:	6803      	ldr	r3, [r0, #0]
  3182b0:	6b9b      	ldr	r3, [r3, #56]
  3182b2:	4798      	blx	r3
  3182b4:	1c03      	adds	r3, r0, #0
  3182b6:	689a      	ldr	r2, [r3, #8]
  3182b8:	685f      	ldr	r7, [r3, #4]
  3182ba:	6800      	ldr	r0, [r0, #0]
  3182bc:	9207      	str	r2, [sp, #28]
  3182be:	6919      	ldr	r1, [r3, #16]
  3182c0:	695a      	ldr	r2, [r3, #20]
  3182c2:	699b      	ldr	r3, [r3, #24]
  3182c4:	469c      	mov	ip, r3
  3182c6:	2380      	movs	r3, #128
  3182c8:	061b      	lsls	r3, r3, #24
  3182ca:	18cb      	adds	r3, r1, r3
  3182cc:	9304      	str	r3, [sp, #16]
  3182ce:	2380      	movs	r3, #128
  3182d0:	061b      	lsls	r3, r3, #24
  3182d2:	18d3      	adds	r3, r2, r3
  3182d4:	2280      	movs	r2, #128
  3182d6:	0612      	lsls	r2, r2, #24
  3182d8:	9305      	str	r3, [sp, #20]
  3182da:	1c13      	adds	r3, r2, #0
  3182dc:	9a1b      	ldr	r2, [sp, #108]
  3182de:	4463      	add	r3, ip
  3182e0:	9306      	str	r3, [sp, #24]
  3182e2:	4690      	mov	r8, r2
  3182e4:	686b      	ldr	r3, [r5, #4]
  3182e6:	68aa      	ldr	r2, [r5, #8]
  3182e8:	4641      	mov	r1, r8
  3182ea:	469a      	mov	sl, r3
  3182ec:	4691      	mov	r9, r2
  3182ee:	f766 ef4e 	blx	27f18c <_stack+0x1ff18c>
  3182f2:	4651      	mov	r1, sl
  3182f4:	4683      	mov	fp, r0
  3182f6:	1c38      	adds	r0, r7, #0
  3182f8:	f766 ef48 	blx	27f18c <_stack+0x1ff18c>
  3182fc:	1c01      	adds	r1, r0, #0
  3182fe:	4658      	mov	r0, fp
  318300:	f766 ee6c 	blx	27efdc <_stack+0x1fefdc>
  318304:	4649      	mov	r1, r9
  318306:	1c07      	adds	r7, r0, #0
  318308:	9807      	ldr	r0, [sp, #28]
  31830a:	f766 ef40 	blx	27f18c <_stack+0x1ff18c>
  31830e:	1c01      	adds	r1, r0, #0
  318310:	1c38      	adds	r0, r7, #0
  318312:	f766 ee64 	blx	27efdc <_stack+0x1fefdc>
  318316:	49b8      	ldr	r1, [pc, #736]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  318318:	1c07      	adds	r7, r0, #0
  31831a:	f766 ec62 	blx	27ebe0 <_stack+0x1febe0>
  31831e:	2800      	cmp	r0, #0
  318320:	d100      	bne.n	318324 <_ZN9Character9useWeaponEb+0x344>
  318322:	e177      	b.n	318614 <_ZN9Character9useWeaponEb+0x634>
  318324:	4fb4      	ldr	r7, [pc, #720]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  318326:	2300      	movs	r3, #0
  318328:	469b      	mov	fp, r3
  31832a:	4641      	mov	r1, r8
  31832c:	9804      	ldr	r0, [sp, #16]
  31832e:	f766 ef2e 	blx	27f18c <_stack+0x1ff18c>
  318332:	4651      	mov	r1, sl
  318334:	4680      	mov	r8, r0
  318336:	9805      	ldr	r0, [sp, #20]
  318338:	f766 ef28 	blx	27f18c <_stack+0x1ff18c>
  31833c:	1c01      	adds	r1, r0, #0
  31833e:	4640      	mov	r0, r8
  318340:	f766 ee4c 	blx	27efdc <_stack+0x1fefdc>
  318344:	4649      	mov	r1, r9
  318346:	4680      	mov	r8, r0
  318348:	9806      	ldr	r0, [sp, #24]
  31834a:	f766 ef20 	blx	27f18c <_stack+0x1ff18c>
  31834e:	1c01      	adds	r1, r0, #0
  318350:	4640      	mov	r0, r8
  318352:	f766 ee44 	blx	27efdc <_stack+0x1fefdc>
  318356:	49a8      	ldr	r1, [pc, #672]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  318358:	4680      	mov	r8, r0
  31835a:	f766 ec42 	blx	27ebe0 <_stack+0x1febe0>
  31835e:	2800      	cmp	r0, #0
  318360:	d100      	bne.n	318364 <_ZN9Character9useWeaponEb+0x384>
  318362:	e13a      	b.n	3185da <_ZN9Character9useWeaponEb+0x5fa>
  318364:	4ba4      	ldr	r3, [pc, #656]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  318366:	4698      	mov	r8, r3
  318368:	465b      	mov	r3, fp
  31836a:	2b00      	cmp	r3, #0
  31836c:	d000      	beq.n	318370 <_ZN9Character9useWeaponEb+0x390>
  31836e:	e116      	b.n	31859e <_ZN9Character9useWeaponEb+0x5be>
  318370:	1c38      	adds	r0, r7, #0
  318372:	49a1      	ldr	r1, [pc, #644]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  318374:	f766 ec34 	blx	27ebe0 <_stack+0x1febe0>
  318378:	2800      	cmp	r0, #0
  31837a:	d000      	beq.n	31837e <_ZN9Character9useWeaponEb+0x39e>
  31837c:	e10f      	b.n	31859e <_ZN9Character9useWeaponEb+0x5be>
  31837e:	4640      	mov	r0, r8
  318380:	f766 eaa8 	blx	27e8d4 <_stack+0x1fe8d4>
  318384:	499d      	ldr	r1, [pc, #628]	(3185fc <_ZN9Character9useWeaponEb+0x61c>)
  318386:	f766 ef02 	blx	27f18c <_stack+0x1ff18c>
  31838a:	1c01      	adds	r1, r0, #0
  31838c:	489c      	ldr	r0, [pc, #624]	(318600 <_ZN9Character9useWeaponEb+0x620>)
  31838e:	f766 ea8a 	blx	27e8a4 <_stack+0x1fe8a4>
  318392:	499b      	ldr	r1, [pc, #620]	(318600 <_ZN9Character9useWeaponEb+0x620>)
  318394:	f766 ee8e 	blx	27f0b4 <_stack+0x1ff0b4>
  318398:	6823      	ldr	r3, [r4, #0]
  31839a:	af18      	add	r7, sp, #96
  31839c:	1c21      	adds	r1, r4, #0
  31839e:	6e9b      	ldr	r3, [r3, #104]
  3183a0:	4683      	mov	fp, r0
  3183a2:	1c38      	adds	r0, r7, #0
  3183a4:	4798      	blx	r3
  3183a6:	991b      	ldr	r1, [sp, #108]
  3183a8:	9818      	ldr	r0, [sp, #96]
  3183aa:	f766 eef0 	blx	27f18c <_stack+0x1ff18c>
  3183ae:	6869      	ldr	r1, [r5, #4]
  3183b0:	4680      	mov	r8, r0
  3183b2:	6878      	ldr	r0, [r7, #4]
  3183b4:	f766 eeea 	blx	27f18c <_stack+0x1ff18c>
  3183b8:	1c01      	adds	r1, r0, #0
  3183ba:	4640      	mov	r0, r8
  3183bc:	f766 ee0e 	blx	27efdc <_stack+0x1fefdc>
  3183c0:	68a9      	ldr	r1, [r5, #8]
  3183c2:	4680      	mov	r8, r0
  3183c4:	68b8      	ldr	r0, [r7, #8]
  3183c6:	f766 eee2 	blx	27f18c <_stack+0x1ff18c>
  3183ca:	1c01      	adds	r1, r0, #0
  3183cc:	4640      	mov	r0, r8
  3183ce:	f766 ee06 	blx	27efdc <_stack+0x1fefdc>
  3183d2:	4989      	ldr	r1, [pc, #548]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  3183d4:	1c07      	adds	r7, r0, #0
  3183d6:	f766 ec04 	blx	27ebe0 <_stack+0x1febe0>
  3183da:	2800      	cmp	r0, #0
  3183dc:	d100      	bne.n	3183e0 <_ZN9Character9useWeaponEb+0x400>
  3183de:	e0e2      	b.n	3185a6 <_ZN9Character9useWeaponEb+0x5c6>
  3183e0:	4f85      	ldr	r7, [pc, #532]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  3183e2:	2200      	movs	r2, #0
  3183e4:	4691      	mov	r9, r2
  3183e6:	ab15      	add	r3, sp, #84
  3183e8:	4698      	mov	r8, r3
  3183ea:	6823      	ldr	r3, [r4, #0]
  3183ec:	4640      	mov	r0, r8
  3183ee:	1c21      	adds	r1, r4, #0
  3183f0:	6e5b      	ldr	r3, [r3, #100]
  3183f2:	4798      	blx	r3
  3183f4:	991b      	ldr	r1, [sp, #108]
  3183f6:	9815      	ldr	r0, [sp, #84]
  3183f8:	f766 eec8 	blx	27f18c <_stack+0x1ff18c>
  3183fc:	4642      	mov	r2, r8
  3183fe:	4682      	mov	sl, r0
  318400:	6869      	ldr	r1, [r5, #4]
  318402:	6850      	ldr	r0, [r2, #4]
  318404:	f766 eec2 	blx	27f18c <_stack+0x1ff18c>
  318408:	1c01      	adds	r1, r0, #0
  31840a:	4650      	mov	r0, sl
  31840c:	f766 ede6 	blx	27efdc <_stack+0x1fefdc>
  318410:	4643      	mov	r3, r8
  318412:	68a9      	ldr	r1, [r5, #8]
  318414:	4682      	mov	sl, r0
  318416:	6898      	ldr	r0, [r3, #8]
  318418:	f766 eeb8 	blx	27f18c <_stack+0x1ff18c>
  31841c:	1c01      	adds	r1, r0, #0
  31841e:	4650      	mov	r0, sl
  318420:	f766 eddc 	blx	27efdc <_stack+0x1fefdc>
  318424:	4974      	ldr	r1, [pc, #464]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  318426:	1c05      	adds	r5, r0, #0
  318428:	f766 ebda 	blx	27ebe0 <_stack+0x1febe0>
  31842c:	2800      	cmp	r0, #0
  31842e:	d100      	bne.n	318432 <_ZN9Character9useWeaponEb+0x452>
  318430:	e0c6      	b.n	3185c0 <_ZN9Character9useWeaponEb+0x5e0>
  318432:	4d71      	ldr	r5, [pc, #452]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  318434:	2200      	movs	r2, #0
  318436:	4690      	mov	r8, r2
  318438:	464b      	mov	r3, r9
  31843a:	2b00      	cmp	r3, #0
  31843c:	d000      	beq.n	318440 <_ZN9Character9useWeaponEb+0x460>
  31843e:	e0aa      	b.n	318596 <_ZN9Character9useWeaponEb+0x5b6>
  318440:	1c38      	adds	r0, r7, #0
  318442:	496d      	ldr	r1, [pc, #436]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  318444:	f766 ebcc 	blx	27ebe0 <_stack+0x1febe0>
  318448:	2800      	cmp	r0, #0
  31844a:	d000      	beq.n	31844e <_ZN9Character9useWeaponEb+0x46e>
  31844c:	e0a3      	b.n	318596 <_ZN9Character9useWeaponEb+0x5b6>
  31844e:	4642      	mov	r2, r8
  318450:	2a00      	cmp	r2, #0
  318452:	d000      	beq.n	318456 <_ZN9Character9useWeaponEb+0x476>
  318454:	e09b      	b.n	31858e <_ZN9Character9useWeaponEb+0x5ae>
  318456:	1c28      	adds	r0, r5, #0
  318458:	4967      	ldr	r1, [pc, #412]	(3185f8 <_ZN9Character9useWeaponEb+0x618>)
  31845a:	f766 ebc2 	blx	27ebe0 <_stack+0x1febe0>
  31845e:	2800      	cmp	r0, #0
  318460:	d000      	beq.n	318464 <_ZN9Character9useWeaponEb+0x484>
  318462:	e094      	b.n	31858e <_ZN9Character9useWeaponEb+0x5ae>
  318464:	1c30      	adds	r0, r6, #0
  318466:	f777 fd07 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  31846a:	6920      	ldr	r0, [r4, #16]
  31846c:	6803      	ldr	r3, [r0, #0]
  31846e:	6b9b      	ldr	r3, [r3, #56]
  318470:	4798      	blx	r3
  318472:	1c05      	adds	r5, r0, #0
  318474:	6a29      	ldr	r1, [r5, #32]
  318476:	9827      	ldr	r0, [sp, #156]
  318478:	f766 ee88 	blx	27f18c <_stack+0x1ff18c>
  31847c:	6a69      	ldr	r1, [r5, #36]
  31847e:	1c07      	adds	r7, r0, #0
  318480:	6870      	ldr	r0, [r6, #4]
  318482:	f766 ee84 	blx	27f18c <_stack+0x1ff18c>
  318486:	1c01      	adds	r1, r0, #0
  318488:	1c38      	adds	r0, r7, #0
  31848a:	f766 eda8 	blx	27efdc <_stack+0x1fefdc>
  31848e:	6aa9      	ldr	r1, [r5, #40]
  318490:	1c07      	adds	r7, r0, #0
  318492:	68b0      	ldr	r0, [r6, #8]
  318494:	f766 ee7a 	blx	27f18c <_stack+0x1ff18c>
  318498:	1c01      	adds	r1, r0, #0
  31849a:	1c38      	adds	r0, r7, #0
  31849c:	f766 ed9e 	blx	27efdc <_stack+0x1fefdc>
  3184a0:	f766 ea18 	blx	27e8d4 <_stack+0x1fe8d4>
  3184a4:	23c0      	movs	r3, #192
  3184a6:	009b      	lsls	r3, r3, #2
  3184a8:	58e5      	ldr	r5, [r4, r3]
  3184aa:	1c06      	adds	r6, r0, #0
  3184ac:	f786 fece 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3184b0:	1c21      	adds	r1, r4, #0
  3184b2:	227f      	movs	r2, #127
  3184b4:	312c      	adds	r1, #44
  3184b6:	f017 fca3 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3184ba:	4950      	ldr	r1, [pc, #320]	(3185fc <_ZN9Character9useWeaponEb+0x61c>)
  3184bc:	1c07      	adds	r7, r0, #0
  3184be:	1c30      	adds	r0, r6, #0
  3184c0:	f766 ee64 	blx	27f18c <_stack+0x1ff18c>
  3184c4:	1c01      	adds	r1, r0, #0
  3184c6:	484e      	ldr	r0, [pc, #312]	(318600 <_ZN9Character9useWeaponEb+0x620>)
  3184c8:	f766 e9ec 	blx	27e8a4 <_stack+0x1fe8a4>
  3184cc:	494d      	ldr	r1, [pc, #308]	(318604 <_ZN9Character9useWeaponEb+0x624>)
  3184ce:	f766 edf2 	blx	27f0b4 <_stack+0x1ff0b4>
  3184d2:	1c39      	adds	r1, r7, #0
  3184d4:	1c03      	adds	r3, r0, #0
  3184d6:	465a      	mov	r2, fp
  3184d8:	1c28      	adds	r0, r5, #0
  3184da:	f01a fc0d 	bl	332cf8 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff>
  3184de:	6822      	ldr	r2, [r4, #0]
  3184e0:	239e      	movs	r3, #158
  3184e2:	005b      	lsls	r3, r3, #1
  3184e4:	58d3      	ldr	r3, [r2, r3]
  3184e6:	1c20      	adds	r0, r4, #0
  3184e8:	4798      	blx	r3
  3184ea:	6803      	ldr	r3, [r0, #0]
  3184ec:	ae12      	add	r6, sp, #72
  3184ee:	1c01      	adds	r1, r0, #0
  3184f0:	6ddb      	ldr	r3, [r3, #92]
  3184f2:	1c30      	adds	r0, r6, #0
  3184f4:	4798      	blx	r3
  3184f6:	6823      	ldr	r3, [r4, #0]
  3184f8:	ad0f      	add	r5, sp, #60
  3184fa:	1c28      	adds	r0, r5, #0
  3184fc:	6ddb      	ldr	r3, [r3, #92]
  3184fe:	1c21      	adds	r1, r4, #0
  318500:	4798      	blx	r3
  318502:	6869      	ldr	r1, [r5, #4]
  318504:	6870      	ldr	r0, [r6, #4]
  318506:	f766 e9ce 	blx	27e8a4 <_stack+0x1fe8a4>
  31850a:	68a9      	ldr	r1, [r5, #8]
  31850c:	1c07      	adds	r7, r0, #0
  31850e:	68b0      	ldr	r0, [r6, #8]
  318510:	f766 e9c8 	blx	27e8a4 <_stack+0x1fe8a4>
  318514:	990f      	ldr	r1, [sp, #60]
  318516:	1c06      	adds	r6, r0, #0
  318518:	9812      	ldr	r0, [sp, #72]
  31851a:	f766 e9c4 	blx	27e8a4 <_stack+0x1fe8a4>
  31851e:	4b3a      	ldr	r3, [pc, #232]	(318608 <_ZN9Character9useWeaponEb+0x628>)
  318520:	25b8      	movs	r5, #184
  318522:	00ed      	lsls	r5, r5, #3
  318524:	50e7      	str	r7, [r4, r3]
  318526:	23b9      	movs	r3, #185
  318528:	00db      	lsls	r3, r3, #3
  31852a:	50e6      	str	r6, [r4, r3]
  31852c:	4b37      	ldr	r3, [pc, #220]	(31860c <_ZN9Character9useWeaponEb+0x62c>)
  31852e:	2201      	movs	r2, #1
  318530:	5160      	str	r0, [r4, r5]
  318532:	54e2      	strb	r2, [r4, r3]
  318534:	e59c      	b.n	318070 <_ZN9Character9useWeaponEb+0x90>
  318536:	1c26      	adds	r6, r4, #0
  318538:	362c      	adds	r6, #44
  31853a:	1c30      	adds	r0, r6, #0
  31853c:	2179      	movs	r1, #121
  31853e:	2201      	movs	r2, #1
  318540:	f01d f882 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  318544:	2800      	cmp	r0, #0
  318546:	d000      	beq.n	31854a <_ZN9Character9useWeaponEb+0x56a>
  318548:	e14e      	b.n	3187e8 <_ZN9Character9useWeaponEb+0x808>
  31854a:	4b2a      	ldr	r3, [pc, #168]	(3185f4 <_ZN9Character9useWeaponEb+0x614>)
  31854c:	58e1      	ldr	r1, [r4, r3]
  31854e:	2900      	cmp	r1, #0
  318550:	d100      	bne.n	318554 <_ZN9Character9useWeaponEb+0x574>
  318552:	e07f      	b.n	318654 <_ZN9Character9useWeaponEb+0x674>
  318554:	680b      	ldr	r3, [r1, #0]
  318556:	ae33      	add	r6, sp, #204
  318558:	1c30      	adds	r0, r6, #0
  31855a:	6ddb      	ldr	r3, [r3, #92]
  31855c:	4798      	blx	r3
  31855e:	1c20      	adds	r0, r4, #0
  318560:	1c31      	adds	r1, r6, #0
  318562:	2200      	movs	r2, #0
  318564:	f7f4 ff16 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  318568:	4b29      	ldr	r3, [pc, #164]	(318610 <_ZN9Character9useWeaponEb+0x630>)
  31856a:	2201      	movs	r2, #1
  31856c:	54e2      	strb	r2, [r4, r3]
  31856e:	e55f      	b.n	318030 <_ZN9Character9useWeaponEb+0x50>
  318570:	1c20      	adds	r0, r4, #0
  318572:	f7f5 f917 	bl	30d7a4 <_ZNK9Character8isLockedEv>
  318576:	2800      	cmp	r0, #0
  318578:	d062      	beq.n	318640 <_ZN9Character9useWeaponEb+0x660>
  31857a:	22fe      	movs	r2, #254
  31857c:	2301      	movs	r3, #1
  31857e:	1c20      	adds	r0, r4, #0
  318580:	2101      	movs	r1, #1
  318582:	0592      	lsls	r2, r2, #22
  318584:	9300      	str	r3, [sp, #0]
  318586:	9501      	str	r5, [sp, #4]
  318588:	f7f6 ff54 	bl	30f434 <_ZN9Character17setNextAnimation2Eifbii>
  31858c:	e654      	b.n	318238 <_ZN9Character9useWeaponEb+0x258>
  31858e:	1c28      	adds	r0, r5, #0
  318590:	f766 e9a0 	blx	27e8d4 <_stack+0x1fe8d4>
  318594:	e766      	b.n	318464 <_ZN9Character9useWeaponEb+0x484>
  318596:	1c38      	adds	r0, r7, #0
  318598:	f766 e99c 	blx	27e8d4 <_stack+0x1fe8d4>
  31859c:	e757      	b.n	31844e <_ZN9Character9useWeaponEb+0x46e>
  31859e:	1c38      	adds	r0, r7, #0
  3185a0:	f766 e998 	blx	27e8d4 <_stack+0x1fe8d4>
  3185a4:	e6eb      	b.n	31837e <_ZN9Character9useWeaponEb+0x39e>
  3185a6:	21fe      	movs	r1, #254
  3185a8:	1c38      	adds	r0, r7, #0
  3185aa:	0589      	lsls	r1, r1, #22
  3185ac:	f766 eb18 	blx	27ebe0 <_stack+0x1febe0>
  3185b0:	2800      	cmp	r0, #0
  3185b2:	d000      	beq.n	3185b6 <_ZN9Character9useWeaponEb+0x5d6>
  3185b4:	e186      	b.n	3188c4 <_ZN9Character9useWeaponEb+0x8e4>
  3185b6:	2300      	movs	r3, #0
  3185b8:	27fe      	movs	r7, #254
  3185ba:	4699      	mov	r9, r3
  3185bc:	05bf      	lsls	r7, r7, #22
  3185be:	e712      	b.n	3183e6 <_ZN9Character9useWeaponEb+0x406>
  3185c0:	21fe      	movs	r1, #254
  3185c2:	1c28      	adds	r0, r5, #0
  3185c4:	0589      	lsls	r1, r1, #22
  3185c6:	f766 eb0c 	blx	27ebe0 <_stack+0x1febe0>
  3185ca:	2800      	cmp	r0, #0
  3185cc:	d000      	beq.n	3185d0 <_ZN9Character9useWeaponEb+0x5f0>
  3185ce:	e199      	b.n	318904 <_ZN9Character9useWeaponEb+0x924>
  3185d0:	2300      	movs	r3, #0
  3185d2:	25fe      	movs	r5, #254
  3185d4:	4698      	mov	r8, r3
  3185d6:	05ad      	lsls	r5, r5, #22
  3185d8:	e72e      	b.n	318438 <_ZN9Character9useWeaponEb+0x458>
  3185da:	21fe      	movs	r1, #254
  3185dc:	4640      	mov	r0, r8
  3185de:	0589      	lsls	r1, r1, #22
  3185e0:	f766 eafe 	blx	27ebe0 <_stack+0x1febe0>
  3185e4:	2800      	cmp	r0, #0
  3185e6:	d000      	beq.n	3185ea <_ZN9Character9useWeaponEb+0x60a>
  3185e8:	e6be      	b.n	318368 <_ZN9Character9useWeaponEb+0x388>
  3185ea:	22fe      	movs	r2, #254
  3185ec:	0592      	lsls	r2, r2, #22
  3185ee:	4690      	mov	r8, r2
  3185f0:	e6ba      	b.n	318368 <_ZN9Character9useWeaponEb+0x388>
  3185f2:	46c0      	nop			(mov r8, r8)
  3185f4:	0000064c 	.word	0x0000064c
  3185f8:	bf800000 	.word	0xbf800000
  3185fc:	42652ee0 	.word	0x42652ee0
  318600:	42b40000 	.word	0x42b40000
  318604:	42340000 	.word	0x42340000
  318608:	000005c4 	.word	0x000005c4
  31860c:	000006ac 	.word	0x000006ac
  318610:	000006ab 	.word	0x000006ab
  318614:	21fe      	movs	r1, #254
  318616:	1c38      	adds	r0, r7, #0
  318618:	0589      	lsls	r1, r1, #22
  31861a:	f766 eae2 	blx	27ebe0 <_stack+0x1febe0>
  31861e:	2800      	cmp	r0, #0
  318620:	d000      	beq.n	318624 <_ZN9Character9useWeaponEb+0x644>
  318622:	e15f      	b.n	3188e4 <_ZN9Character9useWeaponEb+0x904>
  318624:	2200      	movs	r2, #0
  318626:	27fe      	movs	r7, #254
  318628:	4693      	mov	fp, r2
  31862a:	05bf      	lsls	r7, r7, #22
  31862c:	e67d      	b.n	31832a <_ZN9Character9useWeaponEb+0x34a>
  31862e:	1c38      	adds	r0, r7, #0
  318630:	f01c fad0 	bl	334bd4 <_ZNK17CharacterAnimator19isSubAnimationEndedEv>
  318634:	2800      	cmp	r0, #0
  318636:	d100      	bne.n	31863a <_ZN9Character9useWeaponEb+0x65a>
  318638:	e4fa      	b.n	318030 <_ZN9Character9useWeaponEb+0x50>
  31863a:	4bba      	ldr	r3, [pc, #744]	(318924 <_ZN9Character9useWeaponEb+0x944>)
  31863c:	54e6      	strb	r6, [r4, r3]
  31863e:	e4f7      	b.n	318030 <_ZN9Character9useWeaponEb+0x50>
  318640:	22fe      	movs	r2, #254
  318642:	2301      	movs	r3, #1
  318644:	1c20      	adds	r0, r4, #0
  318646:	215b      	movs	r1, #91
  318648:	0592      	lsls	r2, r2, #22
  31864a:	9300      	str	r3, [sp, #0]
  31864c:	9501      	str	r5, [sp, #4]
  31864e:	f7f6 fef1 	bl	30f434 <_ZN9Character17setNextAnimation2Eifbii>
  318652:	e5f1      	b.n	318238 <_ZN9Character9useWeaponEb+0x258>
  318654:	6823      	ldr	r3, [r4, #0]
  318656:	af30      	add	r7, sp, #192
  318658:	1c21      	adds	r1, r4, #0
  31865a:	6ddb      	ldr	r3, [r3, #92]
  31865c:	1c38      	adds	r0, r7, #0
  31865e:	4798      	blx	r3
  318660:	f038 fc04 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  318664:	6881      	ldr	r1, [r0, #8]
  318666:	ae2d      	add	r6, sp, #180
  318668:	1c30      	adds	r0, r6, #0
  31866a:	680b      	ldr	r3, [r1, #0]
  31866c:	695b      	ldr	r3, [r3, #20]
  31866e:	4798      	blx	r3
  318670:	6872      	ldr	r2, [r6, #4]
  318672:	68b6      	ldr	r6, [r6, #8]
  318674:	2380      	movs	r3, #128
  318676:	061b      	lsls	r3, r3, #24
  318678:	46b2      	mov	sl, r6
  31867a:	9e2d      	ldr	r6, [sp, #180]
  31867c:	1c18      	adds	r0, r3, #0
  31867e:	4450      	add	r0, sl
  318680:	2100      	movs	r1, #0
  318682:	4690      	mov	r8, r2
  318684:	f766 ed82 	blx	27f18c <_stack+0x1ff18c>
  318688:	1c31      	adds	r1, r6, #0
  31868a:	f766 eca8 	blx	27efdc <_stack+0x1fefdc>
  31868e:	1c01      	adds	r1, r0, #0
  318690:	6878      	ldr	r0, [r7, #4]
  318692:	f766 e908 	blx	27e8a4 <_stack+0x1fe8a4>
  318696:	2280      	movs	r2, #128
  318698:	0612      	lsls	r2, r2, #24
  31869a:	4683      	mov	fp, r0
  31869c:	2100      	movs	r1, #0
  31869e:	18b0      	adds	r0, r6, r2
  3186a0:	f766 ed74 	blx	27f18c <_stack+0x1ff18c>
  3186a4:	2100      	movs	r1, #0
  3186a6:	1c06      	adds	r6, r0, #0
  3186a8:	4640      	mov	r0, r8
  3186aa:	f766 ed70 	blx	27f18c <_stack+0x1ff18c>
  3186ae:	1c01      	adds	r1, r0, #0
  3186b0:	1c30      	adds	r0, r6, #0
  3186b2:	f766 ec94 	blx	27efdc <_stack+0x1fefdc>
  3186b6:	1c01      	adds	r1, r0, #0
  3186b8:	68b8      	ldr	r0, [r7, #8]
  3186ba:	f766 e8f4 	blx	27e8a4 <_stack+0x1fe8a4>
  3186be:	2380      	movs	r3, #128
  3186c0:	061b      	lsls	r3, r3, #24
  3186c2:	4681      	mov	r9, r0
  3186c4:	2100      	movs	r1, #0
  3186c6:	4650      	mov	r0, sl
  3186c8:	1c1f      	adds	r7, r3, #0
  3186ca:	f766 ed60 	blx	27f18c <_stack+0x1ff18c>
  3186ce:	4447      	add	r7, r8
  3186d0:	1c01      	adds	r1, r0, #0
  3186d2:	1c38      	adds	r0, r7, #0
  3186d4:	f766 ec82 	blx	27efdc <_stack+0x1fefdc>
  3186d8:	1c01      	adds	r1, r0, #0
  3186da:	9830      	ldr	r0, [sp, #192]
  3186dc:	f766 e8e2 	blx	27e8a4 <_stack+0x1fe8a4>
  3186e0:	ae2a      	add	r6, sp, #168
  3186e2:	465a      	mov	r2, fp
  3186e4:	464b      	mov	r3, r9
  3186e6:	902a      	str	r0, [sp, #168]
  3186e8:	6072      	str	r2, [r6, #4]
  3186ea:	60b3      	str	r3, [r6, #8]
  3186ec:	1c20      	adds	r0, r4, #0
  3186ee:	1c31      	adds	r1, r6, #0
  3186f0:	2200      	movs	r2, #0
  3186f2:	f7f4 fe4f 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  3186f6:	e737      	b.n	318568 <_ZN9Character9useWeaponEb+0x588>
  3186f8:	1c20      	adds	r0, r4, #0
  3186fa:	f7f3 feb9 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3186fe:	2800      	cmp	r0, #0
  318700:	d000      	beq.n	318704 <_ZN9Character9useWeaponEb+0x724>
  318702:	e08f      	b.n	318824 <_ZN9Character9useWeaponEb+0x844>
  318704:	6832      	ldr	r2, [r6, #0]
  318706:	4690      	mov	r8, r2
  318708:	e5c4      	b.n	318294 <_ZN9Character9useWeaponEb+0x2b4>
  31870a:	6823      	ldr	r3, [r4, #0]
  31870c:	1c20      	adds	r0, r4, #0
  31870e:	599b      	ldr	r3, [r3, r6]
  318710:	4798      	blx	r3
  318712:	1c01      	adds	r1, r0, #0
  318714:	1c38      	adds	r0, r7, #0
  318716:	f01c fa63 	bl	334be0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  31871a:	2800      	cmp	r0, #0
  31871c:	d100      	bne.n	318720 <_ZN9Character9useWeaponEb+0x740>
  31871e:	e487      	b.n	318030 <_ZN9Character9useWeaponEb+0x50>
  318720:	e52f      	b.n	318182 <_ZN9Character9useWeaponEb+0x1a2>
  318722:	f769 fe71 	bl	282408 <_ZN11Application11GetInstanceEv>
  318726:	4b80      	ldr	r3, [pc, #512]	(318928 <_ZN9Character9useWeaponEb+0x948>)
  318728:	2101      	movs	r1, #1
  31872a:	58c0      	ldr	r0, [r0, r3]
  31872c:	f7a8 fdd0 	bl	2c12d0 <_ZN15CControlManager12enterSnipingEb>
  318730:	e547      	b.n	3181c2 <_ZN9Character9useWeaponEb+0x1e2>
  318732:	6822      	ldr	r2, [r4, #0]
  318734:	2388      	movs	r3, #136
  318736:	005b      	lsls	r3, r3, #1
  318738:	58d3      	ldr	r3, [r2, r3]
  31873a:	1c20      	adds	r0, r4, #0
  31873c:	4798      	blx	r3
  31873e:	2800      	cmp	r0, #0
  318740:	d100      	bne.n	318744 <_ZN9Character9useWeaponEb+0x764>
  318742:	e532      	b.n	3181aa <_ZN9Character9useWeaponEb+0x1ca>
  318744:	6823      	ldr	r3, [r4, #0]
  318746:	af3c      	add	r7, sp, #240
  318748:	1c21      	adds	r1, r4, #0
  31874a:	6ddb      	ldr	r3, [r3, #92]
  31874c:	1c38      	adds	r0, r7, #0
  31874e:	4798      	blx	r3
  318750:	f038 fb8c 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  318754:	6881      	ldr	r1, [r0, #8]
  318756:	ae39      	add	r6, sp, #228
  318758:	1c30      	adds	r0, r6, #0
  31875a:	680b      	ldr	r3, [r1, #0]
  31875c:	695b      	ldr	r3, [r3, #20]
  31875e:	4798      	blx	r3
  318760:	6872      	ldr	r2, [r6, #4]
  318762:	68b6      	ldr	r6, [r6, #8]
  318764:	2380      	movs	r3, #128
  318766:	061b      	lsls	r3, r3, #24
  318768:	46b0      	mov	r8, r6
  31876a:	9e39      	ldr	r6, [sp, #228]
  31876c:	1c18      	adds	r0, r3, #0
  31876e:	4440      	add	r0, r8
  318770:	2100      	movs	r1, #0
  318772:	4692      	mov	sl, r2
  318774:	f766 ed0a 	blx	27f18c <_stack+0x1ff18c>
  318778:	1c31      	adds	r1, r6, #0
  31877a:	f766 ec30 	blx	27efdc <_stack+0x1fefdc>
  31877e:	1c01      	adds	r1, r0, #0
  318780:	6878      	ldr	r0, [r7, #4]
  318782:	f766 e890 	blx	27e8a4 <_stack+0x1fe8a4>
  318786:	2280      	movs	r2, #128
  318788:	0612      	lsls	r2, r2, #24
  31878a:	4683      	mov	fp, r0
  31878c:	2100      	movs	r1, #0
  31878e:	18b0      	adds	r0, r6, r2
  318790:	f766 ecfc 	blx	27f18c <_stack+0x1ff18c>
  318794:	2100      	movs	r1, #0
  318796:	1c06      	adds	r6, r0, #0
  318798:	4650      	mov	r0, sl
  31879a:	f766 ecf8 	blx	27f18c <_stack+0x1ff18c>
  31879e:	1c01      	adds	r1, r0, #0
  3187a0:	1c30      	adds	r0, r6, #0
  3187a2:	f766 ec1c 	blx	27efdc <_stack+0x1fefdc>
  3187a6:	1c01      	adds	r1, r0, #0
  3187a8:	68b8      	ldr	r0, [r7, #8]
  3187aa:	f766 e87c 	blx	27e8a4 <_stack+0x1fe8a4>
  3187ae:	2380      	movs	r3, #128
  3187b0:	061b      	lsls	r3, r3, #24
  3187b2:	4681      	mov	r9, r0
  3187b4:	2100      	movs	r1, #0
  3187b6:	4640      	mov	r0, r8
  3187b8:	1c1f      	adds	r7, r3, #0
  3187ba:	f766 ece8 	blx	27f18c <_stack+0x1ff18c>
  3187be:	4457      	add	r7, sl
  3187c0:	1c01      	adds	r1, r0, #0
  3187c2:	1c38      	adds	r0, r7, #0
  3187c4:	f766 ec0a 	blx	27efdc <_stack+0x1fefdc>
  3187c8:	1c01      	adds	r1, r0, #0
  3187ca:	983c      	ldr	r0, [sp, #240]
  3187cc:	f766 e86a 	blx	27e8a4 <_stack+0x1fe8a4>
  3187d0:	ae36      	add	r6, sp, #216
  3187d2:	465a      	mov	r2, fp
  3187d4:	464b      	mov	r3, r9
  3187d6:	9036      	str	r0, [sp, #216]
  3187d8:	6072      	str	r2, [r6, #4]
  3187da:	60b3      	str	r3, [r6, #8]
  3187dc:	1c20      	adds	r0, r4, #0
  3187de:	1c31      	adds	r1, r6, #0
  3187e0:	2200      	movs	r2, #0
  3187e2:	f7f4 fdd7 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  3187e6:	e4e0      	b.n	3181aa <_ZN9Character9useWeaponEb+0x1ca>
  3187e8:	1c30      	adds	r0, r6, #0
  3187ea:	2101      	movs	r1, #1
  3187ec:	f01c f9f8 	bl	334be0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  3187f0:	2800      	cmp	r0, #0
  3187f2:	d100      	bne.n	3187f6 <_ZN9Character9useWeaponEb+0x816>
  3187f4:	e41c      	b.n	318030 <_ZN9Character9useWeaponEb+0x50>
  3187f6:	e6a8      	b.n	31854a <_ZN9Character9useWeaponEb+0x56a>
  3187f8:	1c20      	adds	r0, r4, #0
  3187fa:	f7f3 fe39 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3187fe:	2800      	cmp	r0, #0
  318800:	d100      	bne.n	318804 <_ZN9Character9useWeaponEb+0x824>
  318802:	e66c      	b.n	3184de <_ZN9Character9useWeaponEb+0x4fe>
  318804:	e51d      	b.n	318242 <_ZN9Character9useWeaponEb+0x262>
  318806:	1c38      	adds	r0, r7, #0
  318808:	2102      	movs	r1, #2
  31880a:	f01c ff05 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31880e:	2800      	cmp	r0, #0
  318810:	d100      	bne.n	318814 <_ZN9Character9useWeaponEb+0x834>
  318812:	e455      	b.n	3180c0 <_ZN9Character9useWeaponEb+0xe0>
  318814:	1c38      	adds	r0, r7, #0
  318816:	f01c f9d7 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  31881a:	2800      	cmp	r0, #0
  31881c:	d101      	bne.n	318822 <_ZN9Character9useWeaponEb+0x842>
  31881e:	f7ff fc07 	bl	318030 <_ZN9Character9useWeaponEb+0x50>
  318822:	e70a      	b.n	31863a <_ZN9Character9useWeaponEb+0x65a>
  318824:	af44      	add	r7, sp, #272
  318826:	607d      	str	r5, [r7, #4]
  318828:	9544      	str	r5, [sp, #272]
  31882a:	f769 fded 	bl	282408 <_ZN11Application11GetInstanceEv>
  31882e:	1c39      	adds	r1, r7, #0
  318830:	f76a ff76 	bl	283720 <_ZNK11Application15getScreenCenterERN6glitch4core10position2dIiEE>
  318834:	f769 fde8 	bl	282408 <_ZN11Application11GetInstanceEv>
  318838:	4b3c      	ldr	r3, [pc, #240]	(31892c <_ZN9Character9useWeaponEb+0x94c>)
  31883a:	58c3      	ldr	r3, [r0, r3]
  31883c:	69db      	ldr	r3, [r3, #28]
  31883e:	6add      	ldr	r5, [r3, #44]
  318840:	682b      	ldr	r3, [r5, #0]
  318842:	695b      	ldr	r3, [r3, #20]
  318844:	469a      	mov	sl, r3
  318846:	2384      	movs	r3, #132
  318848:	005b      	lsls	r3, r3, #1
  31884a:	446b      	add	r3, sp
  31884c:	4698      	mov	r8, r3
  31884e:	9b44      	ldr	r3, [sp, #272]
  318850:	4642      	mov	r2, r8
  318852:	9342      	str	r3, [sp, #264]
  318854:	687b      	ldr	r3, [r7, #4]
  318856:	af09      	add	r7, sp, #36
  318858:	6053      	str	r3, [r2, #4]
  31885a:	f038 fb07 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  31885e:	4642      	mov	r2, r8
  318860:	6803      	ldr	r3, [r0, #0]
  318862:	1c29      	adds	r1, r5, #0
  318864:	1c38      	adds	r0, r7, #0
  318866:	47d0      	blx	sl
  318868:	6823      	ldr	r3, [r4, #0]
  31886a:	ad1e      	add	r5, sp, #120
  31886c:	1c28      	adds	r0, r5, #0
  31886e:	6ddb      	ldr	r3, [r3, #92]
  318870:	1c21      	adds	r1, r4, #0
  318872:	4798      	blx	r3
  318874:	991e      	ldr	r1, [sp, #120]
  318876:	68f8      	ldr	r0, [r7, #12]
  318878:	f766 e814 	blx	27e8a4 <_stack+0x1fe8a4>
  31887c:	6869      	ldr	r1, [r5, #4]
  31887e:	4680      	mov	r8, r0
  318880:	6938      	ldr	r0, [r7, #16]
  318882:	f766 e810 	blx	27e8a4 <_stack+0x1fe8a4>
  318886:	68a9      	ldr	r1, [r5, #8]
  318888:	4682      	mov	sl, r0
  31888a:	6978      	ldr	r0, [r7, #20]
  31888c:	f766 e80a 	blx	27e8a4 <_stack+0x1fe8a4>
  318890:	4643      	mov	r3, r8
  318892:	4652      	mov	r2, sl
  318894:	6033      	str	r3, [r6, #0]
  318896:	6072      	str	r2, [r6, #4]
  318898:	60b0      	str	r0, [r6, #8]
  31889a:	e4fb      	b.n	318294 <_ZN9Character9useWeaponEb+0x2b4>
  31889c:	6823      	ldr	r3, [r4, #0]
  31889e:	1c20      	adds	r0, r4, #0
  3188a0:	599b      	ldr	r3, [r3, r6]
  3188a2:	4798      	blx	r3
  3188a4:	f7ac fe3e 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  3188a8:	280f      	cmp	r0, #15
  3188aa:	d001      	beq.n	3188b0 <_ZN9Character9useWeaponEb+0x8d0>
  3188ac:	f7ff fbb4 	bl	318018 <_ZN9Character9useWeaponEb+0x38>
  3188b0:	e457      	b.n	318162 <_ZN9Character9useWeaponEb+0x182>
  3188b2:	1c38      	adds	r0, r7, #0
  3188b4:	219c      	movs	r1, #156
  3188b6:	f01c feaf 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3188ba:	2800      	cmp	r0, #0
  3188bc:	d101      	bne.n	3188c2 <_ZN9Character9useWeaponEb+0x8e2>
  3188be:	f7ff fbb7 	bl	318030 <_ZN9Character9useWeaponEb+0x50>
  3188c2:	e415      	b.n	3180f0 <_ZN9Character9useWeaponEb+0x110>
  3188c4:	21fe      	movs	r1, #254
  3188c6:	2200      	movs	r2, #0
  3188c8:	1c38      	adds	r0, r7, #0
  3188ca:	0589      	lsls	r1, r1, #22
  3188cc:	4691      	mov	r9, r2
  3188ce:	f765 efb4 	blx	27e838 <_stack+0x1fe838>
  3188d2:	2800      	cmp	r0, #0
  3188d4:	d001      	beq.n	3188da <_ZN9Character9useWeaponEb+0x8fa>
  3188d6:	2301      	movs	r3, #1
  3188d8:	4699      	mov	r9, r3
  3188da:	464a      	mov	r2, r9
  3188dc:	0613      	lsls	r3, r2, #24
  3188de:	0e1b      	lsrs	r3, r3, #24
  3188e0:	4699      	mov	r9, r3
  3188e2:	e580      	b.n	3183e6 <_ZN9Character9useWeaponEb+0x406>
  3188e4:	21fe      	movs	r1, #254
  3188e6:	2300      	movs	r3, #0
  3188e8:	1c38      	adds	r0, r7, #0
  3188ea:	0589      	lsls	r1, r1, #22
  3188ec:	469b      	mov	fp, r3
  3188ee:	f765 efa4 	blx	27e838 <_stack+0x1fe838>
  3188f2:	2800      	cmp	r0, #0
  3188f4:	d001      	beq.n	3188fa <_ZN9Character9useWeaponEb+0x91a>
  3188f6:	2201      	movs	r2, #1
  3188f8:	4693      	mov	fp, r2
  3188fa:	465a      	mov	r2, fp
  3188fc:	0613      	lsls	r3, r2, #24
  3188fe:	0e1b      	lsrs	r3, r3, #24
  318900:	469b      	mov	fp, r3
  318902:	e512      	b.n	31832a <_ZN9Character9useWeaponEb+0x34a>
  318904:	21fe      	movs	r1, #254
  318906:	2200      	movs	r2, #0
  318908:	1c28      	adds	r0, r5, #0
  31890a:	0589      	lsls	r1, r1, #22
  31890c:	4690      	mov	r8, r2
  31890e:	f765 ef94 	blx	27e838 <_stack+0x1fe838>
  318912:	2800      	cmp	r0, #0
  318914:	d001      	beq.n	31891a <_ZN9Character9useWeaponEb+0x93a>
  318916:	2301      	movs	r3, #1
  318918:	4698      	mov	r8, r3
  31891a:	4642      	mov	r2, r8
  31891c:	0613      	lsls	r3, r2, #24
  31891e:	0e1b      	lsrs	r3, r3, #24
  318920:	4698      	mov	r8, r3
  318922:	e589      	b.n	318438 <_ZN9Character9useWeaponEb+0x458>
  318924:	000006ab 	.word	0x000006ab
  318928:	000179e4 	.word	0x000179e4
  31892c:	000179bc 	.word	0x000179bc
