//
//  FavMovieTableViewCell.swift
//  MovieRating.io
//
//  Created by Bhawar Gujral on 2024-08-14.
//

import UIKit

class FavMovieTableViewCell: UITableViewCell {
    
    @IBOutlet weak var moviePoster: UIImageView!
    
    @IBOutlet weak var title: UILabel!
    
    @IBOutlet weak var year: UILabel!
    
    @IBOutlet weak var duration: UILabel!
    
    @IBOutlet weak var genre: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
