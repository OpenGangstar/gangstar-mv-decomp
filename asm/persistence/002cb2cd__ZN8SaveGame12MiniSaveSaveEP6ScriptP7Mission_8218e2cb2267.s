/* _ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission
 * SaveGame::MiniSaveSave(Script*, Mission*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71131
 * Address: 0x002cb2cd  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71131
 * Status: analysis listing
 */

002cb2cc <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission>:
  2cb2cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cb2ce:	4647      	mov	r7, r8
  2cb2d0:	b480      	push	{r7}
  2cb2d2:	4c18      	ldr	r4, [pc, #96]	(2cb334 <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission+0x68>)
  2cb2d4:	4b18      	ldr	r3, [pc, #96]	(2cb338 <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission+0x6c>)
  2cb2d6:	1c0f      	adds	r7, r1, #0
  2cb2d8:	447c      	add	r4, pc
  2cb2da:	58e6      	ldr	r6, [r4, r3]
  2cb2dc:	b084      	sub	sp, #16
  2cb2de:	ad01      	add	r5, sp, #4
  2cb2e0:	6833      	ldr	r3, [r6, #0]
  2cb2e2:	1c28      	adds	r0, r5, #0
  2cb2e4:	4690      	mov	r8, r2
  2cb2e6:	1d19      	adds	r1, r3, #4
  2cb2e8:	685b      	ldr	r3, [r3, #4]
  2cb2ea:	6ddb      	ldr	r3, [r3, #92]
  2cb2ec:	4798      	blx	r3
  2cb2ee:	4b13      	ldr	r3, [pc, #76]	(2cb33c <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission+0x70>)
  2cb2f0:	58e4      	ldr	r4, [r4, r3]
  2cb2f2:	9b01      	ldr	r3, [sp, #4]
  2cb2f4:	6023      	str	r3, [r4, #0]
  2cb2f6:	686b      	ldr	r3, [r5, #4]
  2cb2f8:	6063      	str	r3, [r4, #4]
  2cb2fa:	68ab      	ldr	r3, [r5, #8]
  2cb2fc:	60a3      	str	r3, [r4, #8]
  2cb2fe:	6833      	ldr	r3, [r6, #0]
  2cb300:	1d18      	adds	r0, r3, #4
  2cb302:	685b      	ldr	r3, [r3, #4]
  2cb304:	6e1b      	ldr	r3, [r3, #96]
  2cb306:	4798      	blx	r3
  2cb308:	6803      	ldr	r3, [r0, #0]
  2cb30a:	4642      	mov	r2, r8
  2cb30c:	b004      	add	sp, #16
  2cb30e:	60e3      	str	r3, [r4, #12]
  2cb310:	6843      	ldr	r3, [r0, #4]
  2cb312:	6123      	str	r3, [r4, #16]
  2cb314:	6883      	ldr	r3, [r0, #8]
  2cb316:	6163      	str	r3, [r4, #20]
  2cb318:	68c3      	ldr	r3, [r0, #12]
  2cb31a:	61e7      	str	r7, [r4, #28]
  2cb31c:	61a3      	str	r3, [r4, #24]
  2cb31e:	68bb      	ldr	r3, [r7, #8]
  2cb320:	6262      	str	r2, [r4, #36]
  2cb322:	6223      	str	r3, [r4, #32]
  2cb324:	6853      	ldr	r3, [r2, #4]
  2cb326:	2201      	movs	r2, #1
  2cb328:	62a3      	str	r3, [r4, #40]
  2cb32a:	232c      	movs	r3, #44
  2cb32c:	54e2      	strb	r2, [r4, r3]
  2cb32e:	bc04      	pop	{r2}
  2cb330:	4690      	mov	r8, r2
  2cb332:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cb334:	003a88ac 	.word	0x003a88ac
  2cb338:	00002844 	.word	0x00002844
  2cb33c:	00001ec4 	.word	0x00001ec4
