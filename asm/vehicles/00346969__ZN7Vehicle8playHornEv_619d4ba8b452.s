/* _ZN7Vehicle8playHornEv
 * Vehicle::playHorn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63500
 * Address: 0x00346969  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63500
 * Status: analysis listing
 */

00346968 <_ZN7Vehicle8playHornEv>:
  346968:	b510      	push	{r4, lr}
  34696a:	23a0      	movs	r3, #160
  34696c:	009b      	lsls	r3, r3, #2
  34696e:	1c04      	adds	r4, r0, #0
  346970:	58c0      	ldr	r0, [r0, r3]
  346972:	23cc      	movs	r3, #204
  346974:	2100      	movs	r1, #0
  346976:	6802      	ldr	r2, [r0, #0]
  346978:	58d3      	ldr	r3, [r2, r3]
  34697a:	4798      	blx	r3
  34697c:	23ab      	movs	r3, #171
  34697e:	009b      	lsls	r3, r3, #2
  346980:	2201      	movs	r2, #1
  346982:	54e2      	strb	r2, [r4, r3]
  346984:	bd10      	pop	{r4, pc}
