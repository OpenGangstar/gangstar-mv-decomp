/* _ZNK19CharacterSFXManager11getSoundSetEPKc
 * CharacterSFXManager::getSoundSet(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58356
 * Address: 0x0036bb49  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58356
 * Status: analysis listing
 */

0036bb48 <_ZNK19CharacterSFXManager11getSoundSetEPKc>:
  36bb48:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36bb4a:	6806      	ldr	r6, [r0, #0]
  36bb4c:	1c0f      	adds	r7, r1, #0
  36bb4e:	2e00      	cmp	r6, #0
  36bb50:	dd0f      	ble.n	36bb72 <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x2a>
  36bb52:	6885      	ldr	r5, [r0, #8]
  36bb54:	2400      	movs	r4, #0
  36bb56:	e003      	b.n	36bb60 <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x18>
  36bb58:	3401      	adds	r4, #1
  36bb5a:	3504      	adds	r5, #4
  36bb5c:	42b4      	cmp	r4, r6
  36bb5e:	da08      	bge.n	36bb72 <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x2a>
  36bb60:	682b      	ldr	r3, [r5, #0]
  36bb62:	1c39      	adds	r1, r7, #0
  36bb64:	6f18      	ldr	r0, [r3, #112]
  36bb66:	f712 ee7a 	blx	27e85c <_stack+0x1fe85c>
  36bb6a:	2800      	cmp	r0, #0
  36bb6c:	d1f4      	bne.n	36bb58 <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x10>
  36bb6e:	1c20      	adds	r0, r4, #0
  36bb70:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36bb72:	2401      	movs	r4, #1
  36bb74:	4264      	negs	r4, r4
  36bb76:	e7fa      	b.n	36bb6e <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x26>
