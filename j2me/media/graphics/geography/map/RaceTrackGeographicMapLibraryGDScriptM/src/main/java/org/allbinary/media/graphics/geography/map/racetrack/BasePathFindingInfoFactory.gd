# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name BasePathFindingInfoFactory
extends JObject

const jinterfaces_BasePathFindingInfoFactory = " "
const jclassname_BasePathFindingInfoFactory = "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory"
var logUtil = null

func jfields_BasePathFindingInfoFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasePathFindingInfoFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasePathFindingInfoFactory()
    return self

func init_3(geographicMapInterface, pathFindingInfo, mapArray):
    pass
    geographicMapInterface.getGeographicMapCellPositionFactory_0().visit_1(RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew(self).jinit_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(self, geographicMapInterface, pathFindingInfo, mapArray))
    if JThrowable.pending != null: return

func addStartPathFindingNode_2(pathFindingInfo, startGeographicMapCellPosition):
    pathFindingInfo.addStartPathFindingNode_1(PathFindingNode.new().jinit_PathFindingNode_2(NullUtil.getInstance_0().NULL_OBJECT, startGeographicMapCellPosition))
    if JThrowable.pending != null: return

func addEndPathFindingNode_2(pathFindingInfo, endGeographicMapCellPosition):
    pathFindingInfo.addEndPathFindingNode_1(PathFindingNode.new().jinit_PathFindingNode_2(NullUtil.getInstance_0().NULL_OBJECT, endGeographicMapCellPosition))
    if JThrowable.pending != null: return

func getInstancePathFindingInfo_2(geographicMapInterface, graphArray):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

class RaceTrackGeographicMapCellPositionFactoryInitVisitor extends JObject:
    const jinterfaces_RaceTrackGeographicMapCellPositionFactoryInitVisitor = " GeographicMapCellPositionFactoryInitVisitorInterface "
    const jclassname_RaceTrackGeographicMapCellPositionFactoryInitVisitor = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellPositionFactoryInitVisitor"
    var jouter = null
    static func jnew(o):
        var r = RaceTrackGeographicMapCellPositionFactoryInitVisitor.new()
        r.jouter = o
        return r
    var startLineId = 0
    var finishLineId = 0
    var pathFindingInfoFactory = null
    var geographicMapInterface = null
    var pathFindingInfo = null
    var mapArray = null
    
    func jfields_RaceTrackGeographicMapCellPositionFactoryInitVisitor():
        return self
    
    func jinit_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray):
        super.jinit_JObject_0()
        self.jfields_RaceTrackGeographicMapCellPositionFactoryInitVisitor()
        self.pathFindingInfoFactory = pathFindingInfoFactory
        self.geographicMapInterface = geographicMapInterface
        self.pathFindingInfo = pathFindingInfo
        self.mapArray = mapArray
        var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory_0()
        if JThrowable.pending != null: return self
        self.startLineId = raceTrackGeographicMapCellTypeFactory.getStartType_0()
        if JThrowable.pending != null: return self
        self.finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType_0()
        if JThrowable.pending != null: return self
        return self
    
    func visit_2(tiledLayer, cellPosition):
        var row = cellPosition.getRow_0()
        if JThrowable.pending != null: return
        var column = cellPosition.getColumn_0()
        if JThrowable.pending != null: return
        while true:
            var cellTypeId = self.mapArray[row][column]
            var geographicCellType = self.geographicMapInterface.getCellTypeFromMapCellTypeInt_1(cellTypeId)
            if JThrowable.pending != null: break
            if (geographicCellType == self.startLineId):
                self.pathFindingInfoFactory.addStartPathFindingNode_2(self.pathFindingInfo, cellPosition)
                if JThrowable.pending != null: break
            if JThrowable.pending != null: break
            if (geographicCellType == self.finishLineId):
                if (geographicCellType == self.startLineId):
                    self.pathFindingInfoFactory.addEndPathFindingNode_2(self.pathFindingInfo, self.geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0().getInstance_7(self.geographicMapInterface, cellPosition.getColumn_0(), cellPosition.getRow_0(), tiledLayer.getColumns_0(), tiledLayer.getRows_0(), tiledLayer.getCellWidth_0(), tiledLayer.getCellHeight_0()))
                    if JThrowable.pending != null: break
                else:
                    self.pathFindingInfoFactory.addEndPathFindingNode_2(self.pathFindingInfo, cellPosition)
                    if JThrowable.pending != null: break
                if JThrowable.pending != null: break
            if JThrowable.pending != null: break
            var raceTrackGeographicMapCellTypeFactory = self.geographicMapInterface.getGeographicMapCellTypeFactory_0()
            if JThrowable.pending != null: break
            var geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance_0()
            if JThrowable.pending != null: break
            if raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellTypeFactory.get_1(geographicCellType)):
                RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().track_1(cellPosition)
                if JThrowable.pending != null: break
            else:
                pass
            if JThrowable.pending != null: break
            break
        if JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var commonSeps = CommonSeps.getInstance_0()
            if JThrowable.pending != null: return
            self.pathFindingInfoFactory.logUtil.put_4(StringMaker.new().jinit_StringMaker_0().append_1(commonSeps.BRACKET_OPEN).appendint_1(row).append_1(commonSeps.BRACKET_CLOSE).append_1(commonSeps.BRACKET_OPEN).appendint_1(column).append_1("] in [").appendint_1(J.jlen(self.mapArray)).append_1(commonSeps.BRACKET_CLOSE).append_1(commonSeps.BRACKET_OPEN).appendint_1(J.jlen(self.mapArray[0])).append_1(commonSeps.BRACKET_CLOSE).toString_0(), self, "visit", e)
            if JThrowable.pending != null: return
            JThrowable.jraise(e)
            return
        if JThrowable.pending != null: return

