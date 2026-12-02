/* _ZN12MetroManagerD1Ev
 * MetroManager::~MetroManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50754
 * Address: 0x00323fe1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50754
 * Status: analysis listing
 */

00323fe0 <_ZN12MetroManagerD1Ev>:
  323fe0:	b5f0      	push	{r4, r5, r6, r7, lr}
  323fe2:	4647      	mov	r7, r8
  323fe4:	b480      	push	{r7}
  323fe6:	4a15      	ldr	r2, [pc, #84]	(32403c <_ZN12MetroManagerD1Ev+0x5c>)
  323fe8:	6803      	ldr	r3, [r0, #0]
  323fea:	1c06      	adds	r6, r0, #0
  323fec:	4690      	mov	r8, r2
  323fee:	6842      	ldr	r2, [r0, #4]
  323ff0:	44f8      	add	r8, pc
  323ff2:	1ad2      	subs	r2, r2, r3
  323ff4:	1192      	asrs	r2, r2, #6
  323ff6:	2a00      	cmp	r2, #0
  323ff8:	d013      	beq.n	324022 <_ZN12MetroManagerD1Ev+0x42>
  323ffa:	2500      	movs	r5, #0
  323ffc:	2400      	movs	r4, #0
  323ffe:	2700      	movs	r7, #0
  324000:	01ad      	lsls	r5, r5, #6
  324002:	195d      	adds	r5, r3, r5
  324004:	6828      	ldr	r0, [r5, #0]
  324006:	2800      	cmp	r0, #0
  324008:	d002      	beq.n	324010 <_ZN12MetroManagerD1Ev+0x30>
  32400a:	6803      	ldr	r3, [r0, #0]
  32400c:	691b      	ldr	r3, [r3, #16]
  32400e:	4798      	blx	r3
  324010:	602f      	str	r7, [r5, #0]
  324012:	6833      	ldr	r3, [r6, #0]
  324014:	6872      	ldr	r2, [r6, #4]
  324016:	3401      	adds	r4, #1
  324018:	1c25      	adds	r5, r4, #0
  32401a:	1ad2      	subs	r2, r2, r3
  32401c:	1192      	asrs	r2, r2, #6
  32401e:	4294      	cmp	r4, r2
  324020:	d3ee      	bcc.n	324000 <_ZN12MetroManagerD1Ev+0x20>
  324022:	4b07      	ldr	r3, [pc, #28]	(324040 <_ZN12MetroManagerD1Ev+0x60>)
  324024:	4642      	mov	r2, r8
  324026:	1c30      	adds	r0, r6, #0
  324028:	58d3      	ldr	r3, [r2, r3]
  32402a:	2200      	movs	r2, #0
  32402c:	601a      	str	r2, [r3, #0]
  32402e:	f7ff ffc1 	bl	323fb4 <_ZNSt6vectorIN12MetroManager9MetroPathE13GameAllocatorIS1_EED1Ev>
  324032:	1c30      	adds	r0, r6, #0
  324034:	bc04      	pop	{r2}
  324036:	4690      	mov	r8, r2
  324038:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32403a:	46c0      	nop			(mov r8, r8)
  32403c:	0034fb94 	.word	0x0034fb94
  324040:	000020e4 	.word	0x000020e4
