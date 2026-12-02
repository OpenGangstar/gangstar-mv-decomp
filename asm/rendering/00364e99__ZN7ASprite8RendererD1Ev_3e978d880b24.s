/* _ZN7ASprite8RendererD1Ev
 * ASprite::Renderer::~Renderer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57317
 * Address: 0x00364e99  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57317
 * Status: analysis listing
 */

00364e98 <_ZN7ASprite8RendererD1Ev>:
  364e98:	b570      	push	{r4, r5, r6, lr}
  364e9a:	4b12      	ldr	r3, [pc, #72]	(364ee4 <_ZN7ASprite8RendererD1Ev+0x4c>)
  364e9c:	4a12      	ldr	r2, [pc, #72]	(364ee8 <_ZN7ASprite8RendererD1Ev+0x50>)
  364e9e:	1c04      	adds	r4, r0, #0
  364ea0:	447b      	add	r3, pc
  364ea2:	589a      	ldr	r2, [r3, r2]
  364ea4:	3208      	adds	r2, #8
  364ea6:	6002      	str	r2, [r0, #0]
  364ea8:	4a10      	ldr	r2, [pc, #64]	(364eec <_ZN7ASprite8RendererD1Ev+0x54>)
  364eaa:	589b      	ldr	r3, [r3, r2]
  364eac:	2200      	movs	r2, #0
  364eae:	601a      	str	r2, [r3, #0]
  364eb0:	6945      	ldr	r5, [r0, #20]
  364eb2:	2d00      	cmp	r5, #0
  364eb4:	d004      	beq.n	364ec0 <_ZN7ASprite8RendererD1Ev+0x28>
  364eb6:	682b      	ldr	r3, [r5, #0]
  364eb8:	3b01      	subs	r3, #1
  364eba:	602b      	str	r3, [r5, #0]
  364ebc:	2b00      	cmp	r3, #0
  364ebe:	d00a      	beq.n	364ed6 <_ZN7ASprite8RendererD1Ev+0x3e>
  364ec0:	1c20      	adds	r0, r4, #0
  364ec2:	3008      	adds	r0, #8
  364ec4:	f71e fe7e 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  364ec8:	6860      	ldr	r0, [r4, #4]
  364eca:	2800      	cmp	r0, #0
  364ecc:	d001      	beq.n	364ed2 <_ZN7ASprite8RendererD1Ev+0x3a>
  364ece:	f71d f90d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364ed2:	1c20      	adds	r0, r4, #0
  364ed4:	bd70      	pop	{r4, r5, r6, pc}
  364ed6:	1c28      	adds	r0, r5, #0
  364ed8:	f0c5 fe08 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  364edc:	1c28      	adds	r0, r5, #0
  364ede:	f71c faa1 	bl	281424 <_ZdlPv>
  364ee2:	e7ed      	b.n	364ec0 <_ZN7ASprite8RendererD1Ev+0x28>
  364ee4:	0030ece4 	.word	0x0030ece4
  364ee8:	0000195c 	.word	0x0000195c
  364eec:	0000267c 	.word	0x0000267c
