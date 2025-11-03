<?php
// connexion
$mysqli = new mysqli('data', 'monuser', 'password', 'mabase');
if ($mysqli->connect_errno) {
    printf("Échec de connexion : %s\n", $mysqli->connect_error);
    exit();
}

// requête d'insertion
$insert_sql = "INSERT INTO matable (compteur) SELECT count(*)+1 FROM matable;";
if ($mysqli->query($insert_sql) === TRUE) {
    echo "Count updated<br>";
} else {
    echo "Erreur d'insertion : " . $mysqli->error . "<br>";
}

// requête de lecture
$select_sql = "SELECT * FROM matable;";
$result = $mysqli->query($select_sql);

if ($result === false) {
    echo "Query failed : " . $mysqli->error;
} else {
    printf("Count : %d<br>", $result->num_rows);
    $result->close();
}

// fermeture
$mysqli->close();
?>
