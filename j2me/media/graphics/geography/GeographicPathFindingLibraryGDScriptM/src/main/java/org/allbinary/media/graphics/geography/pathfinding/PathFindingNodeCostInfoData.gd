# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFindingNodeCostInfoData
extends JObject

const jinterfaces_PathFindingNodeCostInfoData = " "
const jclassname_PathFindingNodeCostInfoData = "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData"
var MAX_TOTAL_COST = 0
var MAX_NODE_COST = 0
static var instance = null
static func jget_instance():
    jclinit_PathFindingNodeCostInfoData()
    return instance
static func jset_instance(value):
    jclinit_PathFindingNodeCostInfoData()
    instance = value
    return value

static var jclinitstate_PathFindingNodeCostInfoData = false
static func jclinit_PathFindingNodeCostInfoData():
    if jclinitstate_PathFindingNodeCostInfoData:
        return
    jclinitstate_PathFindingNodeCostInfoData = true
    instance = PathFindingNodeCostInfoData.new().jinit_PathFindingNodeCostInfoData_0()

func jfields_PathFindingNodeCostInfoData():
    self.MAX_TOTAL_COST = Integer.MAX_VALUE
    self.MAX_NODE_COST = J.jdiv(Integer.MAX_VALUE, 10000)
    return self

static func getInstance_0():
    jclinit_PathFindingNodeCostInfoData()
    return PathFindingNodeCostInfoData.instance

func jinit_PathFindingNodeCostInfoData_0():
    jclinit_PathFindingNodeCostInfoData()
    super.jinit_JObject_0()
    self.jfields_PathFindingNodeCostInfoData()
    pass
    return self

