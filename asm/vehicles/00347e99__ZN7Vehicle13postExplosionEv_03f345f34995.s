/* _ZN7Vehicle13postExplosionEv
 * Vehicle::postExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49513
 * Address: 0x00347e99  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49513
 * Status: analysis listing
 */

00347e98 <_ZN7Vehicle13postExplosionEv>:
  347e98:	b510      	push	{r4, lr}
  347e9a:	23e1      	movs	r3, #225
  347e9c:	009b      	lsls	r3, r3, #2
  347e9e:	2200      	movs	r2, #0
  347ea0:	54c2      	strb	r2, [r0, r3]
  347ea2:	4b05      	ldr	r3, [pc, #20]	(347eb8 <_ZN7Vehicle13postExplosionEv+0x20>)
  347ea4:	2201      	movs	r2, #1
  347ea6:	1c04      	adds	r4, r0, #0
  347ea8:	54c2      	strb	r2, [r0, r3]
  347eaa:	f7ff ff57 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  347eae:	1c20      	adds	r0, r4, #0
  347eb0:	f7ff ffd6 	bl	347e60 <_ZN7Vehicle10hideWheelsEv>
  347eb4:	bd10      	pop	{r4, pc}
  347eb6:	46c0      	nop			(mov r8, r8)
  347eb8:	00000385 	.word	0x00000385
