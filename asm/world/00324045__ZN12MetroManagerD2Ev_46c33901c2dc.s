/* _ZN12MetroManagerD2Ev
 * MetroManager::~MetroManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62224
 * Address: 0x00324045  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62224
 * Status: analysis listing
 */

00324044 <_ZN12MetroManagerD2Ev>:
  324044:	b5f0      	push	{r4, r5, r6, r7, lr}
  324046:	4647      	mov	r7, r8
  324048:	b480      	push	{r7}
  32404a:	4a15      	ldr	r2, [pc, #84]	(3240a0 <_ZN12MetroManagerD2Ev+0x5c>)
  32404c:	6803      	ldr	r3, [r0, #0]
  32404e:	1c06      	adds	r6, r0, #0
  324050:	4690      	mov	r8, r2
  324052:	6842      	ldr	r2, [r0, #4]
  324054:	44f8      	add	r8, pc
  324056:	1ad2      	subs	r2, r2, r3
  324058:	1192      	asrs	r2, r2, #6
  32405a:	2a00      	cmp	r2, #0
  32405c:	d013      	beq.n	324086 <_ZN12MetroManagerD2Ev+0x42>
  32405e:	2500      	movs	r5, #0
  324060:	2400      	movs	r4, #0
  324062:	2700      	movs	r7, #0
  324064:	01ad      	lsls	r5, r5, #6
  324066:	195d      	adds	r5, r3, r5
  324068:	6828      	ldr	r0, [r5, #0]
  32406a:	2800      	cmp	r0, #0
  32406c:	d002      	beq.n	324074 <_ZN12MetroManagerD2Ev+0x30>
  32406e:	6803      	ldr	r3, [r0, #0]
  324070:	691b      	ldr	r3, [r3, #16]
  324072:	4798      	blx	r3
  324074:	602f      	str	r7, [r5, #0]
  324076:	6833      	ldr	r3, [r6, #0]
  324078:	6872      	ldr	r2, [r6, #4]
  32407a:	3401      	adds	r4, #1
  32407c:	1c25      	adds	r5, r4, #0
  32407e:	1ad2      	subs	r2, r2, r3
  324080:	1192      	asrs	r2, r2, #6
  324082:	4294      	cmp	r4, r2
  324084:	d3ee      	bcc.n	324064 <_ZN12MetroManagerD2Ev+0x20>
  324086:	4b07      	ldr	r3, [pc, #28]	(3240a4 <_ZN12MetroManagerD2Ev+0x60>)
  324088:	4642      	mov	r2, r8
  32408a:	1c30      	adds	r0, r6, #0
  32408c:	58d3      	ldr	r3, [r2, r3]
  32408e:	2200      	movs	r2, #0
  324090:	601a      	str	r2, [r3, #0]
  324092:	f7ff ff8f 	bl	323fb4 <_ZNSt6vectorIN12MetroManager9MetroPathE13GameAllocatorIS1_EED1Ev>
  324096:	1c30      	adds	r0, r6, #0
  324098:	bc04      	pop	{r2}
  32409a:	4690      	mov	r8, r2
  32409c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32409e:	46c0      	nop			(mov r8, r8)
  3240a0:	0034fb30 	.word	0x0034fb30
  3240a4:	000020e4 	.word	0x000020e4
