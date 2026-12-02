/* _ZNK7Vehicle12getTireSmokeEv
 * Vehicle::getTireSmoke() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65399
 * Address: 0x00346b15  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65399
 * Status: analysis listing
 */

00346b14 <_ZNK7Vehicle12getTireSmokeEv>:
  346b14:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  346b16:	2584      	movs	r5, #132
  346b18:	4b0e      	ldr	r3, [pc, #56]	(346b54 <_ZNK7Vehicle12getTireSmokeEv+0x40>)
  346b1a:	1c04      	adds	r4, r0, #0
  346b1c:	490e      	ldr	r1, [pc, #56]	(346b58 <_ZNK7Vehicle12getTireSmokeEv+0x44>)
  346b1e:	5940      	ldr	r0, [r0, r5]
  346b20:	447b      	add	r3, pc
  346b22:	1859      	adds	r1, r3, r1
  346b24:	0080      	lsls	r0, r0, #2
  346b26:	2302      	movs	r3, #2
  346b28:	4a0c      	ldr	r2, [pc, #48]	(346b5c <_ZNK7Vehicle12getTireSmokeEv+0x48>)
  346b2a:	f73a fcf9 	bl	281520 <_Z11CustomAllocjPKcii>
  346b2e:	5963      	ldr	r3, [r4, r5]
  346b30:	2b00      	cmp	r3, #0
  346b32:	dd0d      	ble.n	346b50 <_ZNK7Vehicle12getTireSmokeEv+0x3c>
  346b34:	2200      	movs	r2, #0
  346b36:	2300      	movs	r3, #0
  346b38:	2788      	movs	r7, #136
  346b3a:	2684      	movs	r6, #132
  346b3c:	59e5      	ldr	r5, [r4, r7]
  346b3e:	0099      	lsls	r1, r3, #2
  346b40:	3301      	adds	r3, #1
  346b42:	18ad      	adds	r5, r5, r2
  346b44:	686d      	ldr	r5, [r5, #4]
  346b46:	3248      	adds	r2, #72
  346b48:	5045      	str	r5, [r0, r1]
  346b4a:	59a1      	ldr	r1, [r4, r6]
  346b4c:	4299      	cmp	r1, r3
  346b4e:	dcf5      	bgt.n	346b3c <_ZNK7Vehicle12getTireSmokeEv+0x28>
  346b50:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  346b52:	46c0      	nop			(mov r8, r8)
  346b54:	0032d064 	.word	0x0032d064
  346b58:	fff4eccc 	.word	0xfff4eccc
  346b5c:	0000071a 	.word	0x0000071a
