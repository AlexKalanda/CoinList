
import UIKit

final class NavSearchField: UITextField {
    
    private let leftButton = UIButton(type: .custom)
    private let rightButton = UIButton(type: .custom)
    var onTextChanged: ((String) -> Void)?
    
    init() {
        super.init(frame: .zero)
        setView()
        setupLeftButton()
        setupRightButton()
        addTarget(self, action: #selector(textDidChange), for: .editingChanged)
    }
    
    private func setView() {
        translatesAutoresizingMaskIntoConstraints = false
        attributedPlaceholder = NSAttributedString(
            string: "Find company or ticker",
            attributes: [
                .foregroundColor: UIColor.black,
                .font: UIFont.montserrat(type: .semiBold, size: 16)
            ]
        )
        font = .montserrat(type: .semiBold, size: 16)
        textColor = .black
        backgroundColor = .white
        layer.borderWidth = 1.0
        layer.cornerRadius = 24
        layer.borderColor = UIColor.black.cgColor
        clipsToBounds = true
    }
    // MARK: - Buttons
    private func setupLeftButton() {
        let container = UIView()
        leftButton.setImage(UIImage(systemName: "magnifyingglass"), for: .normal)
        leftButton.tintColor = .black
        leftButton.addTarget(self, action: #selector(leftButtonTap), for: .touchUpInside)
        
        container.addSubview(leftButton)
        leftButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            leftButton.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            leftButton.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -8),
            leftButton.topAnchor.constraint(equalTo: container.topAnchor),
            leftButton.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            leftButton.widthAnchor.constraint(equalToConstant: 24),
            leftButton.heightAnchor.constraint(equalToConstant: 24)
        ])
        
        leftView = container
        leftViewMode = .always
    }

    private func setupRightButton() {
        let container = UIView()
        rightButton.setImage(UIImage(systemName: "xmark"), for: .normal)
        rightButton.tintColor = .black
        rightButton.addTarget(self, action: #selector(rightButtonTap), for: .touchUpInside)
        
        container.addSubview(rightButton)
        rightButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            rightButton.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 8),
            rightButton.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            rightButton.topAnchor.constraint(equalTo: container.topAnchor),
            rightButton.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            rightButton.widthAnchor.constraint(equalToConstant: 24),
            rightButton.heightAnchor.constraint(equalToConstant: 24)
        ])
        
        rightView = container
        rightViewMode = .never
    }

    // MARK: - Actions
    @objc private func textDidChange() {
        updateButtons()
        onTextChanged?(text ?? "")
    }
    

    @objc private func leftButtonTap() {
        if hasText {
            // стрелка влево → закрыть клавиатуру
            _ = resignFirstResponder()
            text = ""
            updateButtons()
        } else {
            // лупа → ничего не делаем (или можно сразу активировать)
        }
    }

    @objc private func rightButtonTap() {
        text = ""
        updateButtons()
    }

    private func updateButtons() {
        let leftImage = hasText ? "arrow.left" : "magnifyingglass"
        leftButton.setImage(UIImage(systemName: leftImage), for: .normal)

        // правая кнопка: показать/скрыть
        rightViewMode = hasText ? .always : .never
    }
    
    // MARK: - Focus
    override func becomeFirstResponder() -> Bool {
        let result = super.becomeFirstResponder()
        if result {
            layer.borderWidth = 2.0
        }
        return result
    }
    
    override func resignFirstResponder() -> Bool {
        let result = super.resignFirstResponder()
        if result {
            layer.borderWidth = 1.0
        }
        return result
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}



