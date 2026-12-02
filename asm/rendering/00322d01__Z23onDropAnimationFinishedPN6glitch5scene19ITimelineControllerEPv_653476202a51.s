/* _Z23onDropAnimationFinishedPN6glitch5scene19ITimelineControllerEPv
 * onDropAnimationFinished(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66464
 * Address: 0x00322d01  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:onDropAnimationFinished; source-marker subsystem differs:meta
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66464
 * Status: analysis listing
 */

00322d00 <_Z23onDropAnimationFinishedPN6glitch5scene19ITimelineControllerEPv>:
  322d00:	b530      	push	{r4, r5, lr}
  322d02:	680b      	ldr	r3, [r1, #0]
  322d04:	b085      	sub	sp, #20
  322d06:	ad01      	add	r5, sp, #4
  322d08:	1c28      	adds	r0, r5, #0
  322d0a:	6ddb      	ldr	r3, [r3, #92]
  322d0c:	1c0c      	adds	r4, r1, #0
  322d0e:	4798      	blx	r3
  322d10:	2360      	movs	r3, #96
  322d12:	5ee2      	ldrsh	r2, [r4, r3]
  322d14:	2021      	movs	r0, #33
  322d16:	1c29      	adds	r1, r5, #0
  322d18:	2300      	movs	r3, #0
  322d1a:	f7ff ff0d 	bl	322b38 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  322d1e:	1c20      	adds	r0, r4, #0
  322d20:	f7ff fc6e 	bl	322600 <_ZN4Item4lockEv>
  322d24:	b005      	add	sp, #20
  322d26:	bd30      	pop	{r4, r5, pc}
