/* _ZN20OnFootControlHandlerD2Ev
 * OnFootControlHandler::~OnFootControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68588
 * Address: 0x002c312d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68588
 * Status: analysis listing
 */

002c312c <_ZN20OnFootControlHandlerD2Ev>:
  2c312c:	b570      	push	{r4, r5, r6, lr}
  2c312e:	4d08      	ldr	r5, [pc, #32]	(2c3150 <_ZN20OnFootControlHandlerD2Ev+0x24>)
  2c3130:	4b08      	ldr	r3, [pc, #32]	(2c3154 <_ZN20OnFootControlHandlerD2Ev+0x28>)
  2c3132:	1c04      	adds	r4, r0, #0
  2c3134:	447d      	add	r5, pc
  2c3136:	58eb      	ldr	r3, [r5, r3]
  2c3138:	3308      	adds	r3, #8
  2c313a:	6003      	str	r3, [r0, #0]
  2c313c:	2300      	movs	r3, #0
  2c313e:	6043      	str	r3, [r0, #4]
  2c3140:	f7ff ffc0 	bl	2c30c4 <_ZN20OnFootControlHandler10deactivateEv>
  2c3144:	4b04      	ldr	r3, [pc, #16]	(2c3158 <_ZN20OnFootControlHandlerD2Ev+0x2c>)
  2c3146:	1c20      	adds	r0, r4, #0
  2c3148:	58eb      	ldr	r3, [r5, r3]
  2c314a:	3308      	adds	r3, #8
  2c314c:	6023      	str	r3, [r4, #0]
  2c314e:	bd70      	pop	{r4, r5, r6, pc}
  2c3150:	003b0a50 	.word	0x003b0a50
  2c3154:	00000990 	.word	0x00000990
  2c3158:	000008ec 	.word	0x000008ec
