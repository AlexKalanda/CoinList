
import UIKit

fileprivate var conteiner: UIView!

extension UIViewController {
    func showLoadingView() {
        conteiner = UIView(frame: view.bounds)
        conteiner.backgroundColor = .systemBackground
        conteiner.alpha = 0
        view.addSubview(conteiner)
        
        UIView.animate(withDuration: 0.25) {
            conteiner.alpha = 0.8
        }
        
        let activityIndicatorView = UIActivityIndicatorView(style: .large)
        conteiner.addSubview(activityIndicatorView)
        activityIndicatorView.center = conteiner.center
        activityIndicatorView.startAnimating()
    }
    func dismissLoadingView() {
        UIView.animate(withDuration: 0.25) {
            conteiner.alpha = 0
        } completion: { _ in
            conteiner.removeFromSuperview()
        }
    }
}
