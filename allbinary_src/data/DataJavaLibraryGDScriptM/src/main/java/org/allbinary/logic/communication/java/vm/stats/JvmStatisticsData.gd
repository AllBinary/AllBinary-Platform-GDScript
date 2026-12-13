# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats
class_name JvmStatisticsData
extends JObject

const jinterfaces_JvmStatisticsData = " "
const jclassname_JvmStatisticsData = "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData"
static var JVM_STATISTICS = "JVM_STATISTICS_"
static func jget_JVM_STATISTICS():
    jclinit_JvmStatisticsData()
    return JVM_STATISTICS
static func jset_JVM_STATISTICS(value):
    jclinit_JvmStatisticsData()
    JVM_STATISTICS = value
    return value
static var NAME = null
static func jget_NAME():
    jclinit_JvmStatisticsData()
    return NAME
static func jset_NAME(value):
    jclinit_JvmStatisticsData()
    NAME = value
    return value
static var TOTAL_MEMORY_BYTES = null
static func jget_TOTAL_MEMORY_BYTES():
    jclinit_JvmStatisticsData()
    return TOTAL_MEMORY_BYTES
static func jset_TOTAL_MEMORY_BYTES(value):
    jclinit_JvmStatisticsData()
    TOTAL_MEMORY_BYTES = value
    return value
static var TOTAL_MEMORY_KILOBYTES = null
static func jget_TOTAL_MEMORY_KILOBYTES():
    jclinit_JvmStatisticsData()
    return TOTAL_MEMORY_KILOBYTES
static func jset_TOTAL_MEMORY_KILOBYTES(value):
    jclinit_JvmStatisticsData()
    TOTAL_MEMORY_KILOBYTES = value
    return value
static var TOTAL_MEMORY_MEGABYTES = null
static func jget_TOTAL_MEMORY_MEGABYTES():
    jclinit_JvmStatisticsData()
    return TOTAL_MEMORY_MEGABYTES
static func jset_TOTAL_MEMORY_MEGABYTES(value):
    jclinit_JvmStatisticsData()
    TOTAL_MEMORY_MEGABYTES = value
    return value
static var FREE_MEMORY_BYTES = null
static func jget_FREE_MEMORY_BYTES():
    jclinit_JvmStatisticsData()
    return FREE_MEMORY_BYTES
static func jset_FREE_MEMORY_BYTES(value):
    jclinit_JvmStatisticsData()
    FREE_MEMORY_BYTES = value
    return value
static var FREE_MEMORY_KILOBYTES = null
static func jget_FREE_MEMORY_KILOBYTES():
    jclinit_JvmStatisticsData()
    return FREE_MEMORY_KILOBYTES
static func jset_FREE_MEMORY_KILOBYTES(value):
    jclinit_JvmStatisticsData()
    FREE_MEMORY_KILOBYTES = value
    return value
static var FREE_MEMORY_MEGABYTES = null
static func jget_FREE_MEMORY_MEGABYTES():
    jclinit_JvmStatisticsData()
    return FREE_MEMORY_MEGABYTES
static func jset_FREE_MEMORY_MEGABYTES(value):
    jclinit_JvmStatisticsData()
    FREE_MEMORY_MEGABYTES = value
    return value
static var MAX_MEMORY_BYTES = null
static func jget_MAX_MEMORY_BYTES():
    jclinit_JvmStatisticsData()
    return MAX_MEMORY_BYTES
static func jset_MAX_MEMORY_BYTES(value):
    jclinit_JvmStatisticsData()
    MAX_MEMORY_BYTES = value
    return value
static var MAX_MEMORY_KILOBYTES = null
static func jget_MAX_MEMORY_KILOBYTES():
    jclinit_JvmStatisticsData()
    return MAX_MEMORY_KILOBYTES
static func jset_MAX_MEMORY_KILOBYTES(value):
    jclinit_JvmStatisticsData()
    MAX_MEMORY_KILOBYTES = value
    return value
static var MAX_MEMORY_MEGABYTES = null
static func jget_MAX_MEMORY_MEGABYTES():
    jclinit_JvmStatisticsData()
    return MAX_MEMORY_MEGABYTES
static func jset_MAX_MEMORY_MEGABYTES(value):
    jclinit_JvmStatisticsData()
    MAX_MEMORY_MEGABYTES = value
    return value
static var NUMBER_OF_THREADS = null
static func jget_NUMBER_OF_THREADS():
    jclinit_JvmStatisticsData()
    return NUMBER_OF_THREADS
static func jset_NUMBER_OF_THREADS(value):
    jclinit_JvmStatisticsData()
    NUMBER_OF_THREADS = value
    return value

static var jclinitstate_JvmStatisticsData = false
static func jclinit_JvmStatisticsData():
    if jclinitstate_JvmStatisticsData:
        return
    jclinitstate_JvmStatisticsData = true
    NAME = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("NAME"))
    TOTAL_MEMORY_BYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("TOTAL_MEMORY_BYTES"))
    TOTAL_MEMORY_KILOBYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("TOTAL_MEMORY_KILOBYTES"))
    TOTAL_MEMORY_MEGABYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("TOTAL_MEMORY_MEGABYTES"))
    FREE_MEMORY_BYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("FREE_MEMORY_BYTES"))
    FREE_MEMORY_KILOBYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("FREE_MEMORY_KILOBYTES"))
    FREE_MEMORY_MEGABYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("FREE_MEMORY_MEGABYTES"))
    MAX_MEMORY_BYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("MAX_MEMORY_BYTES"))
    MAX_MEMORY_KILOBYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("MAX_MEMORY_KILOBYTES"))
    MAX_MEMORY_MEGABYTES = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("MAX_MEMORY_MEGABYTES"))
    NUMBER_OF_THREADS = (J.jstr(JvmStatisticsData.JVM_STATISTICS) + J.jstrs("NUMBER_OF_THREADS"))

func jfields_JvmStatisticsData():
    return self

func jinit_JvmStatisticsData_0():
    jclinit_JvmStatisticsData()
    super.jinit_JObject_0()
    self.jfields_JvmStatisticsData()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

