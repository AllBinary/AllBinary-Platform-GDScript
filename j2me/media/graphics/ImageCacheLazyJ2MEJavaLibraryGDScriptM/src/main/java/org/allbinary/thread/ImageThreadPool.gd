# Generated Code Do Not Modify
# package org.allbinary.thread
class_name ImageThreadPool
extends ThreadPool

const jinterfaces_ImageThreadPool = " "
const jclassname_ImageThreadPool = "org.allbinary.thread.ImageThreadPool"
var logUtil_ImageThreadPool = null
static var instance = null
static func jget_instance():
    jclinit_ImageThreadPool()
    return instance
static func jset_instance(value):
    jclinit_ImageThreadPool()
    instance = value
    return value

static var jclinitstate_ImageThreadPool = false
static func jclinit_ImageThreadPool():
    if jclinitstate_ImageThreadPool:
        return
    jclinitstate_ImageThreadPool = true
    instance = ImageThreadPool.new().jinit_ImageThreadPool_3("ImageLoader", 1, ThreadPool.jget_NORMAL_PRIORITY())

func jfields_ImageThreadPool():
    self.logUtil_ImageThreadPool = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageThreadPool()
    return ImageThreadPool.instance

func jinit_ImageThreadPool_3(poolName, numThreads, priority):
    jclinit_ImageThreadPool()
    super.jinit_ThreadPool_3(poolName, numThreads, priority)
    self.jfields_ImageThreadPool()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func runTask_1(task):
    super.runTask_1(task)
    if JThrowable.any_pending and JThrowable.pending != null: return

func startTask_1(task):
    pass

func completedTask_1(task):
    pass

