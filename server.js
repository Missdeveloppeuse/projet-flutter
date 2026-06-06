const express = require('express');
const multer = require('multer');
const cors = require('cors');
const path = require('path');

const app = express();
app.use(cors());

// 📌 stockage des fichiers dans "images"
const storage = multer.diskStorage({
  destination: './images/',
  filename: (req, file, cb) => {
    cb(null, Date.now() + path.extname(file.originalname));
  }
});

const upload = multer({ storage });

// 📌 rendre les images accessibles
app.use('/images', express.static(path.join(__dirname, 'images')));



// 📌 test API
//app.get("/biens", (req, res) => {
 // res.send("API agence immo fonctionne 🚀");
//});

app.get('/biens', (req, res) => {
  res.json([
    {
      id: 1,
      titre: "Villa ",
      type:"Villa",
      statut: "Disponible",
      Lieu:"Mermoz",
      prix: 650000000,
      image: "http://192.168.1.184:3000/images/villa1.jpeg",
      nombre_de_chambre:4,
      nombre_de_salle_de_bain:2
    },

    {
     id: 4,
      titre: "Villa ",
      type: "Villa",
      statut: "Disponible",
      Lieu:"Ngaparou",
      prix: 150000000,
      nombre_de_chambre:5,
      nombre_de_salle_de_bain:2,
      image: "http://192.168.1.184:3000/images/villa2.jpeg"

    },  

    { id: 6,
      titre: "Villa ",
      type: "Villa",
      statut: "Disponible",
      Lieu:"Saly",
      prix: 250000000,
      nombre_de_chambre:3,
      nombre_de_salle_de_bain:2,
      image: "http://192.168.1.184:3000/images/villa4.jpeg"
    }, 


    {
      id: 2,
      titre: "Appartement A Vendre ",
      type:"Appartement",
      statut: "Disponible",
      superficie:250,
      Lieu:"Ouakam",
      prix: 95000000,
      nombre_de_chambre:3,
      nombre_de_salle_de_bain:3,
       image: "http://192.168.1.184:3000/images/appart.jpeg",
    },

    {
      id: 3,
      titre: "Appartement A Vendre ",
      type:"Appartement",
      statut: "Disponible",
      superficie:200,
      Lieu:"Yoff",
      prix: 85000000,
      nombre_de_chambre:4,
      nombre_de_salle_de_bain:3,
      image: "http://192.168.1.184:3000/images/appart2.jpeg",
    },

    {
      id: 15,
      titre: "Appartement A louer ",
      type:"Appartement",
      superficie: 150 ,
      Lieu: "Mariste",
      statut: "Disponible",
      mensualite: 1500000,
      image: "http://192.168.1.184:3000/images/appart3.jpeg",
      nombre_de_chambre:2,
      nombre_de_salle_de_bain:2,
    },
    
    
  ]);
});




// 📌 upload image
app.post('/upload', upload.single('image'), (req, res) => {
  const BASE_URL ='http://192.168.1.184:3000';
  const imageUrl = `$BASE_URL/images/${req.file.filename}`;
  res.json({ imageUrl });
});



// 📌 serveur
app.listen(3000, () => {
  console.log('Serveur lancé sur http://localhost:3000');
});