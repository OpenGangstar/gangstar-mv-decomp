/* _ZNK11MenuManager17areCheatsUnlockedEv
 * MenuManager::areCheatsUnlocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58828
 * Address: 0x00354901  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58828
 * Status: analysis listing
 */

00354900 <_ZNK11MenuManager17areCheatsUnlockedEv>:
  354900:	22ed      	movs	r2, #237
  354902:	0052      	lsls	r2, r2, #1
  354904:	4b06      	ldr	r3, [pc, #24]	(354920 <_ZNK11MenuManager17areCheatsUnlockedEv+0x20>)
  354906:	5c82      	ldrb	r2, [r0, r2]
  354908:	2000      	movs	r0, #0
  35490a:	447b      	add	r3, pc
  35490c:	2a00      	cmp	r2, #0
  35490e:	d006      	beq.n	35491e <_ZNK11MenuManager17areCheatsUnlockedEv+0x1e>
  354910:	4a04      	ldr	r2, [pc, #16]	(354924 <_ZNK11MenuManager17areCheatsUnlockedEv+0x24>)
  354912:	589b      	ldr	r3, [r3, r2]
  354914:	7818      	ldrb	r0, [r3, #0]
  354916:	2301      	movs	r3, #1
  354918:	4058      	eors	r0, r3
  35491a:	0600      	lsls	r0, r0, #24
  35491c:	0e00      	lsrs	r0, r0, #24
  35491e:	4770      	bx	lr
  354920:	0031f27a 	.word	0x0031f27a
  354924:	00003344 	.word	0x00003344
