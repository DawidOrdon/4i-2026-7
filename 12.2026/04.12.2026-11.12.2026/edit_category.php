<?php
$db = new mysqli('localhost', 'root', '', 'crud_sklep');
if(!empty($_GET['id'])){
    $sql = "SELECT * FROM kategorie where id=?";
    $stmt = $db->prepare($sql);
    $stmt->bind_param('i', $_GET['id']);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_object();
}else{
    session_start();
    $_SESSION['error']="bład w id";
    header("Location: index.php");
}

?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Document</title>
</head>
<body>
<form action="./update_category.php" method="post">
    <input type="hidden" name="id" value="<?php echo $row->id;?>">
    <table>
        <tr>
            <td colspan="2" style="text-align: center">DODAJ KATEGORIE</td>
        </tr>
        <tr>
            <td><label for="nazwa">Nazwa: </label></td>
            <td><input type="text" name="nazwa" id="nazwa" value="<?php echo $row->nazwa;?>"></td>
        </tr>
        <tr>
            <td colspan="2"><input type="submit" value="edytuj" style="width: 100%;"></td>
        </tr>
    </table>
</form>