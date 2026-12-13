# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathCacheFactory
extends JObject

const jinterfaces_PathCacheFactory = " "
const jclassname_PathCacheFactory = "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory"
var basicArrayListUtil = null
var hashtable = null
static var pathFactory = null
static func jget_pathFactory():
    jclinit_PathCacheFactory()
    return pathFactory
static func jset_pathFactory(value):
    jclinit_PathCacheFactory()
    pathFactory = value
    return value

static var jclinitstate_PathCacheFactory = false
static func jclinit_PathCacheFactory():
    if jclinitstate_PathCacheFactory:
        return
    jclinitstate_PathCacheFactory = true
    pathFactory = PathCacheFactory.new().jinit_PathCacheFactory_0()

func jfields_PathCacheFactory():
    self.basicArrayListUtil = BasicArrayListUtil.getInstance_0()
    self.hashtable = StdUtil.getInstance_0().createHashtable_0()
    return self

func jinit_PathCacheFactory_0():
    jclinit_PathCacheFactory()
    super.jinit_JObject_0()
    self.jfields_PathCacheFactory()
    pass
    return self

static func getInstance_0():
    jclinit_PathCacheFactory()
    return PathCacheFactory.pathFactory

func getSize_0():
    return self.hashtable.size_0()

func add_2(pathId, list):
    self.hashtable.put_2(pathId, list)
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(pathId):
    self.hashtable.remove_1(pathId)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeAll_0():
    self.hashtable.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.hashtable.size_0() > 0):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Did not clear"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getOrCreate_1(pathIdInteger):
    var listCanBeNull = self.hashtable.get_1(pathIdInteger)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (listCanBeNull == null):
        listCanBeNull = self.basicArrayListUtil.getImmutableInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return listCanBeNull

