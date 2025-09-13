//
//  MovieViewController.swift
//  MovieRating.io
//
//  Created by Bhawar Gujral on 2024-08-09.
//

import UIKit
import SafariServices

class MovieViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    
    var movieID:Int? = nil
    var movie:Movie? =  nil
    var isFavorite: Bool = false
    
    @IBOutlet weak var movieTitle: UILabel!
    
    @IBOutlet weak var movieImage: UIImageView!
    
    
    @IBOutlet weak var genre: UILabel!
    
    @IBOutlet weak var year: UILabel!
    
    
    @IBOutlet weak var duration: UILabel!
    
    @IBOutlet weak var rating: UILabel!
    
    @IBOutlet weak var favBtn: UIButton!
    
    @IBOutlet weak var trailersTable: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        trailersTable.dataSource = self
        trailersTable.delegate = self
        // Do any additional setup after loading the view.
        
        if let movieID = movieID {
            if (CoreDataManager.shared.getMovieWithID(movieID: movieID) != nil){
                isFavorite.toggle()
                favBtn.setImage(UIImage(systemName: "star.fill"), for: .normal)
            }
            MovieStore.shared.fetchMovie(id: movieID) { result in
                switch result {
                case .success(let movie):
                    // Set movie details
                    self.movie = movie
                    self.movieTitle.text = movie.title
                    self.genre.text = movie.genreText
                    self.year.text = "\(movie.yearText)"
                    self.duration.text = "\(movie.durationText)"
                    self.rating.text = "\(movie.ratingText)"
                    
                    MovieStore.shared.fetchImage(from: movie.backdropURL) { image in
                        if let image = image{
                            self.movieImage.image = image
                        }
                    }
                    self.trailersTable.reloadData()
                case .failure(_):
                    let alert = UIAlertController(title: "Error!", message: "No Movie found", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "Ok", style: .default))
                    self.present(alert,animated: true)
                    return
                }
            
            }
        }
    }
    
    
    @IBAction func favBtnClicked(_ sender: Any) {
        isFavorite.toggle()
        if isFavorite{
            favBtn.setImage(UIImage(systemName: "star.fill"), for: .normal)
            if let goodMovie = movie{
                CoreDataManager.shared.addMovie(movie: goodMovie)
            }
        }else{
            favBtn.setImage(UIImage(systemName: "star"), for: .normal)
            if let goodMovie = movie{
                CoreDataManager.shared.removeMovie(movie: goodMovie)
            }
        }
        
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

extension MovieViewController{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if movie != nil && movie!.youtubeTrailers != nil && movie!.youtubeTrailers!.count > 0{
            return movie!.youtubeTrailers!.count
        }
        return 1;
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell") as! TrailerTableViewCell
        if movie != nil && movie!.youtubeTrailers != nil && movie!.youtubeTrailers!.count > 0{
            cell.trailerName!.text = movie!.youtubeTrailers![indexPath.row].name
            cell.playButton.isEnabled = true
        }else{
            cell.trailerName!.text = "No Trailer Available"
            cell.playButton.isEnabled = false
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 40
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let movie = movie, let trailers = movie.youtubeTrailers,trailers.count > 0 {
                let trailer = trailers[indexPath.row]
            if let url = trailer.youtubeURL {
                // Create an instance of SFSafariViewController with the URL
                let safariViewController = SFSafariViewController(url: url)
                
                // Present the Safari view controller modally
                present(safariViewController, animated: true, completion: nil)
            } else {
                // Show an alert if the URL is invalid
                let alert = UIAlertController(title: "Error", message: "Invalid trailer URL", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
                self.present(alert, animated: true, completion: nil)
            }
        }
        
    }
}
