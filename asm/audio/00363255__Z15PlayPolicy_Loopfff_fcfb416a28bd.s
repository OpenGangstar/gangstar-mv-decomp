/* _Z15PlayPolicy_Loopfff
 * PlayPolicy_Loop(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71061
 * Address: 0x00363255  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayPolicy_Loop; source-marker subsystem differs:characters
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71061
 * Status: analysis listing
 */

00363254 <_Z15PlayPolicy_Loopfff>:
  363254:	b570      	push	{r4, r5, r6, lr}
  363256:	1c03      	adds	r3, r0, #0
  363258:	1c08      	adds	r0, r1, #0
  36325a:	1c19      	adds	r1, r3, #0
  36325c:	1c15      	adds	r5, r2, #0
  36325e:	f71b eb22 	blx	27e8a4 <_stack+0x1fe8a4>
  363262:	2100      	movs	r1, #0
  363264:	1c04      	adds	r4, r0, #0
  363266:	1c28      	adds	r0, r5, #0
  363268:	f71b eb88 	blx	27e97c <_stack+0x1fe97c>
  36326c:	2800      	cmp	r0, #0
  36326e:	d110      	bne.n	363292 <_Z15PlayPolicy_Loopfff+0x3e>
  363270:	1c28      	adds	r0, r5, #0
  363272:	1c21      	adds	r1, r4, #0
  363274:	f71b eeb2 	blx	27efdc <_stack+0x1fefdc>
  363278:	1c21      	adds	r1, r4, #0
  36327a:	f71b ecf4 	blx	27ec64 <_stack+0x1fec64>
  36327e:	2100      	movs	r1, #0
  363280:	1c22      	adds	r2, r4, #0
  363282:	1c05      	adds	r5, r0, #0
  363284:	f7ff feb6 	bl	362ff4 <_Z7FSelectfff>
  363288:	1c01      	adds	r1, r0, #0
  36328a:	1c28      	adds	r0, r5, #0
  36328c:	f71b eea6 	blx	27efdc <_stack+0x1fefdc>
  363290:	bd70      	pop	{r4, r5, r6, pc}
  363292:	1c28      	adds	r0, r5, #0
  363294:	1c21      	adds	r1, r4, #0
  363296:	f71b ece6 	blx	27ec64 <_stack+0x1fec64>
  36329a:	e7f9      	b.n	363290 <_Z15PlayPolicy_Loopfff+0x3c>
