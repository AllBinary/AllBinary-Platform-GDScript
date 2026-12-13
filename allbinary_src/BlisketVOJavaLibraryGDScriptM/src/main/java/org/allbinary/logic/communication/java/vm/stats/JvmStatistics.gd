# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats
class_name JvmStatistics
extends JObject

const jinterfaces_JvmStatistics = " "
const jclassname_JvmStatistics = "org.allbinary.logic.communication.java.vm.stats.JvmStatistics"
var runtime = null

func jfields_JvmStatistics():
    return self

func jinit_JvmStatistics_0():
    super.jinit_JObject_0()
    self.jfields_JvmStatistics()
    self.runtime = Runtime.getRuntime_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFreeMemoryBytes_0():
    return self.runtime.freeMemory_0()

func getFreeMemoryKilobytes_0():
    return J.jdiv(getFreeMemoryBytes_0(), 1024)

func getFreeMemoryMegabytes_0():
    return J.jdiv(getFreeMemoryKilobytes_0(), 1024)

func getMaxMemoryBytes_0():
    return self.runtime.maxMemory_0()

func getMaxMemoryKilobytes_0():
    return J.jdiv(getMaxMemoryBytes_0(), 1024)

func getMaxMemoryMegabytes_0():
    return J.jdiv(getMaxMemoryKilobytes_0(), 1024)

func getTotalMemoryBytes_0():
    return self.runtime.totalMemory_0()

func getTotalMemoryKilobytes_0():
    return J.jdiv(getTotalMemoryBytes_0(), 1024)

func getTotalMemoryMegabytes_0():
    return J.jdiv(getTotalMemoryKilobytes_0(), 1024)

func getFreeMemoryBytesLong_0():
    return getFreeMemoryBytes_0()

func getFreeMemoryKilobytesLong_0():
    return getFreeMemoryKilobytes_0()

func getFreeMemoryMegabytesLong_0():
    return getFreeMemoryMegabytes_0()

func getMaxMemoryBytesLong_0():
    return getMaxMemoryBytes_0()

func getMaxMemoryKilobytesLong_0():
    return getMaxMemoryKilobytes_0()

func getMaxMemoryMegabytesLong_0():
    return getMaxMemoryMegabytes_0()

func getTotalMemoryBytesLong_0():
    return getTotalMemoryBytes_0()

func getTotalMemoryKilobytesLong_0():
    return getTotalMemoryKilobytes_0()

func getTotalMemoryMegabytesLong_0():
    return getTotalMemoryMegabytes_0()

func getFreeMemoryBytesString_0():
    return J.d_toString_0(getFreeMemoryBytesLong_0())

func getFreeMemoryKilobytesString_0():
    return J.d_toString_0(getFreeMemoryKilobytesLong_0())

func getFreeMemoryMegabytesString_0():
    return J.d_toString_0(getFreeMemoryMegabytesLong_0())

func getMaxMemoryBytesString_0():
    return J.d_toString_0(getMaxMemoryBytesLong_0())

func getMaxMemoryKilobytesString_0():
    return J.d_toString_0(getMaxMemoryKilobytesLong_0())

func getMaxMemoryMegabytesString_0():
    return J.d_toString_0(getMaxMemoryMegabytesLong_0())

func getTotalMemoryBytesString_0():
    return J.d_toString_0(getTotalMemoryBytesLong_0())

func getTotalMemoryKilobytesString_0():
    return J.d_toString_0(getTotalMemoryKilobytesLong_0())

func getTotalMemoryMegabytesString_0():
    return J.d_toString_0(getTotalMemoryMegabytesLong_0())

func getNumberOfThreads_0():
    return JThread.activeCount_0()

func getNumberOfThreadsLong_0():
    return getNumberOfThreads_0()

func getNumberOfThreadsString_0():
    return J.d_toString_0(getNumberOfThreadsLong_0())

func collectGarbage_0():
    self.runtime.gc_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

