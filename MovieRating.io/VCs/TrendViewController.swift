//
//  TrendViewController.swift
//  MovieRating.io
//
//  Created by Bhawar Gujral on 2024-08-09.
//

import UIKit

class TrendViewController: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource {
    
    @IBOutlet weak var nowPlayingCollectionView: UICollectionView!
    @IBOutlet weak var upcomingCollectionView: UICollectionView!
    @IBOutlet weak var topRatedCollectionView: UICollectionView!
    @IBOutlet weak var popularCollectionView: UICollectionView!
    
    var nowPlaying:MovieList? = nil
    var upComing:MovieList? = nil
    var topRated:MovieList? = nil
    var popular:MovieList? = nil

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupCollectionViewLayout(for: nowPlayingCollectionView)
        setupCollectionViewLayout(for: upcomingCollectionView)
        setupCollectionViewLayout(for: topRatedCollectionView)
        setupCollectionViewLayout(for: popularCollectionView)
        
        nowPlayingCollectionView.delegate = self
        nowPlayingCollectionView.dataSource = self
        
        upcomingCollectionView.delegate = self
        upcomingCollectionView.dataSource = self
        
        topRatedCollectionView.delegate = self
        topRatedCollectionView.dataSource = self
        
        popularCollectionView.delegate = self
        popularCollectionView.dataSource = self
        
        // Fetch the movie lists
        fetchMovies()
        
        
    }
    
    func setupCollectionViewLayout(for collectionView: UICollectionView) {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.itemSize = CGSize(width: collectionView.frame.size.width * 0.8, height: collectionView.frame.size.height)
        collectionView.collectionViewLayout = layout
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.isPagingEnabled = true
    }
    
    func fetchMovies() {
        MovieStore.shared.fetchMovies(from: MovieListEndpoint.nowPlaying) { result in
            switch result {
            case .success(let movieList):
                self.nowPlaying = movieList
                self.nowPlayingCollectionView.reloadData()
            case .failure(_):
                self.showErrorAlert(message: "Error Fetching Now Playing movies")
            }
        }
        
        MovieStore.shared.fetchMovies(from: MovieListEndpoint.upcoming) { result in
            switch result {
            case .success(let movieList):
                self.upComing = movieList
                self.upcomingCollectionView.reloadData()
            case .failure(_):
                self.showErrorAlert(message: "Error Fetching Upcoming movies")
            }
        }
        
        MovieStore.shared.fetchMovies(from: MovieListEndpoint.topRated) { result in
            switch result {
            case .success(let movieList):
                self.topRated = movieList
                self.topRatedCollectionView.reloadData()
            case .failure(_):
                self.showErrorAlert(message: "Error Fetching Top Rated movies")
            }
        }
        
        MovieStore.shared.fetchMovies(from: MovieListEndpoint.popular) { result in
            switch result {
            case .success(let movieList):
                self.popular = movieList
                self.popularCollectionView.reloadData()
            case .failure(_):
                self.showErrorAlert(message: "Error Fetching Popular movies")
            }
        }
    }

    func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Error!", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Ok", style: .default))
        self.present(alert, animated: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showMovieDetail",
           let destinationVC = segue.destination as? MovieViewController,
           let selectedMovie = sender as? Movie {
            destinationVC.movieID = selectedMovie.id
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

extension TrendViewController{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            if collectionView == nowPlayingCollectionView {
                return nowPlaying?.results.count ?? 0
            } else if collectionView == upcomingCollectionView {
                return upComing?.results.count ?? 0
            } else if collectionView == topRatedCollectionView {
                return topRated?.results.count ?? 0
            } else if collectionView == popularCollectionView {
                return popular?.results.count ?? 0
            }
            return 0
        }
        
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! TrendCollectionViewCell
                
        var movie: Movie?
        if collectionView == nowPlayingCollectionView {
            movie = nowPlaying?.results[indexPath.item]
        } else if collectionView == upcomingCollectionView {
            movie = upComing?.results[indexPath.item]
        } else if collectionView == topRatedCollectionView {
            movie = topRated?.results[indexPath.item]
        } else if collectionView == popularCollectionView {
            movie = popular?.results[indexPath.item]
        }
        
        if let movie = movie {
            if collectionView == nowPlayingCollectionView {
                cell.configurePoster(with: movie)
            } else {
                cell.configureBackdrop(with: movie)
            }
        }
                
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        var selectedMovie: Movie?
        
        if collectionView == nowPlayingCollectionView {
            selectedMovie = nowPlaying?.results[indexPath.item]
        } else if collectionView == upcomingCollectionView {
            selectedMovie = upComing?.results[indexPath.item]
        } else if collectionView == topRatedCollectionView {
            selectedMovie = topRated?.results[indexPath.item]
        } else if collectionView == popularCollectionView {
            selectedMovie = popular?.results[indexPath.item]
        }
        
        if let movie = selectedMovie {
            performSegue(withIdentifier: "showMovieDetail", sender: movie)
        }
    }

}

extension TrendViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.size.width * 0.8, height: collectionView.frame.size.height)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        let inset = (collectionView.frame.size.width * 0.1)
        return UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
    }
    
    
}

