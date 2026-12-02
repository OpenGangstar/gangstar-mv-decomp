/* _ZN7Vehicle20getClosestEntryPointERK9Character
 * Vehicle::getClosestEntryPoint(Character const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69753
 * Address: 0x00346c51  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69753
 * Status: analysis listing
 */

00346c50 <_ZN7Vehicle20getClosestEntryPointERK9Character>:
  346c50:	b5f0      	push	{r4, r5, r6, r7, lr}
  346c52:	465f      	mov	r7, fp
  346c54:	4656      	mov	r6, sl
  346c56:	464d      	mov	r5, r9
  346c58:	4644      	mov	r4, r8
  346c5a:	b4f0      	push	{r4, r5, r6, r7}
  346c5c:	680b      	ldr	r3, [r1, #0]
  346c5e:	b08f      	sub	sp, #60
  346c60:	af0b      	add	r7, sp, #44
  346c62:	1c04      	adds	r4, r0, #0
  346c64:	6ddb      	ldr	r3, [r3, #92]
  346c66:	1c38      	adds	r0, r7, #0
  346c68:	1c0d      	adds	r5, r1, #0
  346c6a:	4798      	blx	r3
  346c6c:	23a8      	movs	r3, #168
  346c6e:	005b      	lsls	r3, r3, #1
  346c70:	58e1      	ldr	r1, [r4, r3]
  346c72:	2900      	cmp	r1, #0
  346c74:	d100      	bne.n	346c78 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x28>
  346c76:	e085      	b.n	346d84 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x134>
  346c78:	26aa      	movs	r6, #170
  346c7a:	0076      	lsls	r6, r6, #1
  346c7c:	59a3      	ldr	r3, [r4, r6]
  346c7e:	2b00      	cmp	r3, #0
  346c80:	d100      	bne.n	346c84 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x34>
  346c82:	e07f      	b.n	346d84 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x134>
  346c84:	aa08      	add	r2, sp, #32
  346c86:	1c10      	adds	r0, r2, #0
  346c88:	4692      	mov	sl, r2
  346c8a:	f0a2 fc89 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  346c8e:	ab05      	add	r3, sp, #20
  346c90:	59a1      	ldr	r1, [r4, r6]
  346c92:	1c18      	adds	r0, r3, #0
  346c94:	4699      	mov	r9, r3
  346c96:	f0a2 fc83 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  346c9a:	2200      	movs	r2, #0
  346c9c:	4653      	mov	r3, sl
  346c9e:	609a      	str	r2, [r3, #8]
  346ca0:	464b      	mov	r3, r9
  346ca2:	60ba      	str	r2, [r7, #8]
  346ca4:	609a      	str	r2, [r3, #8]
  346ca6:	4690      	mov	r8, r2
  346ca8:	683a      	ldr	r2, [r7, #0]
  346caa:	9b08      	ldr	r3, [sp, #32]
  346cac:	687f      	ldr	r7, [r7, #4]
  346cae:	9200      	str	r2, [sp, #0]
  346cb0:	4652      	mov	r2, sl
  346cb2:	9302      	str	r3, [sp, #8]
  346cb4:	6852      	ldr	r2, [r2, #4]
  346cb6:	9b05      	ldr	r3, [sp, #20]
  346cb8:	2696      	movs	r6, #150
  346cba:	9203      	str	r2, [sp, #12]
  346cbc:	9301      	str	r3, [sp, #4]
  346cbe:	6823      	ldr	r3, [r4, #0]
  346cc0:	0076      	lsls	r6, r6, #1
  346cc2:	46bb      	mov	fp, r7
  346cc4:	464a      	mov	r2, r9
  346cc6:	599f      	ldr	r7, [r3, r6]
  346cc8:	682b      	ldr	r3, [r5, #0]
  346cca:	6852      	ldr	r2, [r2, #4]
  346ccc:	1c28      	adds	r0, r5, #0
  346cce:	6fdb      	ldr	r3, [r3, #124]
  346cd0:	4692      	mov	sl, r2
  346cd2:	4798      	blx	r3
  346cd4:	2100      	movs	r1, #0
  346cd6:	1c02      	adds	r2, r0, #0
  346cd8:	1c20      	adds	r0, r4, #0
  346cda:	47b8      	blx	r7
  346cdc:	6823      	ldr	r3, [r4, #0]
  346cde:	1c07      	adds	r7, r0, #0
  346ce0:	1c28      	adds	r0, r5, #0
  346ce2:	599e      	ldr	r6, [r3, r6]
  346ce4:	682b      	ldr	r3, [r5, #0]
  346ce6:	6fdb      	ldr	r3, [r3, #124]
  346ce8:	4798      	blx	r3
  346cea:	2101      	movs	r1, #1
  346cec:	1c02      	adds	r2, r0, #0
  346cee:	1c20      	adds	r0, r4, #0
  346cf0:	47b0      	blx	r6
  346cf2:	1c04      	adds	r4, r0, #0
  346cf4:	2f00      	cmp	r7, #0
  346cf6:	d03b      	beq.n	346d70 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x120>
  346cf8:	4651      	mov	r1, sl
  346cfa:	4658      	mov	r0, fp
  346cfc:	f737 edd2 	blx	27e8a4 <_stack+0x1fe8a4>
  346d00:	9901      	ldr	r1, [sp, #4]
  346d02:	1c07      	adds	r7, r0, #0
  346d04:	9800      	ldr	r0, [sp, #0]
  346d06:	f737 edce 	blx	27e8a4 <_stack+0x1fe8a4>
  346d0a:	9903      	ldr	r1, [sp, #12]
  346d0c:	1c06      	adds	r6, r0, #0
  346d0e:	4658      	mov	r0, fp
  346d10:	f737 edc8 	blx	27e8a4 <_stack+0x1fe8a4>
  346d14:	9902      	ldr	r1, [sp, #8]
  346d16:	1c05      	adds	r5, r0, #0
  346d18:	9800      	ldr	r0, [sp, #0]
  346d1a:	f737 edc4 	blx	27e8a4 <_stack+0x1fe8a4>
  346d1e:	1c01      	adds	r1, r0, #0
  346d20:	f738 ea34 	blx	27f18c <_stack+0x1ff18c>
  346d24:	1c29      	adds	r1, r5, #0
  346d26:	4682      	mov	sl, r0
  346d28:	1c28      	adds	r0, r5, #0
  346d2a:	f738 ea30 	blx	27f18c <_stack+0x1ff18c>
  346d2e:	1c01      	adds	r1, r0, #0
  346d30:	4650      	mov	r0, sl
  346d32:	f738 e954 	blx	27efdc <_stack+0x1fefdc>
  346d36:	4641      	mov	r1, r8
  346d38:	f738 e950 	blx	27efdc <_stack+0x1fefdc>
  346d3c:	1c31      	adds	r1, r6, #0
  346d3e:	4682      	mov	sl, r0
  346d40:	1c30      	adds	r0, r6, #0
  346d42:	f738 ea24 	blx	27f18c <_stack+0x1ff18c>
  346d46:	1c39      	adds	r1, r7, #0
  346d48:	1c05      	adds	r5, r0, #0
  346d4a:	1c38      	adds	r0, r7, #0
  346d4c:	f738 ea1e 	blx	27f18c <_stack+0x1ff18c>
  346d50:	1c01      	adds	r1, r0, #0
  346d52:	1c28      	adds	r0, r5, #0
  346d54:	f738 e942 	blx	27efdc <_stack+0x1fefdc>
  346d58:	4641      	mov	r1, r8
  346d5a:	f738 e940 	blx	27efdc <_stack+0x1fefdc>
  346d5e:	1c01      	adds	r1, r0, #0
  346d60:	4650      	mov	r0, sl
  346d62:	f737 ed6a 	blx	27e838 <_stack+0x1fe838>
  346d66:	2800      	cmp	r0, #0
  346d68:	d10a      	bne.n	346d80 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x130>
  346d6a:	2c00      	cmp	r4, #0
  346d6c:	d008      	beq.n	346d80 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x130>
  346d6e:	2401      	movs	r4, #1
  346d70:	b00f      	add	sp, #60
  346d72:	1c20      	adds	r0, r4, #0
  346d74:	bc3c      	pop	{r2, r3, r4, r5}
  346d76:	4690      	mov	r8, r2
  346d78:	4699      	mov	r9, r3
  346d7a:	46a2      	mov	sl, r4
  346d7c:	46ab      	mov	fp, r5
  346d7e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  346d80:	2402      	movs	r4, #2
  346d82:	e7f5      	b.n	346d70 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x120>
  346d84:	2400      	movs	r4, #0
  346d86:	e7f3      	b.n	346d70 <_ZN7Vehicle20getClosestEntryPointERK9Character+0x120>
