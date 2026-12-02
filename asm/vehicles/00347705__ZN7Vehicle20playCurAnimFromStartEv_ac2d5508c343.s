/* _ZN7Vehicle20playCurAnimFromStartEv
 * Vehicle::playCurAnimFromStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71824
 * Address: 0x00347705  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71824
 * Status: analysis listing
 */

00347704 <_ZN7Vehicle20playCurAnimFromStartEv>:
  347704:	b510      	push	{r4, lr}
  347706:	6901      	ldr	r1, [r0, #16]
  347708:	f7ff ffea 	bl	3476e0 <_ZN7Vehicle11getTimelineEPN6glitch5scene10ISceneNodeE>
  34770c:	2800      	cmp	r0, #0
  34770e:	d003      	beq.n	347718 <_ZN7Vehicle20playCurAnimFromStartEv+0x14>
  347710:	6803      	ldr	r3, [r0, #0]
  347712:	6901      	ldr	r1, [r0, #16]
  347714:	68db      	ldr	r3, [r3, #12]
  347716:	4798      	blx	r3
  347718:	bd10      	pop	{r4, pc}
