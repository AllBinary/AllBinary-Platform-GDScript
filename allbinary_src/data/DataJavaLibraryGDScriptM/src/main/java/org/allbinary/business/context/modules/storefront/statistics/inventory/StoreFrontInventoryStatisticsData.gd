# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory
class_name StoreFrontInventoryStatisticsData
extends JObject

const jinterfaces_StoreFrontInventoryStatisticsData = " "
const jclassname_StoreFrontInventoryStatisticsData = "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData"
var NAME = "STOREFRONT_INVENTORY_STATISTICS_NAME"
var NUMBEROFITEMS = "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS"
var TOTALVALUE = "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"
static var instance = null
static func jget_instance():
    jclinit_StoreFrontInventoryStatisticsData()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontInventoryStatisticsData()
    instance = value
    return value

static var jclinitstate_StoreFrontInventoryStatisticsData = false
static func jclinit_StoreFrontInventoryStatisticsData():
    if jclinitstate_StoreFrontInventoryStatisticsData:
        return
    jclinitstate_StoreFrontInventoryStatisticsData = true
    instance = StoreFrontInventoryStatisticsData.new().jinit_StoreFrontInventoryStatisticsData_0()

func jfields_StoreFrontInventoryStatisticsData():
    return self

static func getInstance_0():
    jclinit_StoreFrontInventoryStatisticsData()
    return StoreFrontInventoryStatisticsData.instance

func jinit_StoreFrontInventoryStatisticsData_0():
    jclinit_StoreFrontInventoryStatisticsData()
    super.jinit_JObject_0()
    self.jfields_StoreFrontInventoryStatisticsData()
    pass
    return self

