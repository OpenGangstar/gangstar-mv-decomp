/* _ZN11Persistence11BlockString4ReadEP10DataStream
 * Persistence::BlockString::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66725
 * Address: 0x002caa21  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66725
 * Status: analysis listing
 */

002caa20 <_ZN11Persistence11BlockString4ReadEP10DataStream>:
  2caa20:	b570      	push	{r4, r5, r6, lr}
  2caa22:	1c0e      	adds	r6, r1, #0
  2caa24:	1c04      	adds	r4, r0, #0
  2caa26:	f7ff ffd7 	bl	2ca9d8 <_ZN11Persistence5Block4ReadEP10DataStream>
  2caa2a:	1c30      	adds	r0, r6, #0
  2caa2c:	f09e fe1a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2caa30:	4d0c      	ldr	r5, [pc, #48]	(2caa64 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x44>)
  2caa32:	60e0      	str	r0, [r4, #12]
  2caa34:	447d      	add	r5, pc
  2caa36:	2800      	cmp	r0, #0
  2caa38:	db13      	blt.n	2caa62 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x42>
  2caa3a:	490b      	ldr	r1, [pc, #44]	(2caa68 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x48>)
  2caa3c:	2257      	movs	r2, #87
  2caa3e:	3001      	adds	r0, #1
  2caa40:	1869      	adds	r1, r5, r1
  2caa42:	2302      	movs	r3, #2
  2caa44:	f7b6 fd6c 	bl	281520 <_Z11CustomAllocjPKcii>
  2caa48:	68e2      	ldr	r2, [r4, #12]
  2caa4a:	1c01      	adds	r1, r0, #0
  2caa4c:	6120      	str	r0, [r4, #16]
  2caa4e:	2a00      	cmp	r2, #0
  2caa50:	dd05      	ble.n	2caa5e <_ZN11Persistence11BlockString4ReadEP10DataStream+0x3e>
  2caa52:	6833      	ldr	r3, [r6, #0]
  2caa54:	1c30      	adds	r0, r6, #0
  2caa56:	68db      	ldr	r3, [r3, #12]
  2caa58:	4798      	blx	r3
  2caa5a:	68e2      	ldr	r2, [r4, #12]
  2caa5c:	6921      	ldr	r1, [r4, #16]
  2caa5e:	2300      	movs	r3, #0
  2caa60:	548b      	strb	r3, [r1, r2]
  2caa62:	bd70      	pop	{r4, r5, r6, pc}
  2caa64:	003a9150 	.word	0x003a9150
  2caa68:	fff46f3c 	.word	0xfff46f3c
