/* _ZN7Vehicle13LightNodeInfo10SetVisibleEb
 * Vehicle::LightNodeInfo::SetVisible(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49928
 * Address: 0x00345a59  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49928
 * Status: analysis listing
 */

00345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>:
  345a58:	b570      	push	{r4, r5, r6, lr}
  345a5a:	1c04      	adds	r4, r0, #0
  345a5c:	6840      	ldr	r0, [r0, #4]
  345a5e:	1c0d      	adds	r5, r1, #0
  345a60:	2800      	cmp	r0, #0
  345a62:	d002      	beq.n	345a6a <_ZN7Vehicle13LightNodeInfo10SetVisibleEb+0x12>
  345a64:	6803      	ldr	r3, [r0, #0]
  345a66:	6c9b      	ldr	r3, [r3, #72]
  345a68:	4798      	blx	r3
  345a6a:	68a0      	ldr	r0, [r4, #8]
  345a6c:	2800      	cmp	r0, #0
  345a6e:	d003      	beq.n	345a78 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb+0x20>
  345a70:	6803      	ldr	r3, [r0, #0]
  345a72:	1c29      	adds	r1, r5, #0
  345a74:	6c9b      	ldr	r3, [r3, #72]
  345a76:	4798      	blx	r3
  345a78:	bd70      	pop	{r4, r5, r6, pc}
