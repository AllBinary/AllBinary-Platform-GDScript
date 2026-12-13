# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download
class_name DownloadableItem
extends JObject

const jinterfaces_DownloadableItem = " "
const jclassname_DownloadableItem = "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem"
var id = null
var basicItemId = null
var enabled = null
var system = null
var platform = null
var specialName = null
var version = null
var changes = null
var licenseFile = null
var file = null
var size = null
var validTime = null
var retries = null

func jfields_DownloadableItem():
    return self

func jinit_DownloadableItem_1_String(id):
    super.jinit_JObject_0()
    self.jfields_DownloadableItem()
    var EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.id = ProductIdGenerator.new().jinit_ProductIdGenerator_0().getNext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicItemId = id
    self.enabled = EntryData.getInstance_0().YES
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.system = "Java"
    self.platform = "Android"
    self.specialName = EMPTY_STRING
    self.version = EMPTY_STRING
    self.changes = EMPTY_STRING
    self.licenseFile = EMPTY_STRING
    self.file = EMPTY_STRING
    self.size = Long.valueOf_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.validTime = Long.valueOf_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.retries = EMPTY_STRING
    return self

func jinit_DownloadableItem_1_HashMap(hashMap):
    super.jinit_JObject_0()
    self.jfields_DownloadableItem()
    self.id = hashMap.get_1(DownloadItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicItemId = hashMap.get_1(BasicItemData.getInstance_0().ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.enabled = hashMap.get_1(EntryData.getInstance_0().ENABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.system = hashMap.get_1(DownloadItemData.SYSTEM)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.platform = hashMap.get_1(DownloadItemData.PLATFORM)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialName = hashMap.get_1(DownloadItemData.SPECIAL_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.version = hashMap.get_1(DownloadItemData.VERSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.changes = hashMap.get_1(DownloadItemData.CHANGES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.licenseFile = hashMap.get_1(DownloadItemData.LICENSE_FILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.file = hashMap.get_1(DownloadItemData.FILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var value = hashMap.get_1(DownloadItemData.SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (not StringValidationUtil.getInstance_0().isEmpty_1(value)):
        self.size = Long.valueOf_1(value)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.size = 0
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var validTime = hashMap.get_1(DownloadItemData.VALID_TIME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (not StringValidationUtil.getInstance_0().isEmpty_1(validTime)):
        self.validTime = Long.valueOf_1(validTime)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        var totalYears = hashMap.get_1(DownloadItemData.VALID_TIME_YEARS)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var totalMonths = hashMap.get_1(DownloadItemData.VALID_TIME_MONTHS)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var totalDays = hashMap.get_1(DownloadItemData.VALID_TIME_DAYS)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var totalHours = hashMap.get_1(DownloadItemData.VALID_TIME_HOURS)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var totalMinutes = hashMap.get_1(DownloadItemData.VALID_TIME_MINUTES)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var totalSeconds = hashMap.get_1(DownloadItemData.VALID_TIME_SECONDS)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var totalTime = TimeUtil.getInstance_0().getTotalTime_6(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.validTime = totalTime
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.retries = hashMap.get_1(DownloadItemData.RETRIES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toVector_0():
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.d_toString_0(calendar.getTimeInMillis_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.basicItemId)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.enabled)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getSpecialName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getVersion_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getChanges_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getSystem_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getPlatform_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getLicenseFile_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getFile_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(J.d_toString_0(getSize_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(J.d_toString_0(getValidTime_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(getRetries_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func toHashMap_0():
    var values = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.ID, getId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicItemData.getInstance_0().ID, self.basicItemId)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(EntryData.getInstance_0().ENABLE, self.enabled)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.SYSTEM, getSystem_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.PLATFORM, getPlatform_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.SPECIAL_NAME, getSpecialName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.VERSION, getVersion_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.CHANGES, getChanges_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.LICENSE_FILE, getLicenseFile_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.FILE, getFile_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.SIZE, J.d_toString_0(getSize_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.VALID_TIME, J.d_toString_0(getValidTime_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(DownloadItemData.RETRIES, getRetries_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(EntryData.getInstance_0().LASTMODIFIED, time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func getId_0():
    return self.id

func getSystem_0():
    return self.system

func getPlatform_0():
    return self.platform

func getSpecialName_0():
    return self.specialName

func getVersion_0():
    return self.version

func getChanges_0():
    return self.changes

func getLicenseFile_0():
    return self.licenseFile

func getFile_0():
    return self.file

func getSize_0():
    return self.size

func getValidTime_0():
    return self.validTime

func getRetries_0():
    return self.retries

