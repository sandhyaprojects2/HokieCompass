import Foundation

struct CampusPhoto: Identifiable {
    let id: String
    let title: String
    let sourceURL: URL
    let author: String

    var creditLine: String { "Photo source: " + author }

    init(id: String, title: String, source: String, author: String = "Virginia Tech") {
        self.id = id
        self.title = title
        self.sourceURL = URL(string: source)!
        self.author = author
    }
}

enum CampusPhotos {
    // All 88 photographs are bundled in Assets.xcassets under the building ID.
    // Source links provide provenance; the app does not download images at runtime.
    static let entries: [String: CampusPhoto] = {
        let photos: [CampusPhoto] = [
            CampusPhoto(id: "agnew", title: "Agnew Hall", source: "https://www.vt.edu/about/locations/buildings/agnew-hall.html"),
            CampusPhoto(id: "ambler-johnston", title: "Ambler Johnston Hall", source: "https://www.vt.edu/about/locations/buildings/ambler-johnston-hall.html"),
            CampusPhoto(id: "bishop-favrao", title: "Bishop-Favrao Hall", source: "https://www.vt.edu/about/locations/buildings/bishop-favrao_hall.html"),
            CampusPhoto(id: "bookstore", title: "University Bookstore", source: "https://www.vt.edu/about/locations/buildings/university-bookstore.html"),
            CampusPhoto(id: "burchard", title: "Burchard Hall", source: "https://www.vt.edu/about/locations/buildings/burchard-hall.html"),
            CampusPhoto(id: "burruss", title: "Burruss Hall", source: "https://www.vt.edu/about/locations/buildings/burruss-hall.html"),
            CampusPhoto(id: "campbell", title: "Campbell Hall", source: "https://www.vt.edu/about/locations/buildings/campbell-hall.html"),
            CampusPhoto(id: "cassell", title: "Cassell Coliseum", source: "https://www.vt.edu/about/locations/buildings/cassell-coliseum.html"),
            CampusPhoto(id: "cheatham", title: "Cheatham Hall", source: "https://www.vt.edu/about/locations/buildings/cheatham-hall.html"),
            CampusPhoto(id: "cid-residence", title: "Creativity and Innovation District Residence Hall", source: "https://www.vt.edu/about/locations/buildings/cid.html"),
            CampusPhoto(id: "cochrane", title: "Cochrane Hall", source: "https://www.vt.edu/about/locations/buildings/cochrane-hall.html"),
            CampusPhoto(id: "cowgill", title: "Cowgill Hall", source: "https://www.vt.edu/about/locations/buildings/cowgill-hall.html"),
            CampusPhoto(id: "davidson", title: "Davidson Hall", source: "https://www.vt.edu/about/locations/buildings/davidson-hall.html"),
            CampusPhoto(id: "dds", title: "Data and Decision Sciences", source: "https://www.vt.edu/about/locations/buildings/data-and-decision-sciences.html"),
            CampusPhoto(id: "derring", title: "Derring Hall", source: "https://www.vt.edu/about/locations/buildings/derring-hall.html"),
            CampusPhoto(id: "dietrick", title: "Dietrick Hall", source: "https://www.vt.edu/about/locations/buildings/dietrick-hall.html"),
            CampusPhoto(id: "drillfield", title: "Drillfield", source: "https://www.vt.edu/about/locations/buildings/drillfield.html"),
            CampusPhoto(id: "durham", title: "Durham Hall", source: "https://www.vt.edu/about/locations/buildings/durham-hall.html"),
            CampusPhoto(id: "eggleston", title: "Eggleston Hall", source: "https://www.vt.edu/about/locations/buildings/eggleston-hall.html"),
            CampusPhoto(id: "engel", title: "Engel Hall", source: "https://www.vt.edu/about/locations/buildings/engel-hall.html"),
            CampusPhoto(id: "english-field", title: "English Field at Atlantic Union Bank Park", source: "https://hokiesports.com/english-field", author: "Virginia Tech Athletics"),
            CampusPhoto(id: "food-science", title: "Food Science and Technology Building", source: "https://www.vt.edu/about/locations/buildings/food-science-and-technology.html"),
            CampusPhoto(id: "fralin", title: "Fralin Life Science Institute", source: "https://www.vt.edu/about/locations/buildings/fralin-biotechnology-center.html"),
            CampusPhoto(id: "glc", title: "Graduate Life Center at Donaldson Brown", source: "https://www.vt.edu/about/locations/buildings/graduate-life-center.html"),
            CampusPhoto(id: "goodwin", title: "Goodwin Hall", source: "https://news.vt.edu/content/news_vt_edu/en/articles/2014/09/091814-development-goodwinhallnamed.html"),
            CampusPhoto(id: "hahn-garden", title: "Hahn Garden Pavilion and Horticulture Garden", source: "https://www.vt.edu/about/locations/buildings/hahn-garden.html"),
            CampusPhoto(id: "hahn-north", title: "Hahn Hall — North Wing", source: "https://www.vt.edu/about/locations/buildings/hahn_hall_north_wing.html"),
            CampusPhoto(id: "hahn-south", title: "Hahn Hall — South Wing", source: "https://www.vt.edu/about/locations/buildings/hahn_hall_south_wing.html"),
            CampusPhoto(id: "hancock", title: "John W. Hancock Jr. Hall", source: "https://www.vt.edu/about/locations/buildings/hancock-hall.html"),
            CampusPhoto(id: "harper", title: "Harper Hall", source: "https://www.vt.edu/about/locations/buildings/harper-hall.html"),
            CampusPhoto(id: "hillcrest", title: "Hillcrest Hall", source: "https://www.vt.edu/about/locations/buildings/hillcrest-hall.html"),
            CampusPhoto(id: "hitt", title: "Hitt Hall", source: "https://mlsoc.vt.edu/about/location-and-facilities/hitt-hall.html"),
            CampusPhoto(id: "hoge", title: "Hoge Hall", source: "https://www.vt.edu/about/locations/buildings/hoge-hall.html"),
            CampusPhoto(id: "holden", title: "Holden Hall", source: "https://www.vt.edu/about/locations/buildings/holden-hall.html"),
            CampusPhoto(id: "holtzman", title: "Holtzman Alumni Center", source: "https://www.vt.edu/about/locations/buildings/holtzman-alumni-center.html"),
            CampusPhoto(id: "human-ag-biosciences", title: "Human and Agricultural Biosciences Building I", source: "https://www.bse.vt.edu/content/dam/bse_vt_edu/100-year-anniversary/BSE%20History%201920%20-%202020%20%282%29.pdf#page=23", author: "Virginia Tech Biological Systems Engineering"),
            CampusPhoto(id: "hutcheson", title: "Hutcheson Hall", source: "https://www.vt.edu/about/locations/buildings/hutcheson-hall.html"),
            CampusPhoto(id: "inn", title: "The Inn at Virginia Tech", source: "https://www.vt.edu/about/locations/buildings/the-inn-at-virginia-tech.html"),
            CampusPhoto(id: "johnson", title: "Johnson Hall", source: "https://www.vt.edu/about/locations/buildings/johnson-hall.html"),
            CampusPhoto(id: "johnston-center", title: "G. Burke Johnston Student Center", source: "https://www.vt.edu/about/locations/buildings/johnston-student-center.html"),
            CampusPhoto(id: "lane", title: "Lane Stadium", source: "https://www.vt.edu/about/locations/buildings/lane-stadium-worsham-field.html"),
            CampusPhoto(id: "latham", title: "Latham Hall", source: "https://www.vt.edu/about/locations/buildings/latham_hall.html"),
            CampusPhoto(id: "lavery", title: "Lavery Hall", source: "https://www.vt.edu/about/locations/buildings/lavery-hall.html"),
            CampusPhoto(id: "life-sciences-i", title: "Life Sciences I Facility", source: "https://www.vt.edu/about/locations/buildings/life_sciences_I_facility.html"),
            CampusPhoto(id: "litton-reaves", title: "Litton-Reaves Hall", source: "https://www.vt.edu/about/locations/buildings/litton-reaves-hall.html"),
            CampusPhoto(id: "mcbryde", title: "McBryde Hall", source: "https://www.vt.edu/about/locations/buildings/mcbryde-hall.html"),
            CampusPhoto(id: "mccomas", title: "McComas Hall", source: "https://www.vt.edu/about/locations/buildings/mccomas-hall.html"),
            CampusPhoto(id: "miles", title: "Miles Hall", source: "https://www.vt.edu/about/locations/buildings/miles-hall.html"),
            CampusPhoto(id: "moss", title: "Center for the Arts", source: "https://www.vt.edu/about/locations/buildings/center-for-the-arts.html"),
            CampusPhoto(id: "new-classroom", title: "Classroom Building", source: "https://www.vt.edu/about/locations/buildings/classroom-building.html"),
            CampusPhoto(id: "new-hall-west", title: "New Hall West", source: "https://www.vt.edu/about/locations/buildings/new-hall-west.html"),
            CampusPhoto(id: "new-residence-east", title: "New Residence Hall East", source: "https://www.vt.edu/about/locations/buildings/new-residence-hall-east.html"),
            CampusPhoto(id: "newman", title: "Newman Library", source: "https://www.vt.edu/about/locations/buildings/newman-library.html"),
            CampusPhoto(id: "newman-hall", title: "Newman Hall", source: "https://www.vt.edu/about/locations/buildings/newman-hall.html"),
            CampusPhoto(id: "norris", title: "Norris Hall", source: "https://www.vt.edu/about/locations/buildings/norris-hall.html"),
            CampusPhoto(id: "oshaughnessy", title: "O'Shaughnessy Hall", source: "https://www.vt.edu/about/locations/buildings/oshaughnessy-hall.html"),
            CampusPhoto(id: "owens", title: "Owens Hall", source: "https://www.vt.edu/about/locations/buildings/owens-hall.html"),
            CampusPhoto(id: "pamplin", title: "Pamplin Hall", source: "https://www.vt.edu/about/locations/buildings/pamplin-hall.html"),
            CampusPhoto(id: "patton", title: "Patton Hall", source: "https://www.vt.edu/about/locations/buildings/patton-hall.html"),
            CampusPhoto(id: "payne", title: "Payne Hall", source: "https://www.vt.edu/about/locations/buildings/payne-hall.html"),
            CampusPhoto(id: "pearson-east", title: "Pearson Hall East", source: "https://www.vt.edu/about/locations/buildings/pearson-hall.html"),
            CampusPhoto(id: "pearson-west", title: "Pearson Hall West", source: "https://www.vt.edu/about/locations/buildings/new-cadet-hall.html"),
            CampusPhoto(id: "peddrew-yates", title: "Peddrew-Yates Residence Hall", source: "https://www.vt.edu/about/locations/buildings/peddrew-yates-residence-hall.html"),
            CampusPhoto(id: "perry-place", title: "Perry Place at Hitt Hall", source: "https://dining.vt.edu/dining_centers/perryplace.html"),
            CampusPhoto(id: "pritchard", title: "Pritchard Hall", source: "https://www.vt.edu/about/locations/buildings/pritchard-hall.html"),
            CampusPhoto(id: "robeson", title: "Robeson Hall", source: "https://www.vt.edu/about/locations/buildings/robeson-hall.html"),
            CampusPhoto(id: "sandy", title: "Sandy Hall", source: "https://www.vt.edu/about/locations/buildings/sandy-hall.html"),
            CampusPhoto(id: "saunders", title: "Saunders Hall", source: "https://www.vt.edu/about/locations/buildings/saunders-hall.html"),
            CampusPhoto(id: "seitz", title: "Seitz Hall", source: "https://www.vt.edu/about/locations/buildings/seitz-hall.html"),
            CampusPhoto(id: "shanks", title: "Shanks Hall", source: "https://www.vt.edu/about/locations/buildings/shanks-hall.html"),
            CampusPhoto(id: "skelton", title: "Skelton Conference Center", source: "https://www.vt.edu/about/locations/buildings/skelton-conference-center.html"),
            CampusPhoto(id: "slusher", title: "Slusher Hall", source: "https://www.vt.edu/about/locations/buildings/slusher-hall.html"),
            CampusPhoto(id: "smith-career", title: "Smith Career Center", source: "https://www.vt.edu/about/locations/buildings/career-services-building.html"),
            CampusPhoto(id: "smyth", title: "Smyth Hall", source: "https://www.vt.edu/about/locations/buildings/smyth-hall.html"),
            CampusPhoto(id: "squires", title: "Squires Student Center", source: "https://www.vt.edu/about/locations/buildings/squires-student-center.html"),
            CampusPhoto(id: "steger", title: "Steger Hall", source: "https://www.vt.edu/about/locations/buildings/steger.html"),
            CampusPhoto(id: "student-services", title: "Student Services Building", source: "https://www.vt.edu/about/locations/buildings/student_services_building.html"),
            CampusPhoto(id: "theatre-101", title: "Theatre 101", source: "https://www.vt.edu/about/locations/buildings/theatre_101.html"),
            CampusPhoto(id: "torgersen", title: "Torgersen Hall", source: "https://www.vt.edu/about/locations/buildings/torgersen-hall.html"),
            CampusPhoto(id: "turner-place", title: "Turner Place at Lavery Hall", source: "https://dining.vt.edu/dining_centers/turner.html", author: "Darren Van Dyke / Virginia Tech"),
            CampusPhoto(id: "vawter", title: "Vawter Hall", source: "https://www.vt.edu/about/locations/buildings/vawter-hall.html"),
            CampusPhoto(id: "visitor-center", title: "Visitor and Undergraduate Admissions Center", source: "https://www.vt.edu/about/locations/buildings/visitor-admissions.html"),
            CampusPhoto(id: "wallace", title: "Wallace Hall", source: "https://www.vt.edu/about/locations/buildings/wallace-hall.html"),
            CampusPhoto(id: "war-memorial-hall", title: "War Memorial Hall", source: "https://www.vt.edu/about/locations/buildings/war-memorial-hall.html"),
            CampusPhoto(id: "west-end", title: "West End at Cochrane Hall", source: "https://dining.vt.edu/dining_centers/west_end.html", author: "Darren Van Dyke / Virginia Tech"),
            CampusPhoto(id: "whitehurst", title: "Whitehurst Hall", source: "https://www.vt.edu/about/locations/buildings/whitehurst-hall.html"),
            CampusPhoto(id: "whittemore", title: "Whittemore Hall", source: "https://www.vt.edu/about/locations/buildings/whittemore-hall.html"),
            CampusPhoto(id: "williams", title: "Williams Hall", source: "https://www.vt.edu/about/locations/buildings/williams-hall.html"),
        ]
        return Dictionary(uniqueKeysWithValues: photos.map { ($0.id, $0) })
    }()
}
