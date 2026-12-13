# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
class_name BasicItemData
extends JObject

const jinterfaces_BasicItemData = " "
const jclassname_BasicItemData = "org.allbinary.business.user.commerce.inventory.item.BasicItemData"
var ITEM = "BASICITEM"
var TOTAL = "BASICITEM_TOTAL"
var ID = "BASICITEM_ID"
var NUMBER = "BASICITEM_NUMBER"
var INBASKETS = "BASICITEM_IN_BASKETS"
var WEIGHT = "BASICITEM_WEIGHT"
var NEWORUSED = "BASICITEM_NEW_OR_USED"
var SUMMARY = "BASICITEM_SUMMARY"
var DISTRIBUTOR = "BASICITEM_DISTRIBUTOR"
var IDUSEDBYDISTRIBUTOR = "BASICITEM_IDUSEDBYDISTRIBUTOR"
var PRODUCEDBY = "BASICITEM_PRODUCEDBY"
var PRODUCTIONDATE = "BASICITEM_PRODUCTIONDATE"
var STARTPRODUCTIONDATE = "BASICITEM_STARTPRODUCTIONDATE"
var DESCRIPTION = "BASICITEM_DESCRIPTION"
var KEYWORDS = "BASICITEM_KEYWORDS"
var CATEGORY = "BASICITEM_CATEGORY"
var TYPE = "BASICITEM_TYPE"
var IMAGE = "BASICITEM_IMG"
var SMALLIMAGE = "BASICITEM_SMALL_IMG"
var MEDIUMIMAGE = "BASICITEM_MEDIUM_IMG"
var LARGEIMAGE = "BASICITEM_LARGE_IMG"
var PRICE = "BASICITEM_PRICE"
var COMMENT = "BASICITEM_COMMENT"
var CUSTOMS = "BASICITEM_CUSTOMS"
var DOWNLOADS = "BASICITEM_DOWNLOADS"
var GROUPS = "BASICITEM_GROUPS"
var OPTIONS = "BASICITEM_OPTIONS"
var PERMISSIONS = "BASICITEM_PERMISSIONS"
var SPECIALS = "BASICITEM_SPECIALS"
static var instance = null
static func jget_instance():
    jclinit_BasicItemData()
    return instance
static func jset_instance(value):
    jclinit_BasicItemData()
    instance = value
    return value

static var jclinitstate_BasicItemData = false
static func jclinit_BasicItemData():
    if jclinitstate_BasicItemData:
        return
    jclinitstate_BasicItemData = true
    instance = BasicItemData.new().jinit_BasicItemData_0()

func jfields_BasicItemData():
    return self

func jinit_BasicItemData_0():
    jclinit_BasicItemData()
    super.jinit_JObject_0()
    self.jfields_BasicItemData()
    return self

static func getInstance_0():
    jclinit_BasicItemData()
    return BasicItemData.instance

