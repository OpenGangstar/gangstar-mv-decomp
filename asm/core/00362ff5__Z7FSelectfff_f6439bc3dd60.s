/* _Z7FSelectfff
 * FSelect(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71404
 * Address: 0x00362ff5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FSelect; source-marker subsystem differs:characters
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71404
 * Status: analysis listing
 */

00362ff4 <_Z7FSelectfff>:
  362ff4:	b570      	push	{r4, r5, r6, lr}
  362ff6:	1c0c      	adds	r4, r1, #0
  362ff8:	2100      	movs	r1, #0
  362ffa:	1c15      	adds	r5, r2, #0
  362ffc:	f71b ecbe 	blx	27e97c <_stack+0x1fe97c>
  363000:	2800      	cmp	r0, #0
  363002:	d100      	bne.n	363006 <_Z7FSelectfff+0x12>
  363004:	1c2c      	adds	r4, r5, #0
  363006:	1c20      	adds	r0, r4, #0
  363008:	bd70      	pop	{r4, r5, r6, pc}
