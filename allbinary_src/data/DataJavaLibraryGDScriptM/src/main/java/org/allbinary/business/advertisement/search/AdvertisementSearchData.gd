# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.search
class_name AdvertisementSearchData
extends JObject

const jinterfaces_AdvertisementSearchData = " "
const jclassname_AdvertisementSearchData = "org.allbinary.business.advertisement.search.AdvertisementSearchData"
var TITLE = "AFFILIATE_TITLE"
var PRICE = "AFFILIATE_PRICE"
var RELEVANCY = "AFFILIATE_RELEVANCY"
var POPULARITY = "AFFILIATE_POPULARITY"
static var instance = null
static func jget_instance():
    jclinit_AdvertisementSearchData()
    return instance
static func jset_instance(value):
    jclinit_AdvertisementSearchData()
    instance = value
    return value

static var jclinitstate_AdvertisementSearchData = false
static func jclinit_AdvertisementSearchData():
    if jclinitstate_AdvertisementSearchData:
        return
    jclinitstate_AdvertisementSearchData = true
    instance = AdvertisementSearchData.new().jinit_AdvertisementSearchData_0()

func jfields_AdvertisementSearchData():
    return self

static func getInstance_0():
    jclinit_AdvertisementSearchData()
    return AdvertisementSearchData.instance

func jinit_AdvertisementSearchData_0():
    jclinit_AdvertisementSearchData()
    super.jinit_JObject_0()
    self.jfields_AdvertisementSearchData()
    pass
    return self

