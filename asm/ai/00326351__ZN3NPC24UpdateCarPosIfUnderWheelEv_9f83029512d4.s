/* _ZN3NPC24UpdateCarPosIfUnderWheelEv
 * NPC::UpdateCarPosIfUnderWheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70251
 * Address: 0x00326351  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70251
 * Status: analysis listing
 */

00326350 <_ZN3NPC24UpdateCarPosIfUnderWheelEv>:
  326350:	b530      	push	{r4, r5, lr}
  326352:	24ac      	movs	r4, #172
  326354:	00e4      	lsls	r4, r4, #3
  326356:	5903      	ldr	r3, [r0, r4]
  326358:	b087      	sub	sp, #28
  32635a:	1c05      	adds	r5, r0, #0
  32635c:	2b00      	cmp	r3, #0
  32635e:	d016      	beq.n	32638e <_ZN3NPC24UpdateCarPosIfUnderWheelEv+0x3e>
  326360:	6802      	ldr	r2, [r0, #0]
  326362:	2398      	movs	r3, #152
  326364:	58d3      	ldr	r3, [r2, r3]
  326366:	4798      	blx	r3
  326368:	6803      	ldr	r3, [r0, #0]
  32636a:	6b5b      	ldr	r3, [r3, #52]
  32636c:	4798      	blx	r3
  32636e:	6803      	ldr	r3, [r0, #0]
  326370:	4669      	mov	r1, sp
  326372:	9300      	str	r3, [sp, #0]
  326374:	6843      	ldr	r3, [r0, #4]
  326376:	604b      	str	r3, [r1, #4]
  326378:	6883      	ldr	r3, [r0, #8]
  32637a:	608b      	str	r3, [r1, #8]
  32637c:	68c3      	ldr	r3, [r0, #12]
  32637e:	60cb      	str	r3, [r1, #12]
  326380:	6903      	ldr	r3, [r0, #16]
  326382:	610b      	str	r3, [r1, #16]
  326384:	6943      	ldr	r3, [r0, #20]
  326386:	614b      	str	r3, [r1, #20]
  326388:	5928      	ldr	r0, [r5, r4]
  32638a:	f020 f92d 	bl	3465e8 <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE>
  32638e:	b007      	add	sp, #28
  326390:	bd30      	pop	{r4, r5, pc}
