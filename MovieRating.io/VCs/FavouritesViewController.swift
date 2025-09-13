//
//  FavouritesViewController.swift
//  MovieRating.io
//
//  Created by Bhawar Gujral on 2024-08-09.
//

import UIKit

class FavouritesViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    var selectedMovieID:Int? = nil;
    @IBOutlet weak var movieTable: UITableView!
    
    var favMovies = CoreDataManager.shared.getAllMovies()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        movieTable.dataSource = self
        movieTable.delegate = self
        // Do any additional setup after loading the view.
    }
    

    override func viewWillAppear(_ animated: Bool) {
        favMovies = CoreDataManager.shared.getAllMovies()
        movieTable.reloadData()
    }
    
    
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "fromFavourites"{
            let movieVC = segue.destination as? MovieViewController
            movieVC?.movieID = self.selectedMovieID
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

extension FavouritesViewController{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        favMovies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell") as! FavMovieTableViewCell
        MovieStore.shared.fetchMovie(id: Int(favMovies[indexPath.row].id)) { result in
            switch result {
            case .success(let movie):
                cell.title.text = movie.title
                cell.year.text = movie.yearText
                cell.duration.text = movie.durationText
                cell.genre.text = movie.genreText
                MovieStore.shared.fetchImage(from: movie.posterURL, completion: { image in
                    cell.moviePoster.image = image
                })
            case .failure(_):
                let alert = UIAlertController(title: "Error!", message: "No Movie found", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Ok", style: .default))
                self.present(alert,animated: true)
                return
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedMovieID = Int(favMovies[indexPath.row].id)
        performSegue(withIdentifier: "fromFavourites", sender: self)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 200
    }
    
}
