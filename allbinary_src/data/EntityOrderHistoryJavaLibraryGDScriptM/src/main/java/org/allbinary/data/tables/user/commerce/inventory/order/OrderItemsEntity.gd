# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
class_name OrderItemsEntity
extends AbSqlBean

const jinterfaces_OrderItemsEntity = " OrderItemsEntityInterface "
const jclassname_OrderItemsEntity = "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity"
var logUtil = null
var basicItemData = null
var tableName = "orderitems"

func jfields_OrderItemsEntity():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_OrderItemsEntity_0():
    super.jinit_AbSqlBean_1(HistoryDbInitInfo.new().jinit_HistoryDbInitInfo_0())
    self.jfields_OrderItemsEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_2(userName, order):
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var basket = order.getBasket_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var items = basket.getIds_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var ZERO_STRING = TableDataFactory.getInstance_0().ZERO_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        var EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inventoryEntity = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var itemsArray = items.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var itemsSize = J.jlen(itemsArray)
        if true:
            var i = 0
            while (i < itemsSize):
                var item = itemsArray[i]
                var itemInterface = inventoryEntity.getItem_1(item)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(OrderItemIdGenerator.new().jinit_OrderItemIdGenerator_0().getNext_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(order.getId_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(TableDataFactory.getInstance_0().INTEGER_MAX_VALUE_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(userName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(order.getStoreName_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getId_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(J.d_toString_0(basket.getNumberOf_1(item)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getNewOrUsed_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getSummary_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getDistributor_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getIdUsedByDistributor_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getProducedBy_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getProductionDate_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getStartProductionDate_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getDescription_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getKeywords_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getCategory_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getType_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getSmallImage_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getMediumImage_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getLargeImage_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getWeight_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(J.d_toString_0(itemInterface.getPrice_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getComment_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getCustoms_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(itemInterface.getDownloads_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(ZERO_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(ZERO_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(ZERO_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                vector.add_1(ZERO_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                insert_1(vector)
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstrs("Command Success Added: ") + J.jstr(items.size_0())), self, J.jstaticof(OrderItemsEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4((J.jstrs("Command Failed: ") + J.jstrs(J.d_toString_0(vector))), self, J.jstaticof(OrderItemsEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setStatus_3(orderId, groupId, status):
    while true:
        var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var updateHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(OrderData.ID, orderId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(ShippingMethodData.GROUP, groupId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateHashMap.put_2(OrderHistoryData.STATUS, status)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.updateWhere_2(whereHashMap, updateHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "setStatus", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isEverythingShipped_1(orderId):
    while true:
        var itemStatusVector = super.getColumnWhere_3(OrderHistoryData.STATUS, OrderData.ID, orderId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = itemStatusVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var status = itemStatusVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.s_compareTo_1(status, OrderHistoryData.SHIPPED) != 0):
                    return false
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "isEverythingShipped", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getBasketReview_1(orderId):
    while true:
        var basketReview = BasketReview.new().jinit_BasketReview_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyValues = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keyValues.put_2(OrderData.ID, orderId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var items = super.getRows_1(keyValues)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var entryData = EntryData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((items != null) and (items.size_0() > 0)):
            var EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
            if JThrowable.any_pending and JThrowable.pending != null: break
            var itemsArray = items.toArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var itemsSize = J.jlen(itemsArray)
            if true:
                var i = 0
                while (i < itemsSize):
                    var itemHashMap = itemsArray[i]
                    itemHashMap.put_2(self.basicItemData.INBASKETS, EMPTY_STRING)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    itemHashMap.put_2(entryData.ENABLE, EMPTY_STRING)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    itemHashMap.put_2(entryData.TIMECREATED, EMPTY_STRING)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    itemHashMap.put_2(entryData.LASTMODIFIED, EMPTY_STRING)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    itemHashMap.put_2(self.basicItemData.GROUPS, EMPTY_STRING)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    itemHashMap.put_2(self.basicItemData.OPTIONS, EMPTY_STRING)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    itemHashMap.put_2(self.basicItemData.PERMISSIONS, EMPTY_STRING)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    itemHashMap.put_2(self.basicItemData.SPECIALS, EMPTY_STRING)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var item = Item.new().jinit_Item_1(itemHashMap)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    basketReview.addItem_1(item)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    i = J.jint(i + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return basketReview
        else:
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "getBasketReview", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createTableStatement_0():
    var entryData = EntryData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("CREATE TABLE ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" (")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(entryData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingMethodData.GROUP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.NUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.NEWORUSED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.SUMMARY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.DISTRIBUTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.IDUSEDBYDISTRIBUTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.PRODUCEDBY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.PRODUCTIONDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.STARTPRODUCTIONDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.DESCRIPTION)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.KEYWORDS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.CATEGORY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.SMALLIMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.MEDIUMIMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.LARGEIMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.WEIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.PRICE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VARCHAR(20) NOT NULL,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.COMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.CUSTOMS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.basicItemData.DOWNLOADS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingMethodData.COST)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.TAX)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.STREET)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.CITY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.STATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.CODE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.COUNTRY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingMethodData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(entryData.SPECIAL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VARCHAR(255) ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.STATUS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.CANCELINFO)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.CANCELTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.SHIPPEDDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.ORDERDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.TRANSDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.CANCELDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("PRIMARY KEY(")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(entryData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(") )")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

func insert_1(values):
    super.insert_1(values)
    if JThrowable.any_pending and JThrowable.pending != null: return

