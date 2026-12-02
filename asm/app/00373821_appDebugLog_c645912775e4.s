/* appDebugLog
 * appDebugLog
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49342
 * Address: 0x00373821  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android application platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49342
 * Status: analysis listing
 */

00373820 <appDebugLog>:
  373820:	b510      	push	{r4, lr}
  373822:	1c03      	adds	r3, r0, #0
  373824:	1c0a      	adds	r2, r1, #0
  373826:	2004      	movs	r0, #4
  373828:	1c19      	adds	r1, r3, #0
  37382a:	f70b e9a4 	blx	27eb74 <_stack+0x1feb74>
  37382e:	bd10      	pop	{r4, pc}
