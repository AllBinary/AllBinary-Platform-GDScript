# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history
class_name StoreFrontOrdersHistoryStatisticsData
extends JObject

const jinterfaces_StoreFrontOrdersHistoryStatisticsData = " "
const jclassname_StoreFrontOrdersHistoryStatisticsData = "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData"
var NAME = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"
var NUMBEROFORDERS = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS"
var SUBTOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL"
var SHIPPINGCOST = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST"
var TAXES = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"
var TOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"
static var instance = null
static func jget_instance():
    jclinit_StoreFrontOrdersHistoryStatisticsData()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontOrdersHistoryStatisticsData()
    instance = value
    return value

static var jclinitstate_StoreFrontOrdersHistoryStatisticsData = false
static func jclinit_StoreFrontOrdersHistoryStatisticsData():
    if jclinitstate_StoreFrontOrdersHistoryStatisticsData:
        return
    jclinitstate_StoreFrontOrdersHistoryStatisticsData = true
    instance = StoreFrontOrdersHistoryStatisticsData.new().jinit_StoreFrontOrdersHistoryStatisticsData_0()

func jfields_StoreFrontOrdersHistoryStatisticsData():
    return self

static func getInstance_0():
    jclinit_StoreFrontOrdersHistoryStatisticsData()
    return StoreFrontOrdersHistoryStatisticsData.instance

func jinit_StoreFrontOrdersHistoryStatisticsData_0():
    jclinit_StoreFrontOrdersHistoryStatisticsData()
    super.jinit_JObject_0()
    self.jfields_StoreFrontOrdersHistoryStatisticsData()
    pass
    return self

