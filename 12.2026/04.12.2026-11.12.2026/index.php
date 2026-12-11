<?php
    $db = new mysqli('localhost', 'root', '', 'crud_sklep');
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
<form action="./create_category.php" method="post">
    <table>
        <tr>
            <td colspan="2" style="text-align: center">DODAJ KATEGORIE</td>
        </tr>
        <tr>
            <td><label for="nazwa">Nazwa: </label></td>
            <td><input type="text" name="nazwa" id="nazwa" value="Drukarki"></td>
        </tr>
        <tr>
            <td colspan="2"><input type="submit" value="dodaj" style="width: 100%;"></td>
        </tr>
    </table>
</form>
<table>
    <tr><th>id</th><th>nazwa</th><th>Usuń</th></tr>
    <?php
        $sql="SELECT * FROM kategorie";
        $stmt = $db->prepare($sql);
        $stmt->execute();
        $result = $stmt->get_result();
        while ($row = $result->fetch_object()) {
            echo "<tr>";
            echo "<td>" . $row->id . "</td>";
            echo "<td>" . $row->nazwa . "</td>";
            echo "<td> <a href='./del_category.php?id={$row->id}'><button>Usuń</button></a></td>";
            echo "<td> <a href='./edit_category.php?id={$row->id}'><button>Edytuj</button></a></td>";
//            echo "<td><form action='del_category.php' method='post'>
//                    <input type='hidden' name='id' value='{$row->id}'>
//                    <input type='submit' value='usun'>
//                    </form></td>";
            echo "</tr>";

        }
    ?>
</table>
<?php
    session_start();
    if(isset($_SESSION['error'])){
        echo"<p style='color:red'>{$_SESSION['error']}</p>";
        unset($_SESSION['error']);
    }
?>
</body>
</html>