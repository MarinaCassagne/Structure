/*:
 ## Modélise tes voitures
 
 On va gérer un garage automobile à l’aide d’une structure. Pour gérer ce garage, on va commencer par modéliser les voitures qu’il va posséder. Crée une structure pour tes voitures. Cette structure doit avoir quatre propriétés (marque, couleur, type de véhicule, nombre de chevaux).
 */
struct Car {
    var model: String
    var brand : String
    var color : String
    var vehicletype : String
    var horses : Int
    
    var pollutant : String {
        if horses > 150 {
            return "N.B : Ce véhicule est polluant."
        }else {
            return "N.B : Ce véhicule a le label écologique."}
    }
}
/*:
 ## Mes tes voitures au garage
 
 Maintenant que tu as créé ton modèle de voiture, crée un tableau qui va te servir de garage pour tes voitures. Mets 5 voitures ou plus dans ton garage avec différents types. Fais-toi plaisir sur les modèles de véhicule.
 */
Car(model: "golf", brand: "Volkswagen", color: "blanc", vehicletype: "Berline", horses: 110)
Car(model: "CRV", brand: "Honda", color: "blanc perle", vehicletype: "SUV", horses: 150)
Car(model: "caddy", brand: "Volkswagen", color: "or", vehicletype: "Ludospace", horses: 125)
Car(model: "california", brand: "Volkswagen", color: "blanc & vert", vehicletype: "Fourgon", horses: 150)
Car(model: "RAV4", brand: "Toyota", color: "blue", vehicletype: "SUV", horses: 150)

var cars = [Car(model: "golf", brand: "Volkswagen", color: "blanc", vehicletype: "Berline", horses: 110),Car(model: "CRV", brand: "Honda", color: "blanc perle", vehicletype: "SUV", horses: 150),Car(model: "caddy", brand: "Volkswagen", color: "or", vehicletype: "Ludospace", horses: 125),Car(model: "california", brand: "Volkswagen", color: "blanc & vert", vehicletype: "Fourgon", horses: 150), Car(model: "RAV4", brand: "Toyota", color: "blue", vehicletype: "SUV", horses: 150)]

/*:
 ## Affiche tes voitures
 
 Pour que tes clients puissent consulter les véhicules disponibles dans ton garage, utilise une boucle **`for in`** pour afficher chaque modèle dans la console. Utilise une phrase avec interpolation du genre : "marque du véhicule" "couleur du véhicule" de type "type du véhicule" avec "chevaux" chevaux.
 */
for car in cars{
    print("\(car.model) de la marque \(car.brand) de couleur \(car.color) de tye \(car.vehicletype) avec \(car.horses) chevaux.\r\(car.pollutant)")
}

/*:
 ## Démarre une voiture
 
 Un client a envie d'essayer le premier véhicule de ton catalogue. Crée une méthode qui va permettre à la voiture de démarrer. Cette méthode renvoie simplement une chaîne de caractères indiquant qu’un véhicule a démarré avec la phrase suivante : "La voiture [modèle] de couleur [couleur] a démarré.”
 */
func carStart(model: String,color: String){
    print("La voiture \(model) de couleur \(color) a démarré.")
}

carStart(model: "golf", color: "blanche")
/*:
 ## A bas la pollution
 
 Le gouvernement vient de passer une nouvelle réglementation. Pour les véhicules ayant plus de 150 chevaux, il faut impérativement indiquer à l'acheteur que le véhicule est polluant. De plus, il faut indiquer que le véhicule a le label écologique s'il a moins de 150 chevaux. Utilise une propriété calculée qui permettra d’informer l’utilisateur sur le label écologique ou polluant du véhicule.
 */
// J'aimerai faire une fonction qui permet d'imprimer les infos sur un modèle précis de voiture

func infoVehicle(modeltoFind:String){
    
    for car  in cars{ if car.model.contains(modeltoFind)
        {print("\(car.model) de la marque \(car.brand) de couleur \(car.color) de type \(car.vehicletype) avec \(car.horses) chevaux.\r\(car.pollutant)")}
        else{
            print("")
        }
    }
}

infoVehicle(modeltoFind: "golf")
