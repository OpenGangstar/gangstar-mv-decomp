/* _ZN9Character7elevateEf
 * Character::elevate(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65540
 * Address: 0x00313b41  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65540
 * Status: analysis listing
 */

00313b40 <_ZN9Character7elevateEf>:
  313b40:	b570      	push	{r4, r5, r6, lr}
  313b42:	1c05      	adds	r5, r0, #0
  313b44:	6900      	ldr	r0, [r0, #16]
  313b46:	b092      	sub	sp, #72
  313b48:	1c0e      	adds	r6, r1, #0
  313b4a:	6803      	ldr	r3, [r0, #0]
  313b4c:	ac01      	add	r4, sp, #4
  313b4e:	6b9b      	ldr	r3, [r3, #56]
  313b50:	4798      	blx	r3
  313b52:	1c01      	adds	r1, r0, #0
  313b54:	1c20      	adds	r0, r4, #0
  313b56:	f7ff ff33 	bl	3139c0 <_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2>
  313b5a:	2200      	movs	r2, #0
  313b5c:	6ba0      	ldr	r0, [r4, #56]
  313b5e:	1c31      	adds	r1, r6, #0
  313b60:	2340      	movs	r3, #64
  313b62:	54e2      	strb	r2, [r4, r3]
  313b64:	f76b ea3a 	blx	27efdc <_stack+0x1fefdc>
  313b68:	63a0      	str	r0, [r4, #56]
  313b6a:	6928      	ldr	r0, [r5, #16]
  313b6c:	1c21      	adds	r1, r4, #0
  313b6e:	6803      	ldr	r3, [r0, #0]
  313b70:	6bdb      	ldr	r3, [r3, #60]
  313b72:	4798      	blx	r3
  313b74:	6928      	ldr	r0, [r5, #16]
  313b76:	23b8      	movs	r3, #184
  313b78:	2100      	movs	r1, #0
  313b7a:	6802      	ldr	r2, [r0, #0]
  313b7c:	58d3      	ldr	r3, [r2, r3]
  313b7e:	4798      	blx	r3
  313b80:	b012      	add	sp, #72
  313b82:	bd70      	pop	{r4, r5, r6, pc}
