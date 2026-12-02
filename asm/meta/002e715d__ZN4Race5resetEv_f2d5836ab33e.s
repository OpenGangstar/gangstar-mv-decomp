/* _ZN4Race5resetEv
 * Race::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69610
 * Address: 0x002e715d  Size: 0x114
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69610
 * Status: analysis listing
 */

002e715c <_ZN4Race5resetEv>:
  2e715c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e715e:	465f      	mov	r7, fp
  2e7160:	4656      	mov	r6, sl
  2e7162:	464d      	mov	r5, r9
  2e7164:	4644      	mov	r4, r8
  2e7166:	b4f0      	push	{r4, r5, r6, r7}
  2e7168:	4b3d      	ldr	r3, [pc, #244]	(2e7260 <_ZN4Race5resetEv+0x104>)
  2e716a:	4a3e      	ldr	r2, [pc, #248]	(2e7264 <_ZN4Race5resetEv+0x108>)
  2e716c:	2400      	movs	r4, #0
  2e716e:	447b      	add	r3, pc
  2e7170:	589e      	ldr	r6, [r3, r2]
  2e7172:	6144      	str	r4, [r0, #20]
  2e7174:	1c05      	adds	r5, r0, #0
  2e7176:	6830      	ldr	r0, [r6, #0]
  2e7178:	3004      	adds	r0, #4
  2e717a:	f025 f823 	bl	30c1c4 <_ZN9Character15clearFollowPathEv>
  2e717e:	6832      	ldr	r2, [r6, #0]
  2e7180:	23b4      	movs	r3, #180
  2e7182:	00db      	lsls	r3, r3, #3
  2e7184:	50d4      	str	r4, [r2, r3]
  2e7186:	6830      	ldr	r0, [r6, #0]
  2e7188:	4937      	ldr	r1, [pc, #220]	(2e7268 <_ZN4Race5resetEv+0x10c>)
  2e718a:	2201      	movs	r2, #1
  2e718c:	4252      	negs	r2, r2
  2e718e:	5042      	str	r2, [r0, r1]
  2e7190:	68e9      	ldr	r1, [r5, #12]
  2e7192:	612c      	str	r4, [r5, #16]
  2e7194:	2900      	cmp	r1, #0
  2e7196:	dd33      	ble.n	2e7200 <_ZN4Race5resetEv+0xa4>
  2e7198:	4692      	mov	sl, r2
  2e719a:	4a34      	ldr	r2, [pc, #208]	(2e726c <_ZN4Race5resetEv+0x110>)
  2e719c:	2186      	movs	r1, #134
  2e719e:	0049      	lsls	r1, r1, #1
  2e71a0:	1c2c      	adds	r4, r5, #0
  2e71a2:	2700      	movs	r7, #0
  2e71a4:	4688      	mov	r8, r1
  2e71a6:	4691      	mov	r9, r2
  2e71a8:	469b      	mov	fp, r3
  2e71aa:	69a0      	ldr	r0, [r4, #24]
  2e71ac:	4641      	mov	r1, r8
  2e71ae:	6803      	ldr	r3, [r0, #0]
  2e71b0:	585b      	ldr	r3, [r3, r1]
  2e71b2:	4798      	blx	r3
  2e71b4:	1e06      	subs	r6, r0, #0
  2e71b6:	d009      	beq.n	2e71cc <_ZN4Race5resetEv+0x70>
  2e71b8:	1c30      	adds	r0, r6, #0
  2e71ba:	2100      	movs	r1, #0
  2e71bc:	2201      	movs	r2, #1
  2e71be:	f7cf fbbd 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e71c2:	2101      	movs	r1, #1
  2e71c4:	1c30      	adds	r0, r6, #0
  2e71c6:	4249      	negs	r1, r1
  2e71c8:	f7ba fd82 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e71cc:	69a0      	ldr	r0, [r4, #24]
  2e71ce:	f024 fff9 	bl	30c1c4 <_ZN9Character15clearFollowPathEv>
  2e71d2:	69a3      	ldr	r3, [r4, #24]
  2e71d4:	2600      	movs	r6, #0
  2e71d6:	464a      	mov	r2, r9
  2e71d8:	509e      	str	r6, [r3, r2]
  2e71da:	69a3      	ldr	r3, [r4, #24]
  2e71dc:	4652      	mov	r2, sl
  2e71de:	4659      	mov	r1, fp
  2e71e0:	505a      	str	r2, [r3, r1]
  2e71e2:	69a0      	ldr	r0, [r4, #24]
  2e71e4:	2100      	movs	r1, #0
  2e71e6:	f028 fbb5 	bl	30f954 <_ZN9Character18setDriveRecklesslyEb>
  2e71ea:	69a0      	ldr	r0, [r4, #24]
  2e71ec:	21a4      	movs	r1, #164
  2e71ee:	3701      	adds	r7, #1
  2e71f0:	6803      	ldr	r3, [r0, #0]
  2e71f2:	585b      	ldr	r3, [r3, r1]
  2e71f4:	4798      	blx	r3
  2e71f6:	68eb      	ldr	r3, [r5, #12]
  2e71f8:	61a6      	str	r6, [r4, #24]
  2e71fa:	3404      	adds	r4, #4
  2e71fc:	42bb      	cmp	r3, r7
  2e71fe:	dcd4      	bgt.n	2e71aa <_ZN4Race5resetEv+0x4e>
  2e7200:	68a8      	ldr	r0, [r5, #8]
  2e7202:	2300      	movs	r3, #0
  2e7204:	60eb      	str	r3, [r5, #12]
  2e7206:	2800      	cmp	r0, #0
  2e7208:	d008      	beq.n	2e721c <_ZN4Race5resetEv+0xc0>
  2e720a:	2201      	movs	r2, #1
  2e720c:	2100      	movs	r1, #0
  2e720e:	f7cf fb95 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e7212:	68a8      	ldr	r0, [r5, #8]
  2e7214:	23ac      	movs	r3, #172
  2e7216:	6802      	ldr	r2, [r0, #0]
  2e7218:	58d3      	ldr	r3, [r2, r3]
  2e721a:	4798      	blx	r3
  2e721c:	6868      	ldr	r0, [r5, #4]
  2e721e:	2800      	cmp	r0, #0
  2e7220:	d008      	beq.n	2e7234 <_ZN4Race5resetEv+0xd8>
  2e7222:	2201      	movs	r2, #1
  2e7224:	2100      	movs	r1, #0
  2e7226:	f7cf fb89 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e722a:	6868      	ldr	r0, [r5, #4]
  2e722c:	23ac      	movs	r3, #172
  2e722e:	6802      	ldr	r2, [r0, #0]
  2e7230:	58d3      	ldr	r3, [r2, r3]
  2e7232:	4798      	blx	r3
  2e7234:	f06e fe52 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e7238:	2201      	movs	r2, #1
  2e723a:	2113      	movs	r1, #19
  2e723c:	4252      	negs	r2, r2
  2e723e:	2300      	movs	r3, #0
  2e7240:	f06e f818 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2e7244:	f06e fe4a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e7248:	2201      	movs	r2, #1
  2e724a:	210d      	movs	r1, #13
  2e724c:	4252      	negs	r2, r2
  2e724e:	2300      	movs	r3, #0
  2e7250:	f06e f810 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2e7254:	bc3c      	pop	{r2, r3, r4, r5}
  2e7256:	4690      	mov	r8, r2
  2e7258:	4699      	mov	r9, r3
  2e725a:	46a2      	mov	sl, r4
  2e725c:	46ab      	mov	fp, r5
  2e725e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e7260:	0038ca16 	.word	0x0038ca16
  2e7264:	00002844 	.word	0x00002844
  2e7268:	000005a4 	.word	0x000005a4
  2e726c:	0000059c 	.word	0x0000059c
