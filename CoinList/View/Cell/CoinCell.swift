
import UIKit
// MARK: - Ячейка таблицы 
final class CoinCell: UITableViewCell {
    static let reuseID: String = "CoinCell"
    
    lazy var image = CoinImage(frame: .zero)
    lazy var companySymbol = UILabel()
    lazy var companyName = UILabel()
    lazy var buttonStar = UIButton(type: .system)
    lazy var currentPriceLbl = UILabel()
    lazy var priceChange24hLbl = UILabel()
    var onStarTapped: (() -> Void)?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setViews()
        setConstraints()
    }
    
    private func setViews() {
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true
        contentView.addSubview(image)
        
        contentView.addSubview(companySymbol)
        companySymbol.font = UIFont.montserrat(type: .bold, size: 18)
        companySymbol.textColor = .black
        
        contentView.addSubview(companyName)
        companyName.font = UIFont.montserrat(type: .semiBold, size: 11)
        companyName.textColor = .black
        
        contentView.addSubview(buttonStar)
        buttonStar.tintColor = .starGray
        buttonStar.setImage(UIImage(named: "favorite"), for: .normal)
        buttonStar.addTarget(self, action: #selector(starButtonTapped), for: .touchUpInside)
        
        contentView.addSubview(currentPriceLbl)
        currentPriceLbl.font = UIFont.montserrat(type: .bold, size: 18)
        currentPriceLbl.textColor = .black
        
        contentView.addSubview(priceChange24hLbl)
        priceChange24hLbl.font = UIFont.montserrat(type: .regular, size: 12)
        priceChange24hLbl.textColor = .black
    }
    
    private func setConstraints() {
        [image, companySymbol, companyName, buttonStar, currentPriceLbl, priceChange24hLbl].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // Констрейнты для изображения
            image.widthAnchor.constraint(equalToConstant: 52),
            image.heightAnchor.constraint(equalToConstant: 52),
            image.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            image.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            image.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            // Констрейнты для символа компании
            companySymbol.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 14),
            companySymbol.leadingAnchor.constraint(equalTo: image.trailingAnchor, constant: 12),
            // Констрейнты для названия компании
            companyName.topAnchor.constraint(equalTo: companySymbol.bottomAnchor, constant: 4),
            companyName.leadingAnchor.constraint(equalTo: companySymbol.leadingAnchor),
            companyName.widthAnchor.constraint(equalToConstant: 150),
            // Констрейнты для кнопки звезды
            buttonStar.centerYAnchor.constraint(equalTo: companySymbol.centerYAnchor),
            buttonStar.leadingAnchor.constraint(equalTo: companySymbol.trailingAnchor, constant: 6),
            buttonStar.widthAnchor.constraint(equalToConstant: 16),
            buttonStar.heightAnchor.constraint(equalToConstant: 16),
            // Констрейнты для текущуй цены
            currentPriceLbl.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 14),
            currentPriceLbl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -18),
            // Констрейнты для bзменения цены
            priceChange24hLbl.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 38),
            priceChange24hLbl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor,constant: -12)
        ])
    }
    
    func setupCell(with coin: CoinDisplayable, isEven: Bool, isFavorite: Bool) {
        
        contentView.backgroundColor = isEven ? .white : .bgCell
        image.loadImage(urlString: coin.displayImage)
        companySymbol.text = coin.displaySymbol.uppercased()
        companyName.text = coin.displayName
        currentPriceLbl.text = String(format: "$%.2f",coin.displayCurrentPrice)
        priceChange24hLbl.text = "\(coin.displayPriceChange24h.formatPrice()) (\(coin.displayPriceChangePercentage24h.formatPercentage()))"
        priceChange24hLbl.textColor = coin.displayPriceChange24h > 0 ? .customGreen : .customRed
        
        buttonStar.tintColor = isFavorite ? .customYellow : .gray
    }
    
    @objc private func starButtonTapped() {
        onStarTapped?()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

// MARK: - Collection View Cell
final class CoinCollectionViewCell: UICollectionViewCell {
    static let reuseID: String = "CoinCollectionViewCell"
    
    lazy var image = CoinImage(frame: .zero)
    lazy var companySymbol = UILabel()
    lazy var companyName = UILabel()
    lazy var buttonStar = UIButton(type: .system)
    lazy var currentPriceLbl = UILabel()
    lazy var priceChange24hLbl = UILabel()
    var onStarTapped: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setViews()
        setConstraints()
    }
    
    private func setViews() {
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true
        contentView.backgroundColor = .white
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOffset = CGSize(width: 0, height: 2)
        contentView.layer.shadowRadius = 4
        contentView.layer.shadowOpacity = 0.1
        
        contentView.addSubview(image)
        
        contentView.addSubview(companySymbol)
        companySymbol.font = UIFont.montserrat(type: .bold, size: 16)
        companySymbol.textColor = .black
        
        contentView.addSubview(companyName)
        companyName.font = UIFont.montserrat(type: .semiBold, size: 10)
        companyName.textColor = .black
        companyName.numberOfLines = 2
        
        contentView.addSubview(buttonStar)
        buttonStar.tintColor = .starGray
        buttonStar.setImage(UIImage(named: "favorite"), for: .normal)
        buttonStar.addTarget(self, action: #selector(starButtonTapped), for: .touchUpInside)
        
        contentView.addSubview(currentPriceLbl)
        currentPriceLbl.font = UIFont.montserrat(type: .bold, size: 16)
        currentPriceLbl.textColor = .black
        
        contentView.addSubview(priceChange24hLbl)
        priceChange24hLbl.font = UIFont.montserrat(type: .regular, size: 11)
        priceChange24hLbl.textColor = .black
    }
    
    private func setConstraints() {
        [image, companySymbol, companyName, buttonStar, currentPriceLbl, priceChange24hLbl].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // Констрейнты для изображения
            image.widthAnchor.constraint(equalToConstant: 40),
            image.heightAnchor.constraint(equalToConstant: 40),
            image.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            image.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            
            // Констрейнты для символа компании
            companySymbol.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            companySymbol.leadingAnchor.constraint(equalTo: image.trailingAnchor, constant: 8),
            companySymbol.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            
            // Констрейнты для названия компании
            companyName.topAnchor.constraint(equalTo: companySymbol.bottomAnchor, constant: 2),
            companyName.leadingAnchor.constraint(equalTo: companySymbol.leadingAnchor),
            companyName.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            
            // Констрейнты для кнопки звезды
            buttonStar.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            buttonStar.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            buttonStar.widthAnchor.constraint(equalToConstant: 16),
            buttonStar.heightAnchor.constraint(equalToConstant: 16),
            
            // Констрейнты для текущей цены
            currentPriceLbl.topAnchor.constraint(equalTo: companyName.bottomAnchor, constant: 8),
            currentPriceLbl.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            currentPriceLbl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
            // Констрейнты для изменения цены
            priceChange24hLbl.topAnchor.constraint(equalTo: currentPriceLbl.bottomAnchor, constant: 4),
            priceChange24hLbl.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            priceChange24hLbl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            priceChange24hLbl.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    
    func setupCell(with coin: CoinDisplayable, isFavorite: Bool) {
        image.loadImage(urlString: coin.displayImage)
        companySymbol.text = coin.displaySymbol.uppercased()
        companyName.text = coin.displayName
        currentPriceLbl.text = String(format: "$%.2f", coin.displayCurrentPrice)
        priceChange24hLbl.text = "\(coin.displayPriceChange24h.formatPrice()) (\(coin.displayPriceChangePercentage24h.formatPercentage()))"
        priceChange24hLbl.textColor = coin.displayPriceChange24h > 0 ? .customGreen : .customRed
        
        buttonStar.tintColor = isFavorite ? .customYellow : .gray
    }
    
    @objc private func starButtonTapped() {
        onStarTapped?()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
