/* _ZNK7Vehicle9getTrailsEv
 * Vehicle::getTrails() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61681
 * Address: 0x00346b61  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61681
 * Status: analysis listing
 */

00346b60 <_ZNK7Vehicle9getTrailsEv>:
  346b60:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  346b62:	2584      	movs	r5, #132
  346b64:	4b0e      	ldr	r3, [pc, #56]	(346ba0 <_ZNK7Vehicle9getTrailsEv+0x40>)
  346b66:	1c04      	adds	r4, r0, #0
  346b68:	490e      	ldr	r1, [pc, #56]	(346ba4 <_ZNK7Vehicle9getTrailsEv+0x44>)
  346b6a:	5940      	ldr	r0, [r0, r5]
  346b6c:	447b      	add	r3, pc
  346b6e:	1859      	adds	r1, r3, r1
  346b70:	0080      	lsls	r0, r0, #2
  346b72:	2302      	movs	r3, #2
  346b74:	4a0c      	ldr	r2, [pc, #48]	(346ba8 <_ZNK7Vehicle9getTrailsEv+0x48>)
  346b76:	f73a fcd3 	bl	281520 <_Z11CustomAllocjPKcii>
  346b7a:	5963      	ldr	r3, [r4, r5]
  346b7c:	2b00      	cmp	r3, #0
  346b7e:	dd0d      	ble.n	346b9c <_ZNK7Vehicle9getTrailsEv+0x3c>
  346b80:	2200      	movs	r2, #0
  346b82:	2300      	movs	r3, #0
  346b84:	2788      	movs	r7, #136
  346b86:	2684      	movs	r6, #132
  346b88:	59e5      	ldr	r5, [r4, r7]
  346b8a:	0099      	lsls	r1, r3, #2
  346b8c:	3301      	adds	r3, #1
  346b8e:	18ad      	adds	r5, r5, r2
  346b90:	6c6d      	ldr	r5, [r5, #68]
  346b92:	3248      	adds	r2, #72
  346b94:	5045      	str	r5, [r0, r1]
  346b96:	59a1      	ldr	r1, [r4, r6]
  346b98:	4299      	cmp	r1, r3
  346b9a:	dcf5      	bgt.n	346b88 <_ZNK7Vehicle9getTrailsEv+0x28>
  346b9c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  346b9e:	46c0      	nop			(mov r8, r8)
  346ba0:	0032d018 	.word	0x0032d018
  346ba4:	fff4eccc 	.word	0xfff4eccc
  346ba8:	0000070e 	.word	0x0000070e
