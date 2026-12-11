<?php
$db = new mysqli('localhost', 'root', '', 'crud_sklep');
    if(!empty($_POST['nazwa'])){
        $sql="INSERT INTO kategorie (nazwa) values (?)";
        $stmt = $db->prepare($sql);
        $stmt->bind_param('s',$_POST['nazwa']);
        $stmt->execute();
    }
    header("Location: index.php");
    $db->close();
    ?>
