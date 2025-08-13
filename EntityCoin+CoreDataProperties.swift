
import Foundation
import CoreData


extension EntityCoin {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<EntityCoin> {
        return NSFetchRequest<EntityCoin>(entityName: "EntityCoin")
    }

    @NSManaged public var id: String?
    @NSManaged public var symbol: String?
    @NSManaged public var name: String?
    @NSManaged public var image: String?
    @NSManaged public var currentPrice: Double
    @NSManaged public var priceChange24h: Double
    @NSManaged public var priceChangePercentage24h: Double

}

extension EntityCoin : Identifiable {

}

extension EntityCoin: CoinDisplayable {
    var displayId: String { id ?? "" }
    var displaySymbol: String { symbol ?? "" }
    var displayName: String { name ?? "" }
    var displayImage: String { image ?? "" }
    var displayCurrentPrice: Double { currentPrice }
    var displayPriceChange24h: Double { priceChange24h }
    var displayPriceChangePercentage24h: Double { priceChangePercentage24h }
}
