/* _ZNK13ScriptManager9getScriptEiN6Script5eTypeE
 * ScriptManager::getScript(int, Script::eType) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67852
 * Address: 0x00306d25  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67852
 * Status: analysis listing
 */

00306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>:
  306d24:	2900      	cmp	r1, #0
  306d26:	da01      	bge.n	306d2c <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE+0x8>
  306d28:	2000      	movs	r0, #0
  306d2a:	4770      	bx	lr
  306d2c:	1c13      	adds	r3, r2, #0
  306d2e:	33be      	adds	r3, #190
  306d30:	009b      	lsls	r3, r3, #2
  306d32:	581b      	ldr	r3, [r3, r0]
  306d34:	4299      	cmp	r1, r3
  306d36:	daf7      	bge.n	306d28 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE+0x4>
  306d38:	32ba      	adds	r2, #186
  306d3a:	0092      	lsls	r2, r2, #2
  306d3c:	5813      	ldr	r3, [r2, r0]
  306d3e:	0089      	lsls	r1, r1, #2
  306d40:	58c8      	ldr	r0, [r1, r3]
  306d42:	e7f2      	b.n	306d2a <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE+0x6>
