# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders
class_name StoreFrontOrdersStatisticsData
extends JObject

const jinterfaces_StoreFrontOrdersStatisticsData = " "
const jclassname_StoreFrontOrdersStatisticsData = "org.allbinary.business.context.modules.storefront.statistics.orders.StoreFrontOrdersStatisticsData"
var NAME = "STOREFRONT_ORDERS_STATISTICS_NAME"
static var instance = null
static func jget_instance():
    jclinit_StoreFrontOrdersStatisticsData()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontOrdersStatisticsData()
    instance = value
    return value

static var jclinitstate_StoreFrontOrdersStatisticsData = false
static func jclinit_StoreFrontOrdersStatisticsData():
    if jclinitstate_StoreFrontOrdersStatisticsData:
        return
    jclinitstate_StoreFrontOrdersStatisticsData = true
    instance = StoreFrontOrdersStatisticsData.new().jinit_StoreFrontOrdersStatisticsData_0()

func jfields_StoreFrontOrdersStatisticsData():
    return self

static func getInstance_0():
    jclinit_StoreFrontOrdersStatisticsData()
    return StoreFrontOrdersStatisticsData.instance

func jinit_StoreFrontOrdersStatisticsData_0():
    jclinit_StoreFrontOrdersStatisticsData()
    super.jinit_JObject_0()
    self.jfields_StoreFrontOrdersStatisticsData()
    pass
    return self

