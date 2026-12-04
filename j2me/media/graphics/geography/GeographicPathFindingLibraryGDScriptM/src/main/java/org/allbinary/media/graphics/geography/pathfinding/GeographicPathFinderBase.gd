# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name GeographicPathFinderBase
extends JObject

const jinterfaces_GeographicPathFinderBase = " "
const jclassname_GeographicPathFinderBase = "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase"
var commonStrings = null
static var NULL_GEOGRAPHIC_PATH_FINDER_BASE = null
static func jget_NULL_GEOGRAPHIC_PATH_FINDER_BASE():
    jclinit_GeographicPathFinderBase()
    return NULL_GEOGRAPHIC_PATH_FINDER_BASE
static func jset_NULL_GEOGRAPHIC_PATH_FINDER_BASE(value):
    jclinit_GeographicPathFinderBase()
    NULL_GEOGRAPHIC_PATH_FINDER_BASE = value
    return value

static var jclinitstate_GeographicPathFinderBase = false
static func jclinit_GeographicPathFinderBase():
    if jclinitstate_GeographicPathFinderBase:
        return
    jclinitstate_GeographicPathFinderBase = true
    NULL_GEOGRAPHIC_PATH_FINDER_BASE = GeographicPathFinderBase.new().jinit_GeographicPathFinderBase_0()

func jfields_GeographicPathFinderBase():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_GeographicPathFinderBase_0():
    jclinit_GeographicPathFinderBase()
    super.jinit_JObject_0()
    self.jfields_GeographicPathFinderBase()
    return self

func searchTotalPath_3(startPathFindingNodeList, endPathFindingNodeList, totalPaths):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func searchTotalPathN_4(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

