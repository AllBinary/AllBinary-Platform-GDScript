# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFindingNode
extends JObject

const jinterfaces_PathFindingNode = " "
const jclassname_PathFindingNode = "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode"
var parent = null
var geographicMapCellPosition = null

func jfields_PathFindingNode():
    self.parent = NullUtil.getInstance_0().NULL_OBJECT
    self.geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    return self

func jinit_PathFindingNode_2(parent, geographicMapCellPosition):
    super.jinit_JObject_0()
    self.jfields_PathFindingNode()
    self.parent = parent
    setGeographicMapCellPositionP_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if J.jsame(self.geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
        JThrowable.jraise(Exception.new().jinit_Exception_1("No GeographicMapCellPosition"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getParentP_0():
    return self.parent

func setGeographicMapCellPositionP_1(geographicMapCellPosition):
    self.geographicMapCellPosition = geographicMapCellPosition

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getClass_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonLabels.getInstance_0().COLON_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Path: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(self.geographicMapCellPosition))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathFindingNode = getParentP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while (pathFindingNode != null):
        stringBuffer.append_1(J.d_toString_0(pathFindingNode.geographicMapCellPosition))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        pathFindingNode = pathFindingNode.getParentP_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

