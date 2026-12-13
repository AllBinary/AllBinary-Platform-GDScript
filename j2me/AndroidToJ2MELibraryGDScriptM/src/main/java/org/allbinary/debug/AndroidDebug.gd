# Generated Code Do Not Modify
# package org.allbinary.debug
class_name AndroidDebug
extends JObject

const jinterfaces_AndroidDebug = " DebugInterface "
const jclassname_AndroidDebug = "org.allbinary.debug.AndroidDebug"
var startTime = 0
var running = false
var bufferSize = 0

func jfields_AndroidDebug():
    self.startTime = Long.MAX_VALUE
    self.bufferSize = (((int((((int(32 * 1024) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 1024) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    return self

func jinit_AndroidDebug_0():
    super.jinit_JObject_0()
    self.jfields_AndroidDebug()
    return self

func start_0():
    setStartTime_1(System.currentTimeMillis_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    Debug.startMethodTracing_2("trace", self.bufferSize)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setRunning_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop_0():
    self.startTime = Long.MAX_VALUE
    Debug.stopMethodTracing_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setRunning_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getMaxTime_0():
    return 120000

func setStartTime_1(startTime):
    self.startTime = startTime

func getStartTime_0():
    return self.startTime

func setRunning_1(running):
    self.running = running

func isRunning_0():
    return self.running

