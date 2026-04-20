db = db.getSiblingDB("blog_db");

db.createCollection("posts", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["titre", "auteur", "vues"],
      additionalProperties: false,
      properties: {
        _id: {},
        titre: {
          bsonType: "string",
          description: "Le champ 'titre' doit être une chaîne."
        },
        auteur: {
          bsonType: "string",
          description: "Le champ 'auteur' doit être une chaîne."
        },
        vues: {
          bsonType: "int",
          minimum: 0,
          description: "Le champ 'vues' doit être un entier supérieur ou égal à 0."
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.posts.insertMany([
  { titre: "Docker crash", auteur: "Thibaud", vues: NumberInt(120) },
  { titre: "Découverte de MongoDB", auteur: "Patrick", vues: NumberInt(95) },
  { titre: "Schema en pratique", auteur: "Martin", vues: NumberInt(210) },
  { titre: "Apprendre MongoDB", auteur: "Esteban", vues: NumberInt(67) },
  { titre: "Créer un blog NoSQL", auteur: "Evan", vues: NumberInt(150) }
]);

print("Initialisation terminée : base 'blog_db' créée, collection 'posts' créée, 5 documents insérés.");