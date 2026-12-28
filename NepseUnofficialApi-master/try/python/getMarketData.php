<?php
header('Content-Type: application/json');
$output = shell_exec("python3 nepse_fetch.py");
echo $output;
?>
