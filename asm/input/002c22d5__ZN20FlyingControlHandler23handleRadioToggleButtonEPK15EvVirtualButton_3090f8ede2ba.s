/* _ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleRadioToggleButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69989
 * Address: 0x002c22d5  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69989
 * Status: analysis listing
 */

002c22d4 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>:
  2c22d4:	b570      	push	{r4, r5, r6, lr}
  2c22d6:	4c16      	ldr	r4, [pc, #88]	(2c2330 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x5c>)
  2c22d8:	688b      	ldr	r3, [r1, #8]
  2c22da:	447c      	add	r4, pc
  2c22dc:	2b02      	cmp	r3, #2
  2c22de:	d000      	beq.n	2c22e2 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xe>
  2c22e0:	bd70      	pop	{r4, r5, r6, pc}
  2c22e2:	4b14      	ldr	r3, [pc, #80]	(2c2334 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x60>)
  2c22e4:	58e3      	ldr	r3, [r4, r3]
  2c22e6:	681b      	ldr	r3, [r3, #0]
  2c22e8:	6f5a      	ldr	r2, [r3, #116]
  2c22ea:	2360      	movs	r3, #96
  2c22ec:	5cd5      	ldrb	r5, [r2, r3]
  2c22ee:	2d00      	cmp	r5, #0
  2c22f0:	d10d      	bne.n	2c230e <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x3a>
  2c22f2:	f7c2 fe53 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c22f6:	f0ac fb75 	bl	36e9e4 <_ZN12SoundManager9stopRadioEv>
  2c22fa:	4b0f      	ldr	r3, [pc, #60]	(2c2338 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x64>)
  2c22fc:	58e3      	ldr	r3, [r4, r3]
  2c22fe:	6818      	ldr	r0, [r3, #0]
  2c2300:	6803      	ldr	r3, [r0, #0]
  2c2302:	6c5b      	ldr	r3, [r3, #68]
  2c2304:	4798      	blx	r3
  2c2306:	4b0d      	ldr	r3, [pc, #52]	(2c233c <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x68>)
  2c2308:	58e3      	ldr	r3, [r4, r3]
  2c230a:	701d      	strb	r5, [r3, #0]
  2c230c:	e7e8      	b.n	2c22e0 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xc>
  2c230e:	f7c2 fe45 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c2312:	2101      	movs	r1, #1
  2c2314:	4249      	negs	r1, r1
  2c2316:	f0ac fe69 	bl	36efec <_ZN12SoundManager9playRadioEi>
  2c231a:	4b07      	ldr	r3, [pc, #28]	(2c2338 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x64>)
  2c231c:	58e3      	ldr	r3, [r4, r3]
  2c231e:	6818      	ldr	r0, [r3, #0]
  2c2320:	6803      	ldr	r3, [r0, #0]
  2c2322:	6c5b      	ldr	r3, [r3, #68]
  2c2324:	4798      	blx	r3
  2c2326:	4b05      	ldr	r3, [pc, #20]	(2c233c <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x68>)
  2c2328:	2201      	movs	r2, #1
  2c232a:	58e3      	ldr	r3, [r4, r3]
  2c232c:	701a      	strb	r2, [r3, #0]
  2c232e:	e7d7      	b.n	2c22e0 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xc>
  2c2330:	003b18aa 	.word	0x003b18aa
  2c2334:	000034a4 	.word	0x000034a4
  2c2338:	00002844 	.word	0x00002844
  2c233c:	000004dc 	.word	0x000004dc
