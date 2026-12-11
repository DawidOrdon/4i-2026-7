<?php
$db = new mysqli('localhost', 'root', '', 'crud_sklep');
if(!empty($_GET['id'])){
    $sql="DELETE FROM kategorie where id=?";
    $stmt=$db->prepare($sql);
    $stmt->bind_param('i',$_GET['id']);
    $stmt->execute();
    header('location: index.php');
    echo $_GET['id'];
}
$db->close();
