/* __tcf_0
 * __tcf_0
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2439
 * Address: 0x002a4c09  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:PhysicAttributes.cpp
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: (2366, 'PhysicAttributes.cpp')
 * Alias local source evidence: [(2366, 'PhysicAttributes.cpp')]
 * Alias symbol indices: 2439
 * Status: analysis listing
 */

002a4c08 <__tcf_0>:
  2a4c08:	b510      	push	{r4, lr}
  2a4c0a:	4b0d      	ldr	r3, [pc, #52]	(2a4c40 <__tcf_0+0x38>)
  2a4c0c:	4c0d      	ldr	r4, [pc, #52]	(2a4c44 <__tcf_0+0x3c>)
  2a4c0e:	447b      	add	r3, pc
  2a4c10:	591c      	ldr	r4, [r3, r4]
  2a4c12:	2399      	movs	r3, #153
  2a4c14:	019b      	lsls	r3, r3, #6
  2a4c16:	18e0      	adds	r0, r4, r3
  2a4c18:	f7fe fcb6 	bl	2a3588 <_ZN16DestructibleInfoD1Ev>
  2a4c1c:	4b0a      	ldr	r3, [pc, #40]	(2a4c48 <__tcf_0+0x40>)
  2a4c1e:	18e0      	adds	r0, r4, r3
  2a4c20:	f7fe fcb2 	bl	2a3588 <_ZN16DestructibleInfoD1Ev>
  2a4c24:	2399      	movs	r3, #153
  2a4c26:	015b      	lsls	r3, r3, #5
  2a4c28:	18e0      	adds	r0, r4, r3
  2a4c2a:	f7fe fcad 	bl	2a3588 <_ZN16DestructibleInfoD1Ev>
  2a4c2e:	2399      	movs	r3, #153
  2a4c30:	011b      	lsls	r3, r3, #4
  2a4c32:	18e0      	adds	r0, r4, r3
  2a4c34:	f7fe fca8 	bl	2a3588 <_ZN16DestructibleInfoD1Ev>
  2a4c38:	1c20      	adds	r0, r4, #0
  2a4c3a:	f7fe fca5 	bl	2a3588 <_ZN16DestructibleInfoD1Ev>
  2a4c3e:	bd10      	pop	{r4, pc}
  2a4c40:	003cef76 	.word	0x003cef76
  2a4c44:	00000800 	.word	0x00000800
  2a4c48:	00001cb0 	.word	0x00001cb0
