# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name ImageComparator
extends JObject

const jinterfaces_ImageComparator = " "
const jclassname_ImageComparator = "org.allbinary.media.image.comparison.ImageComparator"
var imageComparatorConstraintsInterface = null

func jfields_ImageComparator():
    return self

func jinit_ImageComparator_1(imageComparatorConstraintsInterface):
    super.jinit_JObject_0()
    self.jfields_ImageComparator()
    self.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface
    return self

func process_2(imageComparisonInfo, point):
    var isCollsionWithAvoidRectangles = self.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles_1(point)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not isCollsionWithAvoidRectangles):
        var rgb1 = imageComparisonInfo.getBufferedImages_0()[0].getRGB_2(point.getX_0(), point.getY_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var rgb2 = imageComparisonInfo.getBufferedImages_0()[1].getRGB_2(point.getX_0(), point.getY_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var automaticCacheInterface = ColorCacheFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var colorInteger = Integer.valueOf_1(rgb1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var colorCacheable = automaticCacheInterface.get_1(colorInteger)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var color = colorCacheable.getColor_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var colorInteger2 = Integer.valueOf_1(rgb2)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var colorCacheable2 = automaticCacheInterface.get_1(colorInteger)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var color2 = colorCacheable.getColor_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (self.imageComparatorConstraintsInterface.isColorAllowed_3(0, point, color) or self.imageComparatorConstraintsInterface.isColorAllowed_3(1, point, color2)):
            if (Math.abs_1((((int(rgb1 - rgb2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= imageComparisonInfo.getTolerance_0()):
                imageComparisonInfo.pixelsThatMatch = imageComparisonInfo.pixelsThatMatch + 1
            else:
                imageComparisonInfo.add_1(PixelDeltaFactory.getInstance_4(point.getX_0(), point.getY_0(), rgb1, rgb2))
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        imageComparisonInfo.pixelsIgnored = imageComparisonInfo.pixelsIgnored + 1
    if JThrowable.any_pending and JThrowable.pending != null: return

func compare_5(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance):
    return compare_6(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, StringUtil.getInstance_0().EMPTY_STRING)

func compare_6(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, name):
    if ((bufferedImage1 == null) or (bufferedImage2 == null)):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Input images must not be null."))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var imageComparisonInfo = ImageComparisonResult.new().jinit_ImageComparisonResult_6(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var indexY = 0
        while (indexY < imageComparisonInfo.imageHeight):
            if true:
                var indexX = 0
                while (indexX < imageComparisonInfo.imageWidth):
                    process_2(imageComparisonInfo, PointFactory.getInstance_0().createXY_2(indexX, indexY))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (imageComparisonInfo.getNonMatchingPixelVector_0().size_0() > self.imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas_0()):
                        break
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    indexX = J.jint(indexX + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            indexY = J.jint(indexY + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return imageComparisonInfo

