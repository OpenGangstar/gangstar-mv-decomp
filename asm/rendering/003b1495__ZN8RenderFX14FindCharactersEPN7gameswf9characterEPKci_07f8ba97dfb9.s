/* _ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci
 * RenderFX::FindCharacters(gameswf::character*, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63985
 * Address: 0x003b1495  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63985
 * Status: analysis listing
 */

003b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>:
  3b1494:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b1496:	1c04      	adds	r4, r0, #0
  3b1498:	6880      	ldr	r0, [r0, #8]
  3b149a:	2800      	cmp	r0, #0
  3b149c:	dd06      	ble.n	3b14ac <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci+0x18>
  3b149e:	2000      	movs	r0, #0
  3b14a0:	60a0      	str	r0, [r4, #8]
  3b14a2:	1c20      	adds	r0, r4, #0
  3b14a4:	f7ff ff80 	bl	3b13a8 <_ZN8RenderFX17CollectCharactersEPN7gameswf9characterEPKci>
  3b14a8:	1d20      	adds	r0, r4, #4
  3b14aa:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b14ac:	2800      	cmp	r0, #0
  3b14ae:	daf6      	bge.n	3b149e <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci+0xa>
  3b14b0:	0085      	lsls	r5, r0, #2
  3b14b2:	2700      	movs	r7, #0
  3b14b4:	6866      	ldr	r6, [r4, #4]
  3b14b6:	3001      	adds	r0, #1
  3b14b8:	5177      	str	r7, [r6, r5]
  3b14ba:	3504      	adds	r5, #4
  3b14bc:	2800      	cmp	r0, #0
  3b14be:	d1f9      	bne.n	3b14b4 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci+0x20>
  3b14c0:	e7ed      	b.n	3b149e <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci+0xa>
