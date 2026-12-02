/* _ZNK7EnvZoneeqERKS_
 * EnvZone::operator==(EnvZone const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62644
 * Address: 0x00320d65  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62644
 * Status: analysis listing
 */

00320d64 <_ZNK7EnvZoneeqERKS_>:
  320d64:	6d02      	ldr	r2, [r0, #80]
  320d66:	6d0b      	ldr	r3, [r1, #80]
  320d68:	429a      	cmp	r2, r3
  320d6a:	d001      	beq.n	320d70 <_ZNK7EnvZoneeqERKS_+0xc>
  320d6c:	2000      	movs	r0, #0
  320d6e:	4770      	bx	lr
  320d70:	6c42      	ldr	r2, [r0, #68]
  320d72:	6c4b      	ldr	r3, [r1, #68]
  320d74:	429a      	cmp	r2, r3
  320d76:	d1f9      	bne.n	320d6c <_ZNK7EnvZoneeqERKS_+0x8>
  320d78:	6c82      	ldr	r2, [r0, #72]
  320d7a:	6c8b      	ldr	r3, [r1, #72]
  320d7c:	429a      	cmp	r2, r3
  320d7e:	d1f5      	bne.n	320d6c <_ZNK7EnvZoneeqERKS_+0x8>
  320d80:	6ccb      	ldr	r3, [r1, #76]
  320d82:	6cc0      	ldr	r0, [r0, #76]
  320d84:	1ac0      	subs	r0, r0, r3
  320d86:	4243      	negs	r3, r0
  320d88:	4158      	adcs	r0, r3
  320d8a:	e7f0      	b.n	320d6e <_ZNK7EnvZoneeqERKS_+0xa>
