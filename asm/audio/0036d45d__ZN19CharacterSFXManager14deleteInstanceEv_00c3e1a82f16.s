/* _ZN19CharacterSFXManager14deleteInstanceEv
 * CharacterSFXManager::deleteInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65230
 * Address: 0x0036d45d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65230
 * Status: analysis listing
 */

0036d45c <_ZN19CharacterSFXManager14deleteInstanceEv>:
  36d45c:	b570      	push	{r4, r5, r6, lr}
  36d45e:	4c08      	ldr	r4, [pc, #32]	(36d480 <_ZN19CharacterSFXManager14deleteInstanceEv+0x24>)
  36d460:	4e08      	ldr	r6, [pc, #32]	(36d484 <_ZN19CharacterSFXManager14deleteInstanceEv+0x28>)
  36d462:	447c      	add	r4, pc
  36d464:	59a3      	ldr	r3, [r4, r6]
  36d466:	681d      	ldr	r5, [r3, #0]
  36d468:	2d00      	cmp	r5, #0
  36d46a:	d005      	beq.n	36d478 <_ZN19CharacterSFXManager14deleteInstanceEv+0x1c>
  36d46c:	1c28      	adds	r0, r5, #0
  36d46e:	f7ff fe67 	bl	36d140 <_ZN19CharacterSFXManagerD1Ev>
  36d472:	1c28      	adds	r0, r5, #0
  36d474:	f713 ffd6 	bl	281424 <_ZdlPv>
  36d478:	59a3      	ldr	r3, [r4, r6]
  36d47a:	2200      	movs	r2, #0
  36d47c:	601a      	str	r2, [r3, #0]
  36d47e:	bd70      	pop	{r4, r5, r6, pc}
  36d480:	00306722 	.word	0x00306722
  36d484:	00000f40 	.word	0x00000f40
