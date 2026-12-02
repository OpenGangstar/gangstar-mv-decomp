/* _Z11GetMetatypei
 * GetMetatype(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64984
 * Address: 0x0032beed  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetMetatype
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64984
 * Status: analysis listing
 */

0032beec <_Z11GetMetatypei>:
  32beec:	b530      	push	{r4, r5, lr}
  32beee:	4b0e      	ldr	r3, [pc, #56]	(32bf28 <_Z11GetMetatypei+0x3c>)
  32bef0:	4a0e      	ldr	r2, [pc, #56]	(32bf2c <_Z11GetMetatypei+0x40>)
  32bef2:	447b      	add	r3, pc
  32bef4:	5899      	ldr	r1, [r3, r2]
  32bef6:	2228      	movs	r2, #40
  32bef8:	5c8a      	ldrb	r2, [r1, r2]
  32befa:	2a00      	cmp	r2, #0
  32befc:	d00e      	beq.n	32bf1c <_Z11GetMetatypei+0x30>
  32befe:	4d0c      	ldr	r5, [pc, #48]	(32bf30 <_Z11GetMetatypei+0x44>)
  32bf00:	2200      	movs	r2, #0
  32bf02:	5959      	ldr	r1, [r3, r5]
  32bf04:	680c      	ldr	r4, [r1, #0]
  32bf06:	4284      	cmp	r4, r0
  32bf08:	d009      	beq.n	32bf1e <_Z11GetMetatypei+0x32>
  32bf0a:	3108      	adds	r1, #8
  32bf0c:	2201      	movs	r2, #1
  32bf0e:	680c      	ldr	r4, [r1, #0]
  32bf10:	4284      	cmp	r4, r0
  32bf12:	d004      	beq.n	32bf1e <_Z11GetMetatypei+0x32>
  32bf14:	3201      	adds	r2, #1
  32bf16:	3108      	adds	r1, #8
  32bf18:	2a0e      	cmp	r2, #14
  32bf1a:	d1f8      	bne.n	32bf0e <_Z11GetMetatypei+0x22>
  32bf1c:	bd30      	pop	{r4, r5, pc}
  32bf1e:	595b      	ldr	r3, [r3, r5]
  32bf20:	00d2      	lsls	r2, r2, #3
  32bf22:	189a      	adds	r2, r3, r2
  32bf24:	6850      	ldr	r0, [r2, #4]
  32bf26:	e7f9      	b.n	32bf1c <_Z11GetMetatypei+0x30>
  32bf28:	00347c92 	.word	0x00347c92
  32bf2c:	00001354 	.word	0x00001354
  32bf30:	00001828 	.word	0x00001828
