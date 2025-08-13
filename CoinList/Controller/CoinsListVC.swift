
import UIKit

final class CoinsListVC: UIViewController {
    
    private let mainView = CoinListView()
    
    private var coins = [Coin]()
    private var popularCoins = [PopularCoins]()
    private var searchHistory = [String]()
    private var favoriteCoins: [EntityCoin] = CoreDataManager.shared.coins
    private var favoriteCoinsData = [Coin]()
    private let networkService = NetworkServices.shared
    private let coreManager = CoreDataManager.shared
    private var searchCoins = [Coin]()
    private var searchFavoriteCoins = [Coin]()
    private var page = 1
    private var isPaginating = false
    private var isSearchCollapsed = false
    
    private var savedTableOffsets = [DisplayMode: CGPoint]()
    
    enum DisplayMode {
        case all
        case favorites
    }
    
    private var displayMode: DisplayMode = .all { didSet { mainView.tableView.reloadData() } }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view = mainView
        navigationController?.isNavigationBarHidden = true
        fetchCoins(page: page)
        fetchPopularSuggestions()
        loadFavoriteCoins()
        setupTableView()
        setupTabBar()
    }
    
    // MARK: - Получение данных
    private func fetchCoins(page: Int) {
        networkService.getCoins(page: page) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let coins):
                    self?.coins.append(contentsOf: coins)
                    self?.mainView.tableView.reloadData()
                    self?.isPaginating = false
                    print("Successfully loaded \(coins.count) coins")
                case .failure(let error):
                    self?.showError(error.localizedDescription)
                    print("Error: \(error.localizedDescription)")
                }
            }
        }
    }
    // MARK: - Получение данных (популярные запросы)
    private func fetchPopularSuggestions() {
        networkService.getPopular { [weak self] result in
            guard let self = self else { return }
            DispatchQueue.main.async {
                switch result {
                case .success(let popularResponse):
                    self.popularCoins = popularResponse.coins
                    self.mainView.collectionView.reloadData()
                    print("popularResponse - \(popularResponse.coins.count)")
                case .failure(let error):
                    print(error.localizedDescription)
                }
            }
        }
    }
    // MARK: - Загрузка избранных монет
    private func loadFavoriteCoins() {
        let favoriteIds = favoriteCoins.compactMap { $0.id }
        
        guard !favoriteIds.isEmpty else {
            favoriteCoinsData = []
            mainView.tableView.reloadData()
            return
        }
        
        
        let group = DispatchGroup()
        var loadedCoins: [Coin] = []
        var failedCoins: [String] = []
        
        for coinId in favoriteIds {
            group.enter()
            networkService.getCoinById(coinId) { result in
                defer { group.leave() }
                
                switch result {
                case .success(let coin):
                    loadedCoins.append(coin)
                    print("Successfully loaded favorite coin: \(coinId)")
                case .failure(let error):
                    failedCoins.append(coinId)
                    print("Error loading favorite coin \(coinId): \(error.localizedDescription)")
                }
            }
        }
        
        group.notify(queue: .main) { [weak self] in
            self?.favoriteCoinsData = loadedCoins
            self?.mainView.tableView.reloadData()
        }
    }
    // MARK: - Поск
    private func fetchSearchCoins(text: String) {
        networkService.getSearch(text: text) { [weak self] result in
            guard let self = self else { return }
            DispatchQueue.main.async {
                switch result {
                case .success(let success):
                    self.searchCoins = success
                    self.mainView.tableView.reloadData()
                    print("search - \(success.count) ed.")
                case .failure(let failure):
                    print(failure.localizedDescription)
                }
            }
        }
    }
    // MARK: - Показ алерта с ошибкой
    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    // MARK: - Настройка делегата и дата для таблицы
    private func setupTableView() {
        mainView.tableView.delegate = self
        mainView.tableView.dataSource = self
        
        mainView.searchTF.delegate = self
        
        mainView.collectionView.delegate = self
        mainView.collectionView.dataSource = self
        
        mainView.searchTF.onTextChanged = { [weak self] text in
            guard let self = self else {return}
            self.mainView.searchTF.delegate = self
            self.performSearch(with: text)
        }
    }
    // MARK: - Настройка tabBar
    private func setupTabBar() {
        mainView.onModeSelected = { [weak self] mode in
            guard let self = self else { return }
            
            self.savedTableOffsets[self.displayMode] = self.mainView.tableView.contentOffset
            self.displayMode = mode
            
            DispatchQueue.main.async {
                if let offset = self.savedTableOffsets[mode] {
                    self.mainView.tableView.setContentOffset(offset, animated: false)
                } else {
                    self.mainView.tableView.setContentOffset(.zero, animated: false)
                }
            }
        }
    }
    // MARK: - Настройка tabBar
    private func chekFavoriteCoins(coin: CoinDisplayable) -> Bool {
        favoriteCoins.contains(where: { $0.id ==  coin.displayId })
    }
    // MARK: - Добавление/удаление из массива всех монет
    private func addFavorite(coin: Coin) {
        if chekFavoriteCoins(coin: coin) {
            coreManager.deleteCoin(with: coin.id)
            favoriteCoinsData.removeAll { $0.id == coin.id }
        } else {
            coreManager.createCoin(from: coin)
            favoriteCoinsData.append(coin)
        }
        
        favoriteCoins = coreManager.coins
        
        guard let row = coins.firstIndex(where: { $0.id == coin.id }) else { return }
        let indexPath = IndexPath(row: row, section: 0)
        
        DispatchQueue.main.async {
            self.mainView.tableView.reloadRows(at: [indexPath], with: .none)
        }
    }
    // MARK: - Удаление из массива любимых монет
    private func deleteCoin(with id: String) {
        guard let row = favoriteCoinsData.firstIndex(where: { $0.id == id }) else {
            return
        }
        
        guard row < favoriteCoinsData.count else {
            return
        }
        coreManager.deleteCoin(with: id)
        favoriteCoinsData.remove(at: row)
        favoriteCoins = coreManager.coins
        
        let indexPath = IndexPath(row: row, section: 0)
        
        guard displayMode == .favorites else {
            return
        }
        
        mainView.tableView.deleteRows(at: [indexPath], with: .fade)
    }
    // MARK: - Поиск в TF
    private func performSearch(with text: String) {
        guard !text.isEmpty else { return }
        switch displayMode {
        case .all:
            print("Ищем во всех: \(text)")
        case .favorites:
            print("Ищем в избранных: \(text)")
        }
    }
    
}
// MARK: - DataSource
extension CoinsListVC: UITableViewDataSource {
    // Количество ячеек
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if mainView.searchTF.text?.isEmpty == true {
            switch displayMode {
            case .all: return coins.count
            case .favorites: return favoriteCoinsData.count
            }
        } else {
            switch displayMode {
            case .all: return searchCoins.count
            case .favorites: return 0
            }
        }
        
    }
    
    // Вид ячеек
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CoinCell.reuseID) as! CoinCell
        let isEven = indexPath.row % 2 == 0
        
        switch displayMode {
        case .all:
            let currentCoin = coins[indexPath.row]
            let isFavorite = chekFavoriteCoins(coin: currentCoin)
            cell.setupCell(with: currentCoin, isEven: isEven, isFavorite: isFavorite)
            
            cell.onStarTapped = { [weak self] in
                if let self = self {
                    self.addFavorite(coin: currentCoin)
                }
            }
        case .favorites:
            let currentCoin = favoriteCoinsData[indexPath.row]
            let isFavorite = chekFavoriteCoins(coin: currentCoin)
            cell.setupCell(with: currentCoin, isEven: isEven, isFavorite: isFavorite)
            
            cell.onStarTapped = { [weak self] in
                if let self = self {
                    self.deleteCoin(with: currentCoin.displayId)
                }
            }
        }
        return cell
    }
    
}
// MARK: - Delegate
extension CoinsListVC: UITableViewDelegate {
    // Пагинация
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if displayMode == .favorites { return }
        let totalRows = coins.count
        if indexPath.row == totalRows - 5 && !isPaginating {
            self.isPaginating = true
            self.page += 1
            fetchCoins(page: page)
        }
    }
    // Скрытие TF
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard !isPaginating else { return }
        let offsetY = scrollView.contentOffset.y
        let collapseThreshold: CGFloat = 10
        let collapsedHeight: CGFloat = 8
        let expandedHeight: CGFloat = 48
        if offsetY > collapseThreshold {
            if !isSearchCollapsed {
                isSearchCollapsed = true
                mainView.searchTFHeightConstraint.constant = collapsedHeight
                UIView.animate(withDuration: 0.2, delay: 0, options: [.allowUserInteraction], animations: {
                    self.mainView.searchTF.alpha = 0.0
                    self.mainView.layoutIfNeeded()
                }, completion: nil)
            }
        } else {
            if isSearchCollapsed {
                isSearchCollapsed = false
                mainView.searchTFHeightConstraint.constant = expandedHeight
                UIView.animate(withDuration: 0.2, delay: 0, options: [.allowUserInteraction], animations: {
                    self.mainView.searchTF.alpha = 1.0
                    self.mainView.layoutIfNeeded()
                }, completion: nil)
            }
        }
    }
}
// MARK: - UITextFieldDelegate
extension CoinsListVC: UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        switch displayMode {
        case .all:
            mainView.collectionView.isHidden = false
            mainView.stackView.isHidden = true
        case .favorites: return
            
        }
        
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        switch displayMode {
        case .all:
            mainView.collectionView.isHidden = true
            mainView.stackView.isHidden = false
        case .favorites: return
            
        }
        
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if let text = textField.text, !text.isEmpty {
            if !searchHistory.contains(text) {
                searchHistory.insert(text, at: 0)
                if searchHistory.count > 10 { searchHistory.removeLast() }
            }
        }
        textField.resignFirstResponder()
        return true
    }
}

extension CoinsListVC: UICollectionViewDataSource {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        2
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        section == 0 ? popularCoins.count : searchHistory.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CapsuleCell.reuseID,
            for: indexPath) as! CapsuleCell
        let text = indexPath.section == 0 ? popularCoins[indexPath.item].item.symbol : searchHistory[indexPath.item]
        cell.configure(text: text)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {
        let header = collectionView.dequeueReusableSupplementaryView(
            ofKind: kind,
            withReuseIdentifier: SectionHeader.reuseID,
            for: indexPath) as! SectionHeader
        header.titleLabel.text = indexPath.section == 0 ? "Popular requests" : "You’ve searched for this"
        return header
    }
}

extension CoinsListVC: UICollectionViewDelegate { }


