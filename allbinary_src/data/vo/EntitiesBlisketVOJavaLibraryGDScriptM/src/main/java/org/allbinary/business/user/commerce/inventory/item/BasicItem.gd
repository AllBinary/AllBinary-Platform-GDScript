# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
class_name BasicItem
extends JObject

const jinterfaces_BasicItem = " ItemInterface "
const jclassname_BasicItem = "org.allbinary.business.user.commerce.inventory.item.BasicItem"
var logUtil = null
var commonStrings = null
var basicItemData = null
var itemId = null
var number = null
var inBaskets = null
var weight = null
var enabled = null
var newOrUsed = null
var summary = null
var distributor = null
var idUsedByDistributor = null
var producedBy = null
var productionDate = null
var startProductionDate = null
var description = null
var keywords = null
var category = null
var type = null
var smallImage = null
var mediumImage = null
var largeImage = null
var price = null
var comment = null
var customs = null
var downloads = null
var groups = null
var options = null
var permissions = null
var specials = null
var downloadable = false
var timeEntered = null
var lastModified = null

func jfields_BasicItem():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_BasicItem_1(itemHashMap):
    super.jinit_JObject_0()
    self.jfields_BasicItem()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, "Constructor(HashMap)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.itemId = itemHashMap.get_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.number = itemHashMap.get_1(self.basicItemData.NUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.inBaskets = itemHashMap.get_1(self.basicItemData.INBASKETS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.weight = itemHashMap.get_1(self.basicItemData.WEIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.enabled = itemHashMap.get_1(EntryData.getInstance_0().ENABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.newOrUsed = itemHashMap.get_1(self.basicItemData.NEWORUSED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.summary = itemHashMap.get_1(self.basicItemData.SUMMARY)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.distributor = itemHashMap.get_1(self.basicItemData.DISTRIBUTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.idUsedByDistributor = itemHashMap.get_1(self.basicItemData.IDUSEDBYDISTRIBUTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.producedBy = itemHashMap.get_1(self.basicItemData.PRODUCEDBY)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.productionDate = itemHashMap.get_1(self.basicItemData.PRODUCTIONDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.startProductionDate = itemHashMap.get_1(self.basicItemData.STARTPRODUCTIONDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.description = itemHashMap.get_1(self.basicItemData.DESCRIPTION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.keywords = itemHashMap.get_1(self.basicItemData.KEYWORDS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.category = itemHashMap.get_1(self.basicItemData.CATEGORY)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.type = itemHashMap.get_1(self.basicItemData.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.smallImage = itemHashMap.get_1(self.basicItemData.SMALLIMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.mediumImage = itemHashMap.get_1(self.basicItemData.MEDIUMIMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.largeImage = itemHashMap.get_1(self.basicItemData.LARGEIMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.timeEntered = itemHashMap.get_1(EntryData.getInstance_0().TIMECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.lastModified = itemHashMap.get_1(EntryData.getInstance_0().LASTMODIFIED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.price = Money.new().jinit_Money_1(itemHashMap.get_1(self.basicItemData.PRICE))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.comment = itemHashMap.get_1(self.basicItemData.COMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.customs = itemHashMap.get_1(self.basicItemData.CUSTOMS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDownloads_1(itemHashMap.get_1(self.basicItemData.DOWNLOADS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.groups = itemHashMap.get_1(self.basicItemData.GROUPS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.options = itemHashMap.get_1(self.basicItemData.OPTIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.permissions = itemHashMap.get_1(self.basicItemData.PERMISSIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specials = itemHashMap.get_1(self.basicItemData.SPECIALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicItem_0():
    super.jinit_JObject_0()
    self.jfields_BasicItem()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var EMPTY = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.itemId = ProductIdGenerator.new().jinit_ProductIdGenerator_0().getNext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.number = CommonPhoneStrings.getInstance_0().ZERO
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.inBaskets = EMPTY
    self.weight = EMPTY
    self.enabled = EMPTY
    self.newOrUsed = EMPTY
    self.summary = EMPTY
    self.distributor = EMPTY
    self.idUsedByDistributor = EMPTY
    self.producedBy = EMPTY
    self.productionDate = EMPTY
    self.startProductionDate = EMPTY
    self.description = EMPTY
    self.keywords = EMPTY
    self.category = EMPTY
    self.type = EMPTY
    self.smallImage = EMPTY
    self.mediumImage = EMPTY
    self.largeImage = EMPTY
    self.timeEntered = EMPTY
    self.lastModified = EMPTY
    self.price = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.comment = EMPTY
    self.customs = EMPTY
    setDownloads_1(EMPTY)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.groups = EMPTY
    self.options = EMPTY
    self.permissions = EMPTY
    self.specials = EMPTY
    return self

func setId_1(itemId):
    self.itemId = itemId

func setNumber_1(number):
    self.number = number

func setInBaskets_1(value):
    self.inBaskets = value

func setWeight_1(value):
    self.weight = value

func setNewOrUsed_1(value):
    self.newOrUsed = value

func setSummary_1(value):
    self.summary = value

func setDistributor_1(value):
    self.distributor = value

func setIdUsedByDistributor_1(value):
    self.idUsedByDistributor = value

func setProducedBy_1(value):
    self.producedBy = value

func setProductionDate_1(value):
    self.productionDate = value

func setStartProductionDate_1(value):
    self.startProductionDate = value

func setDescription_1(value):
    self.description = value

func setKeywords_1(value):
    self.keywords = value

func setCategory_1(value):
    self.category = value

func setType_1(value):
    self.type = value

func setSmallImage_1(value):
    self.smallImage = value

func setMediumImage_1(value):
    self.mediumImage = value

func setLargeImage_1(value):
    self.largeImage = value

func setTimeEntered_1(value):
    self.timeEntered = value

func setLastModified_1(value):
    self.lastModified = value

func setPrice_1(value):
    self.price = value

func setComment_1(value):
    self.comment = value

func setCustoms_1(value):
    self.customs = value

func setDownloads_1(value):
    self.downloads = value
    if (not StringValidationUtil.getInstance_0().isEmpty_1(self.downloads)):
        var downloadInteger = Integer.valueOf_1(self.downloads)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (J.d_intValue_0(downloadInteger) != 0):
            setDownloadable_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGroups_1(value):
    self.groups = value

func setOptions_1(value):
    self.options = value

func setPermissions_1(value):
    self.permissions = value

func setSpecials_1(value):
    self.specials = value

func setEnabled_1(value):
    self.enabled = value

func getId_0():
    return self.itemId

func getNumber_0():
    return self.number

func getInBaskets_0():
    return self.inBaskets

func getWeight_0():
    return self.weight

func getNewOrUsed_0():
    return self.newOrUsed

func getSummary_0():
    return self.summary

func getDistributor_0():
    return self.distributor

func getIdUsedByDistributor_0():
    return self.idUsedByDistributor

func getProducedBy_0():
    return self.producedBy

func getProductionDate_0():
    return self.productionDate

func getStartProductionDate_0():
    return self.startProductionDate

func getDescription_0():
    return self.description

func getKeywords_0():
    return self.keywords

func getCategory_0():
    return self.category

func getType_0():
    return self.type

func getSmallImage_0():
    return self.smallImage

func getMediumImage_0():
    return self.mediumImage

func getLargeImage_0():
    return self.largeImage

func getTimeEntered_0():
    return self.timeEntered

func getLastModified_0():
    return self.lastModified

func getPrice_0():
    return self.price

func getComment_0():
    return self.comment

func getCustoms_0():
    return self.customs

func getDownloads_0():
    return self.downloads

func getGroups_0():
    return self.groups

func getOptions_0():
    return self.options

func getPermissions_0():
    return self.permissions

func getSpecials_0():
    return self.specials

func setDownloadable_1(downloadable):
    self.downloadable = downloadable

func isDownloadable_0():
    return self.downloadable

func getEnabled_0():
    return self.enabled

func getTotal_0():
    var itemTotal = Money.new().jinit_Money_1(self.price)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    itemTotal.multiply_1(J.d_intValue_0(self.number))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return itemTotal

func toHashMap_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, "toHashMap")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.ID, self.itemId)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.NUMBER, self.number)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.INBASKETS, self.inBaskets)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.WEIGHT, self.weight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EntryData.getInstance_0().ENABLE, self.enabled)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.NEWORUSED, self.newOrUsed)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.SUMMARY, self.summary)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.DISTRIBUTOR, self.distributor)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.IDUSEDBYDISTRIBUTOR, self.idUsedByDistributor)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.PRODUCEDBY, self.producedBy)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.PRODUCTIONDATE, self.productionDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.STARTPRODUCTIONDATE, self.startProductionDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.DESCRIPTION, self.description)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.KEYWORDS, self.keywords)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.CATEGORY, self.category)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.TYPE, self.type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.SMALLIMAGE, self.smallImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.MEDIUMIMAGE, self.mediumImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.LARGEIMAGE, self.largeImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.d_toString_0(calendar.getTimeInMillis_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EntryData.getInstance_0().LASTMODIFIED, time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.PRICE, J.d_toString_0(self.price))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.COMMENT, self.comment)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.CUSTOMS, self.customs)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.DOWNLOADS, getDownloads_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.GROUPS, self.groups)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.OPTIONS, self.options)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.PERMISSIONS, self.permissions)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.SPECIALS, self.specials)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toVector_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, "toVector")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.itemId)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.number)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.inBaskets)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.weight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.enabled)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.newOrUsed)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.summary)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.distributor)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.idUsedByDistributor)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.producedBy)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.productionDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.startProductionDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.description)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.keywords)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.category)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getSmallImage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getMediumImage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getLargeImage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.d_toString_0(calendar.getTimeInMillis_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(J.d_toString_0(self.price))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.comment)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.customs)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getDownloads_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.groups)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.options)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.permissions)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.specials)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func getKey_0():
    return getId_0()

