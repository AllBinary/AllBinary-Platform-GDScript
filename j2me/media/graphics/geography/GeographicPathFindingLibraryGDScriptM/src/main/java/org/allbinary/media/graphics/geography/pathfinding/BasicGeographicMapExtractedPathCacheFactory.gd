# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name BasicGeographicMapExtractedPathCacheFactory
extends BaseBasicArrayListCache

const jinterfaces_BasicGeographicMapExtractedPathCacheFactory = " "
const jclassname_BasicGeographicMapExtractedPathCacheFactory = "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathCacheFactory"
var maxConcurrentPaths = 0
var maxPaths = 0
static var instance = null
static func jget_instance():
    jclinit_BasicGeographicMapExtractedPathCacheFactory()
    return instance
static func jset_instance(value):
    jclinit_BasicGeographicMapExtractedPathCacheFactory()
    instance = value
    return value

static var jclinitstate_BasicGeographicMapExtractedPathCacheFactory = false
static func jclinit_BasicGeographicMapExtractedPathCacheFactory():
    if jclinitstate_BasicGeographicMapExtractedPathCacheFactory:
        return
    jclinitstate_BasicGeographicMapExtractedPathCacheFactory = true
    instance = BasicGeographicMapExtractedPathCacheFactory.new().jinit_BasicGeographicMapExtractedPathCacheFactory_0()

func jfields_BasicGeographicMapExtractedPathCacheFactory():
    return self

static func getInstance_0():
    jclinit_BasicGeographicMapExtractedPathCacheFactory()
    return BasicGeographicMapExtractedPathCacheFactory.instance

func jinit_BasicGeographicMapExtractedPathCacheFactory_0():
    jclinit_BasicGeographicMapExtractedPathCacheFactory()
    super.jinit_BaseBasicArrayListCache_0()
    self.jfields_BasicGeographicMapExtractedPathCacheFactory()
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

func getPath_0():
    if (self.list.size_0() > 0):
        return self.list.removeAt_1(0)
    else:
        return BasicArrayListS.new().jinit_BasicArrayListS_1(self.maxPaths)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func release_1(list):
    list.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.list.add_1(list)
    if JThrowable.any_pending and JThrowable.pending != null: return

