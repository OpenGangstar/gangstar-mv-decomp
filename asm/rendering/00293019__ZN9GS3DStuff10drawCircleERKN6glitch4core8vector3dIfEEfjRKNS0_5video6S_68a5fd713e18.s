/* _ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE
 * GS3DStuff::drawCircle(glitch::core::vector3d<float> const&, float, unsigned int, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63330
 * Address: 0x00293019  Size: 0x3b0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63330
 * Status: analysis listing
 */

00293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>:
  293018:	b5f0      	push	{r4, r5, r6, r7, lr}
  29301a:	465f      	mov	r7, fp
  29301c:	4656      	mov	r6, sl
  29301e:	464d      	mov	r5, r9
  293020:	4644      	mov	r4, r8
  293022:	b4f0      	push	{r4, r5, r6, r7}
  293024:	b0c3      	sub	sp, #268
  293026:	1c15      	adds	r5, r2, #0
  293028:	1c1c      	adds	r4, r3, #0
  29302a:	9110      	str	r1, [sp, #64]
  29302c:	9003      	str	r0, [sp, #12]
  29302e:	f7ef f9eb 	bl	282408 <_ZN11Application11GetInstanceEv>
  293032:	1c28      	adds	r0, r5, #0
  293034:	f7eb ebf4 	blx	27e820 <_stack+0x1fe820>
  293038:	1c01      	adds	r1, r0, #0
  29303a:	48e1      	ldr	r0, [pc, #900]	(2933c0 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE+0x3a8>)
  29303c:	f7ec e83a 	blx	27f0b4 <_stack+0x1ff0b4>
  293040:	2100      	movs	r1, #0
  293042:	9011      	str	r0, [sp, #68]
  293044:	9810      	ldr	r0, [sp, #64]
  293046:	f7ec e8a2 	blx	27f18c <_stack+0x1ff18c>
  29304a:	9a03      	ldr	r2, [sp, #12]
  29304c:	1c05      	adds	r5, r0, #0
  29304e:	9810      	ldr	r0, [sp, #64]
  293050:	6851      	ldr	r1, [r2, #4]
  293052:	f7eb efc4 	blx	27efdc <_stack+0x1fefdc>
  293056:	9b03      	ldr	r3, [sp, #12]
  293058:	466a      	mov	r2, sp
  29305a:	32fc      	adds	r2, #252
  29305c:	689b      	ldr	r3, [r3, #8]
  29305e:	920a      	str	r2, [sp, #40]
  293060:	4680      	mov	r8, r0
  293062:	9304      	str	r3, [sp, #16]
  293064:	9b03      	ldr	r3, [sp, #12]
  293066:	1c29      	adds	r1, r5, #0
  293068:	6818      	ldr	r0, [r3, #0]
  29306a:	f7eb efb8 	blx	27efdc <_stack+0x1fefdc>
  29306e:	9a0a      	ldr	r2, [sp, #40]
  293070:	4643      	mov	r3, r8
  293072:	1c06      	adds	r6, r0, #0
  293074:	6053      	str	r3, [r2, #4]
  293076:	9b04      	ldr	r3, [sp, #16]
  293078:	9910      	ldr	r1, [sp, #64]
  29307a:	903f      	str	r0, [sp, #252]
  29307c:	6093      	str	r3, [r2, #8]
  29307e:	9a03      	ldr	r2, [sp, #12]
  293080:	6850      	ldr	r0, [r2, #4]
  293082:	f7eb ec10 	blx	27e8a4 <_stack+0x1fe8a4>
  293086:	9a03      	ldr	r2, [sp, #12]
  293088:	466b      	mov	r3, sp
  29308a:	33f0      	adds	r3, #240
  29308c:	9309      	str	r3, [sp, #36]
  29308e:	1c07      	adds	r7, r0, #0
  293090:	1c29      	adds	r1, r5, #0
  293092:	6810      	ldr	r0, [r2, #0]
  293094:	f7eb ec06 	blx	27e8a4 <_stack+0x1fe8a4>
  293098:	9b09      	ldr	r3, [sp, #36]
  29309a:	9a04      	ldr	r2, [sp, #16]
  29309c:	903c      	str	r0, [sp, #240]
  29309e:	605f      	str	r7, [r3, #4]
  2930a0:	609a      	str	r2, [r3, #8]
  2930a2:	466b      	mov	r3, sp
  2930a4:	33e4      	adds	r3, #228
  2930a6:	609a      	str	r2, [r3, #8]
  2930a8:	466a      	mov	r2, sp
  2930aa:	32d8      	adds	r2, #216
  2930ac:	605f      	str	r7, [r3, #4]
  2930ae:	9308      	str	r3, [sp, #32]
  2930b0:	4643      	mov	r3, r8
  2930b2:	9639      	str	r6, [sp, #228]
  2930b4:	920f      	str	r2, [sp, #60]
  2930b6:	9036      	str	r0, [sp, #216]
  2930b8:	6053      	str	r3, [r2, #4]
  2930ba:	9b04      	ldr	r3, [sp, #16]
  2930bc:	1c28      	adds	r0, r5, #0
  2930be:	6093      	str	r3, [r2, #8]
  2930c0:	9a03      	ldr	r2, [sp, #12]
  2930c2:	6851      	ldr	r1, [r2, #4]
  2930c4:	f7eb ef8a 	blx	27efdc <_stack+0x1fefdc>
  2930c8:	9a03      	ldr	r2, [sp, #12]
  2930ca:	466b      	mov	r3, sp
  2930cc:	33cc      	adds	r3, #204
  2930ce:	930e      	str	r3, [sp, #56]
  2930d0:	6811      	ldr	r1, [r2, #0]
  2930d2:	1c07      	adds	r7, r0, #0
  2930d4:	9810      	ldr	r0, [sp, #64]
  2930d6:	f7eb ef82 	blx	27efdc <_stack+0x1fefdc>
  2930da:	9b0e      	ldr	r3, [sp, #56]
  2930dc:	9a04      	ldr	r2, [sp, #16]
  2930de:	1c06      	adds	r6, r0, #0
  2930e0:	605f      	str	r7, [r3, #4]
  2930e2:	609a      	str	r2, [r3, #8]
  2930e4:	9b03      	ldr	r3, [sp, #12]
  2930e6:	1c29      	adds	r1, r5, #0
  2930e8:	9033      	str	r0, [sp, #204]
  2930ea:	6858      	ldr	r0, [r3, #4]
  2930ec:	f7eb ebda 	blx	27e8a4 <_stack+0x1fe8a4>
  2930f0:	9b03      	ldr	r3, [sp, #12]
  2930f2:	466a      	mov	r2, sp
  2930f4:	32c0      	adds	r2, #192
  2930f6:	920d      	str	r2, [sp, #52]
  2930f8:	1c05      	adds	r5, r0, #0
  2930fa:	9910      	ldr	r1, [sp, #64]
  2930fc:	6818      	ldr	r0, [r3, #0]
  2930fe:	f7eb ebd2 	blx	27e8a4 <_stack+0x1fe8a4>
  293102:	9a0d      	ldr	r2, [sp, #52]
  293104:	9b04      	ldr	r3, [sp, #16]
  293106:	962d      	str	r6, [sp, #180]
  293108:	6055      	str	r5, [r2, #4]
  29310a:	6093      	str	r3, [r2, #8]
  29310c:	466a      	mov	r2, sp
  29310e:	32b4      	adds	r2, #180
  293110:	6055      	str	r5, [r2, #4]
  293112:	6093      	str	r3, [r2, #8]
  293114:	920c      	str	r2, [sp, #48]
  293116:	9a04      	ldr	r2, [sp, #16]
  293118:	466b      	mov	r3, sp
  29311a:	33a8      	adds	r3, #168
  29311c:	605f      	str	r7, [r3, #4]
  29311e:	609a      	str	r2, [r3, #8]
  293120:	930b      	str	r3, [sp, #44]
  293122:	aa1e      	add	r2, sp, #120
  293124:	2300      	movs	r3, #0
  293126:	9307      	str	r3, [sp, #28]
  293128:	4690      	mov	r8, r2
  29312a:	ab1b      	add	r3, sp, #108
  29312c:	aa18      	add	r2, sp, #96
  29312e:	469a      	mov	sl, r3
  293130:	4691      	mov	r9, r2
  293132:	ab15      	add	r3, sp, #84
  293134:	3a18      	subs	r2, #24
  293136:	9030      	str	r0, [sp, #192]
  293138:	902a      	str	r0, [sp, #168]
  29313a:	ae27      	add	r6, sp, #156
  29313c:	ad24      	add	r5, sp, #144
  29313e:	af21      	add	r7, sp, #132
  293140:	469b      	mov	fp, r3
  293142:	9205      	str	r2, [sp, #20]
  293144:	e002      	b.n	29314c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE+0x134>
  293146:	9b03      	ldr	r3, [sp, #12]
  293148:	689b      	ldr	r3, [r3, #8]
  29314a:	9304      	str	r3, [sp, #16]
  29314c:	9911      	ldr	r1, [sp, #68]
  29314e:	9807      	ldr	r0, [sp, #28]
  293150:	f7eb ef44 	blx	27efdc <_stack+0x1fefdc>
  293154:	9007      	str	r0, [sp, #28]
  293156:	f7eb eee2 	blx	27ef1c <_stack+0x1fef1c>
  29315a:	9002      	str	r0, [sp, #8]
  29315c:	9807      	ldr	r0, [sp, #28]
  29315e:	f7eb ed4c 	blx	27ebf8 <_stack+0x1febf8>
  293162:	9910      	ldr	r1, [sp, #64]
  293164:	9006      	str	r0, [sp, #24]
  293166:	9802      	ldr	r0, [sp, #8]
  293168:	f7ec e810 	blx	27f18c <_stack+0x1ff18c>
  29316c:	9910      	ldr	r1, [sp, #64]
  29316e:	9002      	str	r0, [sp, #8]
  293170:	9806      	ldr	r0, [sp, #24]
  293172:	f7ec e80c 	blx	27f18c <_stack+0x1ff18c>
  293176:	9b03      	ldr	r3, [sp, #12]
  293178:	9006      	str	r0, [sp, #24]
  29317a:	6859      	ldr	r1, [r3, #4]
  29317c:	f7eb ef2e 	blx	27efdc <_stack+0x1fefdc>
  293180:	9b03      	ldr	r3, [sp, #12]
  293182:	4642      	mov	r2, r8
  293184:	6050      	str	r0, [r2, #4]
  293186:	9902      	ldr	r1, [sp, #8]
  293188:	6818      	ldr	r0, [r3, #0]
  29318a:	f7eb ef28 	blx	27efdc <_stack+0x1fefdc>
  29318e:	4642      	mov	r2, r8
  293190:	6852      	ldr	r2, [r2, #4]
  293192:	9b04      	ldr	r3, [sp, #16]
  293194:	9906      	ldr	r1, [sp, #24]
  293196:	6072      	str	r2, [r6, #4]
  293198:	9a03      	ldr	r2, [sp, #12]
  29319a:	6038      	str	r0, [r7, #0]
  29319c:	6030      	str	r0, [r6, #0]
  29319e:	60b3      	str	r3, [r6, #8]
  2931a0:	6850      	ldr	r0, [r2, #4]
  2931a2:	f7eb eb80 	blx	27e8a4 <_stack+0x1fe8a4>
  2931a6:	9b03      	ldr	r3, [sp, #12]
  2931a8:	9902      	ldr	r1, [sp, #8]
  2931aa:	6078      	str	r0, [r7, #4]
  2931ac:	6818      	ldr	r0, [r3, #0]
  2931ae:	f7eb eb7a 	blx	27e8a4 <_stack+0x1fe8a4>
  2931b2:	687a      	ldr	r2, [r7, #4]
  2931b4:	9b04      	ldr	r3, [sp, #16]
  2931b6:	6028      	str	r0, [r5, #0]
  2931b8:	606a      	str	r2, [r5, #4]
  2931ba:	4642      	mov	r2, r8
  2931bc:	60ab      	str	r3, [r5, #8]
  2931be:	6093      	str	r3, [r2, #8]
  2931c0:	60bb      	str	r3, [r7, #8]
  2931c2:	9b03      	ldr	r3, [sp, #12]
  2931c4:	6010      	str	r0, [r2, #0]
  2931c6:	9802      	ldr	r0, [sp, #8]
  2931c8:	6859      	ldr	r1, [r3, #4]
  2931ca:	f7eb ef08 	blx	27efdc <_stack+0x1fefdc>
  2931ce:	9a03      	ldr	r2, [sp, #12]
  2931d0:	9001      	str	r0, [sp, #4]
  2931d2:	9806      	ldr	r0, [sp, #24]
  2931d4:	6811      	ldr	r1, [r2, #0]
  2931d6:	f7eb ef02 	blx	27efdc <_stack+0x1fefdc>
  2931da:	465b      	mov	r3, fp
  2931dc:	6018      	str	r0, [r3, #0]
  2931de:	9b01      	ldr	r3, [sp, #4]
  2931e0:	4652      	mov	r2, sl
  2931e2:	6010      	str	r0, [r2, #0]
  2931e4:	6053      	str	r3, [r2, #4]
  2931e6:	9b04      	ldr	r3, [sp, #16]
  2931e8:	9902      	ldr	r1, [sp, #8]
  2931ea:	6093      	str	r3, [r2, #8]
  2931ec:	9a03      	ldr	r2, [sp, #12]
  2931ee:	6850      	ldr	r0, [r2, #4]
  2931f0:	f7eb eb58 	blx	27e8a4 <_stack+0x1fe8a4>
  2931f4:	9a03      	ldr	r2, [sp, #12]
  2931f6:	465b      	mov	r3, fp
  2931f8:	6058      	str	r0, [r3, #4]
  2931fa:	9906      	ldr	r1, [sp, #24]
  2931fc:	6810      	ldr	r0, [r2, #0]
  2931fe:	f7eb eb52 	blx	27e8a4 <_stack+0x1fe8a4>
  293202:	465a      	mov	r2, fp
  293204:	6852      	ldr	r2, [r2, #4]
  293206:	464b      	mov	r3, r9
  293208:	6018      	str	r0, [r3, #0]
  29320a:	605a      	str	r2, [r3, #4]
  29320c:	9a04      	ldr	r2, [sp, #16]
  29320e:	1c31      	adds	r1, r6, #0
  293210:	609a      	str	r2, [r3, #8]
  293212:	465b      	mov	r3, fp
  293214:	609a      	str	r2, [r3, #8]
  293216:	9a05      	ldr	r2, [sp, #20]
  293218:	9b01      	ldr	r3, [sp, #4]
  29321a:	6010      	str	r0, [r2, #0]
  29321c:	6053      	str	r3, [r2, #4]
  29321e:	9b04      	ldr	r3, [sp, #16]
  293220:	980a      	ldr	r0, [sp, #40]
  293222:	6093      	str	r3, [r2, #8]
  293224:	7862      	ldrb	r2, [r4, #1]
  293226:	7823      	ldrb	r3, [r4, #0]
  293228:	0212      	lsls	r2, r2, #8
  29322a:	431a      	orrs	r2, r3
  29322c:	78a3      	ldrb	r3, [r4, #2]
  29322e:	041b      	lsls	r3, r3, #16
  293230:	431a      	orrs	r2, r3
  293232:	78e3      	ldrb	r3, [r4, #3]
  293234:	061b      	lsls	r3, r3, #24
  293236:	431a      	orrs	r2, r3
  293238:	f7ff fa90 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  29323c:	7862      	ldrb	r2, [r4, #1]
  29323e:	7823      	ldrb	r3, [r4, #0]
  293240:	9809      	ldr	r0, [sp, #36]
  293242:	0212      	lsls	r2, r2, #8
  293244:	431a      	orrs	r2, r3
  293246:	78a3      	ldrb	r3, [r4, #2]
  293248:	1c29      	adds	r1, r5, #0
  29324a:	041b      	lsls	r3, r3, #16
  29324c:	431a      	orrs	r2, r3
  29324e:	78e3      	ldrb	r3, [r4, #3]
  293250:	061b      	lsls	r3, r3, #24
  293252:	431a      	orrs	r2, r3
  293254:	f7ff fa82 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  293258:	7862      	ldrb	r2, [r4, #1]
  29325a:	7823      	ldrb	r3, [r4, #0]
  29325c:	9808      	ldr	r0, [sp, #32]
  29325e:	0212      	lsls	r2, r2, #8
  293260:	431a      	orrs	r2, r3
  293262:	78a3      	ldrb	r3, [r4, #2]
  293264:	1c39      	adds	r1, r7, #0
  293266:	041b      	lsls	r3, r3, #16
  293268:	431a      	orrs	r2, r3
  29326a:	78e3      	ldrb	r3, [r4, #3]
  29326c:	061b      	lsls	r3, r3, #24
  29326e:	431a      	orrs	r2, r3
  293270:	f7ff fa74 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  293274:	7862      	ldrb	r2, [r4, #1]
  293276:	7823      	ldrb	r3, [r4, #0]
  293278:	980f      	ldr	r0, [sp, #60]
  29327a:	0212      	lsls	r2, r2, #8
  29327c:	431a      	orrs	r2, r3
  29327e:	78a3      	ldrb	r3, [r4, #2]
  293280:	4641      	mov	r1, r8
  293282:	041b      	lsls	r3, r3, #16
  293284:	431a      	orrs	r2, r3
  293286:	78e3      	ldrb	r3, [r4, #3]
  293288:	061b      	lsls	r3, r3, #24
  29328a:	431a      	orrs	r2, r3
  29328c:	f7ff fa66 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  293290:	7862      	ldrb	r2, [r4, #1]
  293292:	7823      	ldrb	r3, [r4, #0]
  293294:	980e      	ldr	r0, [sp, #56]
  293296:	0212      	lsls	r2, r2, #8
  293298:	431a      	orrs	r2, r3
  29329a:	78a3      	ldrb	r3, [r4, #2]
  29329c:	4651      	mov	r1, sl
  29329e:	041b      	lsls	r3, r3, #16
  2932a0:	431a      	orrs	r2, r3
  2932a2:	78e3      	ldrb	r3, [r4, #3]
  2932a4:	061b      	lsls	r3, r3, #24
  2932a6:	431a      	orrs	r2, r3
  2932a8:	f7ff fa58 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2932ac:	7862      	ldrb	r2, [r4, #1]
  2932ae:	7823      	ldrb	r3, [r4, #0]
  2932b0:	980d      	ldr	r0, [sp, #52]
  2932b2:	0212      	lsls	r2, r2, #8
  2932b4:	431a      	orrs	r2, r3
  2932b6:	78a3      	ldrb	r3, [r4, #2]
  2932b8:	4649      	mov	r1, r9
  2932ba:	041b      	lsls	r3, r3, #16
  2932bc:	431a      	orrs	r2, r3
  2932be:	78e3      	ldrb	r3, [r4, #3]
  2932c0:	061b      	lsls	r3, r3, #24
  2932c2:	431a      	orrs	r2, r3
  2932c4:	f7ff fa4a 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2932c8:	7862      	ldrb	r2, [r4, #1]
  2932ca:	7823      	ldrb	r3, [r4, #0]
  2932cc:	980c      	ldr	r0, [sp, #48]
  2932ce:	0212      	lsls	r2, r2, #8
  2932d0:	431a      	orrs	r2, r3
  2932d2:	78a3      	ldrb	r3, [r4, #2]
  2932d4:	4659      	mov	r1, fp
  2932d6:	041b      	lsls	r3, r3, #16
  2932d8:	431a      	orrs	r2, r3
  2932da:	78e3      	ldrb	r3, [r4, #3]
  2932dc:	061b      	lsls	r3, r3, #24
  2932de:	431a      	orrs	r2, r3
  2932e0:	f7ff fa3c 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2932e4:	7862      	ldrb	r2, [r4, #1]
  2932e6:	7823      	ldrb	r3, [r4, #0]
  2932e8:	980b      	ldr	r0, [sp, #44]
  2932ea:	0212      	lsls	r2, r2, #8
  2932ec:	431a      	orrs	r2, r3
  2932ee:	78a3      	ldrb	r3, [r4, #2]
  2932f0:	9905      	ldr	r1, [sp, #20]
  2932f2:	041b      	lsls	r3, r3, #16
  2932f4:	431a      	orrs	r2, r3
  2932f6:	78e3      	ldrb	r3, [r4, #3]
  2932f8:	061b      	lsls	r3, r3, #24
  2932fa:	431a      	orrs	r2, r3
  2932fc:	f7ff fa2e 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  293300:	9a0a      	ldr	r2, [sp, #40]
  293302:	6833      	ldr	r3, [r6, #0]
  293304:	492f      	ldr	r1, [pc, #188]	(2933c4 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE+0x3ac>)
  293306:	6013      	str	r3, [r2, #0]
  293308:	6873      	ldr	r3, [r6, #4]
  29330a:	6053      	str	r3, [r2, #4]
  29330c:	68b3      	ldr	r3, [r6, #8]
  29330e:	6093      	str	r3, [r2, #8]
  293310:	9a09      	ldr	r2, [sp, #36]
  293312:	682b      	ldr	r3, [r5, #0]
  293314:	6013      	str	r3, [r2, #0]
  293316:	686b      	ldr	r3, [r5, #4]
  293318:	6053      	str	r3, [r2, #4]
  29331a:	68ab      	ldr	r3, [r5, #8]
  29331c:	6093      	str	r3, [r2, #8]
  29331e:	9a08      	ldr	r2, [sp, #32]
  293320:	683b      	ldr	r3, [r7, #0]
  293322:	6013      	str	r3, [r2, #0]
  293324:	687b      	ldr	r3, [r7, #4]
  293326:	6053      	str	r3, [r2, #4]
  293328:	68bb      	ldr	r3, [r7, #8]
  29332a:	6093      	str	r3, [r2, #8]
  29332c:	4642      	mov	r2, r8
  29332e:	6813      	ldr	r3, [r2, #0]
  293330:	9a0f      	ldr	r2, [sp, #60]
  293332:	6013      	str	r3, [r2, #0]
  293334:	4642      	mov	r2, r8
  293336:	6853      	ldr	r3, [r2, #4]
  293338:	9a0f      	ldr	r2, [sp, #60]
  29333a:	6053      	str	r3, [r2, #4]
  29333c:	4642      	mov	r2, r8
  29333e:	6893      	ldr	r3, [r2, #8]
  293340:	9a0f      	ldr	r2, [sp, #60]
  293342:	6093      	str	r3, [r2, #8]
  293344:	4652      	mov	r2, sl
  293346:	6813      	ldr	r3, [r2, #0]
  293348:	9a0e      	ldr	r2, [sp, #56]
  29334a:	6013      	str	r3, [r2, #0]
  29334c:	4652      	mov	r2, sl
  29334e:	6853      	ldr	r3, [r2, #4]
  293350:	9a0e      	ldr	r2, [sp, #56]
  293352:	6053      	str	r3, [r2, #4]
  293354:	4652      	mov	r2, sl
  293356:	6893      	ldr	r3, [r2, #8]
  293358:	9a0e      	ldr	r2, [sp, #56]
  29335a:	9807      	ldr	r0, [sp, #28]
  29335c:	6093      	str	r3, [r2, #8]
  29335e:	464a      	mov	r2, r9
  293360:	6813      	ldr	r3, [r2, #0]
  293362:	9a0d      	ldr	r2, [sp, #52]
  293364:	6013      	str	r3, [r2, #0]
  293366:	464a      	mov	r2, r9
  293368:	6853      	ldr	r3, [r2, #4]
  29336a:	9a0d      	ldr	r2, [sp, #52]
  29336c:	6053      	str	r3, [r2, #4]
  29336e:	464a      	mov	r2, r9
  293370:	6893      	ldr	r3, [r2, #8]
  293372:	9a0d      	ldr	r2, [sp, #52]
  293374:	6093      	str	r3, [r2, #8]
  293376:	465a      	mov	r2, fp
  293378:	6813      	ldr	r3, [r2, #0]
  29337a:	9a0c      	ldr	r2, [sp, #48]
  29337c:	6013      	str	r3, [r2, #0]
  29337e:	465a      	mov	r2, fp
  293380:	6853      	ldr	r3, [r2, #4]
  293382:	9a0c      	ldr	r2, [sp, #48]
  293384:	6053      	str	r3, [r2, #4]
  293386:	465a      	mov	r2, fp
  293388:	6893      	ldr	r3, [r2, #8]
  29338a:	9a0c      	ldr	r2, [sp, #48]
  29338c:	6093      	str	r3, [r2, #8]
  29338e:	9a05      	ldr	r2, [sp, #20]
  293390:	6813      	ldr	r3, [r2, #0]
  293392:	9a0b      	ldr	r2, [sp, #44]
  293394:	6013      	str	r3, [r2, #0]
  293396:	9a05      	ldr	r2, [sp, #20]
  293398:	6853      	ldr	r3, [r2, #4]
  29339a:	9a0b      	ldr	r2, [sp, #44]
  29339c:	6053      	str	r3, [r2, #4]
  29339e:	9a05      	ldr	r2, [sp, #20]
  2933a0:	6893      	ldr	r3, [r2, #8]
  2933a2:	9a0b      	ldr	r2, [sp, #44]
  2933a4:	6093      	str	r3, [r2, #8]
  2933a6:	f7eb ed12 	blx	27edcc <_stack+0x1fedcc>
  2933aa:	2800      	cmp	r0, #0
  2933ac:	d000      	beq.n	2933b0 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE+0x398>
  2933ae:	e6ca      	b.n	293146 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE+0x12e>
  2933b0:	b043      	add	sp, #268
  2933b2:	bc3c      	pop	{r2, r3, r4, r5}
  2933b4:	4690      	mov	r8, r2
  2933b6:	4699      	mov	r9, r3
  2933b8:	46a2      	mov	sl, r4
  2933ba:	46ab      	mov	fp, r5
  2933bc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2933be:	46c0      	nop			(mov r8, r8)
  2933c0:	40c90fdb 	.word	0x40c90fdb
  2933c4:	3f490fdb 	.word	0x3f490fdb
