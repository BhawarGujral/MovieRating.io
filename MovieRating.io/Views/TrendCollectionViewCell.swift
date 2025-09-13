//
//  BackdropCollectionViewCell.swift
//  MovieRating.io
//
//  Created by Bhawar Gujral on 2024-08-15.
//

import UIKit

class TrendCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var posterImage: UIImageView!
    
    @IBOutlet weak var backdropImage: UIImageView!
    
    @IBOutlet weak var movieName: UILabel!
    
    func configurePoster(with movie: Movie) {
        MovieStore.shared.fetchImage(from: movie.posterURL) { image in
            if let goodImage = image{
                self.posterImage.image = goodImage
            }
        }
        posterImage.contentMode = .scaleAspectFill
        posterImage.clipsToBounds = true
    }
    
    func configureBackdrop(with movie: Movie){
        MovieStore.shared.fetchImage(from: movie.backdropURL) { image in
            if let goodImage = image{
                self.backdropImage.image = goodImage
            }
        }
        movieName.text = movie.title
        backdropImage.contentMode = .scaleAspectFill
        backdropImage.clipsToBounds = true
    }
}
