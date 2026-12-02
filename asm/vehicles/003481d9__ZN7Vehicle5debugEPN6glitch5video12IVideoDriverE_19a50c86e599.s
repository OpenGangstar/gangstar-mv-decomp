/* _ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE
 * Vehicle::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60617
 * Address: 0x003481d9  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60617
 * Status: analysis listing
 */

003481d8 <_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE>:
  3481d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3481da:	b09d      	sub	sp, #116
  3481dc:	1c04      	adds	r4, r0, #0
  3481de:	466d      	mov	r5, sp
  3481e0:	466b      	mov	r3, sp
  3481e2:	ae0c      	add	r6, sp, #48
  3481e4:	2200      	movs	r2, #0
  3481e6:	601a      	str	r2, [r3, #0]
  3481e8:	605a      	str	r2, [r3, #4]
  3481ea:	609a      	str	r2, [r3, #8]
  3481ec:	330c      	adds	r3, #12
  3481ee:	429e      	cmp	r6, r3
  3481f0:	d1f9      	bne.n	3481e6 <_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE+0xe>
  3481f2:	4a2f      	ldr	r2, [pc, #188]	(3482b0 <_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE+0xd8>)
  3481f4:	1c20      	adds	r0, r4, #0
  3481f6:	4669      	mov	r1, sp
  3481f8:	f7ff fe94 	bl	347f24 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf>
  3481fc:	6823      	ldr	r3, [r4, #0]
  3481fe:	af15      	add	r7, sp, #84
  348200:	1c38      	adds	r0, r7, #0
  348202:	6ddb      	ldr	r3, [r3, #92]
  348204:	1c21      	adds	r1, r4, #0
  348206:	4798      	blx	r3
  348208:	68b8      	ldr	r0, [r7, #8]
  34820a:	4929      	ldr	r1, [pc, #164]	(3482b0 <_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE+0xd8>)
  34820c:	f736 eee6 	blx	27efdc <_stack+0x1fefdc>
  348210:	60a8      	str	r0, [r5, #8]
  348212:	6823      	ldr	r3, [r4, #0]
  348214:	af12      	add	r7, sp, #72
  348216:	1c38      	adds	r0, r7, #0
  348218:	6ddb      	ldr	r3, [r3, #92]
  34821a:	1c21      	adds	r1, r4, #0
  34821c:	4798      	blx	r3
  34821e:	68b8      	ldr	r0, [r7, #8]
  348220:	4923      	ldr	r1, [pc, #140]	(3482b0 <_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE+0xd8>)
  348222:	f736 eedc 	blx	27efdc <_stack+0x1fefdc>
  348226:	6168      	str	r0, [r5, #20]
  348228:	6823      	ldr	r3, [r4, #0]
  34822a:	af0f      	add	r7, sp, #60
  34822c:	1c38      	adds	r0, r7, #0
  34822e:	6ddb      	ldr	r3, [r3, #92]
  348230:	1c21      	adds	r1, r4, #0
  348232:	4798      	blx	r3
  348234:	68b8      	ldr	r0, [r7, #8]
  348236:	491e      	ldr	r1, [pc, #120]	(3482b0 <_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE+0xd8>)
  348238:	f736 eed0 	blx	27efdc <_stack+0x1fefdc>
  34823c:	6228      	str	r0, [r5, #32]
  34823e:	6823      	ldr	r3, [r4, #0]
  348240:	1c30      	adds	r0, r6, #0
  348242:	1c21      	adds	r1, r4, #0
  348244:	6ddb      	ldr	r3, [r3, #92]
  348246:	4798      	blx	r3
  348248:	68b0      	ldr	r0, [r6, #8]
  34824a:	4919      	ldr	r1, [pc, #100]	(3482b0 <_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE+0xd8>)
  34824c:	f736 eec6 	blx	27efdc <_stack+0x1fefdc>
  348250:	2401      	movs	r4, #1
  348252:	4264      	negs	r4, r4
  348254:	ab1b      	add	r3, sp, #108
  348256:	62e8      	str	r0, [r5, #44]
  348258:	ae03      	add	r6, sp, #12
  34825a:	701c      	strb	r4, [r3, #0]
  34825c:	705c      	strb	r4, [r3, #1]
  34825e:	709c      	strb	r4, [r3, #2]
  348260:	70dc      	strb	r4, [r3, #3]
  348262:	4668      	mov	r0, sp
  348264:	1c31      	adds	r1, r6, #0
  348266:	9a1b      	ldr	r2, [sp, #108]
  348268:	f74a fa78 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  34826c:	ab1a      	add	r3, sp, #104
  34826e:	af06      	add	r7, sp, #24
  348270:	701c      	strb	r4, [r3, #0]
  348272:	705c      	strb	r4, [r3, #1]
  348274:	709c      	strb	r4, [r3, #2]
  348276:	70dc      	strb	r4, [r3, #3]
  348278:	1c39      	adds	r1, r7, #0
  34827a:	1c30      	adds	r0, r6, #0
  34827c:	9a1a      	ldr	r2, [sp, #104]
  34827e:	f74a fa6d 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  348282:	ab19      	add	r3, sp, #100
  348284:	ae09      	add	r6, sp, #36
  348286:	701c      	strb	r4, [r3, #0]
  348288:	705c      	strb	r4, [r3, #1]
  34828a:	709c      	strb	r4, [r3, #2]
  34828c:	70dc      	strb	r4, [r3, #3]
  34828e:	1c38      	adds	r0, r7, #0
  348290:	1c31      	adds	r1, r6, #0
  348292:	9a19      	ldr	r2, [sp, #100]
  348294:	f74a fa62 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  348298:	ab18      	add	r3, sp, #96
  34829a:	701c      	strb	r4, [r3, #0]
  34829c:	705c      	strb	r4, [r3, #1]
  34829e:	709c      	strb	r4, [r3, #2]
  3482a0:	70dc      	strb	r4, [r3, #3]
  3482a2:	1c30      	adds	r0, r6, #0
  3482a4:	4669      	mov	r1, sp
  3482a6:	9a18      	ldr	r2, [sp, #96]
  3482a8:	f74a fa58 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3482ac:	b01d      	add	sp, #116
  3482ae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3482b0:	42480000 	.word	0x42480000
