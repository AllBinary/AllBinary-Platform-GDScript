# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats
class_name JvmStatisticsMapping
extends JvmStatistics

const jinterfaces_JvmStatisticsMapping = " TableMappingInterface "
const jclassname_JvmStatisticsMapping = "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsMapping"

func jfields_JvmStatisticsMapping():
    return self

func jinit_JvmStatisticsMapping_0():
    super.jinit_JvmStatistics_0()
    self.jfields_JvmStatisticsMapping()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.FREE_MEMORY_BYTES, getFreeMemoryBytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.FREE_MEMORY_KILOBYTES, getFreeMemoryKilobytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.FREE_MEMORY_MEGABYTES, getFreeMemoryMegabytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.MAX_MEMORY_BYTES, getMaxMemoryBytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.MAX_MEMORY_KILOBYTES, getMaxMemoryKilobytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.MAX_MEMORY_MEGABYTES, getMaxMemoryMegabytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.NUMBER_OF_THREADS, getNumberOfThreadsString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.TOTAL_MEMORY_BYTES, getTotalMemoryBytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.TOTAL_MEMORY_KILOBYTES, getTotalMemoryKilobytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(JvmStatisticsData.TOTAL_MEMORY_MEGABYTES, getTotalMemoryMegabytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getKey_0():
    return JvmStatisticsData.NAME

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getFreeMemoryBytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getFreeMemoryKilobytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getFreeMemoryMegabytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getMaxMemoryBytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getMaxMemoryKilobytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getMaxMemoryMegabytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getNumberOfThreadsString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getTotalMemoryBytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getTotalMemoryKilobytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getTotalMemoryMegabytesString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

