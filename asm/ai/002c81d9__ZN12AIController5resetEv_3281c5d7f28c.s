/* _ZN12AIController5resetEv
 * AIController::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56418
 * Address: 0x002c81d9  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56418
 * Status: analysis listing
 */

002c81d8 <_ZN12AIController5resetEv>:
  2c81d8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c81da:	23c0      	movs	r3, #192
  2c81dc:	58c3      	ldr	r3, [r0, r3]
  2c81de:	1c04      	adds	r4, r0, #0
  2c81e0:	2b00      	cmp	r3, #0
  2c81e2:	d012      	beq.n	2c820a <_ZN12AIController5resetEv+0x32>
  2c81e4:	25c0      	movs	r5, #192
  2c81e6:	006d      	lsls	r5, r5, #1
  2c81e8:	265c      	movs	r6, #92
  2c81ea:	27c0      	movs	r7, #192
  2c81ec:	e002      	b.n	2c81f4 <_ZN12AIController5resetEv+0x1c>
  2c81ee:	f7ff ffe1 	bl	2c81b4 <_ZN12AIController8Decision3popEv>
  2c81f2:	59e3      	ldr	r3, [r4, r7]
  2c81f4:	3b01      	subs	r3, #1
  2c81f6:	1c32      	adds	r2, r6, #0
  2c81f8:	435a      	muls	r2, r3
  2c81fa:	5960      	ldr	r0, [r4, r5]
  2c81fc:	1880      	adds	r0, r0, r2
  2c81fe:	6d82      	ldr	r2, [r0, #88]
  2c8200:	2a00      	cmp	r2, #0
  2c8202:	d1f4      	bne.n	2c81ee <_ZN12AIController5resetEv+0x16>
  2c8204:	51e3      	str	r3, [r4, r7]
  2c8206:	2b00      	cmp	r3, #0
  2c8208:	d1f4      	bne.n	2c81f4 <_ZN12AIController5resetEv+0x1c>
  2c820a:	25be      	movs	r5, #190
  2c820c:	006d      	lsls	r5, r5, #1
  2c820e:	5960      	ldr	r0, [r4, r5]
  2c8210:	26c2      	movs	r6, #194
  2c8212:	0076      	lsls	r6, r6, #1
  2c8214:	235c      	movs	r3, #92
  2c8216:	4343      	muls	r3, r0
  2c8218:	59a0      	ldr	r0, [r4, r6]
  2c821a:	18c0      	adds	r0, r0, r3
  2c821c:	6d83      	ldr	r3, [r0, #88]
  2c821e:	2b00      	cmp	r3, #0
  2c8220:	dd09      	ble.n	2c8236 <_ZN12AIController5resetEv+0x5e>
  2c8222:	275c      	movs	r7, #92
  2c8224:	f7ff ffc6 	bl	2c81b4 <_ZN12AIController8Decision3popEv>
  2c8228:	5960      	ldr	r0, [r4, r5]
  2c822a:	59a3      	ldr	r3, [r4, r6]
  2c822c:	4378      	muls	r0, r7
  2c822e:	1818      	adds	r0, r3, r0
  2c8230:	6d83      	ldr	r3, [r0, #88]
  2c8232:	2b00      	cmp	r3, #0
  2c8234:	dcf6      	bgt.n	2c8224 <_ZN12AIController5resetEv+0x4c>
  2c8236:	23be      	movs	r3, #190
  2c8238:	005b      	lsls	r3, r3, #1
  2c823a:	2200      	movs	r2, #0
  2c823c:	50e2      	str	r2, [r4, r3]
  2c823e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
