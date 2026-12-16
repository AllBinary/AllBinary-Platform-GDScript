# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackStartPointUtil
extends JObject

const jinterfaces_RaceTrackStartPointUtil = " "
const jclassname_RaceTrackStartPointUtil = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil"

func jfields_RaceTrackStartPointUtil():
    return self

func jinit_RaceTrackStartPointUtil_0():
    super.jinit_JObject_0()
    self.jfields_RaceTrackStartPointUtil()
    return self

static func get_3(geographicMapInterface, pathFindingInfo, index):
    var list = pathFindingInfo.getStartPathFindingNodeList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var startPathFindingNode = list.get_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
    var point = geographicMapCellPosition.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return PointFactory.getInstance_0().createXY_2(point.getX_0(), (((int(point.getY_0() + geographicMapInterface.getAllBinaryTiledLayer_0().getHalfCellHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

