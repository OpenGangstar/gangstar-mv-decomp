/* _ZNK8SaveGame9BlockAmmo5WriteEP10DataStream
 * SaveGame::BlockAmmo::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51262
 * Address: 0x002cb59d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51262
 * Status: analysis listing
 */

002cb59c <_ZNK8SaveGame9BlockAmmo5WriteEP10DataStream>:
  2cb59c:	b570      	push	{r4, r5, r6, lr}
  2cb59e:	1c05      	adds	r5, r0, #0
  2cb5a0:	1c0c      	adds	r4, r1, #0
  2cb5a2:	f7ff f9db 	bl	2ca95c <_ZNK11Persistence5Block5WriteEP10DataStream>
  2cb5a6:	68e9      	ldr	r1, [r5, #12]
  2cb5a8:	1c20      	adds	r0, r4, #0
  2cb5aa:	f09e f8d3 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2cb5ae:	6929      	ldr	r1, [r5, #16]
  2cb5b0:	1c20      	adds	r0, r4, #0
  2cb5b2:	f09e f8cf 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2cb5b6:	6969      	ldr	r1, [r5, #20]
  2cb5b8:	1c20      	adds	r0, r4, #0
  2cb5ba:	f09e f8cb 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2cb5be:	bd70      	pop	{r4, r5, r6, pc}
