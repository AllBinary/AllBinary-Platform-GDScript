# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFindingInfo
extends JObject

const jinterfaces_PathFindingInfo = " PathFindingInfoInterface "
const jclassname_PathFindingInfo = "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo"
var pathFinder = null
var startPathFindingNodeList = null
var endPathFindingNodeList = null
var pathFindingNodeCostInfoFactoryInterface = null
static var NULL_PATH_FINDING_INFO = null
static func jget_NULL_PATH_FINDING_INFO():
    jclinit_PathFindingInfo()
    return NULL_PATH_FINDING_INFO
static func jset_NULL_PATH_FINDING_INFO(value):
    jclinit_PathFindingInfo()
    NULL_PATH_FINDING_INFO = value
    return value

static var jclinitstate_PathFindingInfo = false
static func jclinit_PathFindingInfo():
    if jclinitstate_PathFindingInfo:
        return
    jclinitstate_PathFindingInfo = true
    NULL_PATH_FINDING_INFO = PathFindingInfo.new().jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), BasicArrayListUtil.getInstance_0().getImmutableInstance_0())

func jfields_PathFindingInfo():
    self.pathFinder = GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE
    return self

func jinit_PathFindingInfo_3(pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList):
    jclinit_PathFindingInfo()
    super.jinit_JObject_0()
    self.jfields_PathFindingInfo()
    self.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface
    self.startPathFindingNodeList = startPathFindingNodeList
    self.endPathFindingNodeList = endPathFindingNodeList
    return self

func getStartPathFindingNodeList_0():
    return self.startPathFindingNodeList

func getEndPathFindingNodeList_0():
    return self.endPathFindingNodeList

func getPathFinder_0():
    return self.pathFinder

func addStartPathFindingNode_1(startPathFindingNode):
    self.startPathFindingNodeList.add_1(startPathFindingNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addEndPathFindingNode_1(endPathFindingNode):
    self.endPathFindingNodeList.add_1(endPathFindingNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPathFinder_1(pathFinder):
    self.pathFinder = pathFinder

func getPathFindingNodeCostInfoFactoryInterface_0():
    return self.pathFindingNodeCostInfoFactoryInterface

