
import UIKit
// MARK: - Ячейка популярных запросов и историй поиска
final class CapsuleCell: UICollectionViewCell {
    static let reuseID = "CapsuleCell"

    private let label: UILabel = {
        let lbl = UILabel()
        lbl.textColor = .black
        lbl.font = .montserrat(type: .medium, size: 12)
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.setContentHuggingPriority(.required, for: .horizontal)
        return lbl
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(label)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])

        contentView.backgroundColor = .bgCell
        contentView.layer.cornerRadius = 20
        contentView.layer.masksToBounds = true
    }

    required init?(coder: NSCoder) { fatalError() }

    func configure(text: String) {
        label.text = text
    }
}
