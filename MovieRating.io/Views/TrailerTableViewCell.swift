//
//  TrailerTableViewCell.swift
//  MovieRating.io
//
//  Created by Bhawar Gujral on 2024-08-14.
//

import UIKit

class TrailerTableViewCell: UITableViewCell {

    
    @IBOutlet weak var trailerName: UILabel!
    
    @IBOutlet weak var playButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
