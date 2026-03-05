<?php
// 1. Conectar com o banco
$string_de_conexao = "sqlite:banco.db";
$conn = new PDO($string_de_conexao);

// 2. Consultar dados
$sql = "
SELECT  usuario.id AS id,
        usuario.nome AS nome,
        usuario.email AS email,
        cidade.nome AS cidade
FROM usuario
INNER JOIN cidade
        ON usuario.id_cidade = cidade.id;
";
$stmt = $conn->prepare($sql);
$stmt->execute();
?>

<!-- 3. Dar a resposta para o usuário-->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Listagem de usuários</title>
</head>
<body>
    <h1>Listagem de usuários</h1>
    <table>
        <!--Table Head - Cabeçalho da Tabela-->
        <thead>
            <td>id</td>
            <td>nome</td>
            <td>email</td>
            <td>cidade</td>
        </thead>

        <!--
        3.1 Linhas da tabela geradas pelo PHP
        -->
        <?php 

        //Lemos linha por linha os dados do Result Set
        while($linha = $stmt->fetch(PDO::FETCH_ASSOC)) {
            //Guardamos os valores de cada coluna em uma variável
            $id = $linha['id'];
            $nome = $linha['nome'];
            $email = $linha['email'];
            $cidade = $linha['cidade'];
            
            //Interpolamos os valores no HTML que define uma linha da tabela
            echo "
            <!--Table Row - Linha da tabela-->
            <tr>
                <!--TD: Table Data - Dados da tabela-->
                <td>$id</td>
                <td>$nome</td>
                <td>$email</td>
                <td>$cidade</td>
            </tr>";
        }
        ?>
        
    </table>
</body>
</html>