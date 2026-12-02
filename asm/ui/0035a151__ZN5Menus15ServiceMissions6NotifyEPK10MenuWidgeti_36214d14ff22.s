/* _ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti
 * Menus::ServiceMissions::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51168
 * Address: 0x0035a151  Size: 0x17c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51168
 * Status: analysis listing
 */

0035a150 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti>:
  35a150:	b5f0      	push	{r4, r5, r6, r7, lr}
  35a152:	465f      	mov	r7, fp
  35a154:	4656      	mov	r6, sl
  35a156:	464d      	mov	r5, r9
  35a158:	4644      	mov	r4, r8
  35a15a:	b4f0      	push	{r4, r5, r6, r7}
  35a15c:	b087      	sub	sp, #28
  35a15e:	1c0c      	adds	r4, r1, #0
  35a160:	1c15      	adds	r5, r2, #0
  35a162:	f7ff fdc9 	bl	359cf8 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti>
  35a166:	2800      	cmp	r0, #0
  35a168:	d007      	beq.n	35a17a <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x2a>
  35a16a:	2001      	movs	r0, #1
  35a16c:	b007      	add	sp, #28
  35a16e:	bc3c      	pop	{r2, r3, r4, r5}
  35a170:	4690      	mov	r8, r2
  35a172:	4699      	mov	r9, r3
  35a174:	46a2      	mov	sl, r4
  35a176:	46ab      	mov	fp, r5
  35a178:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35a17a:	f7fb feaf 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a17e:	23f6      	movs	r3, #246
  35a180:	005b      	lsls	r3, r3, #1
  35a182:	58c3      	ldr	r3, [r0, r3]
  35a184:	1c06      	adds	r6, r0, #0
  35a186:	2700      	movs	r7, #0
  35a188:	2b12      	cmp	r3, #18
  35a18a:	dc03      	bgt.n	35a194 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x44>
  35a18c:	42bc      	cmp	r4, r7
  35a18e:	d007      	beq.n	35a1a0 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x50>
  35a190:	2000      	movs	r0, #0
  35a192:	e7eb      	b.n	35a16c <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x1c>
  35a194:	23f4      	movs	r3, #244
  35a196:	005b      	lsls	r3, r3, #1
  35a198:	58c3      	ldr	r3, [r0, r3]
  35a19a:	6c9f      	ldr	r7, [r3, #72]
  35a19c:	42bc      	cmp	r4, r7
  35a19e:	d1f7      	bne.n	35a190 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x40>
  35a1a0:	3d01      	subs	r5, #1
  35a1a2:	2d01      	cmp	r5, #1
  35a1a4:	d8f4      	bhi.n	35a190 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x40>
  35a1a6:	f7ae fdef 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35a1aa:	ad03      	add	r5, sp, #12
  35a1ac:	2300      	movs	r3, #0
  35a1ae:	606b      	str	r3, [r5, #4]
  35a1b0:	60ab      	str	r3, [r5, #8]
  35a1b2:	2200      	movs	r2, #0
  35a1b4:	1c29      	adds	r1, r5, #0
  35a1b6:	9303      	str	r3, [sp, #12]
  35a1b8:	f7b0 fbf8 	bl	30a9ac <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>
  35a1bc:	f773 fdcc 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35a1c0:	6840      	ldr	r0, [r0, #4]
  35a1c2:	9001      	str	r0, [sp, #4]
  35a1c4:	f728 f920 	bl	282408 <_ZN11Application11GetInstanceEv>
  35a1c8:	1c38      	adds	r0, r7, #0
  35a1ca:	f003 ffb7 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  35a1ce:	686a      	ldr	r2, [r5, #4]
  35a1d0:	9b03      	ldr	r3, [sp, #12]
  35a1d2:	1ad3      	subs	r3, r2, r3
  35a1d4:	109b      	asrs	r3, r3, #2
  35a1d6:	2b00      	cmp	r3, #0
  35a1d8:	d140      	bne.n	35a25c <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x10c>
  35a1da:	2300      	movs	r3, #0
  35a1dc:	469b      	mov	fp, r3
  35a1de:	4699      	mov	r9, r3
  35a1e0:	23f6      	movs	r3, #246
  35a1e2:	005b      	lsls	r3, r3, #1
  35a1e4:	58f3      	ldr	r3, [r6, r3]
  35a1e6:	2400      	movs	r4, #0
  35a1e8:	2b06      	cmp	r3, #6
  35a1ea:	dd03      	ble.n	35a1f4 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0xa4>
  35a1ec:	23f4      	movs	r3, #244
  35a1ee:	005b      	lsls	r3, r3, #1
  35a1f0:	58f3      	ldr	r3, [r6, r3]
  35a1f2:	699c      	ldr	r4, [r3, #24]
  35a1f4:	465b      	mov	r3, fp
  35a1f6:	2b00      	cmp	r3, #0
  35a1f8:	d05a      	beq.n	35a2b0 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x160>
  35a1fa:	464a      	mov	r2, r9
  35a1fc:	2a00      	cmp	r2, #0
  35a1fe:	d000      	beq.n	35a202 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0xb2>
  35a200:	6162      	str	r2, [r4, #20]
  35a202:	6823      	ldr	r3, [r4, #0]
  35a204:	1c20      	adds	r0, r4, #0
  35a206:	2500      	movs	r5, #0
  35a208:	699b      	ldr	r3, [r3, #24]
  35a20a:	4798      	blx	r3
  35a20c:	23f6      	movs	r3, #246
  35a20e:	005b      	lsls	r3, r3, #1
  35a210:	58f3      	ldr	r3, [r6, r3]
  35a212:	2b0f      	cmp	r3, #15
  35a214:	dd03      	ble.n	35a21e <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0xce>
  35a216:	23f4      	movs	r3, #244
  35a218:	005b      	lsls	r3, r3, #1
  35a21a:	58f3      	ldr	r3, [r6, r3]
  35a21c:	6bdd      	ldr	r5, [r3, #60]
  35a21e:	465b      	mov	r3, fp
  35a220:	2b00      	cmp	r3, #0
  35a222:	d016      	beq.n	35a252 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x102>
  35a224:	1c20      	adds	r0, r4, #0
  35a226:	f003 ff8b 	bl	35e140 <_ZNK7Widgets7Mission9AvailableEv>
  35a22a:	2800      	cmp	r0, #0
  35a22c:	d011      	beq.n	35a252 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x102>
  35a22e:	465a      	mov	r2, fp
  35a230:	6911      	ldr	r1, [r2, #16]
  35a232:	1c28      	adds	r0, r5, #0
  35a234:	f003 ff0e 	bl	35e054 <_ZN7Widgets5Title9SetTextIdEi>
  35a238:	682b      	ldr	r3, [r5, #0]
  35a23a:	1c28      	adds	r0, r5, #0
  35a23c:	699b      	ldr	r3, [r3, #24]
  35a23e:	4798      	blx	r3
  35a240:	9803      	ldr	r0, [sp, #12]
  35a242:	2800      	cmp	r0, #0
  35a244:	d100      	bne.n	35a248 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0xf8>
  35a246:	e790      	b.n	35a16a <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x1a>
  35a248:	2100      	movs	r1, #0
  35a24a:	f727 f8b5 	bl	2813b8 <_Z10CustomFreePvi>
  35a24e:	2001      	movs	r0, #1
  35a250:	e78c      	b.n	35a16c <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x1c>
  35a252:	1c28      	adds	r0, r5, #0
  35a254:	491c      	ldr	r1, [pc, #112]	(35a2c8 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x178>)
  35a256:	f003 fefd 	bl	35e054 <_ZN7Widgets5Title9SetTextIdEi>
  35a25a:	e7ed      	b.n	35a238 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0xe8>
  35a25c:	2400      	movs	r4, #0
  35a25e:	2200      	movs	r2, #0
  35a260:	4692      	mov	sl, r2
  35a262:	46a0      	mov	r8, r4
  35a264:	46a3      	mov	fp, r4
  35a266:	46a1      	mov	r9, r4
  35a268:	e00c      	b.n	35a284 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x134>
  35a26a:	682b      	ldr	r3, [r5, #0]
  35a26c:	4652      	mov	r2, sl
  35a26e:	589a      	ldr	r2, [r3, r2]
  35a270:	4691      	mov	r9, r2
  35a272:	2201      	movs	r2, #1
  35a274:	4490      	add	r8, r2
  35a276:	686a      	ldr	r2, [r5, #4]
  35a278:	3401      	adds	r4, #1
  35a27a:	46a2      	mov	sl, r4
  35a27c:	1ad3      	subs	r3, r2, r3
  35a27e:	109b      	asrs	r3, r3, #2
  35a280:	42a3      	cmp	r3, r4
  35a282:	d9ad      	bls.n	35a1e0 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x90>
  35a284:	1c38      	adds	r0, r7, #0
  35a286:	f003 ff59 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  35a28a:	4540      	cmp	r0, r8
  35a28c:	dba8      	blt.n	35a1e0 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x90>
  35a28e:	4653      	mov	r3, sl
  35a290:	009b      	lsls	r3, r3, #2
  35a292:	469a      	mov	sl, r3
  35a294:	682b      	ldr	r3, [r5, #0]
  35a296:	4652      	mov	r2, sl
  35a298:	5898      	ldr	r0, [r3, r2]
  35a29a:	f78d fd09 	bl	2e7cb0 <_ZNK6Script12getMissionIDEv>
  35a29e:	1c01      	adds	r1, r0, #0
  35a2a0:	9801      	ldr	r0, [sp, #4]
  35a2a2:	f78a fcf3 	bl	2e4c8c <_ZNK7Mission7missionEi>
  35a2a6:	4683      	mov	fp, r0
  35a2a8:	2800      	cmp	r0, #0
  35a2aa:	d1de      	bne.n	35a26a <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x11a>
  35a2ac:	682b      	ldr	r3, [r5, #0]
  35a2ae:	e7e2      	b.n	35a276 <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0x126>
  35a2b0:	6960      	ldr	r0, [r4, #20]
  35a2b2:	2800      	cmp	r0, #0
  35a2b4:	d0a1      	beq.n	35a1fa <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0xaa>
  35a2b6:	f78d fcfb 	bl	2e7cb0 <_ZNK6Script12getMissionIDEv>
  35a2ba:	1c01      	adds	r1, r0, #0
  35a2bc:	9801      	ldr	r0, [sp, #4]
  35a2be:	f78a fce5 	bl	2e4c8c <_ZNK7Mission7missionEi>
  35a2c2:	4683      	mov	fp, r0
  35a2c4:	e799      	b.n	35a1fa <_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti+0xaa>
  35a2c6:	46c0      	nop			(mov r8, r8)
  35a2c8:	00001054 	.word	0x00001054
