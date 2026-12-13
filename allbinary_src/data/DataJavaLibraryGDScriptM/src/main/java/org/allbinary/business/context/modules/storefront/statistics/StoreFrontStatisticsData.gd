# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics
class_name StoreFrontStatisticsData
extends JObject

const jinterfaces_StoreFrontStatisticsData = " "
const jclassname_StoreFrontStatisticsData = "org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsData"
var NAME = "STOREFRONT_STATISTICS_NAME"
static var instance = null
static func jget_instance():
    jclinit_StoreFrontStatisticsData()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontStatisticsData()
    instance = value
    return value

static var jclinitstate_StoreFrontStatisticsData = false
static func jclinit_StoreFrontStatisticsData():
    if jclinitstate_StoreFrontStatisticsData:
        return
    jclinitstate_StoreFrontStatisticsData = true
    instance = StoreFrontStatisticsData.new().jinit_StoreFrontStatisticsData_0()

func jfields_StoreFrontStatisticsData():
    return self

static func getInstance_0():
    jclinit_StoreFrontStatisticsData()
    return StoreFrontStatisticsData.instance

func jinit_StoreFrontStatisticsData_0():
    jclinit_StoreFrontStatisticsData()
    super.jinit_JObject_0()
    self.jfields_StoreFrontStatisticsData()
    pass
    return self

