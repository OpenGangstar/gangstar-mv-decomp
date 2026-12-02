/* _Z6strRevPc
 * strRev(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64438
 * Address: 0x00365f05  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:strRev; source-marker subsystem differs:persistence
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64438
 * Status: analysis listing
 */

00365f04 <_Z6strRevPc>:
  365f04:	b510      	push	{r4, lr}
  365f06:	1c04      	adds	r4, r0, #0
  365f08:	f718 eac2 	blx	27e490 <_stack+0x1fe490>
  365f0c:	3801      	subs	r0, #1
  365f0e:	1820      	adds	r0, r4, r0
  365f10:	4284      	cmp	r4, r0
  365f12:	d207      	bcs.n	365f24 <_Z6strRevPc+0x20>
  365f14:	7823      	ldrb	r3, [r4, #0]
  365f16:	7802      	ldrb	r2, [r0, #0]
  365f18:	7022      	strb	r2, [r4, #0]
  365f1a:	7003      	strb	r3, [r0, #0]
  365f1c:	3401      	adds	r4, #1
  365f1e:	3801      	subs	r0, #1
  365f20:	4284      	cmp	r4, r0
  365f22:	d3f7      	bcc.n	365f14 <_Z6strRevPc+0x10>
  365f24:	bd10      	pop	{r4, pc}
