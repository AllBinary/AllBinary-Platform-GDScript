# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download
class_name DownloadableItemView
extends JObject

const jinterfaces_DownloadableItemView = " DomNodeInterface "
const jclassname_DownloadableItemView = "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView"
var logUtil = null
var commonStrings = null
var downloadableItem = null

func jfields_DownloadableItemView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_DownloadableItemView_1(downloadableItem):
    super.jinit_JObject_0()
    self.jfields_DownloadableItemView()
    self.downloadableItem = downloadableItem
    return self

func toXmlNode_1(document):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, "toXmlNode")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = self.downloadableItem.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var totalTime = J.d_longValue_0(self.downloadableItem.getValidTime_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var year = calendar.get_1(Calendar.YEAR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var month = calendar.get_1(Calendar.MONTH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var day = calendar.get_1(Calendar.DAY_OF_MONTH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hour = calendar.get_1(Calendar.HOUR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var minute = calendar.get_1(Calendar.MINUTE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var second = calendar.get_1(Calendar.SECOND)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    calendar.setTimeInMillis_1((calendar.getTimeInMillis_0() + totalTime))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yearDelta = calendar.get_1(Calendar.YEAR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var monthDelta = calendar.get_1(Calendar.MONTH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var dayDelta = calendar.get_1(Calendar.DAY_OF_MONTH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hourDelta = calendar.get_1(Calendar.HOUR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var minuteDelta = calendar.get_1(Calendar.MINUTE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var secondDelta = calendar.get_1(Calendar.SECOND)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(DownloadItemData.VALID_TIME_YEARS, Integer.valueOf_1((((int(yearDelta - year) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(DownloadItemData.VALID_TIME_MONTHS, Integer.valueOf_1((((int(monthDelta - month) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(DownloadItemData.VALID_TIME_DAYS, Integer.valueOf_1((((int(dayDelta - day) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(DownloadItemData.VALID_TIME_HOURS, Integer.valueOf_1((((int(hourDelta - hour) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(DownloadItemData.VALID_TIME_MINUTES, Integer.valueOf_1((((int(minuteDelta - minute) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(DownloadItemData.VALID_TIME_SECONDS, Integer.valueOf_1((((int(secondDelta - second) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySet = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = document.createElement_1(DownloadItemData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nameArray = keySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(nameArray)
    if true:
        var index = 0
        while (index < size):
            var name = nameArray[index]
            var value = hashMap.get_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            value = stringUtil.getNonNull_1(value)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, name, value))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func toXmlDoc_0():
    return J.jnil()

func view_0():
    return J.jnil()

