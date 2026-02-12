<?php  
$server_name = "localhost";
$db_name = "rapiditi_cargo.rapiditys.com";
$db_username = "rapiditi_cargo_rapiditys_com";
$db_password = "cargo.rapiditys.com";

$con = mysqli_connect($server_name, $db_username, $db_password, $db_name);
if ($con === false) {
	echo "Database connection error ". mysqli_connect_error();
}
?> 
