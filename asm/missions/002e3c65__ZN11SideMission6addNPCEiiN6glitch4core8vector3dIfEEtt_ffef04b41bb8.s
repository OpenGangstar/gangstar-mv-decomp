/* _ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEEtt
 * SideMission::addNPC(int, int, glitch::core::vector3d<float>, unsigned short, unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72363
 * Address: 0x002e3c65  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72363
 * Status: analysis listing
 */

002e3c64 <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEEtt>:
  2e3c64:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e3c66:	b087      	sub	sp, #28
  2e3c68:	1c1e      	adds	r6, r3, #0
  2e3c6a:	ab0c      	add	r3, sp, #48
  2e3c6c:	881b      	ldrh	r3, [r3, #0]
  2e3c6e:	4d0e      	ldr	r5, [pc, #56]	(2e3ca8 <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEEtt+0x44>)
  2e3c70:	1c04      	adds	r4, r0, #0
  2e3c72:	469c      	mov	ip, r3
  2e3c74:	ab0d      	add	r3, sp, #52
  2e3c76:	881f      	ldrh	r7, [r3, #0]
  2e3c78:	4b0c      	ldr	r3, [pc, #48]	(2e3cac <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEEtt+0x48>)
  2e3c7a:	447d      	add	r5, pc
  2e3c7c:	58eb      	ldr	r3, [r5, r3]
  2e3c7e:	6835      	ldr	r5, [r6, #0]
  2e3c80:	6818      	ldr	r0, [r3, #0]
  2e3c82:	9503      	str	r5, [sp, #12]
  2e3c84:	6875      	ldr	r5, [r6, #4]
  2e3c86:	ab03      	add	r3, sp, #12
  2e3c88:	605d      	str	r5, [r3, #4]
  2e3c8a:	68b5      	ldr	r5, [r6, #8]
  2e3c8c:	609d      	str	r5, [r3, #8]
  2e3c8e:	4665      	mov	r5, ip
  2e3c90:	9500      	str	r5, [sp, #0]
  2e3c92:	9701      	str	r7, [sp, #4]
  2e3c94:	f7bb f982 	bl	29ef9c <_ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEEtt>
  2e3c98:	61a0      	str	r0, [r4, #24]
  2e3c9a:	8883      	ldrh	r3, [r0, #4]
  2e3c9c:	2280      	movs	r2, #128
  2e3c9e:	b007      	add	sp, #28
  2e3ca0:	4393      	bics	r3, r2
  2e3ca2:	8083      	strh	r3, [r0, #4]
  2e3ca4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e3ca6:	46c0      	nop			(mov r8, r8)
  2e3ca8:	0038ff0a 	.word	0x0038ff0a
  2e3cac:	000021ac 	.word	0x000021ac
