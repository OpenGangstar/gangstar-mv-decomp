/* _ZN20SniperControlHandlerD1Ev
 * SniperControlHandler::~SniperControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51519
 * Address: 0x002c34a5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51519
 * Status: analysis listing
 */

002c34a4 <_ZN20SniperControlHandlerD1Ev>:
  2c34a4:	b570      	push	{r4, r5, r6, lr}
  2c34a6:	4d08      	ldr	r5, [pc, #32]	(2c34c8 <_ZN20SniperControlHandlerD1Ev+0x24>)
  2c34a8:	4b08      	ldr	r3, [pc, #32]	(2c34cc <_ZN20SniperControlHandlerD1Ev+0x28>)
  2c34aa:	1c04      	adds	r4, r0, #0
  2c34ac:	447d      	add	r5, pc
  2c34ae:	58eb      	ldr	r3, [r5, r3]
  2c34b0:	3308      	adds	r3, #8
  2c34b2:	6003      	str	r3, [r0, #0]
  2c34b4:	2300      	movs	r3, #0
  2c34b6:	6043      	str	r3, [r0, #4]
  2c34b8:	f7ff ffd8 	bl	2c346c <_ZN20SniperControlHandler10deactivateEv>
  2c34bc:	4b04      	ldr	r3, [pc, #16]	(2c34d0 <_ZN20SniperControlHandlerD1Ev+0x2c>)
  2c34be:	1c20      	adds	r0, r4, #0
  2c34c0:	58eb      	ldr	r3, [r5, r3]
  2c34c2:	3308      	adds	r3, #8
  2c34c4:	6023      	str	r3, [r4, #0]
  2c34c6:	bd70      	pop	{r4, r5, r6, pc}
  2c34c8:	003b06d8 	.word	0x003b06d8
  2c34cc:	00001918 	.word	0x00001918
  2c34d0:	000008ec 	.word	0x000008ec
