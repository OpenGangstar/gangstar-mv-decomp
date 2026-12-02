/* _ZNK13ScriptManager13isInCinematicEv
 * ScriptManager::isInCinematic() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63788
 * Address: 0x00306d59  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63788
 * Status: analysis listing
 */

00306d58 <_ZNK13ScriptManager13isInCinematicEv>:
  306d58:	68c0      	ldr	r0, [r0, #12]
  306d5a:	2803      	cmp	r0, #3
  306d5c:	d00b      	beq.n	306d76 <_ZNK13ScriptManager13isInCinematicEv+0x1e>
  306d5e:	2801      	cmp	r0, #1
  306d60:	d009      	beq.n	306d76 <_ZNK13ScriptManager13isInCinematicEv+0x1e>
  306d62:	2802      	cmp	r0, #2
  306d64:	d007      	beq.n	306d76 <_ZNK13ScriptManager13isInCinematicEv+0x1e>
  306d66:	2804      	cmp	r0, #4
  306d68:	d005      	beq.n	306d76 <_ZNK13ScriptManager13isInCinematicEv+0x1e>
  306d6a:	2806      	cmp	r0, #6
  306d6c:	d003      	beq.n	306d76 <_ZNK13ScriptManager13isInCinematicEv+0x1e>
  306d6e:	3805      	subs	r0, #5
  306d70:	4243      	negs	r3, r0
  306d72:	4158      	adcs	r0, r3
  306d74:	e000      	b.n	306d78 <_ZNK13ScriptManager13isInCinematicEv+0x20>
  306d76:	2001      	movs	r0, #1
  306d78:	4770      	bx	lr
