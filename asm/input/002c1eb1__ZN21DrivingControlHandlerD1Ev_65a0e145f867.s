/* _ZN21DrivingControlHandlerD1Ev
 * DrivingControlHandler::~DrivingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49736
 * Address: 0x002c1eb1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49736
 * Status: analysis listing
 */

002c1eb0 <_ZN21DrivingControlHandlerD1Ev>:
  2c1eb0:	b570      	push	{r4, r5, r6, lr}
  2c1eb2:	4d08      	ldr	r5, [pc, #32]	(2c1ed4 <_ZN21DrivingControlHandlerD1Ev+0x24>)
  2c1eb4:	4b08      	ldr	r3, [pc, #32]	(2c1ed8 <_ZN21DrivingControlHandlerD1Ev+0x28>)
  2c1eb6:	1c04      	adds	r4, r0, #0
  2c1eb8:	447d      	add	r5, pc
  2c1eba:	58eb      	ldr	r3, [r5, r3]
  2c1ebc:	3308      	adds	r3, #8
  2c1ebe:	6003      	str	r3, [r0, #0]
  2c1ec0:	2300      	movs	r3, #0
  2c1ec2:	6043      	str	r3, [r0, #4]
  2c1ec4:	f7ff ffca 	bl	2c1e5c <_ZN21DrivingControlHandler10deactivateEv>
  2c1ec8:	4b04      	ldr	r3, [pc, #16]	(2c1edc <_ZN21DrivingControlHandlerD1Ev+0x2c>)
  2c1eca:	1c20      	adds	r0, r4, #0
  2c1ecc:	58eb      	ldr	r3, [r5, r3]
  2c1ece:	3308      	adds	r3, #8
  2c1ed0:	6023      	str	r3, [r4, #0]
  2c1ed2:	bd70      	pop	{r4, r5, r6, pc}
  2c1ed4:	003b1ccc 	.word	0x003b1ccc
  2c1ed8:	00002d24 	.word	0x00002d24
  2c1edc:	000008ec 	.word	0x000008ec
