# Generated Code Do Not Modify
# package admin.taghelpers
class_name StoreFrontHelper
extends TagHelper

const jinterfaces_StoreFrontHelper = " "
const jclassname_StoreFrontHelper = "admin.taghelpers.StoreFrontHelper"
var storeFrontInterface = null
var currentLocation = null
var currentHomeLocation = null

func jfields_StoreFrontHelper():
    return self

func jinit_StoreFrontHelper_2(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_StoreFrontHelper()
    var storeName = hashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (storeName != null):
        self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.currentLocation = Replace.new().jinit_Replace_2(CommonSeps.getInstance_0().SPACE, "%20").all_1((self.storeFrontInterface.getCurrentHostName_0() + self.storeFrontInterface.getCurrentHostNamePath_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.currentHomeLocation = Replace.new().jinit_Replace_2(CommonSeps.getInstance_0().SPACE, "%20").all_1((self.storeFrontInterface.getCurrentHomeHostName_0() + self.storeFrontInterface.getCurrentHomeHostNamePath_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        var stringUtil = StringUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.storeFrontInterface = StoreFront.new().jinit_StoreFront_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.currentLocation = stringUtil.EMPTY_STRING
        self.currentHomeLocation = stringUtil.EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getCurrentLocation_0():
    return self.currentLocation

func getCurrentHomeLocation_0():
    return self.currentHomeLocation

