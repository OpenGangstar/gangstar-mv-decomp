/* _ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE
 * RenderFX::UnloadTextures(gameswf::player_context*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53432
 * Address: 0x003b1521  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53432
 * Status: analysis listing
 */

003b1520 <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE>:
  3b1520:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b1522:	4657      	mov	r7, sl
  3b1524:	4646      	mov	r6, r8
  3b1526:	b4c0      	push	{r6, r7}
  3b1528:	4b18      	ldr	r3, [pc, #96]	(3b158c <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE+0x6c>)
  3b152a:	4680      	mov	r8, r0
  3b152c:	447b      	add	r3, pc
  3b152e:	2800      	cmp	r0, #0
  3b1530:	d027      	beq.n	3b1582 <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE+0x62>
  3b1532:	4641      	mov	r1, r8
  3b1534:	698b      	ldr	r3, [r1, #24]
  3b1536:	2b00      	cmp	r3, #0
  3b1538:	dd1f      	ble.n	3b157a <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE+0x5a>
  3b153a:	2200      	movs	r2, #0
  3b153c:	4692      	mov	sl, r2
  3b153e:	26a0      	movs	r6, #160
  3b1540:	279c      	movs	r7, #156
  3b1542:	4641      	mov	r1, r8
  3b1544:	694b      	ldr	r3, [r1, #20]
  3b1546:	4651      	mov	r1, sl
  3b1548:	008a      	lsls	r2, r1, #2
  3b154a:	58d0      	ldr	r0, [r2, r3]
  3b154c:	f7d6 fe36 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b1550:	68c5      	ldr	r5, [r0, #12]
  3b1552:	59ab      	ldr	r3, [r5, r6]
  3b1554:	2b00      	cmp	r3, #0
  3b1556:	dd0a      	ble.n	3b156e <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE+0x4e>
  3b1558:	2400      	movs	r4, #0
  3b155a:	59eb      	ldr	r3, [r5, r7]
  3b155c:	00a2      	lsls	r2, r4, #2
  3b155e:	3401      	adds	r4, #1
  3b1560:	58d0      	ldr	r0, [r2, r3]
  3b1562:	6803      	ldr	r3, [r0, #0]
  3b1564:	68db      	ldr	r3, [r3, #12]
  3b1566:	4798      	blx	r3
  3b1568:	59ab      	ldr	r3, [r5, r6]
  3b156a:	429c      	cmp	r4, r3
  3b156c:	dbf5      	blt.n	3b155a <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE+0x3a>
  3b156e:	4641      	mov	r1, r8
  3b1570:	698b      	ldr	r3, [r1, #24]
  3b1572:	2201      	movs	r2, #1
  3b1574:	4492      	add	sl, r2
  3b1576:	459a      	cmp	sl, r3
  3b1578:	dbe3      	blt.n	3b1542 <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE+0x22>
  3b157a:	bc0c      	pop	{r2, r3}
  3b157c:	4690      	mov	r8, r2
  3b157e:	469a      	mov	sl, r3
  3b1580:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b1582:	4a03      	ldr	r2, [pc, #12]	(3b1590 <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE+0x70>)
  3b1584:	589b      	ldr	r3, [r3, r2]
  3b1586:	681b      	ldr	r3, [r3, #0]
  3b1588:	4698      	mov	r8, r3
  3b158a:	e7d2      	b.n	3b1532 <_ZN8RenderFX14UnloadTexturesEPN7gameswf14player_contextE+0x12>
  3b158c:	002c2658 	.word	0x002c2658
  3b1590:	000034b0 	.word	0x000034b0
