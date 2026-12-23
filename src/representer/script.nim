import std/os
import "$nim"/compiler/[ast, nimeval]
import types

const stdlib = findNimStdLibCompileTime()

proc searchPaths(): seq[string] =
  result.add stdlib
  for dir in walkDirRec(stdlib, {pcDir}):
    result.add dir
  result.add "src/representer"

let intr = createInterpreter("src/representer/loader.nims", searchPaths())
intr.evalScript()
let routine = intr.selectRoutine("getTestableRepresentation")

proc getTestableRepresentation*(contents: string, switch: bool): SerializedRepresentation =
  let res = intr.callRoutine(routine, [newStrNode(nkStrLit, contents), newIntNode(nkIntLit, ord(switch))])
  (res[0].strVal, res[1].strVal)
