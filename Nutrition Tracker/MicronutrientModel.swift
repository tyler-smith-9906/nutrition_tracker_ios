import Foundation

struct MicronutrientModel: Codable, Identifiable {
    let id = UUID() // Required for Identifiable
    
    // MARK: - Fat-Soluble Vitamins
    // Note: It's common to store Vitamin A as RAE (Retinol Activity Equivalents)
    var vitaminA_RAE: Double = 0.0
    var vitaminD: Double = 0.0 // D2 (Ergocalciferol) & D3 (Cholecalciferol)
    var vitaminE: Double = 0.0
    var vitaminK1_phylloquinone: Double = 0.0
    var vitaminK2_menaquinones: Double = 0.0 // Represents total K2 forms (MK-4, MK-7, etc.)
    
    // MARK: - Water-Soluble Vitamins
    var vitaminC: Double = 0.0 // Ascorbic acid
    var thiamin_B1: Double = 0.0
    var riboflavin_B2: Double = 0.0
    var niacin_B3: Double = 0.0 // Includes nicotinic acid & nicotinamide
    var pantothenicAcid_B5: Double = 0.0
    var vitaminB6: Double = 0.0 // Pyridoxine, pyridoxal, pyridoxamine
    var biotin_B7: Double = 0.0
    var folate_DFE: Double = 0.0 // Dietary Folate Equivalents (DFE)
    var vitaminB12: Double = 0.0 // Methylcobalamin, cyanocobalamin, etc.
    
    // MARK: - Major Minerals (mg)
    var calcium: Double = 0.0
    var phosphorus: Double = 0.0
    var magnesium: Double = 0.0
    var sodium: Double = 0.0
    var potassium: Double = 0.0
    var chloride: Double = 0.0
    var sulfur: Double = 0.0
    
    // MARK: - Trace & Ultra-Trace Minerals (mg or µg)
    var iron: Double = 0.0
    var zinc: Double = 0.0
    var copper: Double = 0.0
    var iodine: Double = 0.0
    var selenium: Double = 0.0
    var manganese: Double = 0.0
    var fluoride: Double = 0.0
    var chromium: Double = 0.0
    var molybdenum: Double = 0.0
    var boron: Double = 0.0
    var silicon: Double = 0.0
    var nickel: Double = 0.0
    var vanadium: Double = 0.0
    var cobalt: Double = 0.0
    var lithium: Double = 0.0
    var tin: Double = 0.0
    
    // MARK: - Conditionals, Bioactives, and Choline-related
    var choline: Double = 0.0
    var carnitine: Double = 0.0
    var taurine: Double = 0.0
    var inositol: Double = 0.0 // Myo-inositol
    var paba: Double = 0.0 // para-aminobenzoic acid
    var alphaLipoicAcid: Double = 0.0
    var coenzymeQ10: Double = 0.0 // Ubiquinone
    var nadPrecursors: Double = 0.0 // Niacin derivatives, nicotinamide riboside
    
    // MARK: - Carotenoids (non-vitamin A)
    var betaCarotene: Double = 0.0 // Also Provitamin A
    var alphaCarotene: Double = 0.0 // Also Provitamin A
    var betaCryptoxanthin: Double = 0.0 // Also Provitamin A
    var lutein: Double = 0.0
    var zeaxanthin: Double = 0.0
    var lycopene: Double = 0.0
    var astaxanthin: Double = 0.0
    
    // MARK: - Polyphenols & Plant Compounds
    var quercetin: Double = 0.0
    var catechins: Double = 0.0 // e.g., EGCG
    var anthocyanins: Double = 0.0
    var resveratrol: Double = 0.0
    var curcumin: Double = 0.0
    var sulforaphane: Double = 0.0
    var indole3Carbinol: Double = 0.0
    var lignans: Double = 0.0
    var phytosterols: Double = 0.0
    
    // MARK: - Select Amino Acids (g or mg)
    var arginine: Double = 0.0
    var glutamine: Double = 0.0
    var glycine: Double = 0.0
    var cysteine: Double = 0.0
    var tyrosine: Double = 0.0
}
