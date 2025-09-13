//
//  SearchViewController.swift
//  MovieRating.io
//
//  Created by Bhawar Gujral on 2024-08-09.
//

import UIKit

class SearchViewController: UIViewController,UITableViewDelegate,UITableViewDataSource,UISearchBarDelegate {
    
    
    
    @IBOutlet weak var searchBar: UISearchBar!
    
    @IBOutlet weak var searchMovieTable: UITableView!
    
    var searchList:[Movie] = [Movie]()
    var seletedMovieID:Int? = nil
    override func viewDidLoad() {
        super.viewDidLoad()
        searchMovieTable.delegate = self
        searchMovieTable.dataSource = self
        searchBar.delegate = self
        // Do any additional setup after loading the view.
    }
    
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if(searchText.count > 0){
            MovieStore.shared.searchMovie(query: searchText) { result in
                switch result {
                case .success(let response):
                    self.searchList = response.results
                    self.searchMovieTable.reloadData()
                case .failure(_):
                    let alert = UIAlertController(title: "Error!", message: "No Movie found", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "Ok", style: .default))
                    self.present(alert,animated: true)
                    return
                }
            }
            
        }else{
            searchList = [Movie]()
            searchMovieTable.reloadData()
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

extension SearchViewController{
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return searchList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell") as! MovieTableViewCell
        cell.title.text = searchList[indexPath.row].title
        cell.year.text = searchList[indexPath.row].yearText
        MovieStore.shared.fetchImage(from: searchList[indexPath.row].posterURL) { image in
            if let image = image{
                cell.movieImage.image = image
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        seletedMovieID = searchList[indexPath.row].id
        performSegue(withIdentifier: "fromSearch", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "fromSearch"{
            let movieVC = segue.destination as? MovieViewController
            movieVC?.movieID = self.seletedMovieID
        }
    }
    
}

