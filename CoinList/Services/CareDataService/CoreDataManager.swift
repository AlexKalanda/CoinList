
import Foundation
import CoreData

final class CoreDataManager {
    
    static let shared = CoreDataManager()
    var coins: [EntityCoin] = []
    private init() {fetchAllCoins()}
    
    // MARK: - Core Data Stack
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "CoinList")
        container.loadPersistentStores { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
        return container
    }()
    
    var viewContext: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    // Save
    func saveContext() {
        let context = viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }
    }
    
    // MARK: - CRUD
    // Create
    func createCoin(from coin: Coin) {
        let entity = EntityCoin(context: viewContext)
        entity.id = coin.id
        entity.name = coin.name
        entity.symbol = coin.symbol
        entity.image = coin.image
        entity.currentPrice = coin.currentPrice ?? 0
        entity.priceChange24h = coin.priceChange24h ?? 0
        entity.priceChangePercentage24h = coin.priceChangePercentage24h ?? 0
        saveContext()
        fetchAllCoins()
    }
    // Read
    func fetchAllCoins() {
        let req = EntityCoin.fetchRequest()
        if let coins = try? persistentContainer.viewContext.fetch(req) {
            self.coins = coins
        }
    }
    
    // Delete
    func deleteCoin(with id: String) {
        let request: NSFetchRequest<EntityCoin> = EntityCoin.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)
        
        do {
            let coins = try viewContext.fetch(request)
            for coin in coins {
                viewContext.delete(coin)
            }
            saveContext()
            fetchAllCoins() 
        } catch {
            print("Error deleting coin with id \(id): \(error)")
        }
    }
    
}
    
extension CoreDataManager {
    
    /// Удаляет все записи EntityCoin из Core Data 
    func deleteAllCoins() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = EntityCoin.fetchRequest()
        let batchDeleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        batchDeleteRequest.resultType = .resultTypeObjectIDs
        
        do {
            // Выполняем batch delete для производительного удаления
            let result = try viewContext.execute(batchDeleteRequest) as? NSBatchDeleteResult
            if let objectIDs = result?.result as? [NSManagedObjectID], !objectIDs.isEmpty {
                // Очищаем изменения в контексте
                let changes = [NSDeletedObjectsKey: objectIDs]
                NSManagedObjectContext.mergeChanges(fromRemoteContextSave: changes, into: [viewContext])
            }
            // Сохраняем контекст, чтобы физически удалить файлы
            try viewContext.save()
            
            // Обновляем локальный кеш
            fetchAllCoins()
        } catch {
            print("Ошибка при удалении всех монет: \(error)")
        }
    }
    
}




