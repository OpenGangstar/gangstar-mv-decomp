/* _ZN9MenuState18UpdateLocalizationEv
 * MenuState::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49430
 * Address: 0x00358bdd  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49430
 * Status: analysis listing
 */

00358bdc <_ZN9MenuState18UpdateLocalizationEv>:
  358bdc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  358bde:	4657      	mov	r7, sl
  358be0:	4646      	mov	r6, r8
  358be2:	b4c0      	push	{r6, r7}
  358be4:	6e01      	ldr	r1, [r0, #96]
  358be6:	1c05      	adds	r5, r0, #0
  358be8:	4688      	mov	r8, r1
  358bea:	f7fd f977 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358bee:	4643      	mov	r3, r8
  358bf0:	1c06      	adds	r6, r0, #0
  358bf2:	2b00      	cmp	r3, #0
  358bf4:	dd1f      	ble.n	358c36 <_ZN9MenuState18UpdateLocalizationEv+0x5a>
  358bf6:	21f4      	movs	r1, #244
  358bf8:	27f6      	movs	r7, #246
  358bfa:	004b      	lsls	r3, r1, #1
  358bfc:	2400      	movs	r4, #0
  358bfe:	007f      	lsls	r7, r7, #1
  358c00:	469a      	mov	sl, r3
  358c02:	e009      	b.n	358c18 <_ZN9MenuState18UpdateLocalizationEv+0x3c>
  358c04:	4651      	mov	r1, sl
  358c06:	5872      	ldr	r2, [r6, r1]
  358c08:	009b      	lsls	r3, r3, #2
  358c0a:	3401      	adds	r4, #1
  358c0c:	5898      	ldr	r0, [r3, r2]
  358c0e:	6803      	ldr	r3, [r0, #0]
  358c10:	699b      	ldr	r3, [r3, #24]
  358c12:	4798      	blx	r3
  358c14:	4544      	cmp	r4, r8
  358c16:	da0e      	bge.n	358c36 <_ZN9MenuState18UpdateLocalizationEv+0x5a>
  358c18:	6deb      	ldr	r3, [r5, #92]
  358c1a:	00a2      	lsls	r2, r4, #2
  358c1c:	58d3      	ldr	r3, [r2, r3]
  358c1e:	2b00      	cmp	r3, #0
  358c20:	db02      	blt.n	358c28 <_ZN9MenuState18UpdateLocalizationEv+0x4c>
  358c22:	59f2      	ldr	r2, [r6, r7]
  358c24:	4293      	cmp	r3, r2
  358c26:	dbed      	blt.n	358c04 <_ZN9MenuState18UpdateLocalizationEv+0x28>
  358c28:	2000      	movs	r0, #0
  358c2a:	6803      	ldr	r3, [r0, #0]
  358c2c:	3401      	adds	r4, #1
  358c2e:	699b      	ldr	r3, [r3, #24]
  358c30:	4798      	blx	r3
  358c32:	4544      	cmp	r4, r8
  358c34:	dbf0      	blt.n	358c18 <_ZN9MenuState18UpdateLocalizationEv+0x3c>
  358c36:	bc0c      	pop	{r2, r3}
  358c38:	4690      	mov	r8, r2
  358c3a:	469a      	mov	sl, r3
  358c3c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
