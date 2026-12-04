# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFindingNodeCostInfoFactoryBase
extends JObject

const jinterfaces_PathFindingNodeCostInfoFactoryBase = " PathFindingNodeCostInfoFactoryBaseInterface "
const jclassname_PathFindingNodeCostInfoFactoryBase = "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase"
static var NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = null
static func jget_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE():
    jclinit_PathFindingNodeCostInfoFactoryBase()
    return NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE
static func jset_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(value):
    jclinit_PathFindingNodeCostInfoFactoryBase()
    NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = value
    return value

static var jclinitstate_PathFindingNodeCostInfoFactoryBase = false
static func jclinit_PathFindingNodeCostInfoFactoryBase():
    if jclinitstate_PathFindingNodeCostInfoFactoryBase:
        return
    jclinitstate_PathFindingNodeCostInfoFactoryBase = true
    NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = PathFindingNodeCostInfoFactoryBase.new().jinit_PathFindingNodeCostInfoFactoryBase_0()

func jfields_PathFindingNodeCostInfoFactoryBase():
    return self

func jinit_PathFindingNodeCostInfoFactoryBase_0():
    jclinit_PathFindingNodeCostInfoFactoryBase()
    super.jinit_JObject_0()
    self.jfields_PathFindingNodeCostInfoFactoryBase()
    return self

func create_5(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func getTotalCost_3(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

