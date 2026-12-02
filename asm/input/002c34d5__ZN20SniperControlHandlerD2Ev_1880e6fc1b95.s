/* _ZN20SniperControlHandlerD2Ev
 * SniperControlHandler::~SniperControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59930
 * Address: 0x002c34d5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59930
 * Status: analysis listing
 */

002c34d4 <_ZN20SniperControlHandlerD2Ev>:
  2c34d4:	b570      	push	{r4, r5, r6, lr}
  2c34d6:	4d08      	ldr	r5, [pc, #32]	(2c34f8 <_ZN20SniperControlHandlerD2Ev+0x24>)
  2c34d8:	4b08      	ldr	r3, [pc, #32]	(2c34fc <_ZN20SniperControlHandlerD2Ev+0x28>)
  2c34da:	1c04      	adds	r4, r0, #0
  2c34dc:	447d      	add	r5, pc
  2c34de:	58eb      	ldr	r3, [r5, r3]
  2c34e0:	3308      	adds	r3, #8
  2c34e2:	6003      	str	r3, [r0, #0]
  2c34e4:	2300      	movs	r3, #0
  2c34e6:	6043      	str	r3, [r0, #4]
  2c34e8:	f7ff ffc0 	bl	2c346c <_ZN20SniperControlHandler10deactivateEv>
  2c34ec:	4b04      	ldr	r3, [pc, #16]	(2c3500 <_ZN20SniperControlHandlerD2Ev+0x2c>)
  2c34ee:	1c20      	adds	r0, r4, #0
  2c34f0:	58eb      	ldr	r3, [r5, r3]
  2c34f2:	3308      	adds	r3, #8
  2c34f4:	6023      	str	r3, [r4, #0]
  2c34f6:	bd70      	pop	{r4, r5, r6, pc}
  2c34f8:	003b06a8 	.word	0x003b06a8
  2c34fc:	00001918 	.word	0x00001918
  2c3500:	000008ec 	.word	0x000008ec
