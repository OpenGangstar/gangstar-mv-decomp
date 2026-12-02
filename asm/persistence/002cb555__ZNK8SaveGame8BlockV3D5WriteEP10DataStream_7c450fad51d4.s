/* _ZNK8SaveGame8BlockV3D5WriteEP10DataStream
 * SaveGame::BlockV3D::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50380
 * Address: 0x002cb555  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50380
 * Status: analysis listing
 */

002cb554 <_ZNK8SaveGame8BlockV3D5WriteEP10DataStream>:
  2cb554:	b570      	push	{r4, r5, r6, lr}
  2cb556:	1c05      	adds	r5, r0, #0
  2cb558:	1c0c      	adds	r4, r1, #0
  2cb55a:	f7ff f9ff 	bl	2ca95c <_ZNK11Persistence5Block5WriteEP10DataStream>
  2cb55e:	68e9      	ldr	r1, [r5, #12]
  2cb560:	1c20      	adds	r0, r4, #0
  2cb562:	f09e f915 	bl	369790 <_ZN10DataStream10WriteFloatEf>
  2cb566:	6929      	ldr	r1, [r5, #16]
  2cb568:	1c20      	adds	r0, r4, #0
  2cb56a:	f09e f911 	bl	369790 <_ZN10DataStream10WriteFloatEf>
  2cb56e:	6969      	ldr	r1, [r5, #20]
  2cb570:	1c20      	adds	r0, r4, #0
  2cb572:	f09e f90d 	bl	369790 <_ZN10DataStream10WriteFloatEf>
  2cb576:	bd70      	pop	{r4, r5, r6, pc}
