/* _ZN7ASprite8RendererD2Ev
 * ASprite::Renderer::~Renderer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51015
 * Address: 0x00364f05  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51015
 * Status: analysis listing
 */

00364f04 <_ZN7ASprite8RendererD2Ev>:
  364f04:	b570      	push	{r4, r5, r6, lr}
  364f06:	4b12      	ldr	r3, [pc, #72]	(364f50 <_ZN7ASprite8RendererD2Ev+0x4c>)
  364f08:	4a12      	ldr	r2, [pc, #72]	(364f54 <_ZN7ASprite8RendererD2Ev+0x50>)
  364f0a:	1c04      	adds	r4, r0, #0
  364f0c:	447b      	add	r3, pc
  364f0e:	589a      	ldr	r2, [r3, r2]
  364f10:	3208      	adds	r2, #8
  364f12:	6002      	str	r2, [r0, #0]
  364f14:	4a10      	ldr	r2, [pc, #64]	(364f58 <_ZN7ASprite8RendererD2Ev+0x54>)
  364f16:	589b      	ldr	r3, [r3, r2]
  364f18:	2200      	movs	r2, #0
  364f1a:	601a      	str	r2, [r3, #0]
  364f1c:	6945      	ldr	r5, [r0, #20]
  364f1e:	2d00      	cmp	r5, #0
  364f20:	d004      	beq.n	364f2c <_ZN7ASprite8RendererD2Ev+0x28>
  364f22:	682b      	ldr	r3, [r5, #0]
  364f24:	3b01      	subs	r3, #1
  364f26:	602b      	str	r3, [r5, #0]
  364f28:	2b00      	cmp	r3, #0
  364f2a:	d00a      	beq.n	364f42 <_ZN7ASprite8RendererD2Ev+0x3e>
  364f2c:	1c20      	adds	r0, r4, #0
  364f2e:	3008      	adds	r0, #8
  364f30:	f71e fe48 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  364f34:	6860      	ldr	r0, [r4, #4]
  364f36:	2800      	cmp	r0, #0
  364f38:	d001      	beq.n	364f3e <_ZN7ASprite8RendererD2Ev+0x3a>
  364f3a:	f71d f8d7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364f3e:	1c20      	adds	r0, r4, #0
  364f40:	bd70      	pop	{r4, r5, r6, pc}
  364f42:	1c28      	adds	r0, r5, #0
  364f44:	f0c5 fdd2 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  364f48:	1c28      	adds	r0, r5, #0
  364f4a:	f71c fa6b 	bl	281424 <_ZdlPv>
  364f4e:	e7ed      	b.n	364f2c <_ZN7ASprite8RendererD2Ev+0x28>
  364f50:	0030ec78 	.word	0x0030ec78
  364f54:	0000195c 	.word	0x0000195c
  364f58:	0000267c 	.word	0x0000267c
