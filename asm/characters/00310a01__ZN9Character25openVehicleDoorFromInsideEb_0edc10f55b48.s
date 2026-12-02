/* _ZN9Character25openVehicleDoorFromInsideEb
 * Character::openVehicleDoorFromInside(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63382
 * Address: 0x00310a01  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63382
 * Status: analysis listing
 */

00310a00 <_ZN9Character25openVehicleDoorFromInsideEb>:
  310a00:	b570      	push	{r4, r5, r6, lr}
  310a02:	6802      	ldr	r2, [r0, #0]
  310a04:	23ae      	movs	r3, #174
  310a06:	005b      	lsls	r3, r3, #1
  310a08:	24ab      	movs	r4, #171
  310a0a:	1c05      	adds	r5, r0, #0
  310a0c:	1c0e      	adds	r6, r1, #0
  310a0e:	58d3      	ldr	r3, [r2, r3]
  310a10:	2100      	movs	r1, #0
  310a12:	00e4      	lsls	r4, r4, #3
  310a14:	4798      	blx	r3
  310a16:	5928      	ldr	r0, [r5, r4]
  310a18:	1c31      	adds	r1, r6, #0
  310a1a:	f035 fcb7 	bl	34638c <_ZNK7Vehicle12isDoorClosedEb>
  310a1e:	2800      	cmp	r0, #0
  310a20:	d003      	beq.n	310a2a <_ZN9Character25openVehicleDoorFromInsideEb+0x2a>
  310a22:	5928      	ldr	r0, [r5, r4]
  310a24:	1c31      	adds	r1, r6, #0
  310a26:	f03b fd41 	bl	34c4ac <_ZN7Vehicle8openDoorEb>
  310a2a:	bd70      	pop	{r4, r5, r6, pc}
