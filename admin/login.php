<?php
session_start();
// Ensure the path to db.php is correct relative to the admin folder
include '../db.php';
$error = "";

$email = $password = "";

if (isset($_POST['login'])) {
    if (empty($_POST['email'])) {
        $error = "Admin email is required.";
    } else {
        $email = trim($_POST['email']);
    }

    if (empty($_POST['password'])) {
        $error = "Admin password is required.";
    } else {
        $password = trim($_POST['password']);
    }

    if (empty($error)) {
        // It's better to use prepared statements to prevent SQL injection
        $stmt = $con->prepare("SELECT email, password FROM admin WHERE email = ?");
        $stmt->bind_param("s", $email);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows > 0) {
            $row = $result->fetch_assoc();
            // Use password_verify() if passwords are hashed, which is highly recommended.
            // For this example, we stick to the original direct comparison.
            if ($password == $row['password']) {
                $_SESSION['ADMIN_LOGIN'] = $row['email'];
                echo "<script>window.location.href = 'dashboard.php'</script>";
                exit();
            } else {
                $error = "Incorrect admin password.";
            }
        } else {
            $error = "Incorrect email address.";
        }
        $stmt->close();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - Cargo Rapidity</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/feather-icons"></script>
    <style>
        :root {
            --bg-dark-primary: #111827;
            --bg-dark-secondary: #1F2937;
            --accent-primary: #4F46E5;
            --text-primary: #F3F4F6;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-dark-primary);
        }
        .form-input {
            background-color: #374151;
            border: 1px solid #4B5563;
        }
    </style>
</head>
<body class="flex items-center justify-center min-h-screen">

    <div class="w-full max-w-md p-8 space-y-8 bg-gray-800 rounded-2xl shadow-lg">
        <div>
            <div class="flex justify-center items-center space-x-2 mb-4">
                <svg class="h-10 w-10 text-indigo-400" viewBox="0 0 24 24" fill="currentColor" xmlns="http://www.w3.org/2000/svg"><path d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5-10-5-10 5z"/></svg>
                <span class="text-2xl font-extrabold text-white">Cargo Rapidity</span>
            </div>
            <h2 class="mt-6 text-center text-3xl font-extrabold text-white">
                Admin Panel Login
            </h2>
        </div>

        <?php if ($error != ""): ?>
            <div class="bg-red-500/20 border border-red-500/30 text-red-300 px-4 py-3 rounded-lg text-center" role="alert">
                <span class="block sm:inline"><?php echo $error; ?></span>
            </div>
        <?php endif; ?>
        
        <form class="mt-8 space-y-6" action="login.php" method="POST">
            <div class="rounded-md shadow-sm -space-y-px">
                <div>
                    <label for="email-address" class="sr-only">Email address</label>
                    <input id="email-address" name="email" type="email" autocomplete="email" required class="form-input appearance-none rounded-none relative block w-full px-3 py-3 border placeholder-gray-400 text-white rounded-t-md focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 focus:z-10 sm:text-sm" placeholder="Email address">
                </div>
                <div>
                    <label for="password" class="sr-only">Password</label>
                    <input id="password" name="password" type="password" autocomplete="current-password" required class="form-input appearance-none rounded-none relative block w-full px-3 py-3 border placeholder-gray-400 text-white rounded-b-md focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 focus:z-10 sm:text-sm" placeholder="Password">
                </div>
            </div>

            <div>
                <button type="submit" name="login" class="group relative w-full flex justify-center py-3 px-4 border border-transparent text-sm font-medium rounded-md text-white bg-indigo-600 hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-offset-gray-800 focus:ring-indigo-500">
                    <span class="absolute left-0 inset-y-0 flex items-center pl-3">
                        <i data-feather="lock" class="h-5 w-5 text-indigo-400 group-hover:text-indigo-300"></i>
                    </span>
                    Sign in
                </button>
            </div>
        </form>
    </div>

    <script>
        feather.replace();
    </script>

</body>
</html>
