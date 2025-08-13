
import UIKit

// MARK: - Заголовок секции
final class SectionHeader: UICollectionReusableView {
    static let reuseID = "SectionHeader"

    let titleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .montserrat(type: .medium, size: 18)
        lbl.textColor = .black
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }
}
