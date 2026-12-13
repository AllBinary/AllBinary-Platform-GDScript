# Generated Code Do Not Modify
# package org.allbinary.thread
class_name ThreadPool
extends JObject

const jinterfaces_ThreadPool = " "
const jclassname_ThreadPool = "org.allbinary.thread.ThreadPool"
var logUtil = null
var commonStrings = null
var NULL_RUNNABLE = null
var threadPoolStrings = null
var threadObjectUtil = null
var isAlive = false
var taskQueue = null
var numThreads = 0
var runningTask = false
var currentPriorityRunnable = null
static var NORMAL_PRIORITY = 5
static func jget_NORMAL_PRIORITY():
    return NORMAL_PRIORITY
static func jset_NORMAL_PRIORITY(value):
    NORMAL_PRIORITY = value
    return value

func jfields_ThreadPool():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.NULL_RUNNABLE = NullRunnable.getInstance_0()
    self.threadPoolStrings = ThreadPoolStrings.getInstance_0()
    self.threadObjectUtil = ThreadObjectUtil.getInstance_0()
    self.taskQueue = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.currentPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
    return self

func jinit_ThreadPool_3(poolName, numThreads, priority):
    super.jinit_JObject_0()
    self.jfields_ThreadPool()
    pass
    return self

func runAPriorityTask_0():
    if (not self.currentPriorityRunnable.isDone_0()):
        self.currentPriorityRunnable.run_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var runnable = getTask_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(runnable, self.NULL_RUNNABLE):
            return
        self.currentPriorityRunnable = runnable
        if (not (J.jsame(self.currentPriorityRunnable, self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))):
            self.currentPriorityRunnable.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.currentPriorityRunnable.run_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func runATask_0():
    var runnable = getTask_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (runnable != null):
        runnable.run_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_0():
    if (not self.isAlive):
        self.isAlive = true
        self.taskQueue = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func runTaskWithPriority_1(task):
    if (not self.isAlive):
        init_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (task != null):
        var size = self.taskQueue.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var runnable = null
        var lowerPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
        if true:
            var index = 0
            while (index < size):
                runnable = self.taskQueue.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (runnable.getPriority_0() > task.getPriority_0()):
                    lowerPriorityRunnable = runnable
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(lowerPriorityRunnable, self.threadObjectUtil.NULL_PRIORITY_RUNNABLE):
            self.taskQueue.add_1(task)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var index = self.taskQueue.indexOf_1(lowerPriorityRunnable)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.taskQueue.addAt_2(index, task)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func runTask_1(task):
    if (not self.isAlive):
        init_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (task != null):
        self.taskQueue.add_1(task)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTask_0():
    if self.taskQueue.isEmpty_0():
        return self.NULL_RUNNABLE
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.taskQueue.removeAt_1(0)

func clear_0():
    self.taskQueue.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func close_0():
    if self.isAlive:
        self.isAlive = false
        self.taskQueue.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.currentPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
    if JThrowable.any_pending and JThrowable.pending != null: return

func join_0():
    self.isAlive = false
    self.taskQueue.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE

func isBusy_0():
    if (not self.isAlive):
        return false
    if (self.taskQueue.size_0() > 0):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if self.runningTask:
        return true
    return false

func threadStarted_0():
    pass

func threadStopped_0():
    if (self.numThreads == 1):
        self.isAlive = false
        self.taskQueue.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.currentPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
    if JThrowable.any_pending and JThrowable.pending != null: return

func startTask_1(task):
    pass

func completedTask_1(task):
    pass

