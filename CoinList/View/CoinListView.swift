
import UIKit

final class CoinListView: UIView {
    // MARK: - UI Properties
    lazy var tableView = UITableView()
    lazy var searchTF = NavSearchField()
    lazy var allBtn = UIButton()
    lazy var favoriteBtn = UIButton()
    lazy var stackView = UIStackView()
    private var selectedBtn: UIButton?
    lazy var collectionView = UICollectionView(frame: .zero, collectionViewLayout: createLayoytCollectionView())
    
    var searchTFHeightConstraint: NSLayoutConstraint!
    var onModeSelected: ((CoinsListVC.DisplayMode) -> Void) = {_ in}
    var stackViewHeightConstraint: NSLayoutConstraint!
                         
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        configureTableView()
        configureButtons()
        configureStackView()
        configureLayout()
        setupCollectionView()
    }
    
    // MARK: – Настройка таблицы
    private func configureTableView() {
        tableView.register(CoinCell.self, forCellReuseIdentifier: CoinCell.reuseID)
        tableView.rowHeight = 68
        tableView.separatorStyle = .none
        tableView.backgroundColor = .white
        tableView.showsVerticalScrollIndicator = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
    }
    // MARK: – Настройка кнопок
    private func configureButtons() {
        allBtn.setTitle("Stocks", for: .normal)
        favoriteBtn.setTitle("Favourite", for: .normal)
        
        [allBtn, favoriteBtn].forEach {
            $0.titleLabel?.font = .montserrat(type: .bold, size: 18)
            $0.setTitleColor(.gray, for: .normal)
            $0.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
        }
        selectButton(allBtn)
    }
    // MARK: - Настройка стека
    private func configureStackView() {
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.spacing = 20
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        [allBtn, favoriteBtn].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            stackView.addArrangedSubview($0)
        }
    }
    // MARK: – Размещение и констрейнты
    private func configureLayout() {
        addSubview(searchTF)
        addSubview(stackView)
        addSubview(tableView)
        addSubview(collectionView)
        searchTFHeightConstraint = searchTF.heightAnchor.constraint(equalToConstant: 48)
        
        stackViewHeightConstraint = stackView.heightAnchor.constraint(equalToConstant: 44)
        
        NSLayoutConstraint.activate([
            searchTF.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            searchTF.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            searchTF.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            searchTFHeightConstraint,
            
            stackView.topAnchor.constraint(equalTo: searchTF.bottomAnchor, constant: 8),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stackViewHeightConstraint,
            
            tableView.topAnchor.constraint(equalTo: stackView.bottomAnchor, constant: 8),
            tableView.bottomAnchor.constraint(equalTo: bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            collectionView.topAnchor.constraint(equalTo: stackView.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor)
            
        ])
    }
    
    private func createLayoytCollectionView() -> UICollectionViewLayout {
        UICollectionViewCompositionalLayout { _, _ -> NSCollectionLayoutSection? in
            let itemSize = NSCollectionLayoutSize(
                widthDimension: .estimated(70),
                heightDimension: .absolute(40))
            let item = NSCollectionLayoutItem(layoutSize: itemSize)

            let groupSize = NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .absolute(40))
            let group = NSCollectionLayoutGroup.horizontal(
                layoutSize: groupSize,
                subitems: [item])
            group.interItemSpacing = .fixed(4)

            let section = NSCollectionLayoutSection(group: group)
            section.interGroupSpacing = 8
            section.contentInsets = .init(top: 12, leading: 16, bottom: 12, trailing: 0)

            let headerSize = NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .estimated(44))
            let header = NSCollectionLayoutBoundarySupplementaryItem(
                layoutSize: headerSize,
                elementKind: UICollectionView.elementKindSectionHeader,
                alignment: .top)
            section.boundarySupplementaryItems = [header]

            return section
        }
    }
    
    private func setupCollectionView() {
        collectionView.backgroundColor = .white
        collectionView.showsVerticalScrollIndicator = false
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.isHidden = true 
        collectionView.register(CapsuleCell.self, forCellWithReuseIdentifier: CapsuleCell.reuseID)
        collectionView.register(SectionHeader.self,
                    forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
                    withReuseIdentifier: SectionHeader.reuseID)
    }
    
    @objc private func selectButton(_ button: UIButton) {
        selectedBtn?.titleLabel?.font = .montserrat(type: .bold, size: 18)
        selectedBtn?.setTitleColor(.gray, for: .normal)
        
        button.titleLabel?.font = .montserrat(type: .bold, size: 28)
        button.setTitleColor(.black, for: .normal)
        
        selectedBtn = button
        
    }
    
    @objc private func buttonTapped(_ sender: UIButton) {
        guard sender != selectedBtn else { return }
        
        self.selectButton(sender)
        
        let mode: CoinsListVC.DisplayMode = sender == allBtn ? .all : .favorites
        onModeSelected(mode)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

