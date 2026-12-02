/* _ZN6Player6enableEv
 * Player::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58373
 * Address: 0x00329001  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58373
 * Status: analysis listing
 */

00329000 <_ZN6Player6enableEv>:
  329000:	b570      	push	{r4, r5, r6, lr}
  329002:	1d05      	adds	r5, r0, #4
  329004:	1c04      	adds	r4, r0, #0
  329006:	1c28      	adds	r0, r5, #0
  329008:	f7e3 fa32 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32900c:	2800      	cmp	r0, #0
  32900e:	d10a      	bne.n	329026 <_ZN6Player6enableEv+0x26>
  329010:	1c28      	adds	r0, r5, #0
  329012:	f7e7 fd57 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  329016:	1c28      	adds	r0, r5, #0
  329018:	f7e7 ff18 	bl	310e4c <_ZN9Character6enableEv>
  32901c:	6823      	ldr	r3, [r4, #0]
  32901e:	1c20      	adds	r0, r4, #0
  329020:	2100      	movs	r1, #0
  329022:	6b5b      	ldr	r3, [r3, #52]
  329024:	4798      	blx	r3
  329026:	bd70      	pop	{r4, r5, r6, pc}
