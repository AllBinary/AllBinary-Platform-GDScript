# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
class_name StoreFrontsData
extends JObject

const jinterfaces_StoreFrontsData = " "
const jclassname_StoreFrontsData = "org.allbinary.business.context.modules.storefront.StoreFrontsData"
var TYPE = "STOREFRONTS_TYPE"
var RETAIL = "STOREFRONTS_RETAIL"
var SUBSCRIPTION = "STOREFRONTS_SUBSCRIPTION"
var AUCTION = "STOREFRONTS_AUCTION"
var NEWS = "STOREFRONTS_NEWS"
var BLOG = "STOREFRONTS_BLOG"
var FORUM = "STOREFRONTS_FORUM"
static var instance = null
static func jget_instance():
    jclinit_StoreFrontsData()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontsData()
    instance = value
    return value

static var jclinitstate_StoreFrontsData = false
static func jclinit_StoreFrontsData():
    if jclinitstate_StoreFrontsData:
        return
    jclinitstate_StoreFrontsData = true
    instance = StoreFrontsData.new().jinit_StoreFrontsData_0()

func jfields_StoreFrontsData():
    return self

func jinit_StoreFrontsData_0():
    jclinit_StoreFrontsData()
    super.jinit_JObject_0()
    self.jfields_StoreFrontsData()
    return self

static func getInstance_0():
    jclinit_StoreFrontsData()
    return StoreFrontsData.instance

