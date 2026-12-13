# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name PathFinderGraphHackVisitor
extends BasePathFinderGraphVisitor

const jinterfaces_PathFinderGraphHackVisitor = " "
const jclassname_PathFinderGraphHackVisitor = "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor"

func jfields_PathFinderGraphHackVisitor():
    return self

func jinit_PathFinderGraphHackVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight):
    super.jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
    self.jfields_PathFinderGraphHackVisitor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func visit_3(graph, startPathFindingNodeList, endPathFindingNodeList):
    fixStart_2(graph, startPathFindingNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fixEnd_2(graph, endPathFindingNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fixOverPassEdges_1(graph)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fixStart_2(graph, startPathFindingNodeList):
    pass

func fixEnd_2(graph, endPathFindingNodeList):
    pass

func fixOverPassEdges_1(graph):
    pass

func fixPath_3(startPathFindingNodeList, endPathFindingNodeList, pathList):
    pass

func removeOverPassEdges_1(pathList):
    pass

func isValid_1(graphPath):
    return false

