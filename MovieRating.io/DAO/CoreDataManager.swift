//
//  CoreDataManager.swift
//  MovieRating.io
//
//  Created by Bhawar Gujral on 2024-08-14.
//

import Foundation
import CoreData

class CoreDataManager{
    
    static var shared = CoreDataManager()
    
    private init(){}
    
    func getAllMovies() -> [FavouriteMovie]{
        var favMovies = [FavouriteMovie]()
        
        let fetchRequest = NSFetchRequest<FavouriteMovie>(entityName: "FavouriteMovie")
        
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: "movieName", ascending: true)]
       
        do {
            favMovies = try persistentContainer.viewContext.fetch(fetchRequest)
        } catch {
            
            print (error)
        }
        return favMovies
        
    }
    
    func addMovie(movie: Movie){
        let newMovie = FavouriteMovie(context: persistentContainer.viewContext)
        newMovie.movieName = movie.title
        newMovie.id = Int64(movie.id)
        saveContext()
    }
    
    func getMovieWithID(movieID: Int) -> FavouriteMovie?{
        var favMovie = [FavouriteMovie]()
        
        let fetchRequest = NSFetchRequest<FavouriteMovie>(entityName: "FavouriteMovie")
        //select * from ToDoTask where name BEGINS WITH text
        
        fetchRequest.predicate =  NSPredicate(format: "id == %d", movieID)
        
        do {
            favMovie = try persistentContainer.viewContext.fetch(fetchRequest)
        } catch {
            
            print (error)
        }
        if favMovie.count > 0 {
            return favMovie[0]
        }
        return nil
    }
    
    func removeMovie(movie:Movie){
        persistentContainer.viewContext.delete(getMovieWithID(movieID: movie.id)!)
        saveContext()
    }
    
    // MARK: - Core Data stack

    lazy var persistentContainer: NSPersistentContainer = {
        /*
         The persistent container for the application. This implementation
         creates and returns a container, having loaded the store for the
         application to it. This property is optional since there are legitimate
         error conditions that could cause the creation of the store to fail.
        */
        let container = NSPersistentContainer(name: "MovieRating_io")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                 
                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()

    // MARK: - Core Data Saving support

    func saveContext () {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
}
