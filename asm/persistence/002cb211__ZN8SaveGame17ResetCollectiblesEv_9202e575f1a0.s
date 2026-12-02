/* _ZN8SaveGame17ResetCollectiblesEv
 * SaveGame::ResetCollectibles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70256
 * Address: 0x002cb211  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70256
 * Status: analysis listing
 */

002cb210 <_ZN8SaveGame17ResetCollectiblesEv>:
  2cb210:	b570      	push	{r4, r5, r6, lr}
  2cb212:	4e1b      	ldr	r6, [pc, #108]	(2cb280 <_ZN8SaveGame17ResetCollectiblesEv+0x70>)
  2cb214:	4b1b      	ldr	r3, [pc, #108]	(2cb284 <_ZN8SaveGame17ResetCollectiblesEv+0x74>)
  2cb216:	2501      	movs	r5, #1
  2cb218:	447e      	add	r6, pc
  2cb21a:	58f1      	ldr	r1, [r6, r3]
  2cb21c:	684b      	ldr	r3, [r1, #4]
  2cb21e:	680a      	ldr	r2, [r1, #0]
  2cb220:	6888      	ldr	r0, [r1, #8]
  2cb222:	68cc      	ldr	r4, [r1, #12]
  2cb224:	4290      	cmp	r0, r2
  2cb226:	d00b      	beq.n	2cb240 <_ZN8SaveGame17ResetCollectiblesEv+0x30>
  2cb228:	6814      	ldr	r4, [r2, #0]
  2cb22a:	1c28      	adds	r0, r5, #0
  2cb22c:	4098      	lsls	r0, r3
  2cb22e:	4320      	orrs	r0, r4
  2cb230:	6010      	str	r0, [r2, #0]
  2cb232:	2b1f      	cmp	r3, #31
  2cb234:	d01e      	beq.n	2cb274 <_ZN8SaveGame17ResetCollectiblesEv+0x64>
  2cb236:	6888      	ldr	r0, [r1, #8]
  2cb238:	3301      	adds	r3, #1
  2cb23a:	68cc      	ldr	r4, [r1, #12]
  2cb23c:	4290      	cmp	r0, r2
  2cb23e:	d1f3      	bne.n	2cb228 <_ZN8SaveGame17ResetCollectiblesEv+0x18>
  2cb240:	429c      	cmp	r4, r3
  2cb242:	d1f1      	bne.n	2cb228 <_ZN8SaveGame17ResetCollectiblesEv+0x18>
  2cb244:	4b10      	ldr	r3, [pc, #64]	(2cb288 <_ZN8SaveGame17ResetCollectiblesEv+0x78>)
  2cb246:	2501      	movs	r5, #1
  2cb248:	58f1      	ldr	r1, [r6, r3]
  2cb24a:	684b      	ldr	r3, [r1, #4]
  2cb24c:	680a      	ldr	r2, [r1, #0]
  2cb24e:	6888      	ldr	r0, [r1, #8]
  2cb250:	68cc      	ldr	r4, [r1, #12]
  2cb252:	4290      	cmp	r0, r2
  2cb254:	d00b      	beq.n	2cb26e <_ZN8SaveGame17ResetCollectiblesEv+0x5e>
  2cb256:	6814      	ldr	r4, [r2, #0]
  2cb258:	1c28      	adds	r0, r5, #0
  2cb25a:	4098      	lsls	r0, r3
  2cb25c:	4320      	orrs	r0, r4
  2cb25e:	6010      	str	r0, [r2, #0]
  2cb260:	2b1f      	cmp	r3, #31
  2cb262:	d00a      	beq.n	2cb27a <_ZN8SaveGame17ResetCollectiblesEv+0x6a>
  2cb264:	6888      	ldr	r0, [r1, #8]
  2cb266:	3301      	adds	r3, #1
  2cb268:	68cc      	ldr	r4, [r1, #12]
  2cb26a:	4290      	cmp	r0, r2
  2cb26c:	d1f3      	bne.n	2cb256 <_ZN8SaveGame17ResetCollectiblesEv+0x46>
  2cb26e:	429c      	cmp	r4, r3
  2cb270:	d1f1      	bne.n	2cb256 <_ZN8SaveGame17ResetCollectiblesEv+0x46>
  2cb272:	bd70      	pop	{r4, r5, r6, pc}
  2cb274:	3204      	adds	r2, #4
  2cb276:	2300      	movs	r3, #0
  2cb278:	e7d2      	b.n	2cb220 <_ZN8SaveGame17ResetCollectiblesEv+0x10>
  2cb27a:	3204      	adds	r2, #4
  2cb27c:	2300      	movs	r3, #0
  2cb27e:	e7e6      	b.n	2cb24e <_ZN8SaveGame17ResetCollectiblesEv+0x3e>
  2cb280:	003a896c 	.word	0x003a896c
  2cb284:	0000315c 	.word	0x0000315c
  2cb288:	00002b18 	.word	0x00002b18
