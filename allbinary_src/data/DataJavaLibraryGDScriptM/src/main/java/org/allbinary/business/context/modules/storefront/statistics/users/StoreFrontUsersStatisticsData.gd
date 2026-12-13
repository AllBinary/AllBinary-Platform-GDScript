# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users
class_name StoreFrontUsersStatisticsData
extends JObject

const jinterfaces_StoreFrontUsersStatisticsData = " "
const jclassname_StoreFrontUsersStatisticsData = "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData"
var NAME = "STOREFRONT_USERS_STATISTICS_NAME"
var NUMBEROFUSERS = "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS"
static var instance = null
static func jget_instance():
    jclinit_StoreFrontUsersStatisticsData()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontUsersStatisticsData()
    instance = value
    return value

static var jclinitstate_StoreFrontUsersStatisticsData = false
static func jclinit_StoreFrontUsersStatisticsData():
    if jclinitstate_StoreFrontUsersStatisticsData:
        return
    jclinitstate_StoreFrontUsersStatisticsData = true
    instance = StoreFrontUsersStatisticsData.new().jinit_StoreFrontUsersStatisticsData_0()

func jfields_StoreFrontUsersStatisticsData():
    return self

func jinit_StoreFrontUsersStatisticsData_0():
    jclinit_StoreFrontUsersStatisticsData()
    super.jinit_JObject_0()
    self.jfields_StoreFrontUsersStatisticsData()
    pass
    return self

static func getInstance_0():
    jclinit_StoreFrontUsersStatisticsData()
    return StoreFrontUsersStatisticsData.instance

