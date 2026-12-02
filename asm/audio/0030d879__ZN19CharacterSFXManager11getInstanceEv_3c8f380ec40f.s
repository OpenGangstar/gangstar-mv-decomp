/* _ZN19CharacterSFXManager11getInstanceEv
 * CharacterSFXManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62966
 * Address: 0x0030d879  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62966
 * Status: analysis listing
 */

0030d878 <_ZN19CharacterSFXManager11getInstanceEv>:
  30d878:	b570      	push	{r4, r5, r6, lr}
  30d87a:	4b0a      	ldr	r3, [pc, #40]	(30d8a4 <_ZN19CharacterSFXManager11getInstanceEv+0x2c>)
  30d87c:	4a0a      	ldr	r2, [pc, #40]	(30d8a8 <_ZN19CharacterSFXManager11getInstanceEv+0x30>)
  30d87e:	447b      	add	r3, pc
  30d880:	589d      	ldr	r5, [r3, r2]
  30d882:	682c      	ldr	r4, [r5, #0]
  30d884:	2c00      	cmp	r4, #0
  30d886:	d001      	beq.n	30d88c <_ZN19CharacterSFXManager11getInstanceEv+0x14>
  30d888:	1c20      	adds	r0, r4, #0
  30d88a:	bd70      	pop	{r4, r5, r6, pc}
  30d88c:	4907      	ldr	r1, [pc, #28]	(30d8ac <_ZN19CharacterSFXManager11getInstanceEv+0x34>)
  30d88e:	2230      	movs	r2, #48
  30d890:	2014      	movs	r0, #20
  30d892:	1859      	adds	r1, r3, r1
  30d894:	2301      	movs	r3, #1
  30d896:	f773 fe43 	bl	281520 <_Z11CustomAllocjPKcii>
  30d89a:	1c04      	adds	r4, r0, #0
  30d89c:	f05e ff38 	bl	36c710 <_ZN19CharacterSFXManagerC1Ev>
  30d8a0:	602c      	str	r4, [r5, #0]
  30d8a2:	e7f1      	b.n	30d888 <_ZN19CharacterSFXManager11getInstanceEv+0x10>
  30d8a4:	00366306 	.word	0x00366306
  30d8a8:	00000f40 	.word	0x00000f40
  30d8ac:	fff497d8 	.word	0xfff497d8
