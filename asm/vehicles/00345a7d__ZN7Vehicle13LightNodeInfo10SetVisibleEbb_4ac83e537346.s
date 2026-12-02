/* _ZN7Vehicle13LightNodeInfo10SetVisibleEbb
 * Vehicle::LightNodeInfo::SetVisible(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65216
 * Address: 0x00345a7d  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65216
 * Status: analysis listing
 */

00345a7c <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>:
  345a7c:	b570      	push	{r4, r5, r6, lr}
  345a7e:	1c04      	adds	r4, r0, #0
  345a80:	6840      	ldr	r0, [r0, #4]
  345a82:	1c15      	adds	r5, r2, #0
  345a84:	2800      	cmp	r0, #0
  345a86:	d002      	beq.n	345a8e <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb+0x12>
  345a88:	6803      	ldr	r3, [r0, #0]
  345a8a:	6c9b      	ldr	r3, [r3, #72]
  345a8c:	4798      	blx	r3
  345a8e:	68a0      	ldr	r0, [r4, #8]
  345a90:	2800      	cmp	r0, #0
  345a92:	d003      	beq.n	345a9c <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb+0x20>
  345a94:	6803      	ldr	r3, [r0, #0]
  345a96:	1c29      	adds	r1, r5, #0
  345a98:	6c9b      	ldr	r3, [r3, #72]
  345a9a:	4798      	blx	r3
  345a9c:	bd70      	pop	{r4, r5, r6, pc}
