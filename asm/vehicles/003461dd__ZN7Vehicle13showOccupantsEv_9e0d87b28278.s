/* _ZN7Vehicle13showOccupantsEv
 * Vehicle::showOccupants()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71391
 * Address: 0x003461dd  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71391
 * Status: analysis listing
 */

003461dc <_ZN7Vehicle13showOccupantsEv>:
  3461dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3461de:	4657      	mov	r7, sl
  3461e0:	464e      	mov	r6, r9
  3461e2:	4645      	mov	r5, r8
  3461e4:	b4e0      	push	{r5, r6, r7}
  3461e6:	23a0      	movs	r3, #160
  3461e8:	009b      	lsls	r3, r3, #2
  3461ea:	1c05      	adds	r5, r0, #0
  3461ec:	58c0      	ldr	r0, [r0, r3]
  3461ee:	2800      	cmp	r0, #0
  3461f0:	d007      	beq.n	346202 <_ZN7Vehicle13showOccupantsEv+0x26>
  3461f2:	6902      	ldr	r2, [r0, #16]
  3461f4:	2a00      	cmp	r2, #0
  3461f6:	d037      	beq.n	346268 <_ZN7Vehicle13showOccupantsEv+0x8c>
  3461f8:	238e      	movs	r3, #142
  3461fa:	005b      	lsls	r3, r3, #1
  3461fc:	58d3      	ldr	r3, [r2, r3]
  3461fe:	07d9      	lsls	r1, r3, #31
  346200:	d532      	bpl.n	346268 <_ZN7Vehicle13showOccupantsEv+0x8c>
  346202:	4e1d      	ldr	r6, [pc, #116]	(346278 <_ZN7Vehicle13showOccupantsEv+0x9c>)
  346204:	2782      	movs	r7, #130
  346206:	00ff      	lsls	r7, r7, #3
  346208:	59eb      	ldr	r3, [r5, r7]
  34620a:	59aa      	ldr	r2, [r5, r6]
  34620c:	4293      	cmp	r3, r2
  34620e:	d026      	beq.n	34625e <_ZN7Vehicle13showOccupantsEv+0x82>
  346210:	1ad2      	subs	r2, r2, r3
  346212:	1092      	asrs	r2, r2, #2
  346214:	2a00      	cmp	r2, #0
  346216:	d022      	beq.n	34625e <_ZN7Vehicle13showOccupantsEv+0x82>
  346218:	21ae      	movs	r1, #174
  34621a:	0049      	lsls	r1, r1, #1
  34621c:	4689      	mov	r9, r1
  34621e:	218e      	movs	r1, #142
  346220:	0049      	lsls	r1, r1, #1
  346222:	4688      	mov	r8, r1
  346224:	2101      	movs	r1, #1
  346226:	2200      	movs	r2, #0
  346228:	2400      	movs	r4, #0
  34622a:	468a      	mov	sl, r1
  34622c:	0092      	lsls	r2, r2, #2
  34622e:	58d0      	ldr	r0, [r2, r3]
  346230:	2800      	cmp	r0, #0
  346232:	d00c      	beq.n	34624e <_ZN7Vehicle13showOccupantsEv+0x72>
  346234:	6903      	ldr	r3, [r0, #16]
  346236:	2b00      	cmp	r3, #0
  346238:	d004      	beq.n	346244 <_ZN7Vehicle13showOccupantsEv+0x68>
  34623a:	4642      	mov	r2, r8
  34623c:	589b      	ldr	r3, [r3, r2]
  34623e:	4651      	mov	r1, sl
  346240:	420b      	tst	r3, r1
  346242:	d104      	bne.n	34624e <_ZN7Vehicle13showOccupantsEv+0x72>
  346244:	6803      	ldr	r3, [r0, #0]
  346246:	464a      	mov	r2, r9
  346248:	2100      	movs	r1, #0
  34624a:	589b      	ldr	r3, [r3, r2]
  34624c:	4798      	blx	r3
  34624e:	59eb      	ldr	r3, [r5, r7]
  346250:	59a9      	ldr	r1, [r5, r6]
  346252:	3401      	adds	r4, #1
  346254:	1c22      	adds	r2, r4, #0
  346256:	1ac9      	subs	r1, r1, r3
  346258:	1089      	asrs	r1, r1, #2
  34625a:	42a1      	cmp	r1, r4
  34625c:	d8e6      	bhi.n	34622c <_ZN7Vehicle13showOccupantsEv+0x50>
  34625e:	bc1c      	pop	{r2, r3, r4}
  346260:	4690      	mov	r8, r2
  346262:	4699      	mov	r9, r3
  346264:	46a2      	mov	sl, r4
  346266:	bdf0      	pop	{r4, r5, r6, r7, pc}
  346268:	6802      	ldr	r2, [r0, #0]
  34626a:	23ae      	movs	r3, #174
  34626c:	005b      	lsls	r3, r3, #1
  34626e:	58d3      	ldr	r3, [r2, r3]
  346270:	2100      	movs	r1, #0
  346272:	4798      	blx	r3
  346274:	e7c5      	b.n	346202 <_ZN7Vehicle13showOccupantsEv+0x26>
  346276:	46c0      	nop			(mov r8, r8)
  346278:	00000414 	.word	0x00000414
