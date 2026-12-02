/* _ZNK8SaveGame11BlockWeapon5WriteEP10DataStream
 * SaveGame::BlockWeapon::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48410
 * Address: 0x002cb5e5  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48410
 * Status: analysis listing
 */

002cb5e4 <_ZNK8SaveGame11BlockWeapon5WriteEP10DataStream>:
  2cb5e4:	b570      	push	{r4, r5, r6, lr}
  2cb5e6:	1c05      	adds	r5, r0, #0
  2cb5e8:	1c0c      	adds	r4, r1, #0
  2cb5ea:	f7ff f9b7 	bl	2ca95c <_ZNK11Persistence5Block5WriteEP10DataStream>
  2cb5ee:	68e9      	ldr	r1, [r5, #12]
  2cb5f0:	1c20      	adds	r0, r4, #0
  2cb5f2:	f09e f8af 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2cb5f6:	6969      	ldr	r1, [r5, #20]
  2cb5f8:	1c20      	adds	r0, r4, #0
  2cb5fa:	f09e f8ab 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2cb5fe:	69a9      	ldr	r1, [r5, #24]
  2cb600:	1c20      	adds	r0, r4, #0
  2cb602:	f09e f8a7 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2cb606:	6929      	ldr	r1, [r5, #16]
  2cb608:	1c20      	adds	r0, r4, #0
  2cb60a:	f09e f8a3 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2cb60e:	211c      	movs	r1, #28
  2cb610:	5669      	ldrsb	r1, [r5, r1]
  2cb612:	1c20      	adds	r0, r4, #0
  2cb614:	f09e f94e 	bl	3698b4 <_ZN10DataStream9WriteByteEi>
  2cb618:	bd70      	pop	{r4, r5, r6, pc}
