# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.advertisements
class_name StoreFrontAdvertisementsStatisticsData
extends JObject

const jinterfaces_StoreFrontAdvertisementsStatisticsData = " "
const jclassname_StoreFrontAdvertisementsStatisticsData = "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsData"
var NAME = "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME"
static var instance = null
static func jget_instance():
    jclinit_StoreFrontAdvertisementsStatisticsData()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontAdvertisementsStatisticsData()
    instance = value
    return value

static var jclinitstate_StoreFrontAdvertisementsStatisticsData = false
static func jclinit_StoreFrontAdvertisementsStatisticsData():
    if jclinitstate_StoreFrontAdvertisementsStatisticsData:
        return
    jclinitstate_StoreFrontAdvertisementsStatisticsData = true
    instance = StoreFrontAdvertisementsStatisticsData.new().jinit_StoreFrontAdvertisementsStatisticsData_0()

func jfields_StoreFrontAdvertisementsStatisticsData():
    return self

static func getInstance_0():
    jclinit_StoreFrontAdvertisementsStatisticsData()
    return StoreFrontAdvertisementsStatisticsData.instance

func jinit_StoreFrontAdvertisementsStatisticsData_0():
    jclinit_StoreFrontAdvertisementsStatisticsData()
    super.jinit_JObject_0()
    self.jfields_StoreFrontAdvertisementsStatisticsData()
    pass
    return self

