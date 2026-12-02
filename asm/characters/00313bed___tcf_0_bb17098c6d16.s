/* __tcf_0
 * __tcf_0
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12048
 * Address: 0x00313bed  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Character.cpp
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: (11659, 'Character.cpp')
 * Alias local source evidence: [(11659, 'Character.cpp')]
 * Alias symbol indices: 12048
 * Status: analysis listing
 */

00313bec <__tcf_0>:
  313bec:	b570      	push	{r4, r5, r6, lr}
  313bee:	4b0a      	ldr	r3, [pc, #40]	(313c18 <__tcf_0+0x2c>)
  313bf0:	4d0a      	ldr	r5, [pc, #40]	(313c1c <__tcf_0+0x30>)
  313bf2:	447b      	add	r3, pc
  313bf4:	595d      	ldr	r5, [r3, r5]
  313bf6:	1c2c      	adds	r4, r5, #0
  313bf8:	3460      	adds	r4, #96
  313bfa:	3d20      	subs	r5, #32
  313bfc:	6960      	ldr	r0, [r4, #20]
  313bfe:	2800      	cmp	r0, #0
  313c00:	d002      	beq.n	313c08 <__tcf_0+0x1c>
  313c02:	2100      	movs	r1, #0
  313c04:	f76d fbd8 	bl	2813b8 <_Z10CustomFreePvi>
  313c08:	1c20      	adds	r0, r4, #0
  313c0a:	300c      	adds	r0, #12
  313c0c:	3c20      	subs	r4, #32
  313c0e:	f160 fa4b 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  313c12:	42ac      	cmp	r4, r5
  313c14:	d1f2      	bne.n	313bfc <__tcf_0+0x10>
  313c16:	bd70      	pop	{r4, r5, r6, pc}
  313c18:	0035ff92 	.word	0x0035ff92
  313c1c:	000023f4 	.word	0x000023f4
