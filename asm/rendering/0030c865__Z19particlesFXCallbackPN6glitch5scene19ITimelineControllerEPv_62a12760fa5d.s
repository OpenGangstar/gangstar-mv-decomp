/* _Z19particlesFXCallbackPN6glitch5scene19ITimelineControllerEPv
 * particlesFXCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61452
 * Address: 0x0030c865  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:particlesFXCallback; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61452
 * Status: analysis listing
 */

0030c864 <_Z19particlesFXCallbackPN6glitch5scene19ITimelineControllerEPv>:
  30c864:	b510      	push	{r4, lr}
  30c866:	1e04      	subs	r4, r0, #0
  30c868:	d009      	beq.n	30c87e <_Z19particlesFXCallbackPN6glitch5scene19ITimelineControllerEPv+0x1a>
  30c86a:	6823      	ldr	r3, [r4, #0]
  30c86c:	6921      	ldr	r1, [r4, #16]
  30c86e:	1c20      	adds	r0, r4, #0
  30c870:	68db      	ldr	r3, [r3, #12]
  30c872:	4798      	blx	r3
  30c874:	6823      	ldr	r3, [r4, #0]
  30c876:	1c20      	adds	r0, r4, #0
  30c878:	2100      	movs	r1, #0
  30c87a:	6c9b      	ldr	r3, [r3, #72]
  30c87c:	4798      	blx	r3
  30c87e:	bd10      	pop	{r4, pc}
