/* _ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE
 * ScriptManager::registerCommandCreator(int, IScriptCommand* (*)(Script*))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61493
 * Address: 0x00306c7d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61493
 * Status: analysis listing
 */

00306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>:
  306c7c:	29a7      	cmp	r1, #167
  306c7e:	d804      	bhi.n	306c8a <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE+0xe>
  306c80:	3112      	adds	r1, #18
  306c82:	0089      	lsls	r1, r1, #2
  306c84:	580b      	ldr	r3, [r1, r0]
  306c86:	2b00      	cmp	r3, #0
  306c88:	d001      	beq.n	306c8e <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE+0x12>
  306c8a:	2000      	movs	r0, #0
  306c8c:	4770      	bx	lr
  306c8e:	500a      	str	r2, [r1, r0]
  306c90:	2001      	movs	r0, #1
  306c92:	e7fb      	b.n	306c8c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE+0x10>
