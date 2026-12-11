<?php
$db = new mysqli('localhost', 'root', '', 'crud_sklep');
if(!empty($_POST['nazwa'])&&!empty($_POST['id'])){
    $sql="UPDATE kategorie SET nazwa = ? WHERE id=?";
    $stmt = $db->prepare($sql);
    $stmt->bind_param('si',$_POST['nazwa'],$_POST['id']);
    $stmt->execute();
}
header("Location: index.php");
$db->close();
?>
