/* _ZN6Player8addArmorEi
 * Player::addArmor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51554
 * Address: 0x0032828d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51554
 * Status: analysis listing
 */

0032828c <_ZN6Player8addArmorEi>:
  32828c:	b570      	push	{r4, r5, r6, lr}
  32828e:	4b0a      	ldr	r3, [pc, #40]	(3282b8 <_ZN6Player8addArmorEi+0x2c>)
  328290:	4a0a      	ldr	r2, [pc, #40]	(3282bc <_ZN6Player8addArmorEi+0x30>)
  328292:	1c04      	adds	r4, r0, #0
  328294:	447b      	add	r3, pc
  328296:	589b      	ldr	r3, [r3, r2]
  328298:	1c0d      	adds	r5, r1, #0
  32829a:	2101      	movs	r1, #1
  32829c:	6818      	ldr	r0, [r3, #0]
  32829e:	f78d fc77 	bl	2b5b90 <_ZN11CHudManager12pokeArmorBarEb>
  3282a2:	23b0      	movs	r3, #176
  3282a4:	00db      	lsls	r3, r3, #3
  3282a6:	58e2      	ldr	r2, [r4, r3]
  3282a8:	18ad      	adds	r5, r5, r2
  3282aa:	50e5      	str	r5, [r4, r3]
  3282ac:	2dc8      	cmp	r5, #200
  3282ae:	dd01      	ble.n	3282b4 <_ZN6Player8addArmorEi+0x28>
  3282b0:	22c8      	movs	r2, #200
  3282b2:	50e2      	str	r2, [r4, r3]
  3282b4:	bd70      	pop	{r4, r5, r6, pc}
  3282b6:	46c0      	nop			(mov r8, r8)
  3282b8:	0034b8f0 	.word	0x0034b8f0
  3282bc:	000034a4 	.word	0x000034a4
