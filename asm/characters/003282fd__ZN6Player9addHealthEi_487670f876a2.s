/* _ZN6Player9addHealthEi
 * Player::addHealth(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66913
 * Address: 0x003282fd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66913
 * Status: analysis listing
 */

003282fc <_ZN6Player9addHealthEi>:
  3282fc:	b570      	push	{r4, r5, r6, lr}
  3282fe:	4b0a      	ldr	r3, [pc, #40]	(328328 <_ZN6Player9addHealthEi+0x2c>)
  328300:	4a0a      	ldr	r2, [pc, #40]	(32832c <_ZN6Player9addHealthEi+0x30>)
  328302:	1c04      	adds	r4, r0, #0
  328304:	447b      	add	r3, pc
  328306:	589b      	ldr	r3, [r3, r2]
  328308:	1c0d      	adds	r5, r1, #0
  32830a:	2101      	movs	r1, #1
  32830c:	6818      	ldr	r0, [r3, #0]
  32830e:	f78d fc4f 	bl	2b5bb0 <_ZN11CHudManager13pokeHealthBarEb>
  328312:	4a07      	ldr	r2, [pc, #28]	(328330 <_ZN6Player9addHealthEi+0x34>)
  328314:	58a3      	ldr	r3, [r4, r2]
  328316:	18ed      	adds	r5, r5, r3
  328318:	23af      	movs	r3, #175
  32831a:	00db      	lsls	r3, r3, #3
  32831c:	58e3      	ldr	r3, [r4, r3]
  32831e:	50a5      	str	r5, [r4, r2]
  328320:	429d      	cmp	r5, r3
  328322:	dd00      	ble.n	328326 <_ZN6Player9addHealthEi+0x2a>
  328324:	50a3      	str	r3, [r4, r2]
  328326:	bd70      	pop	{r4, r5, r6, pc}
  328328:	0034b880 	.word	0x0034b880
  32832c:	000034a4 	.word	0x000034a4
  328330:	0000057c 	.word	0x0000057c
