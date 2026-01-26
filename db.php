<?php  
$server_name = "localhost";
$db_name = "capitalr_cargorapidity.com";
$db_username = "capitalr_cargorapidity_com";
$db_password = "cargorapidity.com";

$con = mysqli_connect($server_name, $db_username, $db_password, $db_name);
if ($con === false) {
	echo "Database connection error ". mysqli_connect_error();
}
?> 
