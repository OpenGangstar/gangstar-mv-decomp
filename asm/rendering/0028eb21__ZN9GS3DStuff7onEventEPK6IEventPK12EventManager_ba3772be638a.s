/* _ZN9GS3DStuff7onEventEPK6IEventPK12EventManager
 * GS3DStuff::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54970
 * Address: 0x0028eb21  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54970
 * Status: analysis listing
 */

0028eb20 <_ZN9GS3DStuff7onEventEPK6IEventPK12EventManager>:
  28eb20:	b510      	push	{r4, lr}
  28eb22:	680b      	ldr	r3, [r1, #0]
  28eb24:	1c0c      	adds	r4, r1, #0
  28eb26:	1c08      	adds	r0, r1, #0
  28eb28:	689b      	ldr	r3, [r3, #8]
  28eb2a:	4798      	blx	r3
  28eb2c:	6823      	ldr	r3, [r4, #0]
  28eb2e:	1c20      	adds	r0, r4, #0
  28eb30:	689b      	ldr	r3, [r3, #8]
  28eb32:	4798      	blx	r3
  28eb34:	bd10      	pop	{r4, pc}
