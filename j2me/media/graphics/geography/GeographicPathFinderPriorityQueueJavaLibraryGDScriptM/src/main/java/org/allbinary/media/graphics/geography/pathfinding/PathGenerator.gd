# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathGenerator
extends JObject

const jinterfaces_PathGenerator = " PathGeneratorInterface "
const jclassname_PathGenerator = "org.allbinary.media.graphics.geography.pathfinding.PathGenerator"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_PathGenerator()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_PathGenerator()
    SINGLETON = value
    return value

static var jclinitstate_PathGenerator = false
static func jclinit_PathGenerator():
    if jclinitstate_PathGenerator:
        return
    jclinitstate_PathGenerator = true
    SINGLETON = PathGenerator.new().jinit_PathGenerator_0()

func jfields_PathGenerator():
    return self

static func getInstance_0():
    jclinit_PathGenerator()
    return PathGenerator.SINGLETON

func jinit_PathGenerator_0():
    jclinit_PathGenerator()
    super.jinit_JObject_0()
    self.jfields_PathGenerator()
    pass
    return self

func init_2(geographicMapInterface, totalPaths):
    pass

func getInstanceNoCache_3(geographicMapInterface, pathFindingInfo, totalPaths):
    var geographicMapCellPositionBasicArrayList = create_3(geographicMapInterface, pathFindingInfo, totalPaths)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellPositionBasicArrayList

func createList_4(geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func create_3(geographicMapInterface, pathFindingInfo, totalPaths):
    var startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicPathFinderInterface = pathFindingInfo.getPathFinder_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPath_3(startPathFindingNodeList, endPathFindingNodeList, totalPaths)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellPositionBasicArrayList

func createN_4(geographicMapInterface, pathFindingInfo, totalPaths, multipassState):
    var startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicPathFinderInterface = pathFindingInfo.getPathFinder_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPathN_4(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellPositionBasicArrayList

func isValid_2(pathList, geographicMapCellHistory):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

