/* _ZN8Behavior14resolveScriptsEv
 * Behavior::resolveScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56821
 * Address: 0x002c8941  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56821
 * Status: analysis listing
 */

002c8940 <_ZN8Behavior14resolveScriptsEv>:
  2c8940:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c8942:	4647      	mov	r7, r8
  2c8944:	b480      	push	{r7}
  2c8946:	1c06      	adds	r6, r0, #0
  2c8948:	f040 fa1e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c894c:	6b31      	ldr	r1, [r6, #48]
  2c894e:	1c07      	adds	r7, r0, #0
  2c8950:	1c4b      	adds	r3, r1, #1
  2c8952:	d003      	beq.n	2c895c <_ZN8Behavior14resolveScriptsEv+0x1c>
  2c8954:	2201      	movs	r2, #1
  2c8956:	f03e f9e5 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2c895a:	61f0      	str	r0, [r6, #28]
  2c895c:	6b71      	ldr	r1, [r6, #52]
  2c895e:	1c4b      	adds	r3, r1, #1
  2c8960:	d004      	beq.n	2c896c <_ZN8Behavior14resolveScriptsEv+0x2c>
  2c8962:	1c38      	adds	r0, r7, #0
  2c8964:	2201      	movs	r2, #1
  2c8966:	f03e f9dd 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2c896a:	6230      	str	r0, [r6, #32]
  2c896c:	6bb1      	ldr	r1, [r6, #56]
  2c896e:	1c4b      	adds	r3, r1, #1
  2c8970:	d004      	beq.n	2c897c <_ZN8Behavior14resolveScriptsEv+0x3c>
  2c8972:	1c38      	adds	r0, r7, #0
  2c8974:	2201      	movs	r2, #1
  2c8976:	f03e f9d5 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2c897a:	6270      	str	r0, [r6, #36]
  2c897c:	2300      	movs	r3, #0
  2c897e:	4698      	mov	r8, r3
  2c8980:	68f0      	ldr	r0, [r6, #12]
  2c8982:	2400      	movs	r4, #0
  2c8984:	2800      	cmp	r0, #0
  2c8986:	dd0e      	ble.n	2c89a6 <_ZN8Behavior14resolveScriptsEv+0x66>
  2c8988:	6973      	ldr	r3, [r6, #20]
  2c898a:	00a2      	lsls	r2, r4, #2
  2c898c:	58d5      	ldr	r5, [r2, r3]
  2c898e:	6869      	ldr	r1, [r5, #4]
  2c8990:	1c4b      	adds	r3, r1, #1
  2c8992:	d005      	beq.n	2c89a0 <_ZN8Behavior14resolveScriptsEv+0x60>
  2c8994:	1c38      	adds	r0, r7, #0
  2c8996:	2201      	movs	r2, #1
  2c8998:	f03e f9c4 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2c899c:	6128      	str	r0, [r5, #16]
  2c899e:	68f0      	ldr	r0, [r6, #12]
  2c89a0:	3401      	adds	r4, #1
  2c89a2:	42a0      	cmp	r0, r4
  2c89a4:	dcf0      	bgt.n	2c8988 <_ZN8Behavior14resolveScriptsEv+0x48>
  2c89a6:	2301      	movs	r3, #1
  2c89a8:	4498      	add	r8, r3
  2c89aa:	4643      	mov	r3, r8
  2c89ac:	3604      	adds	r6, #4
  2c89ae:	2b02      	cmp	r3, #2
  2c89b0:	d1e6      	bne.n	2c8980 <_ZN8Behavior14resolveScriptsEv+0x40>
  2c89b2:	bc04      	pop	{r2}
  2c89b4:	4690      	mov	r8, r2
  2c89b6:	bdf0      	pop	{r4, r5, r6, r7, pc}
