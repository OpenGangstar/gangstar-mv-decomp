/* _ZN21DrivingControlHandlerD2Ev
 * DrivingControlHandler::~DrivingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54554
 * Address: 0x002c1ee1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54554
 * Status: analysis listing
 */

002c1ee0 <_ZN21DrivingControlHandlerD2Ev>:
  2c1ee0:	b570      	push	{r4, r5, r6, lr}
  2c1ee2:	4d08      	ldr	r5, [pc, #32]	(2c1f04 <_ZN21DrivingControlHandlerD2Ev+0x24>)
  2c1ee4:	4b08      	ldr	r3, [pc, #32]	(2c1f08 <_ZN21DrivingControlHandlerD2Ev+0x28>)
  2c1ee6:	1c04      	adds	r4, r0, #0
  2c1ee8:	447d      	add	r5, pc
  2c1eea:	58eb      	ldr	r3, [r5, r3]
  2c1eec:	3308      	adds	r3, #8
  2c1eee:	6003      	str	r3, [r0, #0]
  2c1ef0:	2300      	movs	r3, #0
  2c1ef2:	6043      	str	r3, [r0, #4]
  2c1ef4:	f7ff ffb2 	bl	2c1e5c <_ZN21DrivingControlHandler10deactivateEv>
  2c1ef8:	4b04      	ldr	r3, [pc, #16]	(2c1f0c <_ZN21DrivingControlHandlerD2Ev+0x2c>)
  2c1efa:	1c20      	adds	r0, r4, #0
  2c1efc:	58eb      	ldr	r3, [r5, r3]
  2c1efe:	3308      	adds	r3, #8
  2c1f00:	6023      	str	r3, [r4, #0]
  2c1f02:	bd70      	pop	{r4, r5, r6, pc}
  2c1f04:	003b1c9c 	.word	0x003b1c9c
  2c1f08:	00002d24 	.word	0x00002d24
  2c1f0c:	000008ec 	.word	0x000008ec
