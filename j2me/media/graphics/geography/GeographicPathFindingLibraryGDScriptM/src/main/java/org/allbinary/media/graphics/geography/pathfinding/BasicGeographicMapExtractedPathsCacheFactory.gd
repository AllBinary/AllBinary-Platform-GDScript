# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name BasicGeographicMapExtractedPathsCacheFactory
extends BaseBasicArrayListCache

const jinterfaces_BasicGeographicMapExtractedPathsCacheFactory = " "
const jclassname_BasicGeographicMapExtractedPathsCacheFactory = "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory"
var maxConcurrentPaths = 0
var maxPaths = 0
static var instance = null
static func jget_instance():
    jclinit_BasicGeographicMapExtractedPathsCacheFactory()
    return instance
static func jset_instance(value):
    jclinit_BasicGeographicMapExtractedPathsCacheFactory()
    instance = value
    return value

static var jclinitstate_BasicGeographicMapExtractedPathsCacheFactory = false
static func jclinit_BasicGeographicMapExtractedPathsCacheFactory():
    if jclinitstate_BasicGeographicMapExtractedPathsCacheFactory:
        return
    jclinitstate_BasicGeographicMapExtractedPathsCacheFactory = true
    instance = BasicGeographicMapExtractedPathsCacheFactory.new().jinit_BasicGeographicMapExtractedPathsCacheFactory_0()

func jfields_BasicGeographicMapExtractedPathsCacheFactory():
    return self

static func getInstance_0():
    jclinit_BasicGeographicMapExtractedPathsCacheFactory()
    return BasicGeographicMapExtractedPathsCacheFactory.instance

func jinit_BasicGeographicMapExtractedPathsCacheFactory_0():
    jclinit_BasicGeographicMapExtractedPathsCacheFactory()
    super.jinit_BaseBasicArrayListCache_0()
    self.jfields_BasicGeographicMapExtractedPathsCacheFactory()
    pass
    return self

func init_2(maxConcurrentPaths, maxPaths):
    if (maxConcurrentPaths != self.maxConcurrentPaths):
        if true:
            var index = maxConcurrentPaths
            while (index >= self.maxConcurrentPaths):
                self.list.add_1(BasicArrayListS.new().jinit_BasicArrayListS_1(maxPaths))
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.maxConcurrentPaths = maxConcurrentPaths
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxPaths = maxPaths

func getPaths_0():
    if (self.list.size_0() > 0):
        return self.list.removeAt_1(0)
    else:
        return BasicArrayListS.new().jinit_BasicArrayListS_1(self.maxPaths)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func release_1(list):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            BasicGeographicMapExtractedPathCacheFactory.getInstance_0().release_1(list.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.list.add_1(list)
    if JThrowable.any_pending and JThrowable.pending != null: return

