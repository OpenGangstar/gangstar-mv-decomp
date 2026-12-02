/* _ZN6Script8setStateENS_6eStateEN6Player8eContextE
 * Script::setState(Script::eState, Player::eContext)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57732
 * Address: 0x002e7b01  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57732
 * Status: analysis listing
 */

002e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>:
  2e7b00:	4b0c      	ldr	r3, [pc, #48]	(2e7b34 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x34>)
  2e7b02:	6181      	str	r1, [r0, #24]
  2e7b04:	447b      	add	r3, pc
  2e7b06:	2902      	cmp	r1, #2
  2e7b08:	d000      	beq.n	2e7b0c <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0xc>
  2e7b0a:	4770      	bx	lr
  2e7b0c:	1c51      	adds	r1, r2, #1
  2e7b0e:	d00a      	beq.n	2e7b26 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x26>
  2e7b10:	4909      	ldr	r1, [pc, #36]	(2e7b38 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x38>)
  2e7b12:	585b      	ldr	r3, [r3, r1]
  2e7b14:	6819      	ldr	r1, [r3, #0]
  2e7b16:	4b09      	ldr	r3, [pc, #36]	(2e7b3c <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x3c>)
  2e7b18:	58cb      	ldr	r3, [r1, r3]
  2e7b1a:	429a      	cmp	r2, r3
  2e7b1c:	d001      	beq.n	2e7b22 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x22>
  2e7b1e:	2301      	movs	r3, #1
  2e7b20:	6183      	str	r3, [r0, #24]
  2e7b22:	6202      	str	r2, [r0, #32]
  2e7b24:	e7f1      	b.n	2e7b0a <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0xa>
  2e7b26:	4a04      	ldr	r2, [pc, #16]	(2e7b38 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x38>)
  2e7b28:	589b      	ldr	r3, [r3, r2]
  2e7b2a:	681a      	ldr	r2, [r3, #0]
  2e7b2c:	4b03      	ldr	r3, [pc, #12]	(2e7b3c <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x3c>)
  2e7b2e:	58d2      	ldr	r2, [r2, r3]
  2e7b30:	6202      	str	r2, [r0, #32]
  2e7b32:	e7ea      	b.n	2e7b0a <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0xa>
  2e7b34:	0038c080 	.word	0x0038c080
  2e7b38:	00002844 	.word	0x00002844
  2e7b3c:	00000754 	.word	0x00000754
