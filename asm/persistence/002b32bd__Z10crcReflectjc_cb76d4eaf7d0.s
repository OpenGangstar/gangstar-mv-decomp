/* _Z10crcReflectjc
 * crcReflect(unsigned int, char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49905
 * Address: 0x002b32bd  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:crcReflect; source-marker subsystem differs:world
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49905
 * Status: analysis listing
 */

002b32bc <_Z10crcReflectjc>:
  2b32bc:	b570      	push	{r4, r5, r6, lr}
  2b32be:	1c03      	adds	r3, r0, #0
  2b32c0:	2000      	movs	r0, #0
  2b32c2:	2900      	cmp	r1, #0
  2b32c4:	dd0c      	ble.n	2b32e0 <_Z10crcReflectjc+0x24>
  2b32c6:	2201      	movs	r2, #1
  2b32c8:	2401      	movs	r4, #1
  2b32ca:	e000      	b.n	2b32ce <_Z10crcReflectjc+0x12>
  2b32cc:	085b      	lsrs	r3, r3, #1
  2b32ce:	4223      	tst	r3, r4
  2b32d0:	d003      	beq.n	2b32da <_Z10crcReflectjc+0x1e>
  2b32d2:	1a8d      	subs	r5, r1, r2
  2b32d4:	1c26      	adds	r6, r4, #0
  2b32d6:	40ae      	lsls	r6, r5
  2b32d8:	4330      	orrs	r0, r6
  2b32da:	3201      	adds	r2, #1
  2b32dc:	428a      	cmp	r2, r1
  2b32de:	ddf5      	ble.n	2b32cc <_Z10crcReflectjc+0x10>
  2b32e0:	bd70      	pop	{r4, r5, r6, pc}
