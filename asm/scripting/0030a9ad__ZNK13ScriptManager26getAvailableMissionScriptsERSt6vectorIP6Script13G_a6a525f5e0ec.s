/* _ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb
 * ScriptManager::getAvailableMissionScripts(std::vector<Script*, GameAllocator<Script*> >&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66305
 * Address: 0x0030a9ad  Size: 0x13a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66305
 * Status: analysis listing
 */

0030a9ac <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>:
  30a9ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  30a9ae:	465f      	mov	r7, fp
  30a9b0:	4656      	mov	r6, sl
  30a9b2:	464d      	mov	r5, r9
  30a9b4:	4644      	mov	r4, r8
  30a9b6:	b4f0      	push	{r4, r5, r6, r7}
  30a9b8:	b085      	sub	sp, #20
  30a9ba:	1c05      	adds	r5, r0, #0
  30a9bc:	9202      	str	r2, [sp, #8]
  30a9be:	468a      	mov	sl, r1
  30a9c0:	f7c3 f9ca 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  30a9c4:	23be      	movs	r3, #190
  30a9c6:	009b      	lsls	r3, r3, #2
  30a9c8:	6840      	ldr	r0, [r0, #4]
  30a9ca:	58ea      	ldr	r2, [r5, r3]
  30a9cc:	4681      	mov	r9, r0
  30a9ce:	2a00      	cmp	r2, #0
  30a9d0:	dd51      	ble.n	30aa76 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xca>
  30a9d2:	26ba      	movs	r6, #186
  30a9d4:	2400      	movs	r4, #0
  30a9d6:	00b6      	lsls	r6, r6, #2
  30a9d8:	4698      	mov	r8, r3
  30a9da:	e004      	b.n	30a9e6 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x3a>
  30a9dc:	4642      	mov	r2, r8
  30a9de:	58ab      	ldr	r3, [r5, r2]
  30a9e0:	3401      	adds	r4, #1
  30a9e2:	42a3      	cmp	r3, r4
  30a9e4:	dd47      	ble.n	30aa76 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xca>
  30a9e6:	59ab      	ldr	r3, [r5, r6]
  30a9e8:	00a7      	lsls	r7, r4, #2
  30a9ea:	59d8      	ldr	r0, [r3, r7]
  30a9ec:	f7dd f8b8 	bl	2e7b60 <_ZNK6Script8getStateEv>
  30a9f0:	2802      	cmp	r0, #2
  30a9f2:	d1f3      	bne.n	30a9dc <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x30>
  30a9f4:	59ab      	ldr	r3, [r5, r6]
  30a9f6:	2100      	movs	r1, #0
  30a9f8:	59d8      	ldr	r0, [r3, r7]
  30a9fa:	f7dd f8c9 	bl	2e7b90 <_ZNK6Script11peekCommandEi>
  30a9fe:	59ab      	ldr	r3, [r5, r6]
  30aa00:	4683      	mov	fp, r0
  30aa02:	59d8      	ldr	r0, [r3, r7]
  30aa04:	f7dd f954 	bl	2e7cb0 <_ZNK6Script12getMissionIDEv>
  30aa08:	1c01      	adds	r1, r0, #0
  30aa0a:	9001      	str	r0, [sp, #4]
  30aa0c:	3101      	adds	r1, #1
  30aa0e:	d013      	beq.n	30aa38 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x8c>
  30aa10:	464a      	mov	r2, r9
  30aa12:	6853      	ldr	r3, [r2, #4]
  30aa14:	4298      	cmp	r0, r3
  30aa16:	d00f      	beq.n	30aa38 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x8c>
  30aa18:	465a      	mov	r2, fp
  30aa1a:	2a00      	cmp	r2, #0
  30aa1c:	d00c      	beq.n	30aa38 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x8c>
  30aa1e:	6813      	ldr	r3, [r2, #0]
  30aa20:	4658      	mov	r0, fp
  30aa22:	69db      	ldr	r3, [r3, #28]
  30aa24:	4798      	blx	r3
  30aa26:	288e      	cmp	r0, #142
  30aa28:	d011      	beq.n	30aa4e <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xa2>
  30aa2a:	4659      	mov	r1, fp
  30aa2c:	680b      	ldr	r3, [r1, #0]
  30aa2e:	4658      	mov	r0, fp
  30aa30:	69db      	ldr	r3, [r3, #28]
  30aa32:	4798      	blx	r3
  30aa34:	2880      	cmp	r0, #128
  30aa36:	d00a      	beq.n	30aa4e <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xa2>
  30aa38:	9a02      	ldr	r2, [sp, #8]
  30aa3a:	2a00      	cmp	r2, #0
  30aa3c:	d0ce      	beq.n	30a9dc <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x30>
  30aa3e:	9b01      	ldr	r3, [sp, #4]
  30aa40:	3301      	adds	r3, #1
  30aa42:	d0cb      	beq.n	30a9dc <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x30>
  30aa44:	4649      	mov	r1, r9
  30aa46:	684b      	ldr	r3, [r1, #4]
  30aa48:	9a01      	ldr	r2, [sp, #4]
  30aa4a:	429a      	cmp	r2, r3
  30aa4c:	d1c6      	bne.n	30a9dc <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x30>
  30aa4e:	59ab      	ldr	r3, [r5, r6]
  30aa50:	4651      	mov	r1, sl
  30aa52:	19df      	adds	r7, r3, r7
  30aa54:	4653      	mov	r3, sl
  30aa56:	685b      	ldr	r3, [r3, #4]
  30aa58:	469b      	mov	fp, r3
  30aa5a:	688b      	ldr	r3, [r1, #8]
  30aa5c:	459b      	cmp	fp, r3
  30aa5e:	d016      	beq.n	30aa8e <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xe2>
  30aa60:	683b      	ldr	r3, [r7, #0]
  30aa62:	465a      	mov	r2, fp
  30aa64:	3401      	adds	r4, #1
  30aa66:	6013      	str	r3, [r2, #0]
  30aa68:	684b      	ldr	r3, [r1, #4]
  30aa6a:	4642      	mov	r2, r8
  30aa6c:	3304      	adds	r3, #4
  30aa6e:	604b      	str	r3, [r1, #4]
  30aa70:	58ab      	ldr	r3, [r5, r2]
  30aa72:	42a3      	cmp	r3, r4
  30aa74:	dcb7      	bgt.n	30a9e6 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x3a>
  30aa76:	4653      	mov	r3, sl
  30aa78:	6858      	ldr	r0, [r3, #4]
  30aa7a:	681b      	ldr	r3, [r3, #0]
  30aa7c:	b005      	add	sp, #20
  30aa7e:	1ac0      	subs	r0, r0, r3
  30aa80:	1080      	asrs	r0, r0, #2
  30aa82:	bc3c      	pop	{r2, r3, r4, r5}
  30aa84:	4690      	mov	r8, r2
  30aa86:	4699      	mov	r9, r3
  30aa88:	46a2      	mov	sl, r4
  30aa8a:	46ab      	mov	fp, r5
  30aa8c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30aa8e:	4651      	mov	r1, sl
  30aa90:	680b      	ldr	r3, [r1, #0]
  30aa92:	465a      	mov	r2, fp
  30aa94:	1ad3      	subs	r3, r2, r3
  30aa96:	109b      	asrs	r3, r3, #2
  30aa98:	2201      	movs	r2, #1
  30aa9a:	2b00      	cmp	r3, #0
  30aa9c:	d000      	beq.n	30aaa0 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xf4>
  30aa9e:	1c1a      	adds	r2, r3, #0
  30aaa0:	18d3      	adds	r3, r2, r3
  30aaa2:	009b      	lsls	r3, r3, #2
  30aaa4:	1c18      	adds	r0, r3, #0
  30aaa6:	9303      	str	r3, [sp, #12]
  30aaa8:	f776 fdfe 	bl	2816a8 <_Z11CustomAllocj>
  30aaac:	4653      	mov	r3, sl
  30aaae:	9001      	str	r0, [sp, #4]
  30aab0:	6819      	ldr	r1, [r3, #0]
  30aab2:	465a      	mov	r2, fp
  30aab4:	1a52      	subs	r2, r2, r1
  30aab6:	4693      	mov	fp, r2
  30aab8:	2a00      	cmp	r2, #0
  30aaba:	d110      	bne.n	30aade <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x132>
  30aabc:	683b      	ldr	r3, [r7, #0]
  30aabe:	1c07      	adds	r7, r0, #0
  30aac0:	2100      	movs	r1, #0
  30aac2:	c708      	stmia	r7!, {r3}
  30aac4:	4653      	mov	r3, sl
  30aac6:	6818      	ldr	r0, [r3, #0]
  30aac8:	f776 fc76 	bl	2813b8 <_Z10CustomFreePvi>
  30aacc:	9901      	ldr	r1, [sp, #4]
  30aace:	4652      	mov	r2, sl
  30aad0:	6057      	str	r7, [r2, #4]
  30aad2:	6011      	str	r1, [r2, #0]
  30aad4:	9a03      	ldr	r2, [sp, #12]
  30aad6:	188b      	adds	r3, r1, r2
  30aad8:	4651      	mov	r1, sl
  30aada:	608b      	str	r3, [r1, #8]
  30aadc:	e77e      	b.n	30a9dc <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x30>
  30aade:	f773 ed2c 	blx	27e538 <_stack+0x1fe538>
  30aae2:	4458      	add	r0, fp
  30aae4:	e7ea      	b.n	30aabc <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x110>
