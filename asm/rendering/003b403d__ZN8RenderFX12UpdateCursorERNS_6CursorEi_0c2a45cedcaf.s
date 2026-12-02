/* _ZN8RenderFX12UpdateCursorERNS_6CursorEi
 * RenderFX::UpdateCursor(RenderFX::Cursor&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51146
 * Address: 0x003b403d  Size: 0x958
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51146
 * Status: analysis listing
 */

003b403c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi>:
  3b403c:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b403e:	465f      	mov	r7, fp
  3b4040:	4656      	mov	r6, sl
  3b4042:	464d      	mov	r5, r9
  3b4044:	4644      	mov	r4, r8
  3b4046:	b4f0      	push	{r4, r5, r6, r7}
  3b4048:	4c75      	ldr	r4, [pc, #468]	(3b4220 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1e4>)
  3b404a:	4d76      	ldr	r5, [pc, #472]	(3b4224 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1e8>)
  3b404c:	1c17      	adds	r7, r2, #0
  3b404e:	44a5      	add	sp, r4
  3b4050:	1c04      	adds	r4, r0, #0
  3b4052:	4875      	ldr	r0, [pc, #468]	(3b4228 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1ec>)
  3b4054:	447d      	add	r5, pc
  3b4056:	9101      	str	r1, [sp, #4]
  3b4058:	582b      	ldr	r3, [r5, r0]
  3b405a:	4681      	mov	r9, r0
  3b405c:	681b      	ldr	r3, [r3, #0]
  3b405e:	93b1      	str	r3, [sp, #708]
  3b4060:	2a03      	cmp	r2, #3
  3b4062:	d900      	bls.n	3b4066 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2a>
  3b4064:	e095      	b.n	3b4192 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x156>
  3b4066:	0091      	lsls	r1, r2, #2
  3b4068:	188b      	adds	r3, r1, r2
  3b406a:	00db      	lsls	r3, r3, #3
  3b406c:	191b      	adds	r3, r3, r4
  3b406e:	6dda      	ldr	r2, [r3, #92]
  3b4070:	4698      	mov	r8, r3
  3b4072:	4646      	mov	r6, r8
  3b4074:	9209      	str	r2, [sp, #36]
  3b4076:	6db6      	ldr	r6, [r6, #88]
  3b4078:	4640      	mov	r0, r8
  3b407a:	2358      	movs	r3, #88
  3b407c:	9608      	str	r6, [sp, #32]
  3b407e:	6e40      	ldr	r0, [r0, #100]
  3b4080:	469c      	mov	ip, r3
  3b4082:	468b      	mov	fp, r1
  3b4084:	9901      	ldr	r1, [sp, #4]
  3b4086:	44c4      	add	ip, r8
  3b4088:	9007      	str	r0, [sp, #28]
  3b408a:	4662      	mov	r2, ip
  3b408c:	c949      	ldmia	r1!, {r0, r3, r6}
  3b408e:	c249      	stmia	r2!, {r0, r3, r6}
  3b4090:	680b      	ldr	r3, [r1, #0]
  3b4092:	6013      	str	r3, [r2, #0]
  3b4094:	9901      	ldr	r1, [sp, #4]
  3b4096:	ab1b      	add	r3, sp, #108
  3b4098:	469a      	mov	sl, r3
  3b409a:	684a      	ldr	r2, [r1, #4]
  3b409c:	6809      	ldr	r1, [r1, #0]
  3b409e:	605a      	str	r2, [r3, #4]
  3b40a0:	6be3      	ldr	r3, [r4, #60]
  3b40a2:	911b      	str	r1, [sp, #108]
  3b40a4:	64da      	str	r2, [r3, #76]
  3b40a6:	6499      	str	r1, [r3, #72]
  3b40a8:	6be3      	ldr	r3, [r4, #60]
  3b40aa:	4651      	mov	r1, sl
  3b40ac:	651f      	str	r7, [r3, #80]
  3b40ae:	6be0      	ldr	r0, [r4, #60]
  3b40b0:	f7d8 fcd0 	bl	38ca54 <_ZN7gameswf4root17screen_to_logicalERNS_5pointE>
  3b40b4:	4650      	mov	r0, sl
  3b40b6:	9e1b      	ldr	r6, [sp, #108]
  3b40b8:	6840      	ldr	r0, [r0, #4]
  3b40ba:	4641      	mov	r1, r8
  3b40bc:	9605      	str	r6, [sp, #20]
  3b40be:	9006      	str	r0, [sp, #24]
  3b40c0:	6f0b      	ldr	r3, [r1, #112]
  3b40c2:	2b00      	cmp	r3, #0
  3b40c4:	d05c      	beq.n	3b4180 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x144>
  3b40c6:	2300      	movs	r3, #0
  3b40c8:	9316      	str	r3, [sp, #88]
  3b40ca:	9317      	str	r3, [sp, #92]
  3b40cc:	9318      	str	r3, [sp, #96]
  3b40ce:	931a      	str	r3, [sp, #104]
  3b40d0:	23fe      	movs	r3, #254
  3b40d2:	aa15      	add	r2, sp, #84
  3b40d4:	059b      	lsls	r3, r3, #22
  3b40d6:	9315      	str	r3, [sp, #84]
  3b40d8:	6113      	str	r3, [r2, #16]
  3b40da:	4954      	ldr	r1, [pc, #336]	(3b422c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1f0>)
  3b40dc:	9805      	ldr	r0, [sp, #20]
  3b40de:	4692      	mov	sl, r2
  3b40e0:	f6cb e854 	blx	27f18c <_stack+0x1ff18c>
  3b40e4:	4951      	ldr	r1, [pc, #324]	(3b422c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1f0>)
  3b40e6:	1c06      	adds	r6, r0, #0
  3b40e8:	9806      	ldr	r0, [sp, #24]
  3b40ea:	f6cb e850 	blx	27f18c <_stack+0x1ff18c>
  3b40ee:	4653      	mov	r3, sl
  3b40f0:	9003      	str	r0, [sp, #12]
  3b40f2:	6859      	ldr	r1, [r3, #4]
  3b40f4:	f6cb e84a 	blx	27f18c <_stack+0x1ff18c>
  3b40f8:	1c01      	adds	r1, r0, #0
  3b40fa:	1c30      	adds	r0, r6, #0
  3b40fc:	f6ca ef6e 	blx	27efdc <_stack+0x1fefdc>
  3b4100:	4652      	mov	r2, sl
  3b4102:	6891      	ldr	r1, [r2, #8]
  3b4104:	f6ca ef6a 	blx	27efdc <_stack+0x1fefdc>
  3b4108:	4949      	ldr	r1, [pc, #292]	(3b4230 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1f4>)
  3b410a:	4680      	mov	r8, r0
  3b410c:	f6ca ec36 	blx	27e97c <_stack+0x1fe97c>
  3b4110:	2800      	cmp	r0, #0
  3b4112:	d100      	bne.n	3b4116 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0xda>
  3b4114:	e07d      	b.n	3b4212 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1d6>
  3b4116:	4640      	mov	r0, r8
  3b4118:	4946      	ldr	r1, [pc, #280]	(3b4234 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1f8>)
  3b411a:	f6ca ee58 	blx	27edcc <_stack+0x1fedcc>
  3b411e:	2800      	cmp	r0, #0
  3b4120:	d100      	bne.n	3b4124 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0xe8>
  3b4122:	e076      	b.n	3b4212 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1d6>
  3b4124:	4641      	mov	r1, r8
  3b4126:	4650      	mov	r0, sl
  3b4128:	4652      	mov	r2, sl
  3b412a:	6081      	str	r1, [r0, #8]
  3b412c:	68d1      	ldr	r1, [r2, #12]
  3b412e:	1c30      	adds	r0, r6, #0
  3b4130:	f6cb e82c 	blx	27f18c <_stack+0x1ff18c>
  3b4134:	1c01      	adds	r1, r0, #0
  3b4136:	9803      	ldr	r0, [sp, #12]
  3b4138:	f6ca ef50 	blx	27efdc <_stack+0x1fefdc>
  3b413c:	4653      	mov	r3, sl
  3b413e:	6959      	ldr	r1, [r3, #20]
  3b4140:	f6ca ef4c 	blx	27efdc <_stack+0x1fefdc>
  3b4144:	493a      	ldr	r1, [pc, #232]	(3b4230 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1f4>)
  3b4146:	4680      	mov	r8, r0
  3b4148:	f6ca ec18 	blx	27e97c <_stack+0x1fe97c>
  3b414c:	2800      	cmp	r0, #0
  3b414e:	d05d      	beq.n	3b420c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1d0>
  3b4150:	4640      	mov	r0, r8
  3b4152:	4938      	ldr	r1, [pc, #224]	(3b4234 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1f8>)
  3b4154:	f6ca ee3a 	blx	27edcc <_stack+0x1fedcc>
  3b4158:	2800      	cmp	r0, #0
  3b415a:	d057      	beq.n	3b420c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1d0>
  3b415c:	4650      	mov	r0, sl
  3b415e:	4641      	mov	r1, r8
  3b4160:	6141      	str	r1, [r0, #20]
  3b4162:	9a01      	ldr	r2, [sp, #4]
  3b4164:	21fe      	movs	r1, #254
  3b4166:	0589      	lsls	r1, r1, #22
  3b4168:	6893      	ldr	r3, [r2, #8]
  3b416a:	465e      	mov	r6, fp
  3b416c:	1c0a      	adds	r2, r1, #0
  3b416e:	f7f0 ff9d 	bl	3a50ac <_ZN7gameswf6matrix18set_scale_rotationEfff>
  3b4172:	19f3      	adds	r3, r6, r7
  3b4174:	00db      	lsls	r3, r3, #3
  3b4176:	18e3      	adds	r3, r4, r3
  3b4178:	6f18      	ldr	r0, [r3, #112]
  3b417a:	4651      	mov	r1, sl
  3b417c:	f7c3 ff50 	bl	378020 <_ZN7gameswf9character10set_matrixERKNS_6matrixE>
  3b4180:	4658      	mov	r0, fp
  3b4182:	19c3      	adds	r3, r0, r7
  3b4184:	00db      	lsls	r3, r3, #3
  3b4186:	18e3      	adds	r3, r4, r3
  3b4188:	1c1a      	adds	r2, r3, #0
  3b418a:	3278      	adds	r2, #120
  3b418c:	7912      	ldrb	r2, [r2, #4]
  3b418e:	2a00      	cmp	r2, #0
  3b4190:	d110      	bne.n	3b41b4 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x178>
  3b4192:	464a      	mov	r2, r9
  3b4194:	58ab      	ldr	r3, [r5, r2]
  3b4196:	9ab1      	ldr	r2, [sp, #708]
  3b4198:	681b      	ldr	r3, [r3, #0]
  3b419a:	429a      	cmp	r2, r3
  3b419c:	d001      	beq.n	3b41a2 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x166>
  3b419e:	f000 fbe2 	bl	3b4966 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x92a>
  3b41a2:	23b3      	movs	r3, #179
  3b41a4:	009b      	lsls	r3, r3, #2
  3b41a6:	449d      	add	sp, r3
  3b41a8:	bc3c      	pop	{r2, r3, r4, r5}
  3b41aa:	4690      	mov	r8, r2
  3b41ac:	4699      	mov	r9, r3
  3b41ae:	46a2      	mov	sl, r4
  3b41b0:	46ab      	mov	fp, r5
  3b41b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b41b4:	6c22      	ldr	r2, [r4, #64]
  3b41b6:	2a00      	cmp	r2, #0
  3b41b8:	d0eb      	beq.n	3b4192 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x156>
  3b41ba:	22f8      	movs	r2, #248
  3b41bc:	58a2      	ldr	r2, [r4, r2]
  3b41be:	0691      	lsls	r1, r2, #26
  3b41c0:	d42a      	bmi.n	3b4218 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1dc>
  3b41c2:	6be2      	ldr	r2, [r4, #60]
  3b41c4:	9805      	ldr	r0, [sp, #20]
  3b41c6:	4692      	mov	sl, r2
  3b41c8:	f6ca ebe4 	blx	27e994 <_stack+0x1fe994>
  3b41cc:	4680      	mov	r8, r0
  3b41ce:	9806      	ldr	r0, [sp, #24]
  3b41d0:	f6ca ebe0 	blx	27e994 <_stack+0x1fe994>
  3b41d4:	2300      	movs	r3, #0
  3b41d6:	1c02      	adds	r2, r0, #0
  3b41d8:	4641      	mov	r1, r8
  3b41da:	4650      	mov	r0, sl
  3b41dc:	f7d8 fd70 	bl	38ccc0 <_ZN7gameswf4root18notify_mouse_stateEiii>
  3b41e0:	9e01      	ldr	r6, [sp, #4]
  3b41e2:	68f3      	ldr	r3, [r6, #12]
  3b41e4:	2b00      	cmp	r3, #0
  3b41e6:	d127      	bne.n	3b4238 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1fc>
  3b41e8:	9b07      	ldr	r3, [sp, #28]
  3b41ea:	2b00      	cmp	r3, #0
  3b41ec:	d000      	beq.n	3b41f0 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1b4>
  3b41ee:	e22d      	b.n	3b464c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x610>
  3b41f0:	2100      	movs	r1, #0
  3b41f2:	910d      	str	r1, [sp, #52]
  3b41f4:	910a      	str	r1, [sp, #40]
  3b41f6:	23f8      	movs	r3, #248
  3b41f8:	58e3      	ldr	r3, [r4, r3]
  3b41fa:	2600      	movs	r6, #0
  3b41fc:	960b      	str	r6, [sp, #44]
  3b41fe:	075a      	lsls	r2, r3, #29
  3b4200:	d435      	bmi.n	3b426e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x232>
  3b4202:	6c23      	ldr	r3, [r4, #64]
  3b4204:	9304      	str	r3, [sp, #16]
  3b4206:	2b00      	cmp	r3, #0
  3b4208:	d136      	bne.n	3b4278 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x23c>
  3b420a:	e038      	b.n	3b427e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x242>
  3b420c:	2600      	movs	r6, #0
  3b420e:	46b0      	mov	r8, r6
  3b4210:	e7a4      	b.n	3b415c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x120>
  3b4212:	2300      	movs	r3, #0
  3b4214:	4698      	mov	r8, r3
  3b4216:	e785      	b.n	3b4124 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0xe8>
  3b4218:	6f5b      	ldr	r3, [r3, #116]
  3b421a:	2b00      	cmp	r3, #0
  3b421c:	d1b9      	bne.n	3b4192 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x156>
  3b421e:	e7d0      	b.n	3b41c2 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x186>
  3b4220:	fffffd34 	.word	0xfffffd34
  3b4224:	002bfb30 	.word	0x002bfb30
  3b4228:	00002ec8 	.word	0x00002ec8
  3b422c:	41a00000 	.word	0x41a00000
  3b4230:	ff7fffff 	.word	0xff7fffff
  3b4234:	7f7fffff 	.word	0x7f7fffff
  3b4238:	9e07      	ldr	r6, [sp, #28]
  3b423a:	9901      	ldr	r1, [sp, #4]
  3b423c:	4272      	negs	r2, r6
  3b423e:	4172      	adcs	r2, r6
  3b4240:	920a      	str	r2, [sp, #40]
  3b4242:	6808      	ldr	r0, [r1, #0]
  3b4244:	9908      	ldr	r1, [sp, #32]
  3b4246:	f6ca e99c 	blx	27e580 <_stack+0x1fe580>
  3b424a:	2800      	cmp	r0, #0
  3b424c:	d007      	beq.n	3b425e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x222>
  3b424e:	9a01      	ldr	r2, [sp, #4]
  3b4250:	9909      	ldr	r1, [sp, #36]
  3b4252:	6850      	ldr	r0, [r2, #4]
  3b4254:	f6ca e994 	blx	27e580 <_stack+0x1fe580>
  3b4258:	2800      	cmp	r0, #0
  3b425a:	d000      	beq.n	3b425e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x222>
  3b425c:	e21e      	b.n	3b469c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x660>
  3b425e:	23f8      	movs	r3, #248
  3b4260:	58e3      	ldr	r3, [r4, r3]
  3b4262:	2000      	movs	r0, #0
  3b4264:	2101      	movs	r1, #1
  3b4266:	900d      	str	r0, [sp, #52]
  3b4268:	910b      	str	r1, [sp, #44]
  3b426a:	075a      	lsls	r2, r3, #29
  3b426c:	d5c9      	bpl.n	3b4202 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1c6>
  3b426e:	6be3      	ldr	r3, [r4, #60]
  3b4270:	691b      	ldr	r3, [r3, #16]
  3b4272:	9304      	str	r3, [sp, #16]
  3b4274:	2b00      	cmp	r3, #0
  3b4276:	d002      	beq.n	3b427e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x242>
  3b4278:	1c18      	adds	r0, r3, #0
  3b427a:	f7c6 ffd5 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b427e:	9805      	ldr	r0, [sp, #20]
  3b4280:	49d0      	ldr	r1, [pc, #832]	(3b45c4 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x588>)
  3b4282:	f6ca ef84 	blx	27f18c <_stack+0x1ff18c>
  3b4286:	49cf      	ldr	r1, [pc, #828]	(3b45c4 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x588>)
  3b4288:	9009      	str	r0, [sp, #36]
  3b428a:	9806      	ldr	r0, [sp, #24]
  3b428c:	f6ca ef7e 	blx	27f18c <_stack+0x1ff18c>
  3b4290:	9e04      	ldr	r6, [sp, #16]
  3b4292:	9008      	str	r0, [sp, #32]
  3b4294:	9909      	ldr	r1, [sp, #36]
  3b4296:	6833      	ldr	r3, [r6, #0]
  3b4298:	1c30      	adds	r0, r6, #0
  3b429a:	9a08      	ldr	r2, [sp, #32]
  3b429c:	6e9b      	ldr	r3, [r3, #104]
  3b429e:	4798      	blx	r3
  3b42a0:	9003      	str	r0, [sp, #12]
  3b42a2:	2800      	cmp	r0, #0
  3b42a4:	d001      	beq.n	3b42aa <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x26e>
  3b42a6:	f7c6 ffbf 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b42aa:	4658      	mov	r0, fp
  3b42ac:	19c3      	adds	r3, r0, r7
  3b42ae:	00db      	lsls	r3, r3, #3
  3b42b0:	18e3      	adds	r3, r4, r3
  3b42b2:	6e9b      	ldr	r3, [r3, #104]
  3b42b4:	9307      	str	r3, [sp, #28]
  3b42b6:	2b00      	cmp	r3, #0
  3b42b8:	d002      	beq.n	3b42c0 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x284>
  3b42ba:	1c18      	adds	r0, r3, #0
  3b42bc:	f7c6 ffb4 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b42c0:	4659      	mov	r1, fp
  3b42c2:	19cb      	adds	r3, r1, r7
  3b42c4:	00db      	lsls	r3, r3, #3
  3b42c6:	18e3      	adds	r3, r4, r3
  3b42c8:	6f9b      	ldr	r3, [r3, #120]
  3b42ca:	2b00      	cmp	r3, #0
  3b42cc:	d100      	bne.n	3b42d0 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x294>
  3b42ce:	e1fa      	b.n	3b46c6 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x68a>
  3b42d0:	23f8      	movs	r3, #248
  3b42d2:	58e3      	ldr	r3, [r4, r3]
  3b42d4:	0619      	lsls	r1, r3, #24
  3b42d6:	d507      	bpl.n	3b42e8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2ac>
  3b42d8:	9a03      	ldr	r2, [sp, #12]
  3b42da:	2a00      	cmp	r2, #0
  3b42dc:	d004      	beq.n	3b42e8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2ac>
  3b42de:	1c11      	adds	r1, r2, #0
  3b42e0:	1c20      	adds	r0, r4, #0
  3b42e2:	1c3a      	adds	r2, r7, #0
  3b42e4:	f7ff fc1a 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b42e8:	9b0a      	ldr	r3, [sp, #40]
  3b42ea:	2b00      	cmp	r3, #0
  3b42ec:	d102      	bne.n	3b42f4 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2b8>
  3b42ee:	9e0d      	ldr	r6, [sp, #52]
  3b42f0:	2e00      	cmp	r6, #0
  3b42f2:	d00c      	beq.n	3b430e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2d2>
  3b42f4:	4659      	mov	r1, fp
  3b42f6:	19c8      	adds	r0, r1, r7
  3b42f8:	00c0      	lsls	r0, r0, #3
  3b42fa:	1823      	adds	r3, r4, r0
  3b42fc:	6e9a      	ldr	r2, [r3, #104]
  3b42fe:	6f5b      	ldr	r3, [r3, #116]
  3b4300:	429a      	cmp	r2, r3
  3b4302:	d004      	beq.n	3b430e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2d2>
  3b4304:	1820      	adds	r0, r4, r0
  3b4306:	3074      	adds	r0, #116
  3b4308:	2100      	movs	r1, #0
  3b430a:	f7d8 fe31 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b430e:	465a      	mov	r2, fp
  3b4310:	19d3      	adds	r3, r2, r7
  3b4312:	00db      	lsls	r3, r3, #3
  3b4314:	4698      	mov	r8, r3
  3b4316:	18e3      	adds	r3, r4, r3
  3b4318:	6f98      	ldr	r0, [r3, #120]
  3b431a:	2800      	cmp	r0, #0
  3b431c:	d009      	beq.n	3b4332 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2f6>
  3b431e:	f7fd f8d1 	bl	3b14c4 <_Z19CanHandleMouseEventPN7gameswf9characterE>
  3b4322:	2800      	cmp	r0, #0
  3b4324:	d105      	bne.n	3b4332 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2f6>
  3b4326:	4640      	mov	r0, r8
  3b4328:	3078      	adds	r0, #120
  3b432a:	1820      	adds	r0, r4, r0
  3b432c:	2100      	movs	r1, #0
  3b432e:	f7d8 fe1f 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b4332:	465e      	mov	r6, fp
  3b4334:	19f3      	adds	r3, r6, r7
  3b4336:	00db      	lsls	r3, r3, #3
  3b4338:	191b      	adds	r3, r3, r4
  3b433a:	4698      	mov	r8, r3
  3b433c:	9807      	ldr	r0, [sp, #28]
  3b433e:	6e9b      	ldr	r3, [r3, #104]
  3b4340:	4298      	cmp	r0, r3
  3b4342:	d100      	bne.n	3b4346 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x30a>
  3b4344:	e07d      	b.n	3b4442 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x406>
  3b4346:	4641      	mov	r1, r8
  3b4348:	6ec8      	ldr	r0, [r1, #108]
  3b434a:	2800      	cmp	r0, #0
  3b434c:	d03b      	beq.n	3b43c6 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x38a>
  3b434e:	f7fd f8b9 	bl	3b14c4 <_Z19CanHandleMouseEventPN7gameswf9characterE>
  3b4352:	2800      	cmp	r0, #0
  3b4354:	d037      	beq.n	3b43c6 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x38a>
  3b4356:	aa15      	add	r2, sp, #84
  3b4358:	4643      	mov	r3, r8
  3b435a:	6ed9      	ldr	r1, [r3, #108]
  3b435c:	1c10      	adds	r0, r2, #0
  3b435e:	9b06      	ldr	r3, [sp, #24]
  3b4360:	4692      	mov	sl, r2
  3b4362:	9a05      	ldr	r2, [sp, #20]
  3b4364:	f7fd fdfa 	bl	3b1f5c <_Z16GetLocalPositionPN7gameswf9characterEff>
  3b4368:	20ce      	movs	r0, #206
  3b436a:	4646      	mov	r6, r8
  3b436c:	0040      	lsls	r0, r0, #1
  3b436e:	6ef2      	ldr	r2, [r6, #108]
  3b4370:	4468      	add	r0, sp
  3b4372:	2300      	movs	r3, #0
  3b4374:	6103      	str	r3, [r0, #16]
  3b4376:	60c3      	str	r3, [r0, #12]
  3b4378:	6143      	str	r3, [r0, #20]
  3b437a:	2300      	movs	r3, #0
  3b437c:	6183      	str	r3, [r0, #24]
  3b437e:	2309      	movs	r3, #9
  3b4380:	6083      	str	r3, [r0, #8]
  3b4382:	9267      	str	r2, [sp, #412]
  3b4384:	2344      	movs	r3, #68
  3b4386:	56d1      	ldrsb	r1, [r2, r3]
  3b4388:	1c13      	adds	r3, r2, #0
  3b438a:	4680      	mov	r8, r0
  3b438c:	3345      	adds	r3, #69
  3b438e:	3101      	adds	r1, #1
  3b4390:	d100      	bne.n	3b4394 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x358>
  3b4392:	e21b      	b.n	3b47cc <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x790>
  3b4394:	4641      	mov	r1, r8
  3b4396:	604b      	str	r3, [r1, #4]
  3b4398:	2200      	movs	r2, #0
  3b439a:	2325      	movs	r3, #37
  3b439c:	54ca      	strb	r2, [r1, r3]
  3b439e:	2324      	movs	r3, #36
  3b43a0:	61ca      	str	r2, [r1, #28]
  3b43a2:	54ca      	strb	r2, [r1, r3]
  3b43a4:	9a01      	ldr	r2, [sp, #4]
  3b43a6:	620f      	str	r7, [r1, #32]
  3b43a8:	4656      	mov	r6, sl
  3b43aa:	68d3      	ldr	r3, [r2, #12]
  3b43ac:	618b      	str	r3, [r1, #24]
  3b43ae:	9b15      	ldr	r3, [sp, #84]
  3b43b0:	60cb      	str	r3, [r1, #12]
  3b43b2:	6873      	ldr	r3, [r6, #4]
  3b43b4:	610b      	str	r3, [r1, #16]
  3b43b6:	23fc      	movs	r3, #252
  3b43b8:	58e0      	ldr	r0, [r4, r3]
  3b43ba:	6803      	ldr	r3, [r0, #0]
  3b43bc:	689b      	ldr	r3, [r3, #8]
  3b43be:	4798      	blx	r3
  3b43c0:	2800      	cmp	r0, #0
  3b43c2:	d000      	beq.n	3b43c6 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x38a>
  3b43c4:	e172      	b.n	3b46ac <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x670>
  3b43c6:	9803      	ldr	r0, [sp, #12]
  3b43c8:	2800      	cmp	r0, #0
  3b43ca:	d03a      	beq.n	3b4442 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x406>
  3b43cc:	f7fd f87a 	bl	3b14c4 <_Z19CanHandleMouseEventPN7gameswf9characterE>
  3b43d0:	2800      	cmp	r0, #0
  3b43d2:	d036      	beq.n	3b4442 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x406>
  3b43d4:	a915      	add	r1, sp, #84
  3b43d6:	1c08      	adds	r0, r1, #0
  3b43d8:	9a05      	ldr	r2, [sp, #20]
  3b43da:	9b06      	ldr	r3, [sp, #24]
  3b43dc:	468a      	mov	sl, r1
  3b43de:	9903      	ldr	r1, [sp, #12]
  3b43e0:	f7fd fdbc 	bl	3b1f5c <_Z16GetLocalPositionPN7gameswf9characterEff>
  3b43e4:	22ce      	movs	r2, #206
  3b43e6:	0052      	lsls	r2, r2, #1
  3b43e8:	446a      	add	r2, sp
  3b43ea:	2300      	movs	r3, #0
  3b43ec:	6113      	str	r3, [r2, #16]
  3b43ee:	60d3      	str	r3, [r2, #12]
  3b43f0:	6153      	str	r3, [r2, #20]
  3b43f2:	2300      	movs	r3, #0
  3b43f4:	6193      	str	r3, [r2, #24]
  3b43f6:	2308      	movs	r3, #8
  3b43f8:	6093      	str	r3, [r2, #8]
  3b43fa:	9b03      	ldr	r3, [sp, #12]
  3b43fc:	9e03      	ldr	r6, [sp, #12]
  3b43fe:	4690      	mov	r8, r2
  3b4400:	9367      	str	r3, [sp, #412]
  3b4402:	2344      	movs	r3, #68
  3b4404:	56f2      	ldrsb	r2, [r6, r3]
  3b4406:	1c33      	adds	r3, r6, #0
  3b4408:	3345      	adds	r3, #69
  3b440a:	3201      	adds	r2, #1
  3b440c:	d100      	bne.n	3b4410 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x3d4>
  3b440e:	e1db      	b.n	3b47c8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x78c>
  3b4410:	4641      	mov	r1, r8
  3b4412:	604b      	str	r3, [r1, #4]
  3b4414:	2200      	movs	r2, #0
  3b4416:	2325      	movs	r3, #37
  3b4418:	54ca      	strb	r2, [r1, r3]
  3b441a:	2324      	movs	r3, #36
  3b441c:	61ca      	str	r2, [r1, #28]
  3b441e:	54ca      	strb	r2, [r1, r3]
  3b4420:	9a01      	ldr	r2, [sp, #4]
  3b4422:	620f      	str	r7, [r1, #32]
  3b4424:	4656      	mov	r6, sl
  3b4426:	68d3      	ldr	r3, [r2, #12]
  3b4428:	618b      	str	r3, [r1, #24]
  3b442a:	9b15      	ldr	r3, [sp, #84]
  3b442c:	60cb      	str	r3, [r1, #12]
  3b442e:	6873      	ldr	r3, [r6, #4]
  3b4430:	610b      	str	r3, [r1, #16]
  3b4432:	23fc      	movs	r3, #252
  3b4434:	58e0      	ldr	r0, [r4, r3]
  3b4436:	6803      	ldr	r3, [r0, #0]
  3b4438:	689b      	ldr	r3, [r3, #8]
  3b443a:	4798      	blx	r3
  3b443c:	2800      	cmp	r0, #0
  3b443e:	d000      	beq.n	3b4442 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x406>
  3b4440:	e12f      	b.n	3b46a2 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x666>
  3b4442:	980b      	ldr	r0, [sp, #44]
  3b4444:	2800      	cmp	r0, #0
  3b4446:	d00f      	beq.n	3b4468 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x42c>
  3b4448:	4659      	mov	r1, fp
  3b444a:	19cb      	adds	r3, r1, r7
  3b444c:	00db      	lsls	r3, r3, #3
  3b444e:	191b      	adds	r3, r3, r4
  3b4450:	6e98      	ldr	r0, [r3, #104]
  3b4452:	4698      	mov	r8, r3
  3b4454:	2800      	cmp	r0, #0
  3b4456:	d007      	beq.n	3b4468 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x42c>
  3b4458:	6edb      	ldr	r3, [r3, #108]
  3b445a:	4298      	cmp	r0, r3
  3b445c:	d100      	bne.n	3b4460 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x424>
  3b445e:	e14b      	b.n	3b46f8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6bc>
  3b4460:	9903      	ldr	r1, [sp, #12]
  3b4462:	4281      	cmp	r1, r0
  3b4464:	d100      	bne.n	3b4468 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x42c>
  3b4466:	e1c5      	b.n	3b47f4 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x7b8>
  3b4468:	465a      	mov	r2, fp
  3b446a:	19d3      	adds	r3, r2, r7
  3b446c:	00db      	lsls	r3, r3, #3
  3b446e:	18e0      	adds	r0, r4, r3
  3b4470:	4698      	mov	r8, r3
  3b4472:	306c      	adds	r0, #108
  3b4474:	9903      	ldr	r1, [sp, #12]
  3b4476:	f7d8 fd7b 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b447a:	4643      	mov	r3, r8
  3b447c:	18e3      	adds	r3, r4, r3
  3b447e:	9306      	str	r3, [sp, #24]
  3b4480:	6e9e      	ldr	r6, [r3, #104]
  3b4482:	46b2      	mov	sl, r6
  3b4484:	2e00      	cmp	r6, #0
  3b4486:	d059      	beq.n	3b453c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x500>
  3b4488:	1c30      	adds	r0, r6, #0
  3b448a:	f7c6 fecd 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b448e:	1c30      	adds	r0, r6, #0
  3b4490:	f7fd f818 	bl	3b14c4 <_Z19CanHandleMouseEventPN7gameswf9characterE>
  3b4494:	2800      	cmp	r0, #0
  3b4496:	d04e      	beq.n	3b4536 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x4fa>
  3b4498:	1c30      	adds	r0, r6, #0
  3b449a:	f7c4 f997 	bl	3787cc <_ZN7gameswf9character16get_world_matrixEv>
  3b449e:	4684      	mov	ip, r0
  3b44a0:	4668      	mov	r0, sp
  3b44a2:	3054      	adds	r0, #84
  3b44a4:	4661      	mov	r1, ip
  3b44a6:	9005      	str	r0, [sp, #20]
  3b44a8:	c94c      	ldmia	r1!, {r2, r3, r6}
  3b44aa:	c04c      	stmia	r0!, {r2, r3, r6}
  3b44ac:	c94c      	ldmia	r1!, {r2, r3, r6}
  3b44ae:	c04c      	stmia	r0!, {r2, r3, r6}
  3b44b0:	2300      	movs	r3, #0
  3b44b2:	9310      	str	r3, [sp, #64]
  3b44b4:	9311      	str	r3, [sp, #68]
  3b44b6:	9312      	str	r3, [sp, #72]
  3b44b8:	9314      	str	r3, [sp, #80]
  3b44ba:	23fe      	movs	r3, #254
  3b44bc:	059b      	lsls	r3, r3, #22
  3b44be:	a80f      	add	r0, sp, #60
  3b44c0:	930f      	str	r3, [sp, #60]
  3b44c2:	6103      	str	r3, [r0, #16]
  3b44c4:	9905      	ldr	r1, [sp, #20]
  3b44c6:	4680      	mov	r8, r0
  3b44c8:	f7f0 f942 	bl	3a4750 <_ZN7gameswf6matrix11set_inverseERKS0_>
  3b44cc:	990f      	ldr	r1, [sp, #60]
  3b44ce:	9809      	ldr	r0, [sp, #36]
  3b44d0:	f6ca ee5c 	blx	27f18c <_stack+0x1ff18c>
  3b44d4:	4642      	mov	r2, r8
  3b44d6:	6851      	ldr	r1, [r2, #4]
  3b44d8:	1c06      	adds	r6, r0, #0
  3b44da:	9808      	ldr	r0, [sp, #32]
  3b44dc:	f6ca ee56 	blx	27f18c <_stack+0x1ff18c>
  3b44e0:	1c01      	adds	r1, r0, #0
  3b44e2:	1c30      	adds	r0, r6, #0
  3b44e4:	f6ca ed7a 	blx	27efdc <_stack+0x1fefdc>
  3b44e8:	4643      	mov	r3, r8
  3b44ea:	6899      	ldr	r1, [r3, #8]
  3b44ec:	f6ca ed76 	blx	27efdc <_stack+0x1fefdc>
  3b44f0:	4646      	mov	r6, r8
  3b44f2:	900c      	str	r0, [sp, #48]
  3b44f4:	68f1      	ldr	r1, [r6, #12]
  3b44f6:	9809      	ldr	r0, [sp, #36]
  3b44f8:	f6ca ee48 	blx	27f18c <_stack+0x1ff18c>
  3b44fc:	4642      	mov	r2, r8
  3b44fe:	6911      	ldr	r1, [r2, #16]
  3b4500:	1c06      	adds	r6, r0, #0
  3b4502:	9808      	ldr	r0, [sp, #32]
  3b4504:	f6ca ee42 	blx	27f18c <_stack+0x1ff18c>
  3b4508:	1c01      	adds	r1, r0, #0
  3b450a:	1c30      	adds	r0, r6, #0
  3b450c:	f6ca ed66 	blx	27efdc <_stack+0x1fefdc>
  3b4510:	4643      	mov	r3, r8
  3b4512:	6959      	ldr	r1, [r3, #20]
  3b4514:	f6ca ed62 	blx	27efdc <_stack+0x1fefdc>
  3b4518:	9e0a      	ldr	r6, [sp, #40]
  3b451a:	9005      	str	r0, [sp, #20]
  3b451c:	2e00      	cmp	r6, #0
  3b451e:	d053      	beq.n	3b45c8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x58c>
  3b4520:	23f8      	movs	r3, #248
  3b4522:	58e3      	ldr	r3, [r4, r3]
  3b4524:	07d8      	lsls	r0, r3, #31
  3b4526:	d418      	bmi.n	3b455a <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x51e>
  3b4528:	9903      	ldr	r1, [sp, #12]
  3b452a:	2900      	cmp	r1, #0
  3b452c:	d115      	bne.n	3b455a <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x51e>
  3b452e:	1c20      	adds	r0, r4, #0
  3b4530:	1c39      	adds	r1, r7, #0
  3b4532:	f7ff fba5 	bl	3b3c80 <_ZN8RenderFX10ResetFocusEi>
  3b4536:	4650      	mov	r0, sl
  3b4538:	f7c7 f862 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b453c:	9807      	ldr	r0, [sp, #28]
  3b453e:	2800      	cmp	r0, #0
  3b4540:	d001      	beq.n	3b4546 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x50a>
  3b4542:	f7c7 f85d 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b4546:	9903      	ldr	r1, [sp, #12]
  3b4548:	2900      	cmp	r1, #0
  3b454a:	d002      	beq.n	3b4552 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x516>
  3b454c:	1c08      	adds	r0, r1, #0
  3b454e:	f7c7 f857 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b4552:	9804      	ldr	r0, [sp, #16]
  3b4554:	f7c7 f854 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b4558:	e61b      	b.n	3b4192 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x156>
  3b455a:	0658      	lsls	r0, r3, #25
  3b455c:	d400      	bmi.n	3b4560 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x524>
  3b455e:	e0aa      	b.n	3b46b6 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x67a>
  3b4560:	22ce      	movs	r2, #206
  3b4562:	0052      	lsls	r2, r2, #1
  3b4564:	446a      	add	r2, sp
  3b4566:	2300      	movs	r3, #0
  3b4568:	6113      	str	r3, [r2, #16]
  3b456a:	60d3      	str	r3, [r2, #12]
  3b456c:	6153      	str	r3, [r2, #20]
  3b456e:	2300      	movs	r3, #0
  3b4570:	6193      	str	r3, [r2, #24]
  3b4572:	2304      	movs	r3, #4
  3b4574:	6093      	str	r3, [r2, #8]
  3b4576:	4653      	mov	r3, sl
  3b4578:	9367      	str	r3, [sp, #412]
  3b457a:	4656      	mov	r6, sl
  3b457c:	2344      	movs	r3, #68
  3b457e:	4690      	mov	r8, r2
  3b4580:	56f2      	ldrsb	r2, [r6, r3]
  3b4582:	4653      	mov	r3, sl
  3b4584:	3345      	adds	r3, #69
  3b4586:	3201      	adds	r2, #1
  3b4588:	d100      	bne.n	3b458c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x550>
  3b458a:	e130      	b.n	3b47ee <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x7b2>
  3b458c:	4641      	mov	r1, r8
  3b458e:	2225      	movs	r2, #37
  3b4590:	604b      	str	r3, [r1, #4]
  3b4592:	2300      	movs	r3, #0
  3b4594:	548b      	strb	r3, [r1, r2]
  3b4596:	2224      	movs	r2, #36
  3b4598:	61cb      	str	r3, [r1, #28]
  3b459a:	548b      	strb	r3, [r1, r2]
  3b459c:	620f      	str	r7, [r1, #32]
  3b459e:	9a01      	ldr	r2, [sp, #4]
  3b45a0:	1c20      	adds	r0, r4, #0
  3b45a2:	68d3      	ldr	r3, [r2, #12]
  3b45a4:	618b      	str	r3, [r1, #24]
  3b45a6:	9b0c      	ldr	r3, [sp, #48]
  3b45a8:	60cb      	str	r3, [r1, #12]
  3b45aa:	9e05      	ldr	r6, [sp, #20]
  3b45ac:	610e      	str	r6, [r1, #16]
  3b45ae:	f7ff fa5f 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b45b2:	4659      	mov	r1, fp
  3b45b4:	19c8      	adds	r0, r1, r7
  3b45b6:	00c0      	lsls	r0, r0, #3
  3b45b8:	3078      	adds	r0, #120
  3b45ba:	1820      	adds	r0, r4, r0
  3b45bc:	4651      	mov	r1, sl
  3b45be:	f7d8 fcd7 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b45c2:	e7b8      	b.n	3b4536 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x4fa>
  3b45c4:	41a00000 	.word	0x41a00000
  3b45c8:	9a0d      	ldr	r2, [sp, #52]
  3b45ca:	2a00      	cmp	r2, #0
  3b45cc:	d043      	beq.n	3b4656 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x61a>
  3b45ce:	23f8      	movs	r3, #248
  3b45d0:	58e3      	ldr	r3, [r4, r3]
  3b45d2:	07de      	lsls	r6, r3, #31
  3b45d4:	d500      	bpl.n	3b45d8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x59c>
  3b45d6:	e09f      	b.n	3b4718 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6dc>
  3b45d8:	9803      	ldr	r0, [sp, #12]
  3b45da:	4550      	cmp	r0, sl
  3b45dc:	d100      	bne.n	3b45e0 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x5a4>
  3b45de:	e09b      	b.n	3b4718 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6dc>
  3b45e0:	21ce      	movs	r1, #206
  3b45e2:	0049      	lsls	r1, r1, #1
  3b45e4:	4469      	add	r1, sp
  3b45e6:	2300      	movs	r3, #0
  3b45e8:	9a0a      	ldr	r2, [sp, #40]
  3b45ea:	610b      	str	r3, [r1, #16]
  3b45ec:	60cb      	str	r3, [r1, #12]
  3b45ee:	614b      	str	r3, [r1, #20]
  3b45f0:	2307      	movs	r3, #7
  3b45f2:	608b      	str	r3, [r1, #8]
  3b45f4:	4653      	mov	r3, sl
  3b45f6:	9367      	str	r3, [sp, #412]
  3b45f8:	618a      	str	r2, [r1, #24]
  3b45fa:	2344      	movs	r3, #68
  3b45fc:	4656      	mov	r6, sl
  3b45fe:	56f2      	ldrsb	r2, [r6, r3]
  3b4600:	4653      	mov	r3, sl
  3b4602:	4688      	mov	r8, r1
  3b4604:	3345      	adds	r3, #69
  3b4606:	3201      	adds	r2, #1
  3b4608:	d100      	bne.n	3b460c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x5d0>
  3b460a:	e18a      	b.n	3b4922 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x8e6>
  3b460c:	4641      	mov	r1, r8
  3b460e:	604b      	str	r3, [r1, #4]
  3b4610:	2200      	movs	r2, #0
  3b4612:	2325      	movs	r3, #37
  3b4614:	54ca      	strb	r2, [r1, r3]
  3b4616:	2324      	movs	r3, #36
  3b4618:	61ca      	str	r2, [r1, #28]
  3b461a:	54ca      	strb	r2, [r1, r3]
  3b461c:	9a01      	ldr	r2, [sp, #4]
  3b461e:	620f      	str	r7, [r1, #32]
  3b4620:	9e05      	ldr	r6, [sp, #20]
  3b4622:	68d3      	ldr	r3, [r2, #12]
  3b4624:	1c20      	adds	r0, r4, #0
  3b4626:	610e      	str	r6, [r1, #16]
  3b4628:	618b      	str	r3, [r1, #24]
  3b462a:	9b0c      	ldr	r3, [sp, #48]
  3b462c:	60cb      	str	r3, [r1, #12]
  3b462e:	f7ff fa1f 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b4632:	1c20      	adds	r0, r4, #0
  3b4634:	1c39      	adds	r1, r7, #0
  3b4636:	f7ff fb23 	bl	3b3c80 <_ZN8RenderFX10ResetFocusEi>
  3b463a:	465b      	mov	r3, fp
  3b463c:	19d8      	adds	r0, r3, r7
  3b463e:	00c0      	lsls	r0, r0, #3
  3b4640:	3078      	adds	r0, #120
  3b4642:	1820      	adds	r0, r4, r0
  3b4644:	2100      	movs	r1, #0
  3b4646:	f7d8 fc93 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b464a:	e774      	b.n	3b4536 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x4fa>
  3b464c:	2601      	movs	r6, #1
  3b464e:	2000      	movs	r0, #0
  3b4650:	960d      	str	r6, [sp, #52]
  3b4652:	900a      	str	r0, [sp, #40]
  3b4654:	e5cf      	b.n	3b41f6 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1ba>
  3b4656:	9e0b      	ldr	r6, [sp, #44]
  3b4658:	2e00      	cmp	r6, #0
  3b465a:	d100      	bne.n	3b465e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x622>
  3b465c:	e0b8      	b.n	3b47d0 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x794>
  3b465e:	23f8      	movs	r3, #248
  3b4660:	58e3      	ldr	r3, [r4, r3]
  3b4662:	0658      	lsls	r0, r3, #25
  3b4664:	d4a5      	bmi.n	3b45b2 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x576>
  3b4666:	a91d      	add	r1, sp, #116
  3b4668:	2300      	movs	r3, #0
  3b466a:	9a0a      	ldr	r2, [sp, #40]
  3b466c:	610b      	str	r3, [r1, #16]
  3b466e:	60cb      	str	r3, [r1, #12]
  3b4670:	614b      	str	r3, [r1, #20]
  3b4672:	2305      	movs	r3, #5
  3b4674:	608b      	str	r3, [r1, #8]
  3b4676:	4653      	mov	r3, sl
  3b4678:	931d      	str	r3, [sp, #116]
  3b467a:	618a      	str	r2, [r1, #24]
  3b467c:	2344      	movs	r3, #68
  3b467e:	4656      	mov	r6, sl
  3b4680:	56f2      	ldrsb	r2, [r6, r3]
  3b4682:	4653      	mov	r3, sl
  3b4684:	3345      	adds	r3, #69
  3b4686:	3201      	adds	r2, #1
  3b4688:	d100      	bne.n	3b468c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x650>
  3b468a:	e166      	b.n	3b495a <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x91e>
  3b468c:	2200      	movs	r2, #0
  3b468e:	604b      	str	r3, [r1, #4]
  3b4690:	2325      	movs	r3, #37
  3b4692:	54ca      	strb	r2, [r1, r3]
  3b4694:	2324      	movs	r3, #36
  3b4696:	61ca      	str	r2, [r1, #28]
  3b4698:	54ca      	strb	r2, [r1, r3]
  3b469a:	e77f      	b.n	3b459c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x560>
  3b469c:	2300      	movs	r3, #0
  3b469e:	930d      	str	r3, [sp, #52]
  3b46a0:	e5a9      	b.n	3b41f6 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x1ba>
  3b46a2:	1c20      	adds	r0, r4, #0
  3b46a4:	4641      	mov	r1, r8
  3b46a6:	f7ff f9e3 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b46aa:	e6ca      	b.n	3b4442 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x406>
  3b46ac:	1c20      	adds	r0, r4, #0
  3b46ae:	4641      	mov	r1, r8
  3b46b0:	f7ff f9de 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b46b4:	e687      	b.n	3b43c6 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x38a>
  3b46b6:	4ab4      	ldr	r2, [pc, #720]	(3b4988 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x94c>)
  3b46b8:	1c20      	adds	r0, r4, #0
  3b46ba:	4651      	mov	r1, sl
  3b46bc:	18aa      	adds	r2, r5, r2
  3b46be:	2300      	movs	r3, #0
  3b46c0:	f7fe fff6 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b46c4:	e74c      	b.n	3b4560 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x524>
  3b46c6:	23f8      	movs	r3, #248
  3b46c8:	58e2      	ldr	r2, [r4, r3]
  3b46ca:	9b0a      	ldr	r3, [sp, #40]
  3b46cc:	2b00      	cmp	r3, #0
  3b46ce:	d005      	beq.n	3b46dc <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6a0>
  3b46d0:	1c20      	adds	r0, r4, #0
  3b46d2:	9903      	ldr	r1, [sp, #12]
  3b46d4:	1c3a      	adds	r2, r7, #0
  3b46d6:	f7ff fa21 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b46da:	e605      	b.n	3b42e8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2ac>
  3b46dc:	06d3      	lsls	r3, r2, #27
  3b46de:	0fd9      	lsrs	r1, r3, #31
  3b46e0:	2301      	movs	r3, #1
  3b46e2:	404b      	eors	r3, r1
  3b46e4:	061b      	lsls	r3, r3, #24
  3b46e6:	2b00      	cmp	r3, #0
  3b46e8:	d1f2      	bne.n	3b46d0 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x694>
  3b46ea:	0616      	lsls	r6, r2, #24
  3b46ec:	d400      	bmi.n	3b46f0 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6b4>
  3b46ee:	e5fe      	b.n	3b42ee <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2b2>
  3b46f0:	9803      	ldr	r0, [sp, #12]
  3b46f2:	2800      	cmp	r0, #0
  3b46f4:	d1ec      	bne.n	3b46d0 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x694>
  3b46f6:	e5fa      	b.n	3b42ee <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x2b2>
  3b46f8:	9a03      	ldr	r2, [sp, #12]
  3b46fa:	4282      	cmp	r2, r0
  3b46fc:	d100      	bne.n	3b4700 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6c4>
  3b46fe:	e10d      	b.n	3b491c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x8e0>
  3b4700:	f7fc fee0 	bl	3b14c4 <_Z19CanHandleMouseEventPN7gameswf9characterE>
  3b4704:	2800      	cmp	r0, #0
  3b4706:	d000      	beq.n	3b470a <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6ce>
  3b4708:	e0c0      	b.n	3b488c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x850>
  3b470a:	4646      	mov	r6, r8
  3b470c:	6ef3      	ldr	r3, [r6, #108]
  3b470e:	6eb0      	ldr	r0, [r6, #104]
  3b4710:	4298      	cmp	r0, r3
  3b4712:	d100      	bne.n	3b4716 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6da>
  3b4714:	e6a8      	b.n	3b4468 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x42c>
  3b4716:	e6a3      	b.n	3b4460 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x424>
  3b4718:	21ce      	movs	r1, #206
  3b471a:	0049      	lsls	r1, r1, #1
  3b471c:	4469      	add	r1, sp
  3b471e:	2300      	movs	r3, #0
  3b4720:	610b      	str	r3, [r1, #16]
  3b4722:	60cb      	str	r3, [r1, #12]
  3b4724:	614b      	str	r3, [r1, #20]
  3b4726:	2300      	movs	r3, #0
  3b4728:	618b      	str	r3, [r1, #24]
  3b472a:	4652      	mov	r2, sl
  3b472c:	2306      	movs	r3, #6
  3b472e:	608b      	str	r3, [r1, #8]
  3b4730:	9267      	str	r2, [sp, #412]
  3b4732:	2344      	movs	r3, #68
  3b4734:	56d2      	ldrsb	r2, [r2, r3]
  3b4736:	4653      	mov	r3, sl
  3b4738:	4688      	mov	r8, r1
  3b473a:	3345      	adds	r3, #69
  3b473c:	3201      	adds	r2, #1
  3b473e:	d100      	bne.n	3b4742 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x706>
  3b4740:	e0f2      	b.n	3b4928 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x8ec>
  3b4742:	4641      	mov	r1, r8
  3b4744:	604b      	str	r3, [r1, #4]
  3b4746:	2200      	movs	r2, #0
  3b4748:	2325      	movs	r3, #37
  3b474a:	54ca      	strb	r2, [r1, r3]
  3b474c:	2324      	movs	r3, #36
  3b474e:	61ca      	str	r2, [r1, #28]
  3b4750:	54ca      	strb	r2, [r1, r3]
  3b4752:	9a01      	ldr	r2, [sp, #4]
  3b4754:	620f      	str	r7, [r1, #32]
  3b4756:	9e05      	ldr	r6, [sp, #20]
  3b4758:	68d3      	ldr	r3, [r2, #12]
  3b475a:	610e      	str	r6, [r1, #16]
  3b475c:	618b      	str	r3, [r1, #24]
  3b475e:	9b0c      	ldr	r3, [sp, #48]
  3b4760:	60cb      	str	r3, [r1, #12]
  3b4762:	23fc      	movs	r3, #252
  3b4764:	58e0      	ldr	r0, [r4, r3]
  3b4766:	6803      	ldr	r3, [r0, #0]
  3b4768:	689b      	ldr	r3, [r3, #8]
  3b476a:	4798      	blx	r3
  3b476c:	2800      	cmp	r0, #0
  3b476e:	d100      	bne.n	3b4772 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x736>
  3b4770:	e763      	b.n	3b463a <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x5fe>
  3b4772:	23f8      	movs	r3, #248
  3b4774:	58e3      	ldr	r3, [r4, r3]
  3b4776:	0658      	lsls	r0, r3, #25
  3b4778:	d400      	bmi.n	3b477c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x740>
  3b477a:	e0d8      	b.n	3b492e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x8f2>
  3b477c:	1c20      	adds	r0, r4, #0
  3b477e:	4641      	mov	r1, r8
  3b4780:	f7ff f976 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b4784:	a91d      	add	r1, sp, #116
  3b4786:	2300      	movs	r3, #0
  3b4788:	610b      	str	r3, [r1, #16]
  3b478a:	60cb      	str	r3, [r1, #12]
  3b478c:	614b      	str	r3, [r1, #20]
  3b478e:	2300      	movs	r3, #0
  3b4790:	618b      	str	r3, [r1, #24]
  3b4792:	4652      	mov	r2, sl
  3b4794:	2302      	movs	r3, #2
  3b4796:	608b      	str	r3, [r1, #8]
  3b4798:	921d      	str	r2, [sp, #116]
  3b479a:	2344      	movs	r3, #68
  3b479c:	56d2      	ldrsb	r2, [r2, r3]
  3b479e:	4653      	mov	r3, sl
  3b47a0:	3345      	adds	r3, #69
  3b47a2:	3201      	adds	r2, #1
  3b47a4:	d100      	bne.n	3b47a8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x76c>
  3b47a6:	e0db      	b.n	3b4960 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x924>
  3b47a8:	2200      	movs	r2, #0
  3b47aa:	604b      	str	r3, [r1, #4]
  3b47ac:	2325      	movs	r3, #37
  3b47ae:	54ca      	strb	r2, [r1, r3]
  3b47b0:	2324      	movs	r3, #36
  3b47b2:	980c      	ldr	r0, [sp, #48]
  3b47b4:	61ca      	str	r2, [r1, #28]
  3b47b6:	54ca      	strb	r2, [r1, r3]
  3b47b8:	9a05      	ldr	r2, [sp, #20]
  3b47ba:	60c8      	str	r0, [r1, #12]
  3b47bc:	620f      	str	r7, [r1, #32]
  3b47be:	610a      	str	r2, [r1, #16]
  3b47c0:	1c20      	adds	r0, r4, #0
  3b47c2:	f7ff f955 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b47c6:	e738      	b.n	3b463a <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x5fe>
  3b47c8:	6d33      	ldr	r3, [r6, #80]
  3b47ca:	e621      	b.n	3b4410 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x3d4>
  3b47cc:	6d13      	ldr	r3, [r2, #80]
  3b47ce:	e5e1      	b.n	3b4394 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x358>
  3b47d0:	23f8      	movs	r3, #248
  3b47d2:	58e3      	ldr	r3, [r4, r3]
  3b47d4:	07da      	lsls	r2, r3, #31
  3b47d6:	d500      	bpl.n	3b47da <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x79e>
  3b47d8:	e6ad      	b.n	3b4536 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x4fa>
  3b47da:	9b03      	ldr	r3, [sp, #12]
  3b47dc:	2b00      	cmp	r3, #0
  3b47de:	d000      	beq.n	3b47e2 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x7a6>
  3b47e0:	e6a9      	b.n	3b4536 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x4fa>
  3b47e2:	9e06      	ldr	r6, [sp, #24]
  3b47e4:	6fb3      	ldr	r3, [r6, #120]
  3b47e6:	2b00      	cmp	r3, #0
  3b47e8:	d000      	beq.n	3b47ec <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x7b0>
  3b47ea:	e6a4      	b.n	3b4536 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x4fa>
  3b47ec:	e69f      	b.n	3b452e <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x4f2>
  3b47ee:	4650      	mov	r0, sl
  3b47f0:	6d03      	ldr	r3, [r0, #80]
  3b47f2:	e6cb      	b.n	3b458c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x550>
  3b47f4:	1c08      	adds	r0, r1, #0
  3b47f6:	f7fc fe65 	bl	3b14c4 <_Z19CanHandleMouseEventPN7gameswf9characterE>
  3b47fa:	2800      	cmp	r0, #0
  3b47fc:	d100      	bne.n	3b4800 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x7c4>
  3b47fe:	e633      	b.n	3b4468 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x42c>
  3b4800:	465a      	mov	r2, fp
  3b4802:	19d3      	adds	r3, r2, r7
  3b4804:	00db      	lsls	r3, r3, #3
  3b4806:	18e3      	adds	r3, r4, r3
  3b4808:	6e9a      	ldr	r2, [r3, #104]
  3b480a:	23ce      	movs	r3, #206
  3b480c:	005b      	lsls	r3, r3, #1
  3b480e:	446b      	add	r3, sp
  3b4810:	4698      	mov	r8, r3
  3b4812:	4646      	mov	r6, r8
  3b4814:	2300      	movs	r3, #0
  3b4816:	6133      	str	r3, [r6, #16]
  3b4818:	60f3      	str	r3, [r6, #12]
  3b481a:	6173      	str	r3, [r6, #20]
  3b481c:	2300      	movs	r3, #0
  3b481e:	61b3      	str	r3, [r6, #24]
  3b4820:	230a      	movs	r3, #10
  3b4822:	60b3      	str	r3, [r6, #8]
  3b4824:	9267      	str	r2, [sp, #412]
  3b4826:	2344      	movs	r3, #68
  3b4828:	56d1      	ldrsb	r1, [r2, r3]
  3b482a:	1c13      	adds	r3, r2, #0
  3b482c:	3345      	adds	r3, #69
  3b482e:	3101      	adds	r1, #1
  3b4830:	d100      	bne.n	3b4834 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x7f8>
  3b4832:	6d13      	ldr	r3, [r2, #80]
  3b4834:	4640      	mov	r0, r8
  3b4836:	6043      	str	r3, [r0, #4]
  3b4838:	2200      	movs	r2, #0
  3b483a:	2325      	movs	r3, #37
  3b483c:	54c2      	strb	r2, [r0, r3]
  3b483e:	2324      	movs	r3, #36
  3b4840:	54c2      	strb	r2, [r0, r3]
  3b4842:	61c2      	str	r2, [r0, #28]
  3b4844:	465a      	mov	r2, fp
  3b4846:	19d3      	adds	r3, r2, r7
  3b4848:	a915      	add	r1, sp, #84
  3b484a:	00db      	lsls	r3, r3, #3
  3b484c:	6207      	str	r7, [r0, #32]
  3b484e:	468a      	mov	sl, r1
  3b4850:	18e3      	adds	r3, r4, r3
  3b4852:	6e99      	ldr	r1, [r3, #104]
  3b4854:	4650      	mov	r0, sl
  3b4856:	9b06      	ldr	r3, [sp, #24]
  3b4858:	9a05      	ldr	r2, [sp, #20]
  3b485a:	f7fd fb7f 	bl	3b1f5c <_Z16GetLocalPositionPN7gameswf9characterEff>
  3b485e:	9e01      	ldr	r6, [sp, #4]
  3b4860:	4640      	mov	r0, r8
  3b4862:	4651      	mov	r1, sl
  3b4864:	68f3      	ldr	r3, [r6, #12]
  3b4866:	6183      	str	r3, [r0, #24]
  3b4868:	9b15      	ldr	r3, [sp, #84]
  3b486a:	60c3      	str	r3, [r0, #12]
  3b486c:	684b      	ldr	r3, [r1, #4]
  3b486e:	4641      	mov	r1, r8
  3b4870:	6103      	str	r3, [r0, #16]
  3b4872:	23fc      	movs	r3, #252
  3b4874:	58e0      	ldr	r0, [r4, r3]
  3b4876:	6803      	ldr	r3, [r0, #0]
  3b4878:	689b      	ldr	r3, [r3, #8]
  3b487a:	4798      	blx	r3
  3b487c:	2800      	cmp	r0, #0
  3b487e:	d100      	bne.n	3b4882 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x846>
  3b4880:	e5f2      	b.n	3b4468 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x42c>
  3b4882:	1c20      	adds	r0, r4, #0
  3b4884:	4641      	mov	r1, r8
  3b4886:	f7ff f8f3 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b488a:	e5ed      	b.n	3b4468 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x42c>
  3b488c:	21ce      	movs	r1, #206
  3b488e:	4640      	mov	r0, r8
  3b4890:	0049      	lsls	r1, r1, #1
  3b4892:	6e82      	ldr	r2, [r0, #104]
  3b4894:	4469      	add	r1, sp
  3b4896:	2300      	movs	r3, #0
  3b4898:	610b      	str	r3, [r1, #16]
  3b489a:	60cb      	str	r3, [r1, #12]
  3b489c:	614b      	str	r3, [r1, #20]
  3b489e:	2300      	movs	r3, #0
  3b48a0:	618b      	str	r3, [r1, #24]
  3b48a2:	230b      	movs	r3, #11
  3b48a4:	608b      	str	r3, [r1, #8]
  3b48a6:	9267      	str	r2, [sp, #412]
  3b48a8:	2344      	movs	r3, #68
  3b48aa:	4688      	mov	r8, r1
  3b48ac:	56d1      	ldrsb	r1, [r2, r3]
  3b48ae:	1c13      	adds	r3, r2, #0
  3b48b0:	3345      	adds	r3, #69
  3b48b2:	3101      	adds	r1, #1
  3b48b4:	d100      	bne.n	3b48b8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x87c>
  3b48b6:	6d13      	ldr	r3, [r2, #80]
  3b48b8:	4642      	mov	r2, r8
  3b48ba:	4646      	mov	r6, r8
  3b48bc:	6053      	str	r3, [r2, #4]
  3b48be:	2200      	movs	r2, #0
  3b48c0:	2325      	movs	r3, #37
  3b48c2:	54f2      	strb	r2, [r6, r3]
  3b48c4:	4658      	mov	r0, fp
  3b48c6:	2324      	movs	r3, #36
  3b48c8:	54f2      	strb	r2, [r6, r3]
  3b48ca:	19c3      	adds	r3, r0, r7
  3b48cc:	00db      	lsls	r3, r3, #3
  3b48ce:	61f2      	str	r2, [r6, #28]
  3b48d0:	6237      	str	r7, [r6, #32]
  3b48d2:	191b      	adds	r3, r3, r4
  3b48d4:	ae15      	add	r6, sp, #84
  3b48d6:	6e99      	ldr	r1, [r3, #104]
  3b48d8:	1c30      	adds	r0, r6, #0
  3b48da:	9a05      	ldr	r2, [sp, #20]
  3b48dc:	469a      	mov	sl, r3
  3b48de:	9b06      	ldr	r3, [sp, #24]
  3b48e0:	f7fd fb3c 	bl	3b1f5c <_Z16GetLocalPositionPN7gameswf9characterEff>
  3b48e4:	9901      	ldr	r1, [sp, #4]
  3b48e6:	4642      	mov	r2, r8
  3b48e8:	68cb      	ldr	r3, [r1, #12]
  3b48ea:	4641      	mov	r1, r8
  3b48ec:	6193      	str	r3, [r2, #24]
  3b48ee:	9b15      	ldr	r3, [sp, #84]
  3b48f0:	60d3      	str	r3, [r2, #12]
  3b48f2:	6873      	ldr	r3, [r6, #4]
  3b48f4:	6113      	str	r3, [r2, #16]
  3b48f6:	23fc      	movs	r3, #252
  3b48f8:	58e0      	ldr	r0, [r4, r3]
  3b48fa:	6803      	ldr	r3, [r0, #0]
  3b48fc:	689b      	ldr	r3, [r3, #8]
  3b48fe:	4798      	blx	r3
  3b4900:	2800      	cmp	r0, #0
  3b4902:	d103      	bne.n	3b490c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x8d0>
  3b4904:	4656      	mov	r6, sl
  3b4906:	6ef3      	ldr	r3, [r6, #108]
  3b4908:	6eb0      	ldr	r0, [r6, #104]
  3b490a:	e701      	b.n	3b4710 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6d4>
  3b490c:	1c20      	adds	r0, r4, #0
  3b490e:	4641      	mov	r1, r8
  3b4910:	f7ff f8ae 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b4914:	4650      	mov	r0, sl
  3b4916:	6ec3      	ldr	r3, [r0, #108]
  3b4918:	6e80      	ldr	r0, [r0, #104]
  3b491a:	e6f9      	b.n	3b4710 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6d4>
  3b491c:	9803      	ldr	r0, [sp, #12]
  3b491e:	1c03      	adds	r3, r0, #0
  3b4920:	e6f6      	b.n	3b4710 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x6d4>
  3b4922:	4650      	mov	r0, sl
  3b4924:	6d03      	ldr	r3, [r0, #80]
  3b4926:	e671      	b.n	3b460c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x5d0>
  3b4928:	4650      	mov	r0, sl
  3b492a:	6d03      	ldr	r3, [r0, #80]
  3b492c:	e709      	b.n	3b4742 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x706>
  3b492e:	4a17      	ldr	r2, [pc, #92]	(3b498c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x950>)
  3b4930:	1c20      	adds	r0, r4, #0
  3b4932:	4651      	mov	r1, sl
  3b4934:	18aa      	adds	r2, r5, r2
  3b4936:	2300      	movs	r3, #0
  3b4938:	f7fe feba 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b493c:	2800      	cmp	r0, #0
  3b493e:	d014      	beq.n	3b496a <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x92e>
  3b4940:	1c20      	adds	r0, r4, #0
  3b4942:	4641      	mov	r1, r8
  3b4944:	f7ff f894 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b4948:	4659      	mov	r1, fp
  3b494a:	19c8      	adds	r0, r1, r7
  3b494c:	00c0      	lsls	r0, r0, #3
  3b494e:	1820      	adds	r0, r4, r0
  3b4950:	3074      	adds	r0, #116
  3b4952:	4651      	mov	r1, sl
  3b4954:	f7d8 fb0c 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b4958:	e66f      	b.n	3b463a <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x5fe>
  3b495a:	4650      	mov	r0, sl
  3b495c:	6d03      	ldr	r3, [r0, #80]
  3b495e:	e695      	b.n	3b468c <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x650>
  3b4960:	4656      	mov	r6, sl
  3b4962:	6d33      	ldr	r3, [r6, #80]
  3b4964:	e720      	b.n	3b47a8 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x76c>
  3b4966:	f6c9 ef74 	blx	27e850 <_stack+0x1fe850>
  3b496a:	4a09      	ldr	r2, [pc, #36]	(3b4990 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x954>)
  3b496c:	4651      	mov	r1, sl
  3b496e:	1c20      	adds	r0, r4, #0
  3b4970:	18aa      	adds	r2, r5, r2
  3b4972:	2300      	movs	r3, #0
  3b4974:	f7fe fe9c 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b4978:	4641      	mov	r1, r8
  3b497a:	1c06      	adds	r6, r0, #0
  3b497c:	1c20      	adds	r0, r4, #0
  3b497e:	f7ff f877 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b4982:	2e00      	cmp	r6, #0
  3b4984:	d1e0      	bne.n	3b4948 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x90c>
  3b4986:	e6fd      	b.n	3b4784 <_ZN8RenderFX12UpdateCursorERNS_6CursorEi+0x748>
  3b4988:	fff54630 	.word	0xfff54630
  3b498c:	fff54638 	.word	0xfff54638
  3b4990:	fff54628 	.word	0xfff54628
