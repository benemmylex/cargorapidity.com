<?php
// =================================================================
// HEADER.PHP
// =================================================================
session_start();
include '../db.php'; // Ensure this path is correct
include '../functions.php'; // Ensure this path is correct

if (!isset($_SESSION['ADMIN_LOGIN'])) {
    header('location:login.php');
    die();
}

// You can add logic here to fetch stats for the cards, e.g.,
$total_shipments_result = mysqli_query($con, "SELECT COUNT(*) as count FROM addtracking");
$total_shipments = mysqli_fetch_assoc($total_shipments_result)['count'];

$in_transit_result = mysqli_query($con, "SELECT COUNT(*) as count FROM addtracking WHERE status = 'In Transit'");
$in_transit_count = mysqli_fetch_assoc($in_transit_result)['count'];

$delivered_result = mysqli_query($con, "SELECT COUNT(*) as count FROM addtracking WHERE status = 'Delivered'");
$delivered_count = mysqli_fetch_assoc($delivered_result)['count'];

$on_hold_result = mysqli_query($con, "SELECT COUNT(*) as count FROM addtracking WHERE status = 'On Hold'");
$on_hold_count = mysqli_fetch_assoc($on_hold_result)['count'];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Cargo Rapidity</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/feather-icons"></script>
    <style>
        :root {
            --bg-dark-primary: #111827;
            --bg-dark-secondary: #1F2937;
            --accent-primary: #4F46E5;
            --text-primary: #F3F4F6;
            --text-secondary: #9CA3AF;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-dark-primary);
            color: var(--text-primary);
        }
        /* For mobile sidebar overlay */
        #sidebar-overlay {
            display: none;
            position: fixed;
            inset: 0;
            background-color: rgba(0,0,0,0.5);
            z-index: 20;
        }
    </style>
</head>
<body class="flex bg-gray-900 text-gray-100">

    <!-- Sidebar Overlay for mobile -->
    <div id="sidebar-overlay" class="md:hidden"></div>

    <!-- Sidebar -->
    <aside id="sidebar" class="w-64 bg-gray-800 shadow-md min-h-screen flex-col fixed inset-y-0 left-0 transform -translate-x-full md:relative md:translate-x-0 transition-transform duration-300 ease-in-out z-30">
        <div class="p-6 flex items-center space-x-2 border-b border-gray-700">
             <svg class="h-10 w-10 text-indigo-400 flex-shrink-0" viewBox="0 0 24 24" fill="currentColor" xmlns="http://www.w3.org/2000/svg"><path d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5-10-5-10 5z"/></svg>
            <span class="text-xl font-extrabold text-white">Cargo Rapidity</span>
        </div>
        <nav class="flex-1 px-4 py-4 space-y-2">
            <a href="dashboard.php" class="flex items-center px-4 py-2 bg-indigo-600 text-white rounded-md transition-colors duration-200">
                <i data-feather="home" class="h-5 w-5 mr-3"></i> Dashboard
            </a>
            <a href="add-tracking.php" class="flex items-center px-4 py-2 text-gray-300 hover:bg-indigo-600 hover:text-white rounded-md transition-colors duration-200">
                <i data-feather="plus-circle" class="h-5 w-5 mr-3"></i> Add Shipment
            </a>
            <a href="edit-admin.php" class="flex items-center px-4 py-2 text-gray-300 hover:bg-indigo-600 hover:text-white rounded-md transition-colors duration-200">
                <i data-feather="settings" class="h-5 w-5 mr-3"></i> Settings
            </a>
        </nav>
        <div class="p-4 border-t border-gray-700">
             <a href="logout.php" class="flex items-center px-4 py-2 text-gray-300 hover:bg-red-600/50 hover:text-white rounded-md transition-colors duration-200">
                <i data-feather="log-out" class="h-5 w-5 mr-3"></i> Logout
            </a>
        </div>
    </aside>

    <!-- Main Content -->
    <div class="flex-1 flex flex-col">
        <header class="bg-gray-800 shadow-md p-4 flex justify-between items-center">
            <button id="menu-btn" class="md:hidden p-2 rounded-md hover:bg-gray-700 text-white">
                <i data-feather="menu" class="h-6 w-6"></i>
            </button>
            <h1 class="text-2xl font-bold text-white">Dashboard</h1>
            <div class="flex items-center space-x-4">
                 <span class="text-white hidden sm:block">Welcome, <?php echo htmlspecialchars($_SESSION['ADMIN_LOGIN']); ?></span>
            </div>
        </header>
        <main class="flex-1 p-4 sm:p-6">
        <?php
        // =================================================================
        // PAGE CONTENT STARTS HERE (dashboard.php)
        // =================================================================
        if (isset($_GET['delete'])) {
            $id =  mysqli_real_escape_string($con, $_GET['delete']);
            $sql = mysqli_query($con, "DELETE FROM addtracking WHERE tracking_id = '$id' ");
            if ($sql) {
                echo '<div class="bg-green-500/20 text-green-300 p-3 rounded-lg mb-4">Shipment deleted successfully.</div>';
            } else {
                 echo '<div class="bg-red-500/20 text-red-300 p-3 rounded-lg mb-4">Error deleting shipment.</div>';
            }
        }
        ?>

        <!-- Stats Cards -->
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 mb-6">
            <div class="bg-gray-800 p-6 rounded-2xl shadow-lg flex items-center justify-between">
                <div>
                    <p class="text-sm text-gray-400">Total Shipments</p>
                    <p class="text-3xl font-bold"><?php echo $total_shipments; ?></p>
                </div>
                <div class="bg-indigo-600/30 p-3 rounded-full">
                    <i data-feather="package" class="h-6 w-6 text-indigo-400"></i>
                </div>
            </div>
            <div class="bg-gray-800 p-6 rounded-2xl shadow-lg flex items-center justify-between">
                <div>
                    <p class="text-sm text-gray-400">In Transit</p>
                    <p class="text-3xl font-bold"><?php echo $in_transit_count; ?></p>
                </div>
                 <div class="bg-blue-600/30 p-3 rounded-full">
                    <i data-feather="truck" class="h-6 w-6 text-blue-400"></i>
                </div>
            </div>
            <div class="bg-gray-800 p-6 rounded-2xl shadow-lg flex items-center justify-between">
                <div>
                    <p class="text-sm text-gray-400">Delivered</p>
                    <p class="text-3xl font-bold"><?php echo $delivered_count; ?></p>
                </div>
                 <div class="bg-green-600/30 p-3 rounded-full">
                    <i data-feather="check-circle" class="h-6 w-6 text-green-400"></i>
                </div>
            </div>
            <div class="bg-gray-800 p-6 rounded-2xl shadow-lg flex items-center justify-between">
                <div>
                    <p class="text-sm text-gray-400">On Hold</p>
                    <p class="text-3xl font-bold"><?php echo $on_hold_count; ?></p>
                </div>
                <div class="bg-yellow-600/30 p-3 rounded-full">
                    <i data-feather="pause-circle" class="h-6 w-6 text-yellow-400"></i>
                </div>
            </div>
        </div>

        <!-- Data Table -->
        <div class="bg-gray-800 rounded-2xl shadow-lg overflow-hidden">
            <div class="p-6 border-b border-gray-700">
                <h2 class="text-xl font-bold text-white">All Shipments</h2>
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-sm text-left text-gray-300">
                    <thead class="text-xs text-gray-400 uppercase bg-gray-700/50">
                        <tr>
                            <th scope="col" class="px-6 py-3">Tracking #</th>
                            <th scope="col" class="px-6 py-3">Package</th>
                            <th scope="col" class="px-6 py-3">Status</th>
                            <th scope="col" class="px-6 py-3">Date Added</th>
                            <th scope="col" class="px-6 py-3 text-right">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        $i = 0;
                        $select = mysqli_query($con, "SELECT * FROM addtracking ORDER BY id DESC");
                        if (mysqli_num_rows($select) > 0) {
                            while ($row = mysqli_fetch_assoc($select)) {
                                $i++;
                        ?>
                        <tr class="border-b border-gray-700 hover:bg-gray-700/50">
                            <td class="px-6 py-4 font-medium text-white">
                                <span class="font-mono"><?php echo htmlspecialchars($row['tracking_id']); ?></span>
                                <button onclick="copyToClipboard('<?php echo htmlspecialchars($row['tracking_id']); ?>')" class="ml-2 text-gray-400 hover:text-white" title="Copy">
                                    <i data-feather="copy" class="h-4 w-4"></i>
                                </button>
                            </td>
                            <td class="px-6 py-4 flex items-center space-x-3">
                                <img src="../uploads/<?php echo htmlspecialchars($row['image']); ?>" alt="Package Image" class="w-16 h-10 object-cover rounded-md" onerror="this.style.display='none'">
                                <div>
                                    <p class="font-semibold"><?php echo htmlspecialchars($row['package_discription']); ?></p>
                                    <p class="text-gray-400 text-xs"><?php echo htmlspecialchars($row['weight']); ?></p>
                                </div>
                            </td>
                            <td class="px-6 py-4">
                                <span class="px-2 py-1 text-xs font-medium rounded-full 
                                <?php 
                                    switch(strtolower($row['status'])) {
                                        case 'in transit': echo 'bg-blue-600/30 text-blue-300'; break;
                                        case 'delivered': echo 'bg-green-600/30 text-green-300'; break;
                                        case 'on hold': echo 'bg-yellow-600/30 text-yellow-300'; break;
                                        default: echo 'bg-gray-600/30 text-gray-300';
                                    }
                                ?>
                                ">
                                    <?php echo htmlspecialchars($row['status']); ?>
                                </span>
                            </td>
                            <td class="px-6 py-4 text-gray-400"><?php echo date("M d, Y", strtotime($row['date_added'])); ?></td>
                            <td class="px-6 py-4 text-right">
                                <div class="flex items-center justify-end space-x-2">
                                     <a href="view-details.php?post=<?php echo urlencode($row['tracking_id']); ?>" class="p-2 text-gray-400 hover:bg-gray-600 hover:text-white rounded-full" title="View Details">
                                        <i data-feather="eye" class="h-4 w-4"></i>
                                    </a>
                                     <a href="view-update.php?edit=<?php echo urlencode($row['tracking_id']); ?>" class="p-2 text-gray-400 hover:bg-gray-600 hover:text-white rounded-full" title="View Updates">
                                        <i data-feather="activity" class="h-4 w-4"></i>
                                    </a>
                                    <a href="edit.php?edit=<?php echo urlencode($row['tracking_id']); ?>" class="p-2 text-gray-400 hover:bg-gray-600 hover:text-white rounded-full" title="Update Status">
                                        <i data-feather="edit-2" class="h-4 w-4"></i>
                                    </a>
                                    <a href="dashboard.php?delete=<?php echo urlencode($row['tracking_id']); ?>" onclick="return confirm('Are you sure you want to delete this shipment?')" class="p-2 text-red-400 hover:bg-red-600/30 hover:text-red-300 rounded-full" title="Delete">
                                        <i data-feather="trash-2" class="h-4 w-4"></i>
                                    </a>
                                     <a href="../track/print.php?num=<?php echo urlencode($row['tracking_id']); ?>" target="_blank" class="p-2 text-gray-400 hover:bg-gray-600 hover:text-white rounded-full" title="Print Invoice">
                                        <i data-feather="printer" class="h-4 w-4"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <?php
                            }
                        } else {
                            echo '<tr><td colspan="5" class="text-center p-6">No shipments found.</td></tr>';
                        }
                        ?>
                    </tbody>
                </table>
            </div>
        </div>
        
        <?php
        // =================================================================
        // FOOTER.PHP
        // =================================================================
        ?>
        </main>
    </div>
</div>
<script>
    feather.replace();

    function copyToClipboard(text) {
        navigator.clipboard.writeText(text).then(function() {
            alert('Tracking number copied: ' + text);
        }, function(err) {
            alert('Could not copy text: ', err);
        });
    }

    // Mobile menu toggle
    const menuBtn = document.getElementById('menu-btn');
    const sidebar = document.getElementById('sidebar');
    const sidebarOverlay = document.getElementById('sidebar-overlay');

    menuBtn.addEventListener('click', () => {
        sidebar.classList.toggle('-translate-x-full');
        sidebarOverlay.style.display = sidebar.classList.contains('-translate-x-full') ? 'none' : 'block';
    });

    sidebarOverlay.addEventListener('click', () => {
        sidebar.classList.add('-translate-x-full');
        sidebarOverlay.style.display = 'none';
    });
</script>
</body>
</html>
